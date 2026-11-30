"""
RDR1 UDP packet codec — encodes/decodes all message types,
validates CRC-32, and provides a synchronous UDP client.
"""

import struct
import socket
import zlib
import time
import logging
import numpy as np

log = logging.getLogger(__name__)

MAGIC       = b"RDR1"
VERSION     = 1
HDR_SIZE    = 16   # magic(4) + ver(1) + type(1) + flags(2) + seq(4) + paylen(4)
CRC_SIZE    = 4

class MsgType:
    HELLO      = 1
    CONFIGURE  = 2
    START      = 3
    STOP       = 4
    STATUS     = 5
    IQ_SAMPLES = 16
    ACK        = 128
    DETECTION  = 129
    ERROR      = 255

def _crc32(data: bytes) -> int:
    return zlib.crc32(data) & 0xFFFFFFFF

def encode_frame(msg_type: int, seq: int, payload: bytes = b"") -> bytes:
    hdr = struct.pack(
        "!4sBBHII",
        MAGIC, VERSION, msg_type, 0, seq, len(payload)
    )
    crc = struct.pack("!I", _crc32(hdr + payload))
    return hdr + payload + crc

def decode_frame(data: bytes):
    """Return (msg_type, seq, payload) or raise ValueError."""
    if len(data) < HDR_SIZE + CRC_SIZE:
        raise ValueError(f"Frame too short: {len(data)}")
    magic, ver, msg_type, flags, seq, paylen = struct.unpack_from("!4sBBHII", data, 0)
    if magic != MAGIC:
        raise ValueError(f"Bad magic: {magic!r}")
    if ver != VERSION:
        raise ValueError(f"Bad version: {ver}")
    total = HDR_SIZE + paylen + CRC_SIZE
    if len(data) < total:
        raise ValueError(f"Truncated: got {len(data)}, need {total}")
    payload  = data[HDR_SIZE: HDR_SIZE + paylen]
    got_crc, = struct.unpack_from("!I", data, HDR_SIZE + paylen)
    exp_crc  = _crc32(data[:HDR_SIZE + paylen])
    if got_crc != exp_crc:
        raise ValueError(f"CRC mismatch: got {got_crc:#010x}, expected {exp_crc:#010x}")
    return msg_type, seq, payload

def encode_iq(samples) -> bytes:
    """
    samples: list/array of complex, or list of (I, Q) tuples.
    Returns signed int16 interleaved I,Q network-byte-order bytes.
    """
    if isinstance(samples, np.ndarray) and np.iscomplexobj(samples):
        iq = np.empty((samples.size, 2), dtype=">i2")
        iq[:, 0] = np.clip(samples.real * 32767.0, -32768, 32767).astype(np.int64)
        iq[:, 1] = np.clip(samples.imag * 32767.0, -32768, 32767).astype(np.int64)
        return iq.tobytes()

    out = []
    for s in samples:
        if isinstance(s, complex):
            i_val = int(max(-32768, min(32767, s.real * 32767)))
            q_val = int(max(-32768, min(32767, s.imag * 32767)))
        else:
            i_val, q_val = int(s[0]), int(s[1])
        out.append(struct.pack("!hh", i_val, q_val))
    return b"".join(out)

def decode_iq(payload: bytes):
    """Return list of complex from signed int16 I,Q pairs."""
    n = len(payload) // 4
    samples = []
    for i in range(n):
        iv, qv = struct.unpack_from("!hh", payload, i * 4)
        samples.append(complex(iv / 32767.0, qv / 32767.0))
    return samples

def encode_configure(threshold: int, min_snr_q8: int,
                     pw_samples: int, pri_samples: int,
                     echo_delay_samples: int) -> bytes:
    return struct.pack("!HHHHH", threshold, min_snr_q8,
                       pw_samples, pri_samples, echo_delay_samples)


class UDPClient:
    """Synchronous single-request UDP client for the RDR1 protocol."""

    def __init__(self, host: str, port: int, timeout: float = 1.0):
        self.host    = host
        self.port    = port
        self.timeout = timeout
        self._seq    = 0
        self._sock   = None

    def _get_sock(self):
        if self._sock is None:
            s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
            s.settimeout(self.timeout)
            self._sock = s
        return self._sock

    def close(self):
        if self._sock:
            self._sock.close()
            self._sock = None

    def _next_seq(self):
        self._seq = (self._seq + 1) & 0xFFFFFFFF
        return self._seq

    def send_hello(self):
        return self._roundtrip(MsgType.HELLO, b"")

    def send_iq(self, samples):
        payload = encode_iq(samples)
        return self._roundtrip(MsgType.IQ_SAMPLES, payload)

    def send_configure(self, threshold, min_snr_q8, pw, pri, echo_delay):
        payload = encode_configure(threshold, min_snr_q8, pw, pri, echo_delay)
        return self._roundtrip(MsgType.CONFIGURE, payload)

    def send_status(self):
        return self._roundtrip(MsgType.STATUS, b"")

    def _roundtrip(self, msg_type: int, payload: bytes):
        seq  = self._next_seq()
        frame = encode_frame(msg_type, seq, payload)
        sock  = self._get_sock()
        t0    = time.monotonic()
        try:
            sock.sendto(frame, (self.host, self.port))
            while True:
                data, addr = sock.recvfrom(4096)
                if addr[0] != self.host:
                    continue
                try:
                    rtype, rseq, rpayload = decode_frame(data)
                except ValueError:
                    continue
                if rseq != seq:
                    continue
                rtt = (time.monotonic() - t0) * 1000
                return {"type": rtype, "seq": rseq,
                        "payload": rpayload, "rtt_ms": rtt}
        except socket.timeout:
            return None
        except Exception as e:
            log.warning("UDP error: %s", e)
            return None
