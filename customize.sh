#!/system/bin/sh

ui_print "***********************************************"
ui_print "Play 商店停用自動更新模組 (by rsps1008)"
ui_print "Play Store Disable Auto-Update Module"
ui_print "***********************************************"
unzip -o "$ZIPFILE" "scripts/*" -d "$TMPDIR"
chmod +x "$TMPDIR/scripts/"*.sh

ui_print "自動停用 Google Play 自動更新..."
chmod +x "$TMPDIR/scripts/play-update-disable.sh"
if sh "$TMPDIR/scripts/play-update-disable.sh"; then
    ui_print "✅ 停用成功"
else
    ui_print "⚠️ 停用失敗，請開機後用 action.sh 再試"
fi

ui_print "安裝完成。"
ui_print "Installation complete."
exit 0