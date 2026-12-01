@echo off
setlocal
cd /d "%~dp0"

rem ============================================================
rem  Reset this folder's integrity label (Low -> Medium) and
rem  remove the deny rule left by the sandbox.
rem  Admin rights are required: raising an integrity level needs
rem  SeRelabelPrivilege. Local dev tool only, never shipped.
rem ============================================================

if /i "%~1"=="--check" goto check

net session >nul 2>&1
if errorlevel 1 (
    echo Need administrator rights, asking for UAC...
    powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
    exit /b
)

echo Folder: %CD%
echo.
echo [1/2] Set integrity to Medium (recursive, skip errors)...
icacls "%CD%" /setintegritylevel "(OI)(CI)Medium" /T /C
echo.
echo [2/2] Remove the inherited deny rule for Everyone...
icacls "%CD%" /remove:d Everyone /T /C
echo.
echo Done. Current permissions (expect Medium Mandatory Level):
icacls "%CD%"
echo.
echo Note: the S-1-4-... capability SID is a sandbox account marker.
echo icacls cannot remove it by name; leaving it is harmless.
echo.
pause
exit /b

:check
echo Folder: %CD%
icacls "%CD%"
echo.
pause
exit /b