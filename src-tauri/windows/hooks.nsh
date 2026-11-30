; Startup + todoist-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Todoist" '"$INSTDIR\Todoist.exe"'
  WriteRegStr HKCU "Software\Classes\todoist-windows" "" "URL:Todoist"
  WriteRegStr HKCU "Software\Classes\todoist-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\todoist-windows\shell\open\command" "" '"$INSTDIR\Todoist.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Todoist"
  DeleteRegKey HKCU "Software\Classes\todoist-windows"
!macroend
