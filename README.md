# 🖥️ KeepMonitorAlive

KeepMonitorAlive 是一個給 Windows 使用的小工具。

它會每隔一段時間把滑鼠輕輕移動 1px，讓電腦比較不容易因為「太久沒有操作」而進入螢幕鎖定或閒置狀態。

> ⚠️ 使用前請先確認符合公司或組織的資訊安全規範。

## ✨ 這個工具可以做什麼？

- 🖱️ 每 5 分鐘自動微移滑鼠 1px。
- ⏸️ 可以隨時暫停或恢復。
- ⌨️ 可以用快捷鍵快速操作。
- 🧰 AutoHotkey 版有右下角系統匣選單，操作比較方便。
- 🚀 可以設定開機後自動啟動。
- 🔒 不需要網路、不需要登入帳號，也不會安裝背景服務。

## ✅ 建議使用哪一個版本？

本專案提供兩個版本：

| 版本 | 適合誰 | 檔案 |
| --- | --- | --- |
| ⭐ AutoHotkey v2 管理版 | 一般使用者，推薦使用 | `autohotkey/KeepMonitorAlive.ahk` |
| AutoIt v3 基本版 | 已經習慣使用 AutoIt 的人 | `autoit/KeepMonitorAlive.au3` |

如果你不確定要用哪一個，請使用 **AutoHotkey v2 管理版**。

## 🚀 快速開始：AutoHotkey 版

### 1. 安裝 AutoHotkey v2

請先安裝 AutoHotkey v2。

安裝完成後，只要做一次就好。

### 2. 執行工具

1. 打開 `autohotkey` 資料夾。
2. 雙擊 `KeepMonitorAlive.ahk`。
3. 右下角系統匣會出現常駐圖示。
4. 右鍵點擊圖示，就可以看到功能選單。

## 🧰 AutoHotkey 版功能選單

在右下角系統匣圖示按右鍵，可以使用這些功能：

- ⏸️ **暫停 / 恢復**：暫停或繼續自動微移滑鼠。
- 🖱️ **立刻執行一次**：馬上移動一次滑鼠。
- 🕒 **間隔設定**：可選擇 1、5、10、30 分鐘。
- 🚀 **開機自動啟動**：開機後自動執行此工具。
- 📁 **開啟腳本資料夾**：快速打開工具所在資料夾。
- 🔄 **重新載入**：重新啟動腳本。
- ℹ️ **關於 / 版本資訊**：查看目前狀態與版本。
- ❌ **退出**：關閉工具。

## ⌨️ 快捷鍵

兩個版本都支援以下快捷鍵：

| 快捷鍵 | 功能 |
| --- | --- |
| `Ctrl + Shift + 6` | 暫停 / 恢復 |
| `Ctrl + Shift + 7` | 退出 |

## 🧪 AutoIt 版怎麼用？

如果你想使用 AutoIt 版本：

1. 安裝 AutoIt v3。
2. 打開 `autoit` 資料夾。
3. 執行 `KeepMonitorAlive.au3`。

AutoIt 版比較簡單，主要功能是：

- 每 5 分鐘移動一次滑鼠。
- 用快捷鍵暫停或退出。
- 顯示簡單提示文字。

`autoit/KeepMonitorAlive.au3` 已使用 UTF-8 with BOM 儲存，中文註解與提示文字可以正常顯示。

## 🚀 開機自動啟動怎麼運作？

AutoHotkey 管理版可以從右下角選單開啟「開機自動啟動」。

它的做法很單純：

- 在 Windows 使用者 Startup 資料夾建立捷徑。
- 不需要系統管理員權限。
- 想關閉時，再從右下角選單取消即可。

## 📦 想做成 EXE 檔？

如果你不想每次都執行 `.ahk`，可以把 AutoHotkey 版編譯成 `.exe`。

做法：

1. 開啟 AutoHotkey 內建的 **Ahk2Exe**。
2. Source 選擇 `autohotkey/KeepMonitorAlive.ahk`。
3. Destination 選擇輸出的 `KeepMonitorAlive.exe`。
4. Custom Icon 可選擇 `autohotkey/bot.ico`。
5. 按下 Convert。

## 📁 專案檔案

```text
KeepMonitorAlive/
├─ autohotkey/
│  ├─ KeepMonitorAlive.ahk
│  └─ bot.ico
├─ autoit/
│  ├─ KeepMonitorAlive.au3
│  └─ bot.ico
├─ Think.md
└─ README.md
```

## ❓ 常見問題

### Q：這個工具會不會需要網路？

不會。它只在本機執行，不需要網路。

### Q：它會修改 Windows 設定嗎？

一般執行不會修改系統設定。

只有當你開啟「開機自動啟動」時，它會在你的 Startup 資料夾建立一個捷徑。

### Q：中文顯示成亂碼怎麼辦？

通常是檔案編碼問題。

本專案的腳本建議使用 **UTF-8 with BOM** 儲存。

### Q：右下角找不到圖示怎麼辦？

請先檢查 Windows 系統匣的隱藏圖示區。

如果還是找不到，可以重新雙擊 `KeepMonitorAlive.ahk`，或到工作管理員確認是否已經在背景執行。

### Q：在公司電腦可以使用嗎？

請先確認公司政策。

有些公司對防閒置、防鎖定工具有明確規範，使用者需要自行確認是否符合資訊安全、端點管理與稽核要求。

## ⚠️ 免責聲明

本工具僅供個人便利使用。

不同環境可能會有不同效果，例如 VDI、Citrix、遠端桌面、受管電腦或特殊端點控管環境。

使用者需自行確認使用方式符合所在組織的規範。

