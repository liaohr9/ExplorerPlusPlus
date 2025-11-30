; ============================================
; Extra Features Module | 额外功能模块 - a/o/Tab/u/U
; ============================================

#If WinActive("ahk_class CabinetWClass") or WinActive("ahk_class ExploreWClass")

; a -> New folder | 新建文件夹
a::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^+n
    else
        Send a
return

; o -> Context menu | 右键菜单
o::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit")) {
        ControlFocus, DirectUIHWND3, A
        Send +{F10}
    } else {
        Send o
    }
return

; Tab -> Show properties | 显示属性窗口
Tab::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send !{Enter}
    else
        Send {Tab}
return

; u -> Undo | 撤销
u::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^z
    else
        Send u
return

; U -> Redo | 重做
+U::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^y
    else
        Send +U
return

#If
