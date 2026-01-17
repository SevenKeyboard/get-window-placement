#Requires AutoHotkey v1.1.0+
;==============================================================
; getWindowPlacement — Retrieves WINDOWPLACEMENT data into an object (supports 44/60-byte layouts)
;
; GitHub: https://github.com/SevenKeyboard/get-window-placement
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;
; Documentation / References:
;   GetWindowPlacement
;     https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-getwindowplacement
;   WINDOWPLACEMENT structure (winuser.h)
;     https://learn.microsoft.com/en-us/windows/win32/api/winuser/ns-winuser-windowplacement
;==============================================================
class VersionManager_getWindowPlacement
{
    static _ := VersionManager_getWindowPlacement._init()
    _init()    {
        global
        GETWINDOWPLACEMENT_VERSION := "1.0.0"
    }
}
getWindowPlacement(hWnd, length:=44)    {
    varSetCapacity(wp, length, 0) ;  sizeof(WINDOWPLACEMENT);
    numPut(length, wp, 0,"UInt")
    switch (length)
    {
        default:        return {}
        case 44:        lpwndpl:={length:"",flags:"",showCmd:"",ptMinPosition:{x:"",y:""},ptMaxPosition:{x:"",y:""},rcNormalPosition:{left:"",top:"",right:"",bottom:""}}
        case 60:        lpwndpl:={length:"",flags:"",showCmd:"",ptMinPosition:{x:"",y:""},ptMaxPosition:{x:"",y:""},rcNormalPosition:{left:"",top:"",right:"",bottom:""},rcDevice:{left:"",top:"",right:"",bottom:""}}
    }
    if (dllCall("User32.dll\GetWindowPlacement", "Ptr",hWnd, "Ptr",&wp, "Int"))    {
        lpwndpl.length                  := numGet(wp,0,"UInt")
        lpwndpl.flags                   := numGet(wp,4,"UInt")
        lpwndpl.showCmd                 := numGet(wp,4*2,"UInt")
        lpwndpl.ptMinPosition.x         := numGet(wp,12,"Int")
        lpwndpl.ptMinPosition.y         := numGet(wp,12+4,"Int")
        lpwndpl.ptMaxPosition.x         := numGet(wp,20,"Int")
        lpwndpl.ptMaxPosition.y         := numGet(wp,20+4,"Int")
        lpwndpl.rcNormalPosition.left   := numGet(wp,28,"Int")
        lpwndpl.rcNormalPosition.top    := numGet(wp,28+4,"Int")
        lpwndpl.rcNormalPosition.right  := numGet(wp,28+4*2,"Int")
        lpwndpl.rcNormalPosition.bottom := numGet(wp,28+4*3,"Int")
        if (lpwndpl.length==60)    {
            lpwndpl.rcDevice.left       := numGet(wp,44,"Int")
            lpwndpl.rcDevice.top        := numGet(wp,44+4,"Int")
            lpwndpl.rcDevice.right      := numGet(wp,44+4*2,"Int")
            lpwndpl.rcDevice.bottom     := numGet(wp,44+4*3,"Int")
        }
    }
    return lpwndpl
}