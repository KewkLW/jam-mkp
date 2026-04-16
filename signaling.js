// signaling.js — manual WebRTC signaling via copy-paste URL fragments.
// No server involved. Host generates an offer, shares the invite link.
// Guest generates an answer, shares the reply blob. Host pastes the reply.
// Once connected, a reliable-ordered data channel is exposed for the engine
// (eventually ggpo/WebRTC transport) to consume.
//
// Public surface (window.IkemenNet):
//   host()                 -> Promise<{ payload, inviteUrl }>
//   join(payload)          -> Promise<{ replyPayload }>
//   complete(replyPayload) -> Promise<void>
//   send(data)             -> void
//   on(event, cb)          -> unsubscribe fn ('open'|'close'|'message'|'status'|'error')
//   state                  -> 'idle'|'hosting'|'joining'|'waiting-reply'|'connected'|'closed'
//   parseIncomingInvite()  -> payload string or null (reads location.hash)

(function () {
  'use strict';

  const RTC_CFG = {
    iceServers: [
      { urls: 'stun:stun.l.google.com:19302' },
      { urls: 'stun:stun1.l.google.com:19302' },
    ],
  };

  const listeners = new Map();
  function emit(event, payload) {
    const set = listeners.get(event);
    if (!set) return;
    for (const fn of set) {
      try { fn(payload); } catch (e) { console.error(e); }
    }
  }
  function on(event, cb) {
    if (!listeners.has(event)) listeners.set(event, new Set());
    listeners.get(event).add(cb);
    return () => listeners.get(event).delete(cb);
  }

  let pc = null;
  let dc = null;
  let state = 'idle';

  function setState(s, note) {
    state = s;
    emit('status', { state: s, note: note || '' });
  }

  // --- Encoding ------------------------------------------------------------
  //
  // SDP blobs are ~2–4KB. We pack as: base64url( deflate( json ) ) when the
  // browser supports CompressionStream, otherwise plain base64url(json).
  // Prefix 'z:' => compressed, 'j:' => raw JSON. Keeps payloads pastable.

  async function pack(obj) {
    const json = JSON.stringify(obj);
    if (typeof CompressionStream === 'function') {
      const enc = new TextEncoder().encode(json);
      const cs = new CompressionStream('deflate-raw');
      const w = cs.writable.getWriter();
      w.write(enc); w.close();
      const buf = await new Response(cs.readable).arrayBuffer();
      return 'z:' + b64url(new Uint8Array(buf));
    }
    return 'j:' + b64url(new TextEncoder().encode(json));
  }

  async function unpack(s) {
    if (!s) throw new Error('empty payload');
    const tag = s.slice(0, 2);
    const body = s.slice(2);
    const bytes = b64urlDecode(body);
    let jsonBytes;
    if (tag === 'z:') {
      const ds = new DecompressionStream('deflate-raw');
      const w = ds.writable.getWriter();
      w.write(bytes); w.close();
      jsonBytes = new Uint8Array(await new Response(ds.readable).arrayBuffer());
    } else if (tag === 'j:') {
      jsonBytes = bytes;
    } else {
      throw new Error('unknown payload tag: ' + tag);
    }
    return JSON.parse(new TextDecoder().decode(jsonBytes));
  }

  function b64url(u8) {
    let s = '';
    for (let i = 0; i < u8.length; i++) s += String.fromCharCode(u8[i]);
    return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
  }
  function b64urlDecode(s) {
    s = s.replace(/-/g, '+').replace(/_/g, '/');
    while (s.length % 4) s += '=';
    const bin = atob(s);
    const u8 = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) u8[i] = bin.charCodeAt(i);
    return u8;
  }

  // --- ICE gathering helper -----------------------------------------------

  function waitForIce(peer) {
    return new Promise((resolve) => {
      if (peer.iceGatheringState === 'complete') {
        resolve(); return;
      }
      const timeout = setTimeout(resolve, 4000); // trickle cap; proceed with whatever we have
      const check = () => {
        if (peer.iceGatheringState === 'complete') {
          clearTimeout(timeout);
          peer.removeEventListener('icegatheringstatechange', check);
          resolve();
        }
      };
      peer.addEventListener('icegatheringstatechange', check);
    });
  }

  // --- DataChannel wiring --------------------------------------------------

  function wireChannel(channel) {
    dc = channel;
    dc.binaryType = 'arraybuffer';
    dc.onopen = () => { setState('connected', 'data channel open'); emit('open'); };
    dc.onclose = () => { setState('closed', 'data channel closed'); emit('close'); };
    dc.onerror = (e) => { emit('error', e); };
    dc.onmessage = (ev) => { emit('message', ev.data); };
  }

  // --- Host flow -----------------------------------------------------------

  async function host() {
    reset();
    setState('hosting', 'creating offer…');
    pc = new RTCPeerConnection(RTC_CFG);
    pc.onconnectionstatechange = () => emit('status', { state, note: 'pc:' + pc.connectionState });

    const channel = pc.createDataChannel('ikemen', { ordered: true });
    wireChannel(channel);

    const offer = await pc.createOffer();
    await pc.setLocalDescription(offer);
    await waitForIce(pc);

    const payload = await pack({ role: 'offer', sdp: pc.localDescription });
    const inviteUrl = buildInviteUrl(payload);
    setState('waiting-reply', 'share invite link, then paste peer reply');
    return { payload, inviteUrl };
  }

  async function complete(replyPayload) {
    if (!pc) throw new Error('no active host session');
    const obj = await unpack(replyPayload.trim());
    if (obj.role !== 'answer') throw new Error('expected answer payload');
    await pc.setRemoteDescription(obj.sdp);
    setState('hosting', 'answer accepted; awaiting channel open…');
  }

  // --- Join flow -----------------------------------------------------------

  async function join(payload) {
    reset();
    setState('joining', 'decoding invite…');
    const obj = await unpack(payload.trim().replace(/^.*#o=/, ''));
    if (obj.role !== 'offer') throw new Error('expected offer payload');

    pc = new RTCPeerConnection(RTC_CFG);
    pc.onconnectionstatechange = () => emit('status', { state, note: 'pc:' + pc.connectionState });
    pc.ondatachannel = (ev) => wireChannel(ev.channel);

    await pc.setRemoteDescription(obj.sdp);
    const answer = await pc.createAnswer();
    await pc.setLocalDescription(answer);
    await waitForIce(pc);

    const replyPayload = await pack({ role: 'answer', sdp: pc.localDescription });
    setState('joining', 'send the reply blob back to the host');
    return { replyPayload };
  }

  // --- Send / reset --------------------------------------------------------

  function send(data) {
    if (!dc || dc.readyState !== 'open') return false;
    dc.send(data);
    return true;
  }

  function reset() {
    if (dc) { try { dc.close(); } catch (_) {} dc = null; }
    if (pc) { try { pc.close(); } catch (_) {} pc = null; }
    setState('idle', '');
  }

  function buildInviteUrl(payload) {
    const base = location.origin + location.pathname;
    return base + '#o=' + payload;
  }

  function parseIncomingInvite() {
    const h = location.hash || '';
    const m = h.match(/^#o=(.+)$/);
    return m ? m[1] : null;
  }

  window.IkemenNet = {
    host, join, complete, send, on, reset, parseIncomingInvite,
    get state() { return state; },
    get dataChannel() { return dc; },
  };
})();
