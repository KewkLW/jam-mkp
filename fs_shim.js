// fs_shim.js — minimal in-memory filesystem polyfill for Go's wasm runtime.
//
// wasm_exec.js only installs stdio callbacks on globalThis.fs; every other
// path returns ENOSYS. The engine uses os.ReadFile / os.Create for save/
// state (stats.json, config.ini, replays, logs). We satisfy those calls
// with a RAM-backed fs that is lost on reload — persistence can be layered
// on later via IndexedDB without changing this API surface.
//
// Must load BEFORE wasm_exec.js (wasm_exec checks `if (!globalThis.fs)` and
// skips installation if we've already provided one).

(function () {
  'use strict';

  // --- Error constants ---------------------------------------------------
  function enosys() { const e = new Error('not implemented on js'); e.code = 'ENOSYS'; return e; }
  function enoent(p) { const e = new Error('no such file or directory: ' + p); e.code = 'ENOENT'; return e; }
  function ebadf() { const e = new Error('bad file descriptor'); e.code = 'EBADF'; return e; }

  // --- In-memory storage -------------------------------------------------
  // files: path -> Uint8Array (regular file) or null (directory)
  const files = new Map();
  files.set('', null); // root

  function norm(p) {
    if (!p) return '';
    p = p.replace(/\\/g, '/').replace(/\/+/g, '/');
    if (p.startsWith('./')) p = p.slice(2);
    if (p.startsWith('/')) p = p.slice(1);
    if (p.endsWith('/') && p.length > 1) p = p.slice(0, -1);
    return p;
  }

  function isDir(p) { return files.has(p) && files.get(p) === null; }
  function isFile(p) { return files.has(p) && files.get(p) !== null; }

  function ensureParentDirs(p) {
    const parts = p.split('/');
    parts.pop();
    let cur = '';
    for (const seg of parts) {
      cur = cur ? cur + '/' + seg : seg;
      if (!files.has(cur)) files.set(cur, null);
    }
  }

  // --- File descriptor table --------------------------------------------
  // fd 0/1/2 reserved for stdio (wasm_exec's writeSync handles stdout/err).
  // We start our fd allocation at 100.
  let nextFd = 100;
  const fds = new Map(); // fd -> { path, pos, append, readable, writable }

  // --- Flag bits (Go's syscall/js fs_js.go) ------------------------------
  const O_RDONLY   = 0;
  const O_WRONLY   = 1;
  const O_RDWR     = 2;
  const O_CREAT    = 0o100;
  const O_EXCL     = 0o200;
  const O_TRUNC    = 0o1000;
  const O_APPEND   = 0o2000;

  // --- stdio plumbing (same shape wasm_exec would install) --------------
  let outBuf = ''; let errBuf = '';
  function flush(which) {
    if (which === 1 && outBuf) { console.log(outBuf.replace(/\n$/, '')); outBuf = ''; }
    if (which === 2 && errBuf) { console.warn(errBuf.replace(/\n$/, '')); errBuf = ''; }
  }
  function writeStdio(fd, bytes) {
    const s = new TextDecoder('utf-8').decode(bytes);
    if (fd === 1) {
      outBuf += s;
      while (true) {
        const nl = outBuf.indexOf('\n');
        if (nl < 0) break;
        console.log(outBuf.slice(0, nl));
        outBuf = outBuf.slice(nl + 1);
      }
    } else {
      errBuf += s;
      while (true) {
        const nl = errBuf.indexOf('\n');
        if (nl < 0) break;
        console.warn(errBuf.slice(0, nl));
        errBuf = errBuf.slice(nl + 1);
      }
    }
  }

  // --- FS API ------------------------------------------------------------
  const fs = {
    constants: {
      O_WRONLY, O_RDWR, O_CREAT, O_TRUNC, O_APPEND, O_EXCL,
    },

    writeSync(fd, buf) {
      if (fd === 1 || fd === 2) {
        writeStdio(fd, buf);
        return buf.length;
      }
      const entry = fds.get(fd);
      if (!entry) throw ebadf();
      appendToFile(entry, buf);
      return buf.length;
    },

    write(fd, buf, offset, length, position, callback) {
      if (fd === 1 || fd === 2) {
        writeStdio(fd, buf.subarray(offset, offset + length));
        callback(null, length);
        return;
      }
      const entry = fds.get(fd);
      if (!entry) return callback(ebadf());
      const chunk = buf.subarray(offset, offset + length);
      if (position === null || position === undefined) {
        appendToFile(entry, chunk);
      } else {
        writeAtPos(entry, chunk, position);
      }
      callback(null, length);
    },

    read(fd, buffer, offset, length, position, callback) {
      const entry = fds.get(fd);
      if (!entry) return callback(ebadf());
      const data = files.get(entry.path);
      if (!(data instanceof Uint8Array)) { callback(null, 0); return; }
      const pos = position == null ? entry.pos : position;
      const end = Math.min(data.length, pos + length);
      const n = Math.max(0, end - pos);
      if (n > 0) buffer.set(data.subarray(pos, end), offset);
      if (position == null) entry.pos = end;
      callback(null, n);
    },

    open(path, flags, mode, callback) {
      const p = norm(path);
      const exists = files.has(p) && files.get(p) !== null;
      if (exists) {
        if ((flags & O_CREAT) && (flags & O_EXCL)) {
          const e = new Error('file exists'); e.code = 'EEXIST'; return callback(e);
        }
        finishOpen(p, flags, callback);
        return;
      }
      // Not in RAM. If the caller wants to create, make an empty one.
      if (flags & O_CREAT) {
        ensureParentDirs(p);
        files.set(p, new Uint8Array(0));
        finishOpen(p, flags, callback);
        return;
      }
      // Read-only open of a path not yet in RAM — try HTTP fetch so we can
      // serve engine assets (external/script/*.lua, data/*, chars/*, ...).
      // Save paths never take this path because open(save/foo) is always
      // preceded by os.Create which carries O_CREAT.
      if (isSavePath(p)) { return callback(enoent(p)); }
      fetchIntoFiles(p).then(
        () => finishOpen(p, flags, callback),
        (err) => callback(err),
      );
    },

    close(fd, callback) {
      if (fd < 100) { callback(null); return; }
      if (!fds.has(fd)) return callback(ebadf());
      fds.delete(fd);
      callback(null);
    },

    fstat(fd, callback) {
      const entry = fds.get(fd);
      if (!entry) return callback(ebadf());
      const data = files.get(entry.path);
      callback(null, makeStat(entry.path, data));
    },

    stat(path, callback) {
      const p = norm(path);
      if (files.has(p)) { callback(null, makeStat(p, files.get(p))); return; }
      if (isSavePath(p)) { return callback(enoent(p)); }
      fetchIntoFiles(p).then(
        () => callback(null, makeStat(p, files.get(p))),
        (err) => callback(err),
      );
    },
    lstat(path, callback) { fs.stat(path, callback); },

    mkdir(path, perm, callback) {
      const p = norm(path);
      if (files.has(p) && files.get(p) !== null) {
        const e = new Error('file exists'); e.code = 'EEXIST'; return callback(e);
      }
      ensureParentDirs(p);
      files.set(p, null);
      callback(null);
    },

    readdir(path, callback) {
      const p = norm(path);
      if (!files.has(p)) return callback(enoent(p));
      const prefix = p ? p + '/' : '';
      const names = new Set();
      for (const k of files.keys()) {
        if (!k.startsWith(prefix)) continue;
        const rest = k.slice(prefix.length);
        if (!rest) continue;
        const seg = rest.split('/', 1)[0];
        names.add(seg);
      }
      callback(null, [...names]);
    },

    unlink(path, callback) {
      const p = norm(path);
      if (!files.has(p)) return callback(enoent(p));
      files.delete(p);
      callback(null);
    },

    rmdir(path, callback) {
      const p = norm(path);
      if (!isDir(p)) return callback(enoent(p));
      files.delete(p);
      callback(null);
    },

    rename(from, to, callback) {
      const a = norm(from); const b = norm(to);
      if (!files.has(a)) return callback(enoent(a));
      ensureParentDirs(b);
      files.set(b, files.get(a));
      files.delete(a);
      callback(null);
    },

    // --- No-ops that Go calls but don't care about for our use case -----
    chmod(path, mode, cb) { cb(null); },
    fchmod(fd, mode, cb) { cb(null); },
    chown(path, uid, gid, cb) { cb(null); },
    fchown(fd, uid, gid, cb) { cb(null); },
    lchown(path, uid, gid, cb) { cb(null); },
    utimes(path, atime, mtime, cb) { cb(null); },
    fsync(fd, cb) { cb(null); },
    truncate(path, length, cb) {
      const p = norm(path);
      if (!isFile(p)) return cb(enoent(p));
      const cur = files.get(p);
      const out = new Uint8Array(length);
      out.set(cur.subarray(0, Math.min(cur.length, length)));
      files.set(p, out);
      cb(null);
    },
    ftruncate(fd, length, cb) {
      const e = fds.get(fd); if (!e) return cb(ebadf());
      fs.truncate(e.path, length, cb);
    },
    readlink(path, cb) { cb(enosys()); },
    symlink(path, link, cb) { cb(enosys()); },
    link(path, link, cb) { cb(enosys()); },
  };

  // Save paths are mutable user state that must never round-trip through
  // HTTP. Everything else is a read-only engine asset fetchable from the
  // static server.
  function isSavePath(p) {
    return p === 'save' || p.startsWith('save/');
  }

  function finishOpen(p, flags, callback) {
    if (flags & O_TRUNC) files.set(p, new Uint8Array(0));
    const fd = nextFd++;
    fds.set(fd, {
      path: p,
      pos: (flags & O_APPEND) ? files.get(p).length : 0,
      append: !!(flags & O_APPEND),
      readable: (flags & 3) !== O_WRONLY,
      writable: (flags & 3) !== O_RDONLY,
    });
    callback(null, fd);
  }

  // Cache of in-flight fetches so concurrent opens of the same path share
  // one HTTP request.
  const pending = new Map();
  function fetchIntoFiles(p) {
    if (pending.has(p)) return pending.get(p);
    const promise = (async () => {
      const resp = await fetch(p, { cache: 'force-cache' });
      if (!resp.ok) { throw enoent(p); }
      const buf = await resp.arrayBuffer();
      ensureParentDirs(p);
      files.set(p, new Uint8Array(buf));
    })().finally(() => pending.delete(p));
    pending.set(p, promise);
    return promise;
  }

  function makeStat(path, data) {
    const isD = data === null;
    const size = data instanceof Uint8Array ? data.length : 0;
    const now = Date.now();
    return {
      dev: 0, ino: 0, nlink: 1, uid: 0, gid: 0, rdev: 0,
      size, blksize: 4096, blocks: Math.ceil(size / 512),
      atimeMs: now, mtimeMs: now, ctimeMs: now, birthtimeMs: now,
      mode: isD ? 0o040777 : 0o100644,
      isDirectory() { return isD; },
      isFile() { return !isD; },
      isSymbolicLink() { return false; },
      isBlockDevice() { return false; },
      isCharacterDevice() { return false; },
      isFIFO() { return false; },
      isSocket() { return false; },
    };
  }

  function appendToFile(entry, chunk) {
    const cur = files.get(entry.path) || new Uint8Array(0);
    const out = new Uint8Array(cur.length + chunk.length);
    out.set(cur, 0);
    out.set(chunk, cur.length);
    files.set(entry.path, out);
    entry.pos = out.length;
  }

  function writeAtPos(entry, chunk, pos) {
    const cur = files.get(entry.path) || new Uint8Array(0);
    const end = Math.max(cur.length, pos + chunk.length);
    const out = new Uint8Array(end);
    out.set(cur, 0);
    out.set(chunk, pos);
    files.set(entry.path, out);
  }

  // --- process polyfill fixups ------------------------------------------
  // wasm_exec installs a minimal `process` with cwd/chdir throwing ENOSYS.
  // Go's os.Getwd / os.MkdirAll rely on getpid/umask/cwd working. Shim in
  // reasonable defaults so the engine's os.MkdirAll(save/replays) etc.
  // don't panic before our fs.mkdir gets a chance.
  const proc = {
    getuid() { return -1; },
    getgid() { return -1; },
    geteuid() { return -1; },
    getegid() { return -1; },
    getgroups() { return []; },
    pid: 1, ppid: 0,
    umask() { return 0; },
    cwd() { return '/'; },
    chdir() {},
  };

  globalThis.fs = fs;
  globalThis.process = proc;

  // Expose for debugging.
  globalThis.__ikemenFs = { files, fds };
})();
