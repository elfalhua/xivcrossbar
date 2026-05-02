LT = False

Joy1::
    If (LT){
        Click
    }else{
        Joy1
    }

Joy7::
    LT = True
    SetTimer, WaitForJoy7, 30

WaitForJoy7:
if not GetKeyState("Joy7")  ; The button has been released.
{
    LT = False
    SetTimer, WaitForJoy7, Off  ; Stop monitoring the button.
    return
}