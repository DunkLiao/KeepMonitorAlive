#Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=bot.ico
#AutoIt3Wrapper_Run_Tidy=y
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****
#comments-start
	Project:避免螢幕鎖定
	Date:2024/01/26
	Editor:Dunk
	Changelog:
#comments-end

#include <MsgBoxConstants.au3>
; Press Esc to terminate script, Pause/Break to "pause"
Global $g_bPaused = False
HotKeySet("^+6", "TogglePause")
HotKeySet("^+7", "Terminate")

Call("Main")
;進入點
Func Main()
	Local $positionMove = True
	While 1
		ToolTip('關閉螢幕鎖定執行中，暫停請按ctrl+shift+6，離開請按ctrl+shift+7', 0, 0)
		Local $aPos = MouseGetPos()
		If $positionMove = True Then
			MouseMove($aPos[0] + 1, $aPos[1] + 1)
		Else
			MouseMove($aPos[0] - 1, $aPos[1] - 1)
		EndIf
		$positionMove = Not $positionMove
		;暫停五分鐘
		Sleep(300000)
	WEnd
EndFunc   ;==>Main
;暫停
Func TogglePause()
	$g_bPaused = Not $g_bPaused
	While $g_bPaused
		;暫停0.1秒
		Sleep(100)
		ToolTip('關閉螢幕鎖定暫停中，恢復請按ctrl+shift+6', 0, 0)
	WEnd
	ToolTip('關閉螢幕鎖定執行中，暫停請按ctrl+shift+6，離開請按ctrl+shift+7', 0, 0)
EndFunc   ;==>TogglePause
;離開
Func Terminate()
	Exit
EndFunc   ;==>Terminate
