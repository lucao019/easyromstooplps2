@echo off
rem ---------------------------------------------------------------------------
rem  EasyRomsToOPL Launcher - múltiplas opções para esconder console
rem ---------------------------------------------------------------------------
setlocal
set "VBS_LAUNCHER=%~dp0EasyRomsToOPL-Launcher.vbs"
set "PS_LAUNCHER=%~dp0EasyRomsToOPL-Launcher.ps1"
set "GUI_SCRIPT=%~dp0gui\EasyRomsToOPL.GUI.ps1"

rem Método 1: VBScript (melhor para esconder completamente)
if exist "%VBS_LAUNCHER%" (
    cscript //NoLogo //B "%VBS_LAUNCHER%" %*
    exit /b %ERRORLEVEL%
)

rem Método 2: PowerShell launcher (bom para manter compatibilidade)
if exist "%PS_LAUNCHER%" (
    rem Executar PowerShell sem criar novo processo cmd
    powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "& {Start-Process powershell.exe -ArgumentList '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%PS_LAUNCHER%\" %*' -WindowStyle Hidden}"
    exit /b 0
)

rem Método 3: Direto para GUI (fallback)
if not exist "%GUI_SCRIPT%" (
    echo Nao encontrei gui\EasyRomsToOPL.GUI.ps1
    echo Rode este arquivo de dentro da pasta do projeto.
    pause
    exit /b 1
)

rem Método antigo (pode mostrar cmd brevemente)
start "" powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%GUI_SCRIPT%" %*
exit /b 0