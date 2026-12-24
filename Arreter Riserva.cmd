@echo off
setlocal DisableDelayedExpansion
if not exist "%~dp0Riserva.Control.ps1" (
  echo Riserva.Control.ps1 est introuvable. Extrayez TOUT le ZIP.
  pause
  exit /b 1
)
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -STA -ExecutionPolicy Bypass -File "%~dp0Riserva.Control.ps1" -Action Stop
set "_riserva_exit=%errorlevel%"
if not "%_riserva_exit%"=="0" pause
exit /b %_riserva_exit%
