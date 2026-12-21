#Requires AutoHotkey v2.0
#SingleInstance Force
InstallMouseHook   ; 讓滑鼠點擊也進入按鍵歷史

SetTitleMatchMode 2   ; 視窗標題包含指定文字即可符合

global shiftDown := 0

; 在 RustDesk 遠端桌面視窗停用，其他視窗照常運作。
#HotIf !WinActive(" - Remote Desktop - RustDesk ahk_exe rustdesk.exe")
~LShift:: {
    global shiftDown
    shiftDown := A_TickCount
}

~LShift up:: {
    global shiftDown
    held := A_TickCount - shiftDown
    shiftDown := 0
    if (A_PriorKey = "LShift" && held < 180)
        Send "^{Space}"
}

#HotIf
