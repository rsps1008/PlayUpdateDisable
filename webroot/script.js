const MODID = 'PlayUpdateDisable'; 
const MODDIR = `/data/adb/modules/${MODID}/scripts`;
const PROP = `/data/adb/modules/${MODID}/module.prop`;

function runShell(command) {
  if (!command) return Promise.reject(new Error("No command provided"));
  if (typeof ksu !== "object" || typeof ksu.exec !== "function") {
    return Promise.reject(new Error("KernelSU JavaScript API not available."));
  }

  // 嘗試：新版 thenable
  try {
    const ret = ksu.exec(command);
    if (ret && typeof ret.then === "function") {
      return ret.then(r => {
        const code = Number((r && r.code) ?? 0);
        const out = String((r && r.stdout) ?? "").replace(/\r/g, "");
        const err = String((r && r.stderr) ?? "");
        if (code === 0) return out;
        throw new Error(err || out || "Shell command failed");
      });
    }
  } catch (_) { /* 改用 callback 版 */ }

  // 相容：舊版 callback 介面
  return new Promise((resolve, reject) => {
    let done = false;
    const finish = (ok, val) => {
      if (done) return;
      done = true;
      ok ? resolve(val) : reject(new Error(val));
    };

    const cb = `cb_${Date.now()}_${Math.floor(Math.random() * 10000)}`;
    window[cb] = (code, stdout, stderr) => {
      try {
        const out = String(stdout || "").replace(/\r/g, "");
        const err = String(stderr || "");
        if (Number(code) === 0) finish(true, out);
        else finish(false, err || out || "Shell command failed");
      } finally {
        try { delete window[cb]; } catch {}
      }
    };

    try {
      const r = ksu.exec(command, cb);
      // 有些實作同步回傳結果物件
      if (r && typeof r === "object" && ("code" in r || "stdout" in r || "stderr" in r)) {
        const code = Number(r.code || 0);
        const out = String(r.stdout || "").replace(/\r/g, "");
        const err = String(r.stderr || "");
        code === 0 ? finish(true, out) : finish(false, err || out || "Shell command failed");
      }
    } catch (e) {
      finish(false, e.message || String(e));
    }
  });
}



async function getModuleName() {
  try {
    const name = await runShell(`grep '^name=' "${PROP}" | cut -d= -f2`);
    const t = (name || "").trim() || MODID;
    const el = document.getElementById("module-name");
    if (el) el.textContent = t;
    document.title = t;
  } catch {
    const el = document.getElementById("module-name");
    if (el) el.textContent = MODID;
    document.title = MODID;
  }
}

document.addEventListener("DOMContentLoaded", async () => {
  await getModuleName();
  const resultEl = document.getElementById("result");

  document.querySelectorAll(".btn[data-script]").forEach(btn => {
    btn.addEventListener("click", async () => {
      const script = btn.getAttribute("data-script");
      if (!script) return;
      btn.disabled = true;
      resultEl.textContent = `執行中：${script} ...`;
      try {
        const output = await runShell(`sh "${MODDIR}/${script}"`);
        resultEl.textContent = output || "已執行，無輸出內容";
      } catch (e) {
        resultEl.textContent = `錯誤：${e.message || e}`;
      }
      btn.disabled = false;
    });
  });
});
