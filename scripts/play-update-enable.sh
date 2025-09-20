#!/system/bin/sh

echo " Enabling Google Play 自動更新元件 "
echo " Enabling Google Play auto-update components "
echo

# Google Play package
PKG="com.android.vending"

# 日誌檔案
# Log file
MODPATH="${MODPATH:-/data/adb/modules/PlayUpdateDisable}"
LOG="$MODPATH/play-update-enable.log"
mkdir -p "$MODPATH"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" | tee -a "$LOG"
}

# 查找所有自我更新元件
# Find all self-update components
COMPONENTS=$(pm dump $PKG | grep -iE "self.?update|system.?update" | grep -o "$PKG/[^ ]*" | sort -u)

if [ -z "$COMPONENTS" ]; then
    log "找不到需要啟用的自我更新元件，腳本結束。"
    log "No self-update components found to enable. Script ends."
    exit 0
fi

log "開始啟用 Google Play 商店的自動更新/自我修復元件："
log "Start enabling Google Play Store auto-update/self-repair components:"

for comp in $COMPONENTS; do
    pm enable "$comp" >/dev/null 2>&1 && \
        log "✅ 已啟用 $comp" || \
        log "⚠️ 啟用 $comp 失敗，可能已啟用或名稱異常"
    [ $? -eq 0 ] && log "✅ $comp has been enabled" || log "⚠️ Failed to enable $comp. It may already be enabled or the name is incorrect."
done

log "已全部執行完成！Play 商店的自動更新/修復功能已恢復"
log "All operations completed! Play Store auto-update/repair features have been restored."
