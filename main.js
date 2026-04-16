// main.js — web shell entry point.
//
// Responsibilities:
//   1. Stream-fetch public/ikemen.wasm with a progress bar.
//   2. Boot the Go runtime via wasm_exec.js.
//   3. Wire netplay panel buttons to signaling.js.
//   4. Hide loader once the engine canvas produces its first frame.

(function () {
  'use strict';

  const WASM_URL = 'public/ikemen.wasm';

  const loader = document.getElementById('loader');
  const bar = document.getElementById('bar');
  const statusEl = document.getElementById('status');
  const canvas = document.getElementById('game');

  const netPanel = document.getElementById('net');
  const openNetBtn = document.getElementById('openNet');
  const closeNetBtn = document.getElementById('closeNet');
  const hostBtn = document.getElementById('hostBtn');
  const joinBtn = document.getElementById('joinBtn');
  const copyLinkBtn = document.getElementById('copyLinkBtn');
  const applyReplyBtn = document.getElementById('applyReplyBtn');
  const netCode = document.getElementById('netCode');
  const netStatus = document.getElementById('netStatus');

  function setStatus(msg, cls) {
    statusEl.textContent = msg;
    statusEl.className = 'status' + (cls ? ' ' + cls : '');
  }
  function setProgress(p) { bar.style.width = (p * 100).toFixed(1) + '%'; }
  function setNetStatus(msg, cls) {
    netStatus.textContent = msg;
    netStatus.className = 'status' + (cls ? ' ' + cls : '');
  }

  // --- WASM fetch with progress -------------------------------------------

  async function fetchWithProgress(url) {
    const resp = await fetch(url, { cache: 'default' });
    if (!resp.ok) throw new Error(`${url}: HTTP ${resp.status}`);
    const total = Number(resp.headers.get('Content-Length')) || 0;
    const reader = resp.body.getReader();
    const chunks = [];
    let loaded = 0;
    while (true) {
      const { value, done } = await reader.read();
      if (done) break;
      chunks.push(value);
      loaded += value.length;
      if (total > 0) {
        setProgress(loaded / total);
        setStatus(`Fetching runtime… ${fmtBytes(loaded)} / ${fmtBytes(total)}`);
      } else {
        setStatus(`Fetching runtime… ${fmtBytes(loaded)}`);
      }
    }
    // Concatenate into a single ArrayBuffer.
    const out = new Uint8Array(loaded);
    let off = 0;
    for (const c of chunks) { out.set(c, off); off += c.length; }
    return out.buffer;
  }

  function fmtBytes(n) {
    if (n < 1024) return n + ' B';
    if (n < 1024 * 1024) return (n / 1024).toFixed(1) + ' KB';
    return (n / (1024 * 1024)).toFixed(1) + ' MB';
  }

  // --- Boot ---------------------------------------------------------------

  async function boot() {
    if (typeof Go !== 'function') {
      setStatus('wasm_exec.js failed to load', 'err');
      return;
    }
    setStatus('Connecting…');
    setProgress(0.02);

    let wasmBuf;
    try {
      wasmBuf = await fetchWithProgress(WASM_URL);
    } catch (e) {
      setStatus('Download failed: ' + e.message + '\nIs public/ikemen.wasm in place?', 'err');
      return;
    }

    setStatus('Compiling…');
    setProgress(0.98);

    const go = new Go();
    let result;
    try {
      result = await WebAssembly.instantiate(wasmBuf, go.importObject);
    } catch (e) {
      setStatus('Compile failed: ' + e.message, 'err');
      return;
    }

    setStatus('Booting engine…');
    setProgress(1.0);

    // Focus canvas so keyboard events land on it (system_wasm listens on canvas).
    canvas.focus();

    // Run Go main. It does not return until the engine exits.
    const runPromise = go.run(result.instance);
    runPromise.then(
      () => { setStatus('Engine exited.', 'warn'); loader.classList.remove('fade-out'); },
      (err) => {
        setStatus('Engine crashed: ' + (err && err.message ? err.message : err), 'err');
        loader.classList.remove('fade-out');
      },
    );

    // Engine is live; fade the loader out. If it crashes on first frame, the
    // handler above will bring the loader back with the error text.
    requestAnimationFrame(() => loader.classList.add('fade-out'));
  }

  // --- Netplay UI wiring --------------------------------------------------

  function openNet() { netPanel.classList.remove('hidden'); }
  function closeNet() { netPanel.classList.add('hidden'); }

  openNetBtn.addEventListener('click', openNet);
  closeNetBtn.addEventListener('click', closeNet);

  let currentInviteUrl = '';

  hostBtn.addEventListener('click', async () => {
    try {
      setNetStatus('Creating offer…');
      copyLinkBtn.disabled = true;
      applyReplyBtn.disabled = true;
      const { inviteUrl } = await IkemenNet.host();
      currentInviteUrl = inviteUrl;
      netCode.value = inviteUrl;
      copyLinkBtn.disabled = false;
      applyReplyBtn.disabled = false;
      setNetStatus('Copy the invite link, send to peer, then paste their reply here.');
    } catch (e) {
      setNetStatus('Host failed: ' + e.message, 'err');
    }
  });

  joinBtn.addEventListener('click', async () => {
    try {
      const input = netCode.value.trim();
      if (!input) {
        setNetStatus('Paste the invite link or #o= payload above first.', 'warn');
        return;
      }
      setNetStatus('Generating reply…');
      const { replyPayload } = await IkemenNet.join(input);
      netCode.value = replyPayload;
      setNetStatus('Send this reply blob back to the host.', 'ok');
    } catch (e) {
      setNetStatus('Join failed: ' + e.message, 'err');
    }
  });

  copyLinkBtn.addEventListener('click', async () => {
    if (!currentInviteUrl) return;
    try {
      await navigator.clipboard.writeText(currentInviteUrl);
      setNetStatus('Invite link copied.', 'ok');
    } catch (e) {
      setNetStatus('Copy failed; select and copy manually.', 'warn');
    }
  });

  applyReplyBtn.addEventListener('click', async () => {
    try {
      await IkemenNet.complete(netCode.value);
      setNetStatus('Reply applied. Waiting for channel…');
    } catch (e) {
      setNetStatus('Apply reply failed: ' + e.message, 'err');
    }
  });

  IkemenNet.on('status', ({ state, note }) => {
    setNetStatus(`[${state}] ${note}`);
  });
  IkemenNet.on('open', () => setNetStatus('Peer connected.', 'ok'));
  IkemenNet.on('close', () => setNetStatus('Peer disconnected.', 'warn'));
  IkemenNet.on('error', (e) => setNetStatus('Net error: ' + e, 'err'));

  // If we landed with an invite fragment, pop the panel open for convenience.
  const incoming = IkemenNet.parseIncomingInvite();
  if (incoming) {
    openNet();
    netCode.value = incoming;
    setNetStatus('Incoming invite detected — click Join to generate a reply.');
  }

  // --- Go! ----------------------------------------------------------------

  boot();
})();
