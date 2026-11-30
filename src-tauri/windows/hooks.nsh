; Startup + google-meet-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Meet" '"$INSTDIR\Google Meet.exe"'
  WriteRegStr HKCU "Software\Classes\google-meet-windows" "" "URL:Google Meet"
  WriteRegStr HKCU "Software\Classes\google-meet-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-meet-windows\shell\open\command" "" '"$INSTDIR\Google Meet.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Meet"
  DeleteRegKey HKCU "Software\Classes\google-meet-windows"
!macroend
