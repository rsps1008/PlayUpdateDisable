# Play 商店自動更新控制模組 (PlayUpdateDisable)

一鍵停用/啟用 Google Play 商店自動更新與自我修復功能。支援 KernelSU 模組、Web 前端操作與純 Shell 腳本。適合希望管理系統自動更新行為的進階使用者。

---

## 功能特色

- 自動偵測並**停用** Google Play 商店自動更新元件
- 可**還原/啟用** Play 商店自我修復與自動更新
- 支援 KernelSU（可於 Web 前端一鍵操作）
- 提供簡單易用的 HTML/JS 管理頁面
- 腳本可直接於 shell/終端機下操作，免安裝額外套件

---

## 目錄結構

```
/PlayUpdateDisable
├── customize.sh                  # 模組安裝與初始化腳本
├── module.prop                   # 模組資訊檔
├── scripts/
│   ├── play-update-disable.sh    # 停用自動更新腳本
│   └── play-update-enable.sh     # 還原/啟用腳本
└── webroot/
    ├── index.html                # 前端 Web 操作介面
    └── script.js                 # 控制指令互動腳本 (支援 KernelSU JS API)
```

---

## 安裝方式

1. 將專案資料夾整包複製/下載到裝置（建議放 /data/adb/modules/PlayUpdateDisable）
2. 給予腳本執行權限
   ```sh
   chmod +x /data/adb/modules/PlayUpdateDisable/customize.sh
   chmod +x /data/adb/modules/PlayUpdateDisable/scripts/*.sh
   ```
3. 以 root 權限執行初始化：
   ```sh
   sh /data/adb/modules/PlayUpdateDisable/customize.sh
   ```

---

## 使用說明

### Shell/終端機指令

- 停用 Google Play 自動更新：
  ```sh
  sh /data/adb/modules/PlayUpdateDisable/scripts/play-update-disable.sh
  ```
- 啟用/還原自動更新元件：
  ```sh
  sh /data/adb/modules/PlayUpdateDisable/scripts/play-update-enable.sh
  ```

### Web 前端操作

- 直接開啟 `webroot/index.html` 可一鍵操作
- 支援 KernelSU 內建網頁管理環境，自動顯示模組狀態，回傳結果
- 點擊按鈕自動調用對應 shell 腳本

---

## 注意事項

- 腳本需 root 權限，請於具有管理員權限的環境下執行
- 若有精簡系統或自訂 ROM，請確認 pm、grep、cut 等指令存在於環境
- 如遇權限或相依問題，可直接以純 shell 執行（無需 Web 前端）
- 腳本路徑、模組名稱可依個人需求調整

---

## License

MIT License

---

> Powered by rsps1008 & contributors

---

# PlayUpdateDisable (English)

A simple module/script to disable/enable Google Play Store auto-update and self-repair components. Supports KernelSU module, web UI, and pure shell usage.

---

## Features

- Automatically detect and **disable** Google Play Store auto-update components
- **Re-enable** auto-update/self-repair components at any time
- KernelSU compatible (one-click via web UI)
- Simple HTML/JS web interface
- Shell scripts can be executed directly, no extra dependencies

---

## Directory Structure

```
/PlayUpdateDisable
├── customize.sh                  # Install/init script
├── module.prop                   # Module info
├── scripts/
│   ├── play-update-disable.sh    # Disable auto-update
│   └── play-update-enable.sh     # Re-enable auto-update
└── webroot/
    ├── index.html                # Web UI
    └── script.js                 # Web controller (KernelSU JS API)
```

---

## Installation

1. Copy the entire project to your device (recommend /data/adb/modules/PlayUpdateDisable)
2. Grant execution permission
   ```sh
   chmod +x /data/adb/modules/PlayUpdateDisable/customize.sh
   chmod +x /data/adb/modules/PlayUpdateDisable/scripts/*.sh
   ```
3. Run the installer as root:
   ```sh
   sh /data/adb/modules/PlayUpdateDisable/customize.sh
   ```

---

## Usage

### Shell commands

- Disable Play Store auto-update:
  ```sh
  sh /data/adb/modules/PlayUpdateDisable/scripts/play-update-disable.sh
  ```
- Enable/restore auto-update:
  ```sh
  sh /data/adb/modules/PlayUpdateDisable/scripts/play-update-enable.sh
  ```

### Web UI

- Open `webroot/index.html` for one-click operation
- Supports KernelSU WebView/JS API (auto shows module status, script output)

---

## Notes

- Root required
- Make sure your ROM has pm, grep, cut, etc.
- On minimal/custom ROMs, direct shell execution is recommended if web UI is not supported
- You can customize script/module paths as needed

---

## License

MIT License

---

> Powered by rsps1008 & contributors
