@echo off
rem ---------------------------------------------------------------------------
rem  EasyRomsToOPL - abre a interface grafica
rem  Preferencia: launcher VBS via wscript (sem console extra).
rem  Este .cmd ainda aparece num console ao ser aberto; para zero flash,
rem  use o atalho "EasyRomsToOPL" ou abra o .vbs direto.
rem ---------------------------------------------------------------------------
setlocal
set "VBS=%~dp0EasyRomsToOPL-Launcher.vbs"
set "GUI=%~dp0gui\EasyRomsToOPL.GUI.ps1"

if exist "%VBS%" (
    wscript //B "%VBS%" %*
    exit /b %ERRORLEVEL%
)

if not exist "%GUI%" (
    echo Nao encontrei gui\EasyRomsToOPL.GUI.ps1
    echo Rode este arquivo de dentro da pasta do projeto.
    pause
    exit /b 1
)

start "" powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%GUI%" %*
exit /b 0
