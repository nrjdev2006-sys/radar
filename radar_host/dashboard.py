"""
Radar Signal Processor — Dashboard backend
Serves the single-page UI and all JSON API endpoints.

Usage:
    python -m radar_host.dashboard --host 192.168.1.10 --port 8765
"""

import argparse
import collections
import datetime
import http.server
import json
import logging
import math
import os
import socket
import sys
import threading
import time
import urllib.parse
import numpy as np

# ---------------------------------------------------------------------------
# Ensure the package root is importable when run as a script
# ---------------------------------------------------------------------------
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from radar_host.signal_gen import (
    SignalParams, generate_frame, compute_fft,
    compute_magnitude_sq, range_from_sample, snr_db,
    NUM_SAMPLES, SAMPLE_RATE, _FFT_FREQS_MHZ
)
from radar_host.protocol import (
    UDPClient, MsgType, encode_frame, decode_frame, encode_iq
)

logging.basicConfig(level=logging.INFO,
                    format="%(asctime)s [%(levelname)s] %(name)s: %(message)s")
log = logging.getLogger("dashboard")

# ---------------------------------------------------------------------------
# Shared state
# ---------------------------------------------------------------------------
WATERFALL_DEPTH = 100   # rows of history


class DashboardState:
    def __init__(self, board_host: str, board_port: int, target_fps: float = 60.0):
        self.board_host  = board_host
        self.board_port  = board_port
        self.target_fps  = max(5.0, min(120.0, float(target_fps)))
        self.lock        = threading.Lock()

        # Signal parameters
        self.params = SignalParams()

        # Stream control
        self.streaming   = False
        self.stop_event  = threading.Event()
        self.worker      = None

        # Counters
        self.seq_no      = 0
        self.frames_sent = 0
        self.replies_ok  = 0
        self.timeouts    = 0
        self.rtt_avg_ms  = 0.0
        self.actual_fps  = 0.0
        self.frame_id    = 0
        self._rtt_buf    = collections.deque(maxlen=20)

        # Latest frame data
        self.latest_i     = [0.0] * NUM_SAMPLES
        self.latest_q     = [0.0] * NUM_SAMPLES
        self.latest_mag2  = [0.0] * NUM_SAMPLES
        self.latest_freqs = list(_FFT_FREQS_MHZ)
        self.latest_pwr   = [-60.0] * NUM_SAMPLES
        self.latest_row_db = [-60.0] * NUM_SAMPLES

        # Waterfall: list of NUM_SAMPLES rows (oldest first)
        self.waterfall = collections.deque(
            [[-60.0] * NUM_SAMPLES for _ in range(WATERFALL_DEPTH)],
            maxlen=WATERFALL_DEPTH
        )

        # Latest FPGA reply
        self.fpga_reply       = {}
        self.fpga_range       = None
        self.fpga_snr         = None
        self.fpga_detection   = False
        self.fpga_source      = "—"
        self.hardware_capture = False
        self.local_range = None
        self.local_snr = None
        self.local_source = "—"

        # LED event timestamps (unix time, 0 = never)
        self.led_times   = [0.0, 0.0, 0.0, 0.0]

        # PDW table
        self.pdw_rows    = collections.deque(maxlen=50)
        self.pdw_counter = 0
        self._last_local_pdw = 0.0

        # Board connectivity
        self.board_connected = False
        self.last_hello_ok   = 0.0

        # Hardware test result
        self.hw_test_result  = None

        # Options
        self.continuous_send = True
        self.update_plots    = True

    def update_rtt(self, ms: float):
        self._rtt_buf.append(ms)
        self.rtt_avg_ms = sum(self._rtt_buf) / len(self._rtt_buf)

    def _base_payload(self):
        return {
            "streaming":       self.streaming,
            "board_host":      self.board_host,
            "board_port":      self.board_port,
            "target_fps":      self.target_fps,
            "fps":             round(self.actual_fps, 1),
            "frame_id":        self.frame_id,
            "seq_no":          self.seq_no,
            "frames_sent":     self.frames_sent,
            "replies_ok":      self.replies_ok,
            "timeouts":        self.timeouts,
            "rtt_avg_ms":      round(self.rtt_avg_ms, 2),
            "board_connected": self.board_connected,

            "params": {
                "echo_delay":  self.params.echo_delay,
                "echo_amp":    self.params.echo_amp,
                "noise_std":   self.params.noise_std,
                "pulse_width": self.params.pulse_width,
                "pri":         self.params.pri,
                "threshold":   self.params.threshold,
                "min_snr_db":  self.params.min_snr_db,
                "enable_echo": self.params.enable_echo,
                "add_clutter": self.params.add_clutter,
            },

            "fpga_range":       self.fpga_range,
            "fpga_snr":         self.fpga_snr,
            "fpga_detection":   self.fpga_detection,
            "fpga_source":      self.fpga_source,
            "hardware_capture": self.hardware_capture,
            "fpga_reply":       self.fpga_reply,
            "local_range":      self.local_range,
            "local_snr":        self.local_snr,
            "local_source":     self.local_source,

            "led_times":        list(self.led_times),
            "pdw_rows":         list(self.pdw_rows),
            "hw_test_result":   self.hw_test_result,
            "continuous_send":  self.continuous_send,
            "update_plots":     self.update_plots,
        }

    def snapshot(self):
        with self.lock:
            out = self._base_payload()
            out.update({
                "i_data":    self.latest_i,
                "q_data":    self.latest_q,
                "mag2_data": self.latest_mag2,
                "freqs":     self.latest_freqs,
                "pwr_db":    self.latest_pwr,
                "wf_row":    self.latest_row_db,
                "waterfall": [list(row) for row in self.waterfall],
            })
            return out

    def frame_snapshot(self, since_frame: int = -1):
        with self.lock:
            out = self._base_payload()
            if since_frame == self.frame_id:
                out["unchanged"] = True
                return out
            out["unchanged"] = False
            out.update({
                "i_data":    self.latest_i,
                "q_data":    self.latest_q,
                "mag2_data": self.latest_mag2,
                "freqs":     self.latest_freqs,
                "pwr_db":    self.latest_pwr,
                "wf_row":    self.latest_row_db,
            })
            return out


# ---------------------------------------------------------------------------
# Streaming worker (non-blocking UDP TX/RX, 60 FPS target)
# ---------------------------------------------------------------------------

def _handle_fpga_reply(state: DashboardState, rtype: int, payload: bytes,
                       rtt_ms: float, sig: np.ndarray, p: SignalParams):
    try:
        payload_str = payload.decode("utf-8", errors="replace")
        rdata = json.loads(payload_str)
    except Exception:
        rdata = {}

    now_wall = time.time()
    with state.lock:
        state.replies_ok += 1
        state.update_rtt(rtt_ms)
        state.board_connected = True
        state.fpga_reply = rdata

        if rtype == MsgType.DETECTION:
            state.fpga_detection = True
            state.fpga_source = "FPGA"
            state.local_range = None
            state.local_source = "FPGA reply"
            state.hardware_capture = bool(rdata.get("hardware_capture", False))
            es = rdata.get("echo_sample", p.echo_delay)
            state.fpga_range = round(range_from_sample(es), 3)
            state.fpga_snr = round(snr_db(sig, p), 1)
            state.led_times[1] = now_wall
            state.led_times[2] = now_wall
            state.led_times[3] = now_wall

            state.pdw_counter += 1
            state.pdw_rows.appendleft({
                "id":        state.pdw_counter,
                "timestamp": datetime.datetime.now().strftime("%H:%M:%S.%f")[:-3],
                "freq_mhz":  round(float(rdata["freq_mhz"]), 3) if rdata.get("freq_mhz") is not None else None,
                "pw_ns":     rdata.get("pw_ns", int(p.pulse_width * 50)),
                "pri_us":    rdata.get("pri_us", round(p.pri / 20, 1)),
                "power_dbm": round(rdata.get("power_dbm",
                                   float(10 * math.log10(p.echo_amp ** 2 + 1e-9))), 1),
                "source":    "FPGA",
                "rtt_ms":    round(rtt_ms, 1),
            })

        elif rtype == MsgType.ACK:
            state.fpga_detection = False
            state.fpga_source = "noise_only"
            state.local_range = None
            state.local_source = "FPGA noise-only reply"
            state.fpga_range = None
            state.led_times[1] = now_wall
            state.fpga_snr = round(snr_db(sig, p), 1)


def _streaming_worker(state: DashboardState):
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.settimeout(0.05)

    pending_lock = threading.Lock()
    pending = {}  # seq -> (t_sent_mono, msg_type, sig, params)
    last_reply_mono = [0.0]

    with state.lock:
        seq_counter = state.seq_no
        host0, port0 = state.board_host, state.board_port

    log.info("Worker started -> %s:%d", host0, port0)

    def _rx_loop():
        while not state.stop_event.is_set():
            try:
                data, addr = sock.recvfrom(4096)
            except socket.timeout:
                continue
            except OSError:
                break

            with state.lock:
                expected_host = state.board_host

            if addr[0] != expected_host:
                continue
            try:
                rtype, rseq, rpayload = decode_frame(data)
            except ValueError:
                continue

            with pending_lock:
                entry = pending.pop(rseq, None)

            if entry is None:
                continue

            t_sent, orig_type, sig_ref, p_ref = entry
            rtt_ms = (time.monotonic() - t_sent) * 1000.0
            last_reply_mono[0] = time.monotonic()

            if orig_type == MsgType.HELLO:
                if rtype == MsgType.ACK:
                    with state.lock:
                        state.board_connected = True
                        state.last_hello_ok = time.time()
                        state.update_rtt(rtt_ms)
                        state.led_times[1] = time.time()
                        state.led_times[3] = time.time()
                    log.info("HELLO ACK received (%.1f ms)", rtt_ms)
            else:
                _handle_fpga_reply(state, rtype, rpayload, rtt_ms, sig_ref, p_ref)

    rx_thread = threading.Thread(target=_rx_loop, daemon=True)
    rx_thread.start()

    # Non-blocking HELLO probe
    seq_counter = (seq_counter + 1) & 0xFFFFFFFF
    hello_pkt = encode_frame(MsgType.HELLO, seq_counter, b"")
    with pending_lock:
        pending[seq_counter] = (time.monotonic(), MsgType.HELLO, None, None)
    try:
        sock.sendto(hello_pkt, (host0, port0))
    except OSError as e:
        log.warning("HELLO send error: %s", e)

    fps_window = collections.deque(maxlen=60)
    next_tick = time.perf_counter()

    while not state.stop_event.is_set():
        with state.lock:
            p = SignalParams(**vars(state.params))
            board_host = state.board_host
            board_port = state.board_port
            continuous_send = state.continuous_send
            frame_interval = 1.0 / state.target_fps

        # Generate frame
        sig = generate_frame(p)
        mag2 = compute_magnitude_sq(sig)
        freqs, pwr = compute_fft(sig)
        peak_bin = int(np.argmax(np.abs(np.fft.fftshift(np.fft.fft(sig)))))
        peak_freq_mhz = round(float(freqs[peak_bin]), 3)
        row_db = np.round(10.0 * np.log10(mag2 + 1e-12), 2).tolist()
        i_list = np.round(sig.real, 4).tolist()
        q_list = np.round(sig.imag, 4).tolist()
        m_list = np.round(mag2, 5).tolist()

        now_mono = time.monotonic()
        now_wall = time.time()

        with state.lock:
            state.latest_i = i_list
            state.latest_q = q_list
            state.latest_mag2 = m_list
            state.latest_freqs = freqs
            state.latest_pwr = pwr
            state.latest_row_db = row_db
            state.waterfall.append(row_db)
            state.frame_id += 1

        # Send UDP IQ_SAMPLES packet without blocking
        if continuous_send:
            seq_counter = (seq_counter + 1) & 0xFFFFFFFF
            iq_bytes = encode_iq(sig)
            pkt = encode_frame(MsgType.IQ_SAMPLES, seq_counter, iq_bytes)
            with pending_lock:
                pending[seq_counter] = (now_mono, MsgType.IQ_SAMPLES, sig, p)
            try:
                sock.sendto(pkt, (board_host, board_port))
            except OSError as e:
                log.debug("UDP send error to %s:%d: %s", board_host, board_port, e)

            with state.lock:
                state.seq_no = seq_counter
                state.frames_sent += 1
                state.led_times[0] = now_wall

        # Expire timed-out pending requests (> 0.5 s)
        expired_count = 0
        with pending_lock:
            stale = [s for s, (ts, _, _, _) in pending.items() if (now_mono - ts) > 0.5]
            for s in stale:
                pending.pop(s, None)
                expired_count += 1

        if expired_count:
            with state.lock:
                state.timeouts += expired_count

        # Local detection fallback whenever board has not replied recently
        board_stale = (last_reply_mono[0] == 0.0) or ((now_mono - last_reply_mono[0]) > 1.2)
        if board_stale:
            with state.lock:
                state.board_connected = False
                _local_detect(state, sig, p, mag2=mag2, peak_freq_mhz=peak_freq_mhz)

        # Track measured FPS
        t_now = time.perf_counter()
        fps_window.append(t_now)
        if len(fps_window) >= 2:
            span = fps_window[-1] - fps_window[0]
            if span > 0:
                with state.lock:
                    state.actual_fps = (len(fps_window) - 1) / span

        # Drift-compensated pacing
        next_tick += frame_interval
        sleep_s = next_tick - time.perf_counter()
        if sleep_s > 0:
            state.stop_event.wait(sleep_s)
        else:
            # If we fell behind by > 2 frames, resync clock
            if sleep_s < -2.0 * frame_interval:
                next_tick = time.perf_counter()

    with state.lock:
        state.actual_fps = 0.0
    sock.close()
    rx_thread.join(timeout=0.3)
    log.info("Worker stopped")


def _local_detect(state: DashboardState, sig: np.ndarray, p: SignalParams,
                  mag2=None, peak_freq_mhz=None):
    """Offline synthetic detection so plots and readouts stay live without a board."""
    if mag2 is None:
        mag2 = compute_magnitude_sq(sig)
    thr = p.threshold ** 2
    pw  = max(1, p.pulse_width)

    tx_ok   = bool(np.all(mag2[:min(pw, NUM_SAMPLES)] > thr))
    if p.enable_echo:
        end_idx = min(NUM_SAMPLES, p.echo_delay + pw)
        start_idx = max(0, p.echo_delay)
        echo_ok = (start_idx < end_idx) and bool(np.all(mag2[start_idx:end_idx] > thr))
    else:
        echo_ok = False

    if tx_ok and echo_ok:
        state.local_source   = "LOCAL SIMULATION"
        state.hardware_capture = False
        state.local_range = round(range_from_sample(p.echo_delay), 3)
        state.local_snr   = round(snr_db(sig, p), 1)

        now_mono = time.monotonic()
        if now_mono - state._last_local_pdw >= 0.2:
            state._last_local_pdw = now_mono
            state.pdw_counter += 1
            state.pdw_rows.appendleft({
                "id":        state.pdw_counter,
                "timestamp": datetime.datetime.now().strftime("%H:%M:%S.%f")[:-3],
                "freq_mhz":  peak_freq_mhz,
                "pw_ns":     int(p.pulse_width * 50),
                "pri_us":    round(p.pri / 20, 1),
                "power_dbm": round(float(10 * math.log10(p.echo_amp ** 2 + 1e-9)), 1),
                "source":    "LOCAL",
                "rtt_ms":    0.0,
            })
    else:
        state.local_source = "LOCAL SIMULATION · noise only"
        state.local_range = None
        state.local_snr = round(snr_db(sig, p), 1)


# ---------------------------------------------------------------------------
# HTTP handler
# ---------------------------------------------------------------------------

STATIC_DIR = os.path.join(os.path.dirname(__file__), "static")


class RadarHandler(http.server.BaseHTTPRequestHandler):
    state: DashboardState   # injected by factory

    def log_message(self, fmt, *args):
        pass   # silence per-request noise; keep our own logger

    def _send_json(self, obj, code=200):
        body = json.dumps(obj, allow_nan=False).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def _send_static(self, path):
        full = os.path.join(STATIC_DIR, path.lstrip("/"))
        if not os.path.isfile(full):
            self.send_error(404)
            return
        ext = os.path.splitext(full)[1].lower()
        mime = {
            ".html": "text/html",
            ".js":   "application/javascript",
            ".css":  "text/css",
            ".png":  "image/png",
            ".ico":  "image/x-icon",
        }.get(ext, "application/octet-stream")
        with open(full, "rb") as fh:
            body = fh.read()
        self.send_response(200)
        self.send_header("Content-Type", mime)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _read_json_body(self):
        length = int(self.headers.get("Content-Length", 0))
        return json.loads(self.rfile.read(length)) if length else {}

    # GET -------------------------------------------------------------------
    def do_GET(self):
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        if path in ("/", "/index.html"):
            self._send_static("index.html")
        elif path.startswith("/static/"):
            self._send_static(path[len("/static/"):])
        elif path == "/api/state":
            self._send_json(self.state.snapshot())
        elif path == "/api/frame":
            qs = urllib.parse.parse_qs(parsed.query)
            try:
                since = int(qs.get("since", ["-1"])[0])
            except ValueError:
                since = -1
            self._send_json(self.state.frame_snapshot(since))
        else:
            self.send_error(404)

    # OPTIONS ---------------------------------------------------------------
    def do_OPTIONS(self):
        self.send_response(200)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.end_headers()

    # POST ------------------------------------------------------------------
    def do_POST(self):
        path = self.path.split("?")[0]

        if path == "/api/start":
            self._handle_start()
        elif path == "/api/stop":
            self._handle_stop()
        elif path == "/api/settings":
            self._handle_settings()
        elif path == "/api/send_once":
            self._handle_send_once()
        elif path == "/api/hello":
            self._handle_hello()
        elif path == "/api/configure":
            self._handle_configure()
        elif path == "/api/status":
            self._handle_fpga_status()
        elif path == "/api/hardware_test":
            self._handle_hardware_test()
        else:
            self.send_error(404)

    def _handle_start(self):
        s = self.state
        with s.lock:
            if s.streaming:
                self._send_json({"ok": False, "error": "already running"})
                return
            s.streaming = True
            s.stop_event.clear()
            s.frames_sent = s.replies_ok = s.timeouts = 0
            s.pdw_rows.clear()
            s.pdw_counter = 0
            s.hw_test_result = None

        s.worker = threading.Thread(target=_streaming_worker, args=(s,), daemon=True)
        s.worker.start()
        self._send_json({"ok": True})

    def _handle_stop(self):
        s = self.state
        with s.lock:
            s.streaming = False
        s.stop_event.set()
        self._send_json({"ok": True})

    def _handle_settings(self):
        body = self._read_json_body()
        s    = self.state
        FLOAT_PARAMS = {"echo_amp", "noise_std", "threshold", "min_snr_db"}
        INT_PARAMS   = {"echo_delay", "pulse_width", "pri"}
        BOOL_PARAMS  = {"enable_echo", "add_clutter"}
        target_changed = False

        with s.lock:
            for k, v in body.items():
                if k in FLOAT_PARAMS:
                    setattr(s.params, k, float(v))
                elif k in INT_PARAMS:
                    setattr(s.params, k, int(v))
                elif k in BOOL_PARAMS:
                    setattr(s.params, k, bool(v))
                elif k == "continuous_send":
                    s.continuous_send = bool(v)
                elif k == "update_plots":
                    s.update_plots = bool(v)
                elif k == "target_fps":
                    s.target_fps = max(5.0, min(120.0, float(v)))
                elif k == "board_host":
                    host = str(v).strip()
                    if not host:
                        self._send_json({"ok": False, "error": "Target IP cannot be empty"}, 400)
                        return
                    if host != s.board_host:
                        s.board_host = host
                        target_changed = True
                elif k == "board_port":
                    try:
                        port = int(v)
                    except (TypeError, ValueError):
                        self._send_json({"ok": False, "error": "Invalid UDP port"}, 400)
                        return
                    if not (1 <= port <= 65535):
                        self._send_json({"ok": False, "error": "UDP port must be 1–65535"}, 400)
                        return
                    if port != s.board_port:
                        s.board_port = port
                        target_changed = True

            if target_changed:
                s.board_connected = False
                s._rtt_buf.clear()
                s.rtt_avg_ms = 0.0

        if target_changed:
            log.info("Updated UDP target -> %s:%d", s.board_host, s.board_port)

        self._send_json({
            "ok": True,
            "board_host": s.board_host,
            "board_port": s.board_port,
            "target_fps": s.target_fps,
        })

    def _handle_send_once(self):
        """Generate one IQ frame, update display state, and send one UDP packet."""
        s = self.state
        with s.lock:
            p = SignalParams(**vars(s.params))
            host, port = s.board_host, s.board_port

        sig = generate_frame(p)
        mag2 = compute_magnitude_sq(sig)
        freqs, pwr = compute_fft(sig)
        peak_bin = int(np.argmax(np.abs(np.fft.fftshift(np.fft.fft(sig)))))
        peak_freq_mhz = round(float(freqs[peak_bin]), 3)
        row_db = np.round(10.0 * np.log10(mag2 + 1e-12), 2).tolist()

        with s.lock:
            s.latest_i = np.round(sig.real, 4).tolist()
            s.latest_q = np.round(sig.imag, 4).tolist()
            s.latest_mag2 = np.round(mag2, 5).tolist()
            s.latest_freqs = freqs
            s.latest_pwr = pwr
            s.latest_row_db = row_db
            s.waterfall.append(row_db)
            s.frame_id += 1
            s.frames_sent += 1
            s.led_times[0] = time.time()

        client = UDPClient(host, port, timeout=0.5)
        reply = client.send_iq(sig)
        with s.lock:
            s.seq_no = client._seq
        client.close()

        if reply:
            _handle_fpga_reply(s, reply["type"], reply["payload"], reply["rtt_ms"], sig, p)
            self._send_json({"ok": True, "reply": True, "rtt_ms": round(reply["rtt_ms"], 2)})
        else:
            with s.lock:
                s.timeouts += 1
                s.board_connected = False
            _local_detect(s, sig, p, mag2=mag2, peak_freq_mhz=peak_freq_mhz)
            self._send_json({"ok": True, "reply": False})

    def _handle_hello(self):
        s = self.state
        with s.lock:
            host, port = s.board_host, s.board_port
        client = UDPClient(host, port, timeout=2.0)
        reply  = client.send_hello()
        client.close()
        if reply and reply["type"] == MsgType.ACK:
            with s.lock:
                s.board_connected = True
                s.last_hello_ok   = time.time()
            try:
                rdata = json.loads(reply["payload"].decode())
            except Exception:
                rdata = {}
            self._send_json({"ok": True, "rtt_ms": round(reply["rtt_ms"], 2),
                             "payload": rdata})
        else:
            with s.lock:
                s.board_connected = False
            self._send_json({"ok": False, "error": "timeout"})

    def _handle_configure(self):
        s = self.state
        with s.lock:
            host, port = s.board_host, s.board_port
            min_snr_q8 = int(s.params.min_snr_db * 256)
            thr_int    = int(s.params.threshold * 32767)
            pw, pri, ed = s.params.pulse_width, s.params.pri, s.params.echo_delay
        client = UDPClient(host, port, timeout=2.0)
        reply = client.send_configure(thr_int, min_snr_q8, pw, pri, ed)
        client.close()
        if reply:
            self._send_json({"ok": True, "type": reply["type"],
                             "rtt_ms": round(reply["rtt_ms"], 2)})
        else:
            self._send_json({"ok": False, "error": "timeout"})

    def _handle_fpga_status(self):
        s = self.state
        with s.lock:
            host, port = s.board_host, s.board_port
        client = UDPClient(host, port, timeout=2.0)
        reply  = client.send_status()
        client.close()
        if reply:
            try:
                rdata = json.loads(reply["payload"].decode())
            except Exception:
                rdata = {}
            self._send_json({"ok": True, "status": rdata,
                             "rtt_ms": round(reply["rtt_ms"], 2)})
        else:
            self._send_json({"ok": False, "error": "timeout"})

    def _handle_hardware_test(self):
        """One-shot HELLO + synthetic echo test, returns PASS/FAIL."""
        s = self.state
        with s.lock:
            host, port = s.board_host, s.board_port
        result = {"pass": False, "range_m": None, "latency_ms": None,
                  "snr_db": None, "echo_sample": None, "error": None}

        client = UDPClient(host, port, timeout=3.0)

        # HELLO
        h = client.send_hello()
        if not h or h["type"] != MsgType.ACK:
            result["error"] = "HELLO timeout — board offline"
            client.close()
            with s.lock:
                s.hw_test_result = result
            self._send_json(result)
            return

        # Build known synthetic echo at sample 40
        p_test = SignalParams(echo_delay=40, echo_amp=0.42,
                              noise_std=0.05, pulse_width=3,
                              enable_echo=True)
        sig = generate_frame(p_test)
        r   = client.send_iq(sig)
        client.close()

        if r and r["type"] == MsgType.DETECTION:
            try:
                rdata = json.loads(r["payload"].decode())
            except Exception:
                rdata = {}
            es     = rdata.get("echo_sample", 40)
            rng    = range_from_sample(es)
            snr_v  = snr_db(sig, p_test)
            result.update({
                "pass":       True,
                "range_m":    round(rng, 3),
                "latency_ms": round(r["rtt_ms"], 2),
                "snr_db":     round(snr_v, 1),
                "echo_sample": es,
            })
        elif r:
            result["error"] = f"Unexpected reply type {r['type']}"
        else:
            result["error"] = "IQ_SAMPLES timeout"

        with s.lock:
            s.hw_test_result = result
        self._send_json(result)


def make_handler_class(state: DashboardState):
    class Handler(RadarHandler):
        pass
    Handler.state = state
    return Handler


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def main():
    ap = argparse.ArgumentParser(description="Radar dashboard server")
    ap.add_argument("--host",       default="192.168.1.10",  help="Board IPv4")
    ap.add_argument("--port",       type=int, default=5005,  help="Board UDP port")
    ap.add_argument("--fps",        type=float, default=60.0, help="Target stream FPS")
    ap.add_argument("--web-port",   type=int, default=8765,  help="HTTP listen port")
    ap.add_argument("--web-host",   default="127.0.0.1",     help="HTTP bind address")
    args = ap.parse_args()

    state   = DashboardState(args.host, args.port, target_fps=args.fps)
    handler = make_handler_class(state)
    server  = http.server.ThreadingHTTPServer((args.web_host, args.web_port), handler)

    log.info("Dashboard -> http://%s:%d", args.web_host, args.web_port)
    log.info("Board target -> %s:%d (%.0f FPS)", args.host, args.port, args.fps)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        log.info("Shutting down")
        state.stop_event.set()
        server.shutdown()


if __name__ == "__main__":
    main()
