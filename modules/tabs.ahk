; ============================================
; Tab Management Module | 标签页模块 - t/q/1-8
; ============================================

#If WinActive("ahk_class CabinetWClass") or WinActive("ahk_class ExploreWClass")

; t -> New tab | 新建标签页
t::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^t
    else
        Send t
return

; q -> Close current tab | 关闭当前标签页
q::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^w
    else
        Send q
return

; 1-8 -> Switch to tab | 切换标签页
1::
2::
3::
4::
5::
6::
7::
8::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^%A_ThisHotkey%
    else
        Send %A_ThisHotkey%
return

#If
