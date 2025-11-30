; ============================================
; File Operations Module | 文件操作模块 - y/x/p/d/D/r
; ============================================

#If WinActive("ahk_class CabinetWClass") or WinActive("ahk_class ExploreWClass")

; r -> Rename | 重命名
r::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send {F2}
    else
        Send r
return

; d -> Delete to Recycle Bin | 删除到回收站
d::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send {Delete}
    else
        Send d
return

; D -> Permanently delete | 永久删除
+D::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send +{Delete}
    else
        Send +d
return

; y -> Copy | 复制
y::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^c
    else
        Send y
return

; x -> Cut | 剪切
x::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^x
    else
        Send x
return

; p -> Paste | 粘贴
p::
    ControlGetFocus, focusedCtrl, A
    if !(InStr(focusedCtrl, "Edit"))
        Send ^v
    else
        Send p
return

#If
