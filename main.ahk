; ============================================
; YaziMyExplorer - Vim-style File Explorer Navigation
; YaziMyExplorer - Vim 风格文件资源管理器导航
; ============================================
#NoEnv
#SingleInstance Force
SetWorkingDir %A_ScriptDir%

; Read configuration | 读取配置
IniRead, EnableNavigation, config.ini, Features, Navigation, 1
IniRead, EnableFileOps, config.ini, Features, FileOps, 1
IniRead, EnableTabs, config.ini, Features, Tabs, 1
IniRead, EnableExtras, config.ini, Features, Extras, 1

; Load feature modules | 加载功能模块
if (EnableNavigation)
    #Include %A_ScriptDir%\modules\navigation.ahk

if (EnableFileOps)
    #Include %A_ScriptDir%\modules\fileops.ahk

if (EnableTabs)
    #Include %A_ScriptDir%\modules\tabs.ahk

if (EnableExtras)
    #Include %A_ScriptDir%\modules\extras.ahk
