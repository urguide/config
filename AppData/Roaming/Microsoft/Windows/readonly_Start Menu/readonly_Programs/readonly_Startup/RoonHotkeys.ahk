#Requires AutoHotkey v2.0
#SingleInstance Force

; 確保預設不搜尋隱藏的 .NET / IME 背景輔助視窗，只鎖定 Roon 主視窗
DetectHiddenWindows False

A_IconTip := "Roon Global Hotkeys`nCtrl+Shift+E : 播放 / 暫停`nCtrl+Shift+R : 下一首"

; === 右鍵系統列選單：一鍵開關「開機自動啟動」 ===
startupLink := A_Startup "\RoonHotkeys.lnk"
A_TrayMenu.Add()
A_TrayMenu.Add("開機自動啟動", ToggleStartup)
if FileExist(startupLink)
    A_TrayMenu.Check("開機自動啟動")

ToggleStartup(ItemName, ItemPos, MyMenu) {
    global startupLink
    if FileExist(startupLink) {
        FileDelete(startupLink)
        MyMenu.Uncheck(ItemName)
    } else {
        FileCreateShortcut(A_AhkPath, startupLink, A_ScriptDir, '"' A_ScriptFullPath '"', "Roon Global Hotkeys")
        MyMenu.Check(ItemName)
    }
}

; === 傳送按鍵至背景 Roon 視窗 ===
SendToRoon(keys) {
    hwnd := WinExist("Roon ahk_exe Roon.exe")
    if !hwnd
        hwnd := WinExist("ahk_exe Roon.exe")
    if hwnd
        ControlSend(keys, , hwnd)
}

; Ctrl + Shift + E -> Pause / Play (Space)
$^+e:: {
    SendToRoon("{Space}")
}

; Ctrl + Shift + R -> 下一首 (Ctrl + K)
$^+r:: {
    SendToRoon("^k")
}
