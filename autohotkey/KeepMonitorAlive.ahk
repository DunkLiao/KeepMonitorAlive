; KeepMonitorAlive - AutoHotkey v2 (管理版 / 無 ToolTip + Reload)
; 檔案編碼建議：UTF-8 with BOM（避免中文變 ???）

#Requires AutoHotkey v2.0
#SingleInstance Force
SetWorkingDir A_ScriptDir

;========================
; 設定與狀態（集中管理）
;========================
global CFG := Map(
    "AppName",    "KeepMonitorAlive",
    "Version",    "1.1 (管理版)",
    "IconRun",    "bot.ico",        ; 執行中 icon（放腳本同資料夾）
    "IconPause",  "bot_pause.ico",  ; 暫停中 icon（可選）
    "IntervalMs", 300000            ; 預設 5 分鐘
)

global ST := Map(
    "Paused",      false,
    "MoveForward", true
)

; Tray menu 物件（更新勾選用）
global intervalMenu := 0
global trayHeaderText := ""  ; 第一行狀態文字（用 Rename 動態更新）

;========================
; 初始化
;========================
TrySetTrayIcon(CFG["IconRun"])

; 熱鍵
^+6:: TogglePause()
^+7:: Terminate()

; 建立 Tray（右下角）管理選單
BuildTrayMenu()

; 啟動計時器
UpdateTrayHeader()
SetTimer(KeepAwake, CFG["IntervalMs"])

return


;========================
; 核心：保持活躍（微移滑鼠）
;========================
KeepAwake(*) {
    global ST
    MouseGetPos &x, &y

    if ST["MoveForward"]
        MouseMove x + 1, y + 1, 0
    else
        MouseMove x - 1, y - 1, 0

    ST["MoveForward"] := !ST["MoveForward"]
}


;========================
; 暫停/恢復（熱鍵與 Tray 共用）
;========================
TogglePause(*) {
    global ST, CFG

    ST["Paused"] := !ST["Paused"]

    if ST["Paused"] {
        SetTimer(KeepAwake, 0) ; Off
        TrySetTrayIcon(CFG["IconPause"], CFG["IconRun"])
    } else {
        SetTimer(KeepAwake, CFG["IntervalMs"])
        TrySetTrayIcon(CFG["IconRun"])
    }

    UpdateTrayChecks()
    UpdateTrayHeader()
}


;========================
; 立刻執行一次
;========================
RunOnce(*) {
    global ST
    if ST["Paused"] {
        SoundBeep(900, 120)
        return
    }
    KeepAwake()
}


;========================
; 設定間隔（分鐘）
;========================
SetInterval(mins, *) {
    global CFG, ST

    CFG["IntervalMs"] := mins * 60000

    ; 若非暫停，立即套用新間隔
    if !ST["Paused"] {
        SetTimer(KeepAwake, 0)
        SetTimer(KeepAwake, CFG["IntervalMs"])
    }

    UpdateTrayChecks()
    UpdateTrayHeader()
}


;========================
; Tray Menu（管理版）
;========================
BuildTrayMenu() {
    global intervalMenu, trayHeaderText

    A_TrayMenu.Delete()

    ; 第一行：動態狀態（後續用 Rename 更新文字）
    trayHeaderText := "● 初始化中..."
    A_TrayMenu.Add(trayHeaderText, (*) => 0)
    A_TrayMenu.Disable(trayHeaderText)

    A_TrayMenu.Add() ; 分隔線

    A_TrayMenu.Add("暫停/恢復（Ctrl+Shift+6）", TogglePause)
    A_TrayMenu.Add("立刻執行一次", RunOnce)
    A_TrayMenu.Add()

    ; 子選單：間隔設定
    intervalMenu := Menu()
    intervalMenu.Add("1 分鐘",  (item,*) => SetInterval(1))
    intervalMenu.Add("5 分鐘",  (item,*) => SetInterval(5))
    intervalMenu.Add("10 分鐘", (item,*) => SetInterval(10))
    intervalMenu.Add("30 分鐘", (item,*) => SetInterval(30))
    A_TrayMenu.Add("間隔設定", intervalMenu)

    A_TrayMenu.Add()
    A_TrayMenu.Add("開機自動啟動", ToggleStartup)
    A_TrayMenu.Add("開啟腳本資料夾", OpenScriptDir)
    A_TrayMenu.Add("重新載入（Reload）", ReloadSelf)
    A_TrayMenu.Add("關於 / 版本資訊", About)
    A_TrayMenu.Add()
    A_TrayMenu.Add("退出（Ctrl+Shift+7）", Terminate)

    UpdateTrayChecks()
}

UpdateTrayHeader() {
    global CFG, ST, trayHeaderText

    newText := (ST["Paused"]
        ? "⏸ 暫停中"
        : "● 執行中  | 間隔：" IntervalText(CFG["IntervalMs"])
    )

    ; 用 Rename 更新第一行文字（並保持 disabled）
    try {
        A_TrayMenu.Rename(trayHeaderText, newText)
        A_TrayMenu.Disable(newText)
        trayHeaderText := newText
    } catch {
        ; 極少數情況 Rename 失敗就重建一次
        BuildTrayMenu()
    }
}

UpdateTrayChecks() {
    global CFG, intervalMenu

    ; 啟動項勾選
    try A_TrayMenu.Check("開機自動啟動", IsStartupEnabled())

    ; 間隔子選單勾選（先全取消，再勾目前）
    if IsObject(intervalMenu) {
        try intervalMenu.Check("1 分鐘",  false)
        try intervalMenu.Check("5 分鐘",  false)
        try intervalMenu.Check("10 分鐘", false)
        try intervalMenu.Check("30 分鐘", false)

        mins := Round(CFG["IntervalMs"] / 60000)
        label := mins " 分鐘"
        try intervalMenu.Check(label, true)
    }
}


;========================
; 開機自啟（目前使用者 Startup 資料夾捷徑）
;========================
ToggleStartup(*) {
    if IsStartupEnabled()
        DisableStartup()
    else
        EnableStartup()

    UpdateTrayChecks()
}

StartupLinkPath() {
    ; 使用者 Startup 資料夾捷徑路徑
    return A_Startup "\" A_ScriptName ".lnk"
}

IsStartupEnabled() {
    return FileExist(StartupLinkPath())
}

EnableStartup() {
    global CFG
    link := StartupLinkPath()

    ; 先清掉舊捷徑，避免殘留舊 target/args/icon
    if FileExist(link)
        FileDelete(link)

    iconPath := A_ScriptDir "\" CFG["IconRun"]  ; 讓 Startup 捷徑也顯示 bot.ico
    iconNum  := 1
    if !FileExist(iconPath)
        iconPath := ""

    try {
        if A_IsCompiled {
            ; 已編譯：捷徑直接指向 exe
            FileCreateShortcut(
                A_ScriptFullPath, link, A_ScriptDir,
                , "Auto-start " A_ScriptName,
                iconPath, iconNum
            )
        } else {
            ; 未編譯：捷徑指向 AutoHotkey，再帶腳本當參數
            FileCreateShortcut(
                A_AhkPath, link, A_ScriptDir,
                '"' A_ScriptFullPath '"', "Auto-start " A_ScriptName,
                iconPath, iconNum
            )
        }
    } catch as e {
        MsgBox("建立開機自動啟動失敗：" e.Message, "錯誤 - " CFG["AppName"], "Iconx")
    }
}

DisableStartup() {
    link := StartupLinkPath()
    if FileExist(link) {
        try FileDelete(link)
        return true
    }
    return false
}


;========================
; Reload（重新載入）
;========================
ReloadSelf(*) {
    ; v2 直接呼叫 Reload() 即可
    ; 若腳本已編譯成 exe，Reload() 也會重新啟動自身
    Reload()
}


;========================
; 工具
;========================
OpenScriptDir(*) {
    Run(A_ScriptDir)
}

About(*) {
    global CFG, ST

    msg := CFG["AppName"] " " CFG["Version"] "`n`n"
    msg .= "作者：Dunk & M365 Copilot" "`n"
    msg .= "狀態：" (ST["Paused"] ? "暫停中" : "執行中") "`n"
    msg .= "間隔：" IntervalText(CFG["IntervalMs"]) "`n"
    msg .= "自動啟動：" (IsStartupEnabled() ? "已啟用" : "未啟用") "`n`n"
    msg .= "AHK 版本：" A_AhkVersion "`n"
    msg .= "腳本：" A_ScriptFullPath

    MsgBox(msg, "關於 - " CFG["AppName"])
}

IntervalText(ms) {
    mins := Round(ms / 60000, 2)
    if (mins = 1)
        return "1 分鐘"
    if (mins = 5)
        return "5 分鐘"
    if (mins = 10)
        return "10 分鐘"
    if (mins = 30)
        return "30 分鐘"
    return mins " 分鐘"
}

TrySetTrayIcon(primary, fallback := "") {
    p1 := A_ScriptDir "\" primary
    p2 := (fallback != "") ? (A_ScriptDir "\" fallback) : ""

    try {
        if (primary != "" && FileExist(p1)) {
            TraySetIcon(p1)
            return true
        }
        if (fallback != "" && FileExist(p2)) {
            TraySetIcon(p2)
            return true
        }
    } catch {
        ; ignore
    }
    return false
}


;========================
; 退出
;========================
Terminate(*) {
    ExitApp
}