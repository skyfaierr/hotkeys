#Requires AutoHotkey v2.0

SetCapsLockState "AlwaysOff"

; CapsLock + HJKL для навигации, выделения, слов и перемещения окон

#SingleInstance Force

; --- СТРЕЛКИ (без модификаторов) ---
CapsLock & h::Send "{Blind}{Left}"
CapsLock & j::Send "{Blind}{Down}"
CapsLock & k::Send "{Blind}{Up}"
CapsLock & l::Send "{Blind}{Right}"

CapsLock & n::Send "{Blind}{Backspace}"
CapsLock & m::Send "{Blind}{Delete}"

; --- SHIFT + СТРЕЛКИ (выделение текста) ---
; AHK автоматически обрабатывает Shift, так как мы проверяем его в скрипте.
; Но чтобы гарантировать поведение, используем #HotIf
#HotIf GetKeyState("Shift", "P")
CapsLock & h::Send "{Blind}+{Left}"
CapsLock & j::Send "{Blind}+{Down}"
CapsLock & k::Send "{Blind}+{Up}"
CapsLock & l::Send "{Blind}+{Right}"
#HotIf

; --- CTRL + СТРЕЛКИ (прыжки по словам / строкам) ---
#HotIf GetKeyState("Ctrl", "P")
CapsLock & h::Send "{Blind}^{Left}"
CapsLock & j::Send "{Blind}^{Down}"
CapsLock & k::Send "{Blind}^{Up}"
CapsLock & l::Send "{Blind}^{Right}"
#HotIf
