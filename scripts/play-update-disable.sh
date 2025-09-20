#!/system/bin/sh

# Google Play 商店套件名
# Google Play Store package name
PKG="com.android.vending"

# 日誌檔案
# Log file
MODPATH="${MODPATH:-/data/adb/modules/PlayUpdateDisable}"
LOG="$MODPATH/play-update-disable.log"

mkdir -p "$MODPATH"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" | tee -a "$LOG"
}
log "=========================================="
log "=========================================="
log "=========================================="
log "=========================================="
log "====== Play 商店自動更新元件關閉腳本啟動 ======"
log "====== Play Store auto-update component disable script started ======"

# 檢查 pm 指令
# Check if 'pm' command exists
command -v pm >/dev/null 2>&1 || { log "pm 指令不存在，請確認執行環境為 Android"; log "The 'pm' command does not exist. Please make sure you are running on Android."; exit 1; }

# 確認有 root 權限
# Check for root permission
id | grep -q 'uid=0' || { log "⚠️ 請用 root 權限執行此腳本 (su shell)"; log "⚠️ Please run this script with root privileges (su shell)"; exit 1; }

# 取得所有自動更新、系統更新元件
# Get all auto-update and system update components
COMPONENTS=$(pm dump "$PKG" | grep -iE "self.?update|system.?update" | grep -o "$PKG/[^ ]*" | sort -u)

if [ -z "$COMPONENTS" ]; then
    log "沒有發現需要關閉的自動更新元件，結束。"
    log "No auto-update components need to be disabled. Exiting."
    exit 0
fi

# 一一 disable
# Disable each component one by one
for comp in $COMPONENTS; do
    pm disable "$comp" >/dev/null 2>&1 && \
        log "✅ 已關閉 $comp" || \
        log "⚠️ 關閉 $comp 失敗，可能已被 disable 或名稱異常"
    # log result in both languages
    [ $? -eq 0 ] && log "✅ $comp has been disabled" || log "⚠️ Failed to disable $comp. It may already be disabled or the name is incorrect."
done

log "====== 完成，Google Play 不會自動升級/修復 ======"
log "====== Done. Google Play will not auto-upgrade/repair anymore. ======"
log "=============================================="
log "=============================================="
log "=============================================="
log "=============================================="
