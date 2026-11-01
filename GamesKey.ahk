if !A_IsAdmin {
    Run '*RunAs "' A_AhkPath '" "' A_ScriptFullPath '"'
    ExitApp
}

/*
Description = 游戏改建
*/
#Requires AutoHotkey v2.0

#SingleInstance Force

CoordMode "ToolTip", "Screen"
CoordMode "Mouse", "Screen"

; SendMode "Event"
SetKeyDelay(-1, 0)
A_MenuMaskKey := "vkFF"  ; vkFF 是未映射的

#HotIf WinActive("ahk_exe Traffic Architect Demo.exe") or WinActive("ahk_exe Traffic Architect.exe") or WinActive("ahk_exe Traffic Architect Editor.exe") or WinActive("ahk_exe Traffic Architect Editor Demo.exe")

; e -> w, d -> s, s -> a, f -> d
e::w
d::s
s::a
f::d
w::e
r::q

; q / a: hold middle mouse and drag down / up
q:: {
    SendInput("{MButton down}")
    ; MouseMove(0, 120, 0, "R")
}
q up:: {
    SendInput("{MButton up}")
}

a:: {
    SendInput("{MButton down}")
    ; MouseMove(0, -120, 0, "R")
}
a up:: {
    SendInput("{MButton up}")
}

t::f
g::c
b::z
-::n
=::b
Del::x

#HotIf
;#endregion

#HotIf WinActive("ahk_exe Cities2.exe")

; q / a: hold middle mouse and drag down / up
q:: {
    SendInput("{MButton down}")
    ; MouseMove(0, 120, 0, "R")
}
q up:: {
    SendInput("{MButton up}")
}

a:: {
    SendInput("{MButton down}")
    ; MouseMove(0, -120, 0, "R")
}
a up:: {
    SendInput("{MButton up}")
}

#HotIf
;#endregion
