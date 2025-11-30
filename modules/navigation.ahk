; ============================================
; Navigation Module | 导航模块 - h/j/k/l/gg/G/J/K
; ============================================

#If WinActive("ahk_class CabinetWClass") or WinActive("ahk_class ExploreWClass")

; h -> Go to parent directory | 返回上级目录
h::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send !{Up}
    else
        Send h
return

; l -> Enter directory / Open file | 进入目录/打开文件
l::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit")) {
        Send {Enter}
        Sleep 25
        Send {Home}
        Send {Space}
    } else {
        Send l
    }
return

; j -> Move down | 向下移动
j::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send {Down}
    else
        Send j
return

; k -> Move up | 向上移动
k::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send {Up}
    else
        Send k
return

; gg -> Jump to top | 跳到顶部
g::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit")) {
        if (A_PriorHotkey = "g" && A_TimeSincePriorHotkey < 400)
            Send {Home}
    } else
        Send g
return

; G -> Jump to bottom | 跳到底部
+g::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send {End}
    else
        Send +g
return

; J -> Move down 5 items | 向下移动 5 行
+J::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Loop 5
            Send {Down}
    else
        Send +J
return

; K -> Move up 5 items | 向上移动 5 行
+K::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Loop 5
            Send {Up}
    else
        Send +K
return

#If
