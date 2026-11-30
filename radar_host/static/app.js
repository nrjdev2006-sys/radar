/* ═══════════════════════════════════════════════════════════
   RDR1 Console — High-FPS Canvas Engine & State Loop
   ═══════════════════════════════════════════════════════════ */

"use strict";

const NUM_SAMPLES = 256;
const WF_DEPTH    = 100;
const LED_FLASH   = 180;

const savedTheme = localStorage.getItem("radar-theme") || "dark";
document.documentElement.dataset.theme = savedTheme;
const themeToggle = document.getElementById("themeToggle");
const plotCanvasColors = { bg: "#090b0d", grid: "#1a1f26", border: "#2b323b", label: "#6b7280", crosshair: "rgba(229,231,235,0.28)", zero: "#2b323b", radar: "#7c8794", redText: "#b91c1c" };
function updatePlotColors() {
  const light = document.documentElement.dataset.theme === "light";
  Object.assign(plotCanvasColors, light
    ? { bg: "#ffffff", grid: "#dce3eb", border: "#aeb9c6", label: "#526174", crosshair: "rgba(30,41,59,0.38)", zero: "#9aa6b4", radar: "#68778a", redText: "#b91c1c" }
    : { bg: "#090b0d", grid: "#1a1f26", border: "#2b323b", label: "#6b7280", crosshair: "rgba(229,231,235,0.28)", zero: "#2b323b", radar: "#7c8794", redText: "#b91c1c" });
}
function updateThemeButton() {
  const light = document.documentElement.dataset.theme === "light";
  themeToggle.textContent = light ? "☾" : "☀";
  themeToggle.title = light ? "Switch to dark mode" : "Switch to light mode";
  themeToggle.setAttribute("aria-label", themeToggle.title);
  updatePlotColors();
  if (typeof renderAllPlots === "function") { resizeAllCanvases(); renderAllPlots(); }
}
updateThemeButton();
themeToggle.addEventListener("click", () => {
  document.documentElement.dataset.theme = document.documentElement.dataset.theme === "light" ? "dark" : "light";
  localStorage.setItem("radar-theme", document.documentElement.dataset.theme);
  updateThemeButton();
});
const plotResizeObserver = new ResizeObserver(() => {
  resizeAllCanvases();
  // A resize often means the browser has just made a previously hidden panel
  // visible. Redraw after its new canvas dimensions have been applied.
  requestAnimationFrame(() => renderAllPlots());
});
window.addEventListener("DOMContentLoaded", () => document.querySelectorAll(".canvas-wrap").forEach(el => plotResizeObserver.observe(el)));

// ── State ────────────────────────────────────────────────────
let appState = {
  streaming: false,
  board_connected: false,
  board_host: "192.168.1.10",
  board_port: 5005,
  target_fps: 60,
  fps: 0,
  frame_id: -1,
  params: { threshold: 0.12 },
  led_times: [0, 0, 0, 0],
  pdw_rows: [],
  waterfall: Array.from({ length: WF_DEPTH }, () => new Array(NUM_SAMPLES).fill(-60)),
  hw_test_result: null,
  i_data: new Array(NUM_SAMPLES).fill(0),
  q_data: new Array(NUM_SAMPLES).fill(0),
  mag2_data: new Array(NUM_SAMPLES).fill(0),
  freqs: Array.from({ length: NUM_SAMPLES }, (_, i) => -10 + (20 * i) / NUM_SAMPLES),
  pwr_db: new Array(NUM_SAMPLES).fill(-60),
  frames_sent: 0,
  replies_ok: 0,
  timeouts: 0,
  seq_no: 0,
  rtt_avg_ms: 0,
  fpga_range: null,
  local_range: null,
  fpga_snr: null,
  fpga_detection: false,
  fpga_source: "—",
  continuous_send: true,
  update_plots: true,
};

let ledTimers    = [null, null, null, null];
let prevLedTimes = [0, 0, 0, 0];
let targetDirty  = false;
let fetchBusy    = false;
let needsRedraw  = true;
let lastFrameId  = -1;
const logLines   = [];

// Measured frontend render FPS
const renderTimes = [];
// ── Logging ──────────────────────────────────────────────────
function addLog(msg, level = "info") {
  const now = new Date();
  const ts  = now.toLocaleTimeString("en-GB", { hour12: false }) + "." +
              String(now.getMilliseconds()).padStart(3, "0");
  logLines.unshift({ ts, msg, level });
  if (logLines.length > 400) logLines.pop();
  renderLog();
}

function renderLog() {
  const html = logLines.slice(0, 200).map(l =>
    `<div class="log-line ${l.level}"><span class="ts">${l.ts}</span><span class="msg">${escHtml(l.msg)}</span></div>`
  ).join("");
  const box = document.getElementById("logBox");
  if (box) box.innerHTML = html;
  const floatBox = document.getElementById("logFloatBox");
  if (floatBox) floatBox.innerHTML = html;
}

function escHtml(s) {
  return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

// ── Tab switching ────────────────────────────────────────────
document.querySelectorAll(".nav-btn").forEach(btn => {
  btn.addEventListener("click", () => {
    const tab = btn.dataset.tab;
    document.querySelectorAll(".nav-btn").forEach(b => b.classList.remove("active"));
    document.querySelectorAll(".tab-panel").forEach(p => p.classList.remove("active"));
    btn.classList.add("active");
    document.getElementById(`tab-${tab}`).classList.add("active");
    if (tab === "live") {
      resizeAllCanvases();
      needsRedraw = true;
    }
  });
});

const plotView = document.getElementById("plotView");
const plotsGrid = document.querySelector(".plots-grid");
plotView.addEventListener("change", () => {
  plotsGrid.dataset.view = plotView.value;
  resizeAllCanvases();
  needsRedraw = true;
});
plotsGrid.dataset.view = plotView.value;

// ══════════════════════════════════════════════════════════
//  HIGH-FPS CANVAS CHART ENGINE
// ══════════════════════════════════════════════════════════

const COLOR_STOPS = [
  [0.00, [5, 7, 14]],
  [0.20, [24, 58, 168]],
  [0.42, [6, 182, 212]],
  [0.62, [34, 197, 94]],
  [0.80, [250, 204, 21]],
  [0.93, [239, 68, 68]],
  [1.00, [254, 249, 195]],
];

// Precompute 256-entry RGBA LUT for waterfall (-60 dB .. 0 dB)
const WF_LUT = new Uint8ClampedArray(256 * 4);
(function buildLut() {
  for (let i = 0; i < 256; i++) {
    const t = i / 255;
    let c0 = COLOR_STOPS[0], c1 = COLOR_STOPS[COLOR_STOPS.length - 1];
    for (let k = 0; k < COLOR_STOPS.length - 1; k++) {
      if (t >= COLOR_STOPS[k][0] && t <= COLOR_STOPS[k + 1][0]) {
        c0 = COLOR_STOPS[k];
        c1 = COLOR_STOPS[k + 1];
        break;
      }
    }
    const span = (c1[0] - c0[0]) || 1;
    const f = (t - c0[0]) / span;
    const off = i * 4;
    WF_LUT[off]     = Math.round(c0[1][0] + (c1[1][0] - c0[1][0]) * f);
    WF_LUT[off + 1] = Math.round(c0[1][1] + (c1[1][1] - c0[1][1]) * f);
    WF_LUT[off + 2] = Math.round(c0[1][2] + (c1[1][2] - c0[1][2]) * f);
    WF_LUT[off + 3] = 255;
  }
})();

// Offscreen 256 x WF_DEPTH bitmap for zero-alloc waterfall blitting
const wfOffscreen = document.createElement("canvas");
wfOffscreen.width = NUM_SAMPLES;
wfOffscreen.height = WF_DEPTH;
const wfOffCtx = wfOffscreen.getContext("2d");
const wfImgData = wfOffCtx.createImageData(NUM_SAMPLES, WF_DEPTH);

const canvases = {};
const hoverState = {
  plotWaterfall: null,
  plotSpectrum:  null,
  plotWaveform:  null,
  plotThreshold: null,
  plotRange: null,
  plotRadar: null,
};

function setupCanvas(id) {
  const el = document.getElementById(id);
  if (!el) return null;
  const rect = el.parentElement.getBoundingClientRect();
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  const w = Math.max(200, Math.floor(rect.width));
  const h = Math.max(140, Math.floor(rect.height));
  if (el.width !== Math.floor(w * dpr) || el.height !== Math.floor(h * dpr)) {
    el.width = Math.floor(w * dpr);
    el.height = Math.floor(h * dpr);
  }
  const ctx = el.getContext("2d");
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  canvases[id] = { el, ctx, w, h };
  return canvases[id];
}

function resizeAllCanvases() {
  ["plotWaterfall", "plotSpectrum", "plotWaveform", "plotThreshold", "plotRange", "plotRadar"].forEach(setupCanvas);
  needsRedraw = true;
}

window.addEventListener("resize", resizeAllCanvases);

// Attach hover listeners for crisp interactive readouts
["plotWaterfall", "plotSpectrum", "plotWaveform", "plotThreshold", "plotRange", "plotRadar"].forEach(id => {
  const el = document.getElementById(id);
  if (!el) return;
  el.addEventListener("mousemove", e => {
    const r = el.getBoundingClientRect();
    hoverState[id] = { x: e.clientX - r.left, y: e.clientY - r.top };
    needsRedraw = true;
  });
  el.addEventListener("mouseleave", () => {
    hoverState[id] = null;
    needsRedraw = true;
  });
});

function drawGrid(ctx, pad, pw, ph, xTicks, yTicks, xLabelFn, yLabelFn) {
  ctx.fillStyle = plotCanvasColors.bg;
  ctx.fillRect(pad.l, pad.t, pw, ph);
  ctx.strokeStyle = plotCanvasColors.grid;
  ctx.lineWidth = 1;
  ctx.beginPath();
  for (const frac of xTicks) {
    const x = Math.round(pad.l + frac * pw) + 0.5;
    ctx.moveTo(x, pad.t);
    ctx.lineTo(x, pad.t + ph);
  }
  for (const frac of yTicks) {
    const y = Math.round(pad.t + frac * ph) + 0.5;
    ctx.moveTo(pad.l, y);
    ctx.lineTo(pad.l + pw, y);
  }
  ctx.stroke();

  // Frame border
  ctx.strokeStyle = plotCanvasColors.border;
  ctx.strokeRect(pad.l + 0.5, pad.t + 0.5, pw - 1, ph - 1);

  // Tick labels
  ctx.fillStyle = plotCanvasColors.label;
  ctx.font = "10px 'SF Mono', Menlo, Consolas, monospace";
  ctx.textAlign = "center";
  ctx.textBaseline = "top";
  for (const frac of xTicks) {
    const x = pad.l + frac * pw;
    ctx.fillText(xLabelFn(frac), x, pad.t + ph + 4);
  }
  ctx.textAlign = "right";
  ctx.textBaseline = "middle";
  for (const frac of yTicks) {
    const y = pad.t + frac * ph;
    ctx.fillText(yLabelFn(frac), pad.l - 5, y);
  }
}

function drawCrosshair(ctx, pad, pw, ph, mx, my) {
  if (mx < pad.l || mx > pad.l + pw || my < pad.t || my > pad.t + ph) return;
  ctx.save();
  ctx.strokeStyle = plotCanvasColors.crosshair;
  ctx.setLineDash([3, 3]);
  ctx.lineWidth = 1;
  ctx.beginPath();
  ctx.moveTo(Math.round(mx) + 0.5, pad.t);
  ctx.lineTo(Math.round(mx) + 0.5, pad.t + ph);
  ctx.moveTo(pad.l, Math.round(my) + 0.5);
  ctx.lineTo(pad.l + pw, Math.round(my) + 0.5);
  ctx.stroke();
  ctx.restore();
}

// 1. Waterfall
function renderWaterfall() {
  const c = canvases.plotWaterfall || setupCanvas("plotWaterfall");
  if (!c) return;
  const { ctx, w, h } = c;
  const pad = { t: 8, b: 22, l: 42, r: 46 };
  const pw = w - pad.l - pad.r;
  const ph = h - pad.t - pad.b;

  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = plotCanvasColors.bg;
  ctx.fillRect(0, 0, w, h);

  // Fill offscreen bitmap (newest row at bottom or top; newest at top matches reversed axis)
  const wf = appState.waterfall;
  const rows = wf.length;
  const data = wfImgData.data;
  for (let r = 0; r < WF_DEPTH; r++) {
    // Newest row at top (y = 0)
    const srcRow = wf[rows - 1 - r];
    const rowOff = r * NUM_SAMPLES * 4;
    if (!srcRow) {
      for (let x = 0; x < NUM_SAMPLES; x++) {
        const p = rowOff + x * 4;
        data[p] = 10; data[p + 1] = 12; data[p + 2] = 16; data[p + 3] = 255;
      }
      continue;
    }
    for (let x = 0; x < NUM_SAMPLES; x++) {
      const db = srcRow[x];
      const norm = Math.max(0, Math.min(1, (db + 60) / 60));
      const lutIdx = ((norm * 255) | 0) * 4;
      const p = rowOff + x * 4;
      data[p]     = WF_LUT[lutIdx];
      data[p + 1] = WF_LUT[lutIdx + 1];
      data[p + 2] = WF_LUT[lutIdx + 2];
      data[p + 3] = 255;
    }
  }
  wfOffCtx.putImageData(wfImgData, 0, 0);

  ctx.imageSmoothingEnabled = false;
  ctx.drawImage(wfOffscreen, pad.l, pad.t, pw, ph);

  // Axes & grid overlay
  const xTicks = [0, 0.25, 0.5, 0.75, 1.0];
  const yTicks = [0, 0.25, 0.5, 0.75, 1.0];
  ctx.strokeStyle = document.documentElement.dataset.theme === "light" ? "rgba(30,41,59,0.14)" : "rgba(255,255,255,0.08)";
  ctx.lineWidth = 1;
  ctx.beginPath();
  for (const f of xTicks) {
    const x = Math.round(pad.l + f * pw) + 0.5;
    ctx.moveTo(x, pad.t); ctx.lineTo(x, pad.t + ph);
  }
  ctx.stroke();

  ctx.strokeStyle = plotCanvasColors.border;
  ctx.strokeRect(pad.l + 0.5, pad.t + 0.5, pw - 1, ph - 1);

  ctx.fillStyle = plotCanvasColors.label;
  ctx.font = "10px 'SF Mono', Menlo, Consolas, monospace";
  ctx.textAlign = "center";
  ctx.textBaseline = "top";
  for (const f of xTicks) {
    ctx.fillText(String(Math.round(f * 256)), pad.l + f * pw, pad.t + ph + 4);
  }
  ctx.textAlign = "right";
  ctx.textBaseline = "middle";
  for (const f of yTicks) {
    ctx.fillText(String(Math.round(f * WF_DEPTH)), pad.l - 5, pad.t + f * ph);
  }

  // Colorbar on right
  const cbX = pad.l + pw + 10;
  const cbW = 8;
  for (let y = 0; y < ph; y++) {
    const t = 1 - y / (ph - 1);
    const li = ((t * 255) | 0) * 4;
    ctx.fillStyle = `rgb(${WF_LUT[li]},${WF_LUT[li + 1]},${WF_LUT[li + 2]})`;
    ctx.fillRect(cbX, pad.t + y, cbW, 1);
  }
  ctx.strokeStyle = plotCanvasColors.border;
  ctx.strokeRect(cbX + 0.5, pad.t + 0.5, cbW, ph - 1);
  ctx.fillStyle = plotCanvasColors.label;
  ctx.textAlign = "left";
  ctx.fillText("0", cbX + cbW + 4, pad.t + 4);
  ctx.fillText("-30", cbX + cbW + 4, pad.t + ph / 2);
  ctx.fillText("-60", cbX + cbW + 4, pad.t + ph - 4);

  // Hover
  const hv = hoverState.plotWaterfall;
  const ro = document.getElementById("wfReadout");
  if (hv && hv.x >= pad.l && hv.x <= pad.l + pw && hv.y >= pad.t && hv.y <= pad.t + ph) {
    drawCrosshair(ctx, pad, pw, ph, hv.x, hv.y);
    const sx = Math.min(NUM_SAMPLES - 1, Math.max(0, Math.floor(((hv.x - pad.l) / pw) * NUM_SAMPLES)));
    const ry = Math.min(WF_DEPTH - 1, Math.max(0, Math.floor(((hv.y - pad.t) / ph) * WF_DEPTH)));
    const row = wf[rows - 1 - ry];
    const db = row ? row[sx] : -60;
    if (ro) ro.textContent = `S=${sx} · Age=${ry} · ${Number(db).toFixed(1)} dB`;
  } else if (ro) {
    ro.textContent = "dB · 256 samples";
  }
}

// 2. RF Spectrum
function renderSpectrum() {
  const c = canvases.plotSpectrum || setupCanvas("plotSpectrum");
  if (!c) return;
  const { ctx, w, h } = c;
  const pad = { t: 8, b: 22, l: 42, r: 12 };
  const pw = w - pad.l - pad.r;
  const ph = h - pad.t - pad.b;

  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = plotCanvasColors.bg; ctx.fillRect(0, 0, w, h);
  const yMin = -70, yMax = 10;
  drawGrid(
    ctx, pad, pw, ph,
    [0, 0.25, 0.5, 0.75, 1.0],
    [0, 0.25, 0.5, 0.75, 1.0],
    f => `${(-10 + f * 20).toFixed(0)}M`,
    f => `${Math.round(yMax - f * (yMax - yMin))}`
  );

  const freqs = appState.freqs;
  const pwr = appState.pwr_db;
  if (!pwr || !pwr.length) return;

  ctx.save();
  ctx.beginPath();
  ctx.rect(pad.l, pad.t, pw, ph);
  ctx.clip();

  let peakVal = -999, peakFreq = 0;
  ctx.beginPath();
  for (let i = 0; i < pwr.length; i++) {
    const fx = freqs[i] !== undefined ? freqs[i] : (-10 + (20 * i) / pwr.length);
    const x = pad.l + ((fx + 10) / 20) * pw;
    const clamped = Math.max(yMin, Math.min(yMax, pwr[i]));
    const y = pad.t + ((yMax - clamped) / (yMax - yMin)) * ph;
    if (i === 0) ctx.moveTo(x, y);
    else ctx.lineTo(x, y);
    if (pwr[i] > peakVal) { peakVal = pwr[i]; peakFreq = fx; }
  }
  ctx.strokeStyle = "#f59e0b";
  ctx.lineWidth = 1.4;
  ctx.stroke();

  // Fill to bottom
  ctx.lineTo(pad.l + pw, pad.t + ph);
  ctx.lineTo(pad.l, pad.t + ph);
  ctx.closePath();
  ctx.fillStyle = "rgba(245, 158, 11, 0.10)";
  ctx.fill();

  const hv = hoverState.plotSpectrum;
  const ro = document.getElementById("specReadout");
  if (hv && hv.x >= pad.l && hv.x <= pad.l + pw && hv.y >= pad.t && hv.y <= pad.t + ph) {
    drawCrosshair(ctx, pad, pw, ph, hv.x, hv.y);
    const idx = Math.min(pwr.length - 1, Math.max(0, Math.round(((hv.x - pad.l) / pw) * (pwr.length - 1))));
    const fx = freqs[idx] !== undefined ? freqs[idx] : 0;
    if (ro) ro.textContent = `${Number(fx).toFixed(2)} MHz · ${Number(pwr[idx]).toFixed(1)} dB`;
  } else if (ro) {
    ro.textContent = `Strongest bin ${peakFreq.toFixed(2)} MHz (${peakVal.toFixed(1)} dB) · synthetic complex envelope`;
  }

  ctx.restore();
}

// 3. I / Q Waveform
function renderWaveform() {
  const c = canvases.plotWaveform || setupCanvas("plotWaveform");
  if (!c) return;
  const { ctx, w, h } = c;
  const pad = { t: 8, b: 22, l: 42, r: 12 };
  const pw = w - pad.l - pad.r;
  const ph = h - pad.t - pad.b;

  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = plotCanvasColors.bg; ctx.fillRect(0, 0, w, h);

  const yMin = -1.25, yMax = 1.25;
  drawGrid(
    ctx, pad, pw, ph,
    [0, 0.25, 0.5, 0.75, 1.0],
    [0, 0.25, 0.5, 0.75, 1.0],
    f => String(Math.round(f * 256)),
    f => (yMax - f * (yMax - yMin)).toFixed(1)
  );

  // Zero reference line
  const zeroY = Math.round(pad.t + 0.5 * ph) + 0.5;
  ctx.strokeStyle = plotCanvasColors.zero;
  ctx.beginPath();
  ctx.moveTo(pad.l, zeroY);
  ctx.lineTo(pad.l + pw, zeroY);
  ctx.stroke();

  const iData = appState.i_data;
  const qData = appState.q_data;
  if (!iData || !iData.length) return;

  ctx.save();
  ctx.beginPath();
  ctx.rect(pad.l, pad.t, pw, ph);
  ctx.clip();

  const drawTrace = (arr, color) => {
    ctx.beginPath();
    for (let i = 0; i < arr.length; i++) {
      const x = pad.l + (i / (NUM_SAMPLES - 1)) * pw;
      const clamped = Math.max(yMin, Math.min(yMax, arr[i]));
      const y = pad.t + ((yMax - clamped) / (yMax - yMin)) * ph;
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    }
    ctx.strokeStyle = color;
    ctx.lineWidth = 1.3;
    ctx.stroke();
  };

  drawTrace(qData, "#2dd4bf");
  drawTrace(iData, "#f59e0b");

  const hv = hoverState.plotWaveform;
  const ro = document.getElementById("waveReadout");
  if (hv && hv.x >= pad.l && hv.x <= pad.l + pw && hv.y >= pad.t && hv.y <= pad.t + ph) {
    drawCrosshair(ctx, pad, pw, ph, hv.x, hv.y);
    const idx = Math.min(NUM_SAMPLES - 1, Math.max(0, Math.round(((hv.x - pad.l) / pw) * (NUM_SAMPLES - 1))));
    if (ro) ro.textContent = `S=${idx} · I=${Number(iData[idx]).toFixed(3)} · Q=${Number(qData[idx]).toFixed(3)}`;
  } else if (ro) {
    ro.textContent = "256 samples";
  }

  ctx.restore();
}

// 4. Detection / Threshold (|IQ|^2)
function renderThreshold() {
  const c = canvases.plotThreshold || setupCanvas("plotThreshold");
  if (!c) return;
  const { ctx, w, h } = c;
  const pad = { t: 8, b: 22, l: 42, r: 12 };
  const pw = w - pad.l - pad.r;
  const ph = h - pad.t - pad.b;

  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = plotCanvasColors.bg; ctx.fillRect(0, 0, w, h);

  const mag2 = appState.mag2_data;
  const thrAmp = parseFloat((appState.params && appState.params.threshold) ?? 0.12);
  const thr = thrAmp * thrAmp;

  let peakMag2 = 0;
  if (mag2 && mag2.length) {
    for (let i = 0; i < mag2.length; i++) if (mag2[i] > peakMag2) peakMag2 = mag2[i];
  }
  const yMin = 0, yMax = Math.max(1.2, peakMag2 * 1.1);

  drawGrid(
    ctx, pad, pw, ph,
    [0, 0.25, 0.5, 0.75, 1.0],
    [0, 0.25, 0.5, 0.75, 1.0],
    f => String(Math.round(f * 256)),
    f => (yMax - f * (yMax - yMin)).toFixed(2)
  );

  if (!mag2 || !mag2.length) return;

  ctx.save();
  ctx.beginPath();
  ctx.rect(pad.l, pad.t, pw, ph);
  ctx.clip();

  // Detected span shading (where mag2 > thr)
  ctx.fillStyle = "rgba(34, 197, 94, 0.22)";
  const stepW = pw / (NUM_SAMPLES - 1);
  for (let i = 0; i < mag2.length; i++) {
    if (mag2[i] > thr) {
      const x = pad.l + i * stepW;
      const y = pad.t + ((yMax - Math.min(yMax, mag2[i])) / yMax) * ph;
      ctx.fillRect(x - stepW * 0.5, y, Math.max(1.5, stepW), pad.t + ph - y);
    }
  }

  // |IQ|^2 curve + subtle fill
  ctx.beginPath();
  for (let i = 0; i < mag2.length; i++) {
    const x = pad.l + i * stepW;
    const y = pad.t + ((yMax - Math.min(yMax, mag2[i])) / yMax) * ph;
    if (i === 0) ctx.moveTo(x, y);
    else ctx.lineTo(x, y);
  }
  ctx.strokeStyle = "#0369a1";
  ctx.lineWidth = 1.4;
  ctx.stroke();

  ctx.lineTo(pad.l + pw, pad.t + ph);
  ctx.lineTo(pad.l, pad.t + ph);
  ctx.closePath();
  ctx.fillStyle = "rgba(56, 189, 248, 0.12)";
  ctx.fill();

  // Threshold dashed line
  const thrY = pad.t + ((yMax - Math.min(yMax, thr)) / yMax) * ph;
  ctx.strokeStyle = "#ef4444";
  ctx.setLineDash([5, 4]);
  ctx.lineWidth = 1.3;
  ctx.beginPath();
  ctx.moveTo(pad.l, thrY);
  ctx.lineTo(pad.l + pw, thrY);
  ctx.stroke();
  ctx.setLineDash([]);

  const hv = hoverState.plotThreshold;
  const ro = document.getElementById("thrReadout");
  if (hv && hv.x >= pad.l && hv.x <= pad.l + pw && hv.y >= pad.t && hv.y <= pad.t + ph) {
    drawCrosshair(ctx, pad, pw, ph, hv.x, hv.y);
    const idx = Math.min(NUM_SAMPLES - 1, Math.max(0, Math.round(((hv.x - pad.l) / pw) * (NUM_SAMPLES - 1))));
    if (ro) ro.textContent = `S=${idx} · |IQ|²=${Number(mag2[idx]).toFixed(4)} · Thr=${thr.toFixed(4)}`;
  } else if (ro) {
    ro.textContent = `Thr=${thr.toFixed(4)}`;
  }

  ctx.restore();
}

// Synthetic monostatic range profile derived from the generated magnitude² samples.
function renderRangeProfile() {
  const c = canvases.plotRange || setupCanvas("plotRange");
  if (!c) return;
  const { ctx, w, h } = c;
  const pad = { t: 10, b: 24, l: 48, r: 12 }, pw = w - pad.l - pad.r, ph = h - pad.t - pad.b;
  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = plotCanvasColors.bg; ctx.fillRect(0, 0, w, h);
  const values = appState.mag2_data || [];
  const maxV = Math.max(0.02, ...values);
  drawGrid(ctx, pad, pw, ph, [0, .25, .5, .75, 1], [0, .5, 1], f => `${(f * (NUM_SAMPLES - 1) * 299792458 / (2 * 20e6)).toFixed(0)}m`, f => (maxV * (1-f)).toFixed(2));
  if (!values.length) return;
  const threshold = Number(appState.params?.threshold ?? .12) ** 2;
  let peak = 0;
  ctx.beginPath();
  values.forEach((v, i) => { const x=pad.l+i*pw/Math.max(1,values.length-1), y=pad.t+ph-(Math.min(v,maxV)/maxV)*ph; if(v>values[peak])peak=i; i?ctx.lineTo(x,y):ctx.moveTo(x,y); });
  ctx.strokeStyle="#38bdf8"; ctx.lineWidth=1.6; ctx.stroke();
  const thrY=pad.t+ph-(Math.min(threshold,maxV)/maxV)*ph;
  ctx.beginPath();ctx.setLineDash([5,4]);ctx.moveTo(pad.l,thrY);ctx.lineTo(pad.l+pw,thrY);ctx.strokeStyle="#ef4444";ctx.stroke();ctx.setLineDash([]);
  const range=peak*299792458/(2*20e6), ro=document.getElementById("rangeReadout");
  if(ro)ro.textContent=`Peak ${peak} · ${range.toFixed(2)} m (synthetic)`;
}

function renderRadarPlot() {
  const c = canvases.plotRadar || setupCanvas("plotRadar");
  if (!c) return;
  const {ctx,w,h}=c, values=appState.mag2_data||[], rmax=Math.max(30,Math.min((w-44)/2,h-36)), cx=w/2, cy=h-12;
  ctx.clearRect(0,0,w,h); ctx.fillStyle=plotCanvasColors.bg; ctx.fillRect(0,0,w,h); ctx.save(); ctx.strokeStyle=plotCanvasColors.radar; ctx.lineWidth=1;
  for(let n=1;n<=4;n++){ctx.beginPath();ctx.arc(cx,cy,rmax*n/4,Math.PI,2*Math.PI);ctx.stroke();}
  for(let deg=0;deg<=180;deg+=30){const a=Math.PI+deg*Math.PI/180;ctx.beginPath();ctx.moveTo(cx,cy);ctx.lineTo(cx+Math.cos(a)*rmax,cy+Math.sin(a)*rmax);ctx.stroke();}
  const maxRange=299792458*(NUM_SAMPLES-1)/(2*20e6); ctx.fillStyle=plotCanvasColors.label;ctx.font="10px monospace";ctx.textAlign="left";
  for(let n=1;n<=4;n++)ctx.fillText(`${(maxRange*n/4).toFixed(0)} m`,cx+4,cy-rmax*n/4+11);
  const range=appState.fpga_range??appState.local_range;
  if(range!=null){const rr=Math.min(1,Number(range)/maxRange)*rmax,x=cx,y=cy-rr;ctx.beginPath();ctx.moveTo(cx,cy);ctx.lineTo(x,y);ctx.strokeStyle="#ef4444";ctx.lineWidth=2;ctx.stroke();ctx.beginPath();ctx.arc(x,y,7,0,Math.PI*2);ctx.fillStyle="#ef4444";ctx.fill();ctx.fillStyle=plotCanvasColors.redText;ctx.fillText(`${Number(range).toFixed(2)} m`,x+10,y-5);document.getElementById("radarReadout").textContent=`${appState.fpga_detection?"FPGA": "PC simulation"} · ${Number(range).toFixed(2)} m · bearing is illustrative`;}
  else document.getElementById("radarReadout").textContent="No echo detected";
  ctx.fillStyle=plotCanvasColors.label;ctx.textAlign="center";ctx.fillText("Forward axis · direction is not measured",cx,h-2);ctx.restore();
}

function renderAllPlots() {
  renderWaterfall();
  renderSpectrum();
  renderWaveform();
  renderThreshold();
  renderRangeProfile();
  renderRadarPlot();
}

// ══════════════════════════════════════════════════════════
//  STATE APPLIER
// ══════════════════════════════════════════════════════════
function applyState(s, isFull = false) {
  const prevStreaming = appState.streaming;
  if (isFull) {
    appState = s;
  } else {
    // Merge lightweight frame update
    Object.assign(appState, s);
    if (!s.unchanged && s.wf_row && s.frame_id !== lastFrameId) {
      appState.waterfall.push(s.wf_row);
      if (appState.waterfall.length > WF_DEPTH) {
        appState.waterfall.shift();
      }
    }
  }

  if (s.frame_id !== undefined && s.frame_id !== lastFrameId) {
    lastFrameId = s.frame_id;
    if (appState.update_plots) {
      needsRedraw = true;
    }
  } else if (isFull) {
    needsRedraw = true;
  }

  // Link status
  const lDot = document.getElementById("linkDot");
  const lLbl = document.getElementById("linkLabel");
  lDot.classList.remove("on", "warn");
  if (s.board_connected) {
    lDot.classList.add("on");
    lLbl.textContent = "FPGA Up";
  } else if (s.streaming) {
    lDot.classList.add("warn");
    lLbl.textContent = "Sim / Local";
  } else {
    lLbl.textContent = "Idle";
  }

  // Target & counters
  document.getElementById("kvBoard").textContent = `${s.board_host}:${s.board_port}`;
  document.getElementById("kvSeq").textContent   = Number(s.seq_no).toLocaleString();
  document.getElementById("kvRtt").textContent   =
    s.rtt_avg_ms > 0 ? `${s.rtt_avg_ms} ms` : "—";

  if (!targetDirty) {
    const hInp = document.getElementById("inpBoardHost");
    const pInp = document.getElementById("inpBoardPort");
    if (document.activeElement !== hInp) hInp.value = s.board_host || "";
    if (document.activeElement !== pInp) pInp.value = s.board_port || 5005;
  }

  if (s.target_fps) {
    const sel = document.getElementById("selFps");
    if (document.activeElement !== sel && Number(sel.value) !== Math.round(s.target_fps)) {
      sel.value = String(Math.round(s.target_fps));
    }
  }

  // FPS pill (show actual backend stream FPS when streaming)
  const fpsVal = s.streaming ? (s.fps || 0) : 0;
  document.getElementById("fpsPill").textContent = `${Number(fpsVal).toFixed(1)} FPS`;

  // Results
  document.getElementById("resRange").textContent =
    s.fpga_range != null ? Number(s.fpga_range).toFixed(2) : "—";
  document.getElementById("resSnr").previousElementSibling.textContent = "SNR (dB)";
  document.getElementById("localRange").textContent =
    s.local_range != null ? `${Number(s.local_range).toFixed(2)} m (simulation)` : "—";
  document.getElementById("rangeStatus").textContent = s.fpga_range != null
    ? (s.hardware_capture ? "Board capture" : "FPGA · synthetic IQ")
    : (s.local_range != null ? "PC model only" : (s.board_connected ? "Noise only" : "Waiting for FPGA"));
  document.getElementById("resSnr").textContent =
    s.fpga_snr != null ? String(s.fpga_snr) : "—";

  const detEl = document.getElementById("resDetect");
  if (s.fpga_detection) {
    detEl.textContent = "YES";
    detEl.className = "res-val val-green";
  } else {
    detEl.textContent = s.streaming ? "NO" : "—";
    detEl.className = "res-val " + (s.streaming ? "val-red" : "");
  }

  const srcEl = document.getElementById("resSource");
  srcEl.textContent = s.fpga_source || "—";
  srcEl.style.color = s.fpga_source === "FPGA"  ? "var(--green)"
                    : s.fpga_source === "LOCAL" ? "var(--amber)" : "";

  // Mini stats
  document.getElementById("statSent").textContent = Number(s.frames_sent).toLocaleString();
  document.getElementById("statOk").textContent   = Number(s.replies_ok).toLocaleString();
  document.getElementById("statTo").textContent   = Number(s.timeouts).toLocaleString();

  // LED flashes
  if (s.led_times) {
    for (let i = 0; i < 4; i++) {
      if (s.led_times[i] && s.led_times[i] !== prevLedTimes[i]) {
        flashLed(i);
        prevLedTimes[i] = s.led_times[i];
      }
    }
  }

  // PDW table
  renderPdw(s.pdw_rows || []);

  // HW test result
  if (s.hw_test_result) renderHwResultBar(s.hw_test_result);

  // Sync sliders/checkboxes
  if (s.params) syncSliders(s.params);
  if (s.continuous_send !== undefined)
    document.getElementById("opt_continuous").checked = s.continuous_send;
  if (s.update_plots !== undefined)
    document.getElementById("opt_live_plots").checked = s.update_plots;

  if (prevStreaming !== s.streaming) {
    document.getElementById("btnStart").disabled = s.streaming;
    document.getElementById("btnStart").style.opacity = s.streaming ? "0.5" : "1";
  }
}

// ── LED flash ────────────────────────────────────────────────
function flashLed(i) {
  const dot = document.getElementById(`led${i}`);
  const lw  = document.getElementById(`lw${i}`);
  if (!dot) return;
  dot.classList.add("flash");
  if (lw) lw.style.color = "var(--green)";
  clearTimeout(ledTimers[i]);
  ledTimers[i] = setTimeout(() => {
    dot.classList.remove("flash");
    if (lw) lw.style.color = "";
  }, LED_FLASH);
}

// ── PDW table ────────────────────────────────────────────────
let lastPdwSig = "";
function renderPdw(rows) {
  const sig = rows.length ? `${rows[0].id}:${rows.length}` : "0";
  if (sig === lastPdwSig) return;
  lastPdwSig = sig;
  const tbody = document.getElementById("pdwBody");
  const badge = document.getElementById("pdwCount");
  badge.textContent = `${rows.length} events`;
  tbody.innerHTML = rows.slice(0, 50).map(r => {
    const sc = r.source === "FPGA" ? "src-fpga" : "src-local";
    return `<tr>
      <td>${r.id}</td>
      <td>${r.timestamp}</td>
    <td>${r.freq_mhz == null ? "—" : Number(r.freq_mhz).toFixed(3)}</td>
      <td>${r.pw_ns}</td>
      <td>${r.pri_us}</td>
      <td>${Number(r.power_dbm).toFixed(1)}</td>
      <td class="${sc}">${r.source}</td>
    </tr>`;
  }).join("");
}

// ── HW test result ───────────────────────────────────────────
function renderHwResultBar(r) {
  const bar = document.getElementById("hwResultBar");
  bar.style.display = "flex";
  if (r.pass) {
    bar.classList.remove("fail");
    document.getElementById("hwResultIcon").textContent    = "PASS";
    document.getElementById("hwResultText").textContent    = "Hardware Test OK";
    document.getElementById("hwResultRange").textContent   = r.range_m != null ? `Range: ${r.range_m} m` : "";
    document.getElementById("hwResultLatency").textContent = r.latency_ms != null ? `Latency: ${r.latency_ms} ms` : "";
    document.getElementById("hwResultSnr").textContent     = r.snr_db != null ? `SNR: ${r.snr_db} dB` : "";
  } else {
    bar.classList.add("fail");
    document.getElementById("hwResultIcon").textContent    = "FAIL";
    document.getElementById("hwResultText").textContent    = "Hardware Test Failed";
    document.getElementById("hwResultRange").textContent   = r.error || "";
    document.getElementById("hwResultLatency").textContent = "";
    document.getElementById("hwResultSnr").textContent     = "";
  }
  if (r.pass) {
    document.getElementById("hv_pass").textContent  = "PASS";
    document.getElementById("hv_pass").style.color  = "var(--green)";
    document.getElementById("hv_range").textContent = r.range_m != null ? `${r.range_m} m` : "—";
    document.getElementById("hv_es").textContent    = r.echo_sample != null ? r.echo_sample : "—";
    document.getElementById("hv_lat").textContent   = r.latency_ms != null ? `${r.latency_ms}` : "—";
    document.getElementById("hv_snr").textContent   = r.snr_db != null ? `${r.snr_db}` : "—";
  } else {
    document.getElementById("hv_pass").textContent  = "FAIL";
    document.getElementById("hv_pass").style.color  = "var(--red)";
    document.getElementById("hv_range").textContent = r.error || "—";
    document.getElementById("hv_es").textContent    = "—";
    document.getElementById("hv_lat").textContent   = "—";
    document.getElementById("hv_snr").textContent   = "—";
  }
}

// ══════════════════════════════════════════════════════════
//  SLIDERS & TARGET CONFIG
// ══════════════════════════════════════════════════════════
const SLIDER_MAP = [
  { sl: "sl_echo_delay",  nv: "nv_echo_delay",  key: "echo_delay",  int: true },
  { sl: "sl_echo_amp",    nv: "nv_echo_amp",    key: "echo_amp",    int: false },
  { sl: "sl_noise_std",   nv: "nv_noise_std",   key: "noise_std",   int: false },
  { sl: "sl_pulse_width", nv: "nv_pulse_width", key: "pulse_width", int: true },
  { sl: "sl_pri",         nv: "nv_pri",         key: "pri",         int: true },
  { sl: "sl_threshold",   nv: "nv_threshold",   key: "threshold",   int: false },
  { sl: "sl_min_snr_db",  nv: "nv_min_snr_db",  key: "min_snr_db",  int: false },
];

let settingsTimer = null;
function postSettings(partial) {
  clearTimeout(settingsTimer);
  settingsTimer = setTimeout(() => {
    fetch("/api/settings", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(partial),
    }).catch(() => {});
  }, 40);
}

SLIDER_MAP.forEach(({ sl, nv, key, int: isInt }) => {
  const slEl = document.getElementById(sl);
  const nvEl = document.getElementById(nv);
  if (!slEl || !nvEl) return;

  const parse = v => isInt ? parseInt(v, 10) : parseFloat(parseFloat(v).toFixed(4));
  const fmt   = v => isInt ? String(v) : parseFloat(v).toFixed(2);

  slEl.addEventListener("input", () => {
    const v = parse(slEl.value);
    nvEl.value = fmt(v);
    if (appState.params) appState.params[key] = v;
    needsRedraw = true;
    postSettings({ [key]: v });
  });
  nvEl.addEventListener("change", () => {
    const v = parse(nvEl.value);
    slEl.value = v;
    nvEl.value = fmt(v);
    if (appState.params) appState.params[key] = v;
    needsRedraw = true;
    postSettings({ [key]: v });
  });
});

const CB_MAP = {
  opt_enable_echo: "enable_echo",
  opt_add_clutter: "add_clutter",
  opt_continuous:  "continuous_send",
  opt_live_plots:  "update_plots",
};
Object.entries(CB_MAP).forEach(([id, key]) => {
  document.getElementById(id)?.addEventListener("change", e => {
    if (key === "update_plots") appState.update_plots = e.target.checked;
    postSettings({ [key]: e.target.checked });
  });
});

let lastParams = {};
function syncSliders(params) {
  SLIDER_MAP.forEach(({ sl, nv, key, int: isInt }) => {
    if (params[key] === undefined || params[key] === lastParams[key]) return;
    const slEl = document.getElementById(sl);
    const nvEl = document.getElementById(nv);
    if (!slEl || !nvEl) return;
    if (document.activeElement !== slEl && document.activeElement !== nvEl) {
      slEl.value = params[key];
      nvEl.value = isInt ? String(params[key]) : parseFloat(params[key]).toFixed(2);
    }
  });
  if (params.enable_echo !== undefined)
    document.getElementById("opt_enable_echo").checked = params.enable_echo;
  if (params.add_clutter !== undefined)
    document.getElementById("opt_add_clutter").checked = params.add_clutter;
  lastParams = { ...params };
}

// Target IP / UDP Port form
document.getElementById("inpBoardHost").addEventListener("input", () => { targetDirty = true; });
document.getElementById("inpBoardPort").addEventListener("input", () => { targetDirty = true; });
document.getElementById("targetForm").addEventListener("submit", async e => {
  e.preventDefault();
  const host = document.getElementById("inpBoardHost").value.trim();
  const port = parseInt(document.getElementById("inpBoardPort").value, 10);
  if (!host || isNaN(port) || port < 1 || port > 65535) {
    addLog("Invalid target IP or UDP port (1-65535)", "err");
    return;
  }
  const r = await apiPost("/api/settings", { board_host: host, board_port: port });
  if (r.ok) {
    targetDirty = false;
    addLog(`UDP target set to ${r.board_host}:${r.board_port}`, "ok");
  } else {
    addLog("Failed to set target: " + (r.error || "invalid"), "err");
  }
});

// Target FPS selector
document.getElementById("selFps").addEventListener("change", async e => {
  const fps = parseInt(e.target.value, 10);
  await apiPost("/api/settings", { target_fps: fps });
  addLog(`Target rate set to ${fps} FPS`, "info");
});

// ══════════════════════════════════════════════════════════
//  60 FPS REQUESTANIMATIONFRAME + POLLING LOOP
// ══════════════════════════════════════════════════════════
let lastIdleFetch = 0;

async function fetchFrame() {
  if (fetchBusy) return;
  fetchBusy = true;
  try {
    const r = await fetch(`/api/frame?since=${lastFrameId}`);
    if (r.ok) {
      const data = await r.json();
      applyState(data, false);
    }
  } catch (e) {
    // ignore transient network errors
  } finally {
    fetchBusy = false;
  }
}

function animLoop(ts) {
  // Fetch at full frame rate while streaming, or 4 Hz while idle
  if (appState.streaming) {
    fetchFrame();
  } else if (ts - lastIdleFetch > 250) {
    lastIdleFetch = ts;
    fetchFrame();
  }

  if (needsRedraw && document.getElementById("tab-live").classList.contains("active")) {
    // Re-measure on redraw so plots recover when the tab becomes visible,
    // including browser zoom and late layout/font changes.
    resizeAllCanvases();
    renderAllPlots();
    needsRedraw = false;

    renderTimes.push(ts);
    while (renderTimes.length > 2 && ts - renderTimes[0] > 1000) {
      renderTimes.shift();
    }
  }

  requestAnimationFrame(animLoop);
}

// ══════════════════════════════════════════════════════════
//  BUTTON HANDLERS
// ══════════════════════════════════════════════════════════
async function apiPost(path, body = {}) {
  const r = await fetch(path, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  return r.json();
}

document.getElementById("btnStart").addEventListener("click", async () => {
  addLog(`Starting IQ stream -> ${appState.board_host}:${appState.board_port}`, "info");
  const r = await apiPost("/api/start");
  if (r.ok) {
    appState.streaming = true;
    addLog("IQ stream started", "ok");
  } else {
    addLog("Start failed: " + (r.error || "unknown"), "err");
  }
});

document.getElementById("btnStop").addEventListener("click", async () => {
  addLog("Stopping stream…", "info");
  await apiPost("/api/stop");
  appState.streaming = false;
  addLog("Stream stopped", "warn");
});

document.getElementById("btnHello").addEventListener("click", async () => {
  addLog(`Sending HELLO -> ${appState.board_host}:${appState.board_port}`, "info");
  const r = await apiPost("/api/hello");
  if (r.ok) addLog(`HELLO ACK — RTT ${r.rtt_ms} ms`, "ok");
  else      addLog("HELLO timeout — board offline or unreachable", "warn");
});

document.getElementById("btnSendIq").addEventListener("click", async () => {
  const r = await apiPost("/api/send_once");
  if (r.ok) {
    fetchFrame();
    if (r.reply) addLog(`Single IQ frame ACK — RTT ${r.rtt_ms} ms`, "ok");
    else         addLog(`Sent single IQ frame -> ${appState.board_host}:${appState.board_port} (no reply)`, "info");
  }
});

document.getElementById("btnConfigure").addEventListener("click", async () => {
  addLog("Sending CONFIGURE to board…", "info");
  const r = await apiPost("/api/configure");
  if (r.ok) addLog(`CONFIGURE reply type=${r.type} RTT=${r.rtt_ms} ms`, "ok");
  else      addLog("CONFIGURE failed: " + (r.error || "timeout"), "warn");
});

async function runHwTest() {
  addLog("Running hardware test…", "info");
  document.getElementById("hwResultBar").style.display = "none";
  const r = await apiPost("/api/hardware_test");
  if (r.pass)
    addLog(`HW TEST PASS — Range=${r.range_m} m  Latency=${r.latency_ms} ms  SNR=${r.snr_db} dB`, "ok");
  else
    addLog("HW TEST FAIL: " + (r.error || "unknown"), "err");
  renderHwResultBar(r);
}
document.getElementById("btnHwTest").addEventListener("click", runHwTest);
document.getElementById("btnHwTest2")?.addEventListener("click", runHwTest);

document.getElementById("btnFpgaStatus")?.addEventListener("click", async () => {
  addLog("Querying board STATUS…", "info");
  const r = await apiPost("/api/status");
  const box = document.getElementById("fpgaStatusBox");
  const pre = document.getElementById("fpgaStatusPre");
  box.style.display = "block";
  if (r.ok) {
    pre.textContent = JSON.stringify(r.status, null, 2);
    addLog(`STATUS reply RTT=${r.rtt_ms} ms`, "ok");
  } else {
    pre.textContent = "Timeout — board offline";
    addLog("STATUS timeout", "warn");
  }
});

document.getElementById("btnClearLog")?.addEventListener("click", () => {
  logLines.length = 0;
  renderLog();
});

document.getElementById("btnClearFloatLog")?.addEventListener("click", () => {
  logLines.length = 0;
  renderLog();
});

// Fullscreen Detection Events
document.getElementById("btnPdwFullscreen")?.addEventListener("click", () => {
  const card = document.getElementById("pdwCard");
  card.classList.toggle("fullscreen");
});

// Floating Big Event Log
const logFloatModal = document.getElementById("logFloatModal");
document.getElementById("btnLogFloat")?.addEventListener("click", () => {
  renderLog();
  logFloatModal.classList.add("open");
});
document.getElementById("btnCloseLogFloat")?.addEventListener("click", () => {
  logFloatModal.classList.remove("open");
});
logFloatModal?.addEventListener("click", e => {
  if (e.target === logFloatModal) logFloatModal.classList.remove("open");
});
document.addEventListener("keydown", e => {
  if (e.key === "Escape") {
    document.getElementById("pdwCard")?.classList.remove("fullscreen");
    logFloatModal?.classList.remove("open");
  }
});

// ══════════════════════════════════════════════════════════
//  BOOT
// ══════════════════════════════════════════════════════════
(async function boot() {
  // Wait one paint so CSS grid and the active tab have their final dimensions.
  await new Promise(resolve => requestAnimationFrame(() => requestAnimationFrame(resolve)));
  resizeAllCanvases();
  renderAllPlots();
  try {
    const r = await fetch("/api/state");
    if (r.ok) {
      applyState(await r.json(), true);
      renderAllPlots();
    }
  } catch (e) {}

  addLog("Console ready", "ok");
  requestAnimationFrame(animLoop);
})();
