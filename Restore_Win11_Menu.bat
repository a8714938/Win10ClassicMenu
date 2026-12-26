@echo off
setlocal
reg.exe query "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" >nul 2>&1 && (
  reg.exe delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f || goto :failed
)
reg.exe query "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}\InprocServer32" >nul 2>&1 && (
  reg.exe delete "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}\InprocServer32" /f || goto :failed
)
echo Done. Restart File Explorer in Task Manager or restart Windows.
pause
exit /b 0
:failed
echo Registry change failed. Review the error above.
pause
exit /b 1
