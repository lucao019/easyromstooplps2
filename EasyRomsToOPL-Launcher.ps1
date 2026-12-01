<#
.SYNOPSIS
    Launcher do EasyRomsToOPL que esconde completamente o console.

.DESCRIPTION
    Este script inicia a GUI do PowerShell sem mostrar console.
    Pode ser executado diretamente ou por um atalho.

    Funciona criando um novo processo PowerShell com window style escondido,
    ao invés de depender do cmd.exe que pode aparecer brevemente.

.EXAMPLE
    .\EasyRomsToOPL-Launcher.ps1

.EXAMPLE
    .\EasyRomsToOPL-Launcher.ps1 -Drive F
#>
[CmdletBinding()]
param(
    [string[]]$Iso,
    [string]$Drive
)

# Obter caminho absoluto deste script
$scriptPath = $PSScriptRoot
if (-not $scriptPath) {
    $scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Definition
}

# Caminho para o script da GUI
$guiScript = Join-Path $scriptPath "gui\EasyRomsToOPL.GUI.ps1"

# Verificar se existe
if (-not (Test-Path -LiteralPath $guiScript)) {
    Write-Host "Nao encontrei gui\EasyRomsToOPL.GUI.ps1" -ForegroundColor Red
    Write-Host "Rode este arquivo de dentro da pasta do projeto." -ForegroundColor Red
    Start-Sleep -Seconds 3
    exit 1
}

# Construir argumentos para passar para a GUI
$arguments = @()

# Adicionar parâmetro Drive se fornecido
if ($Drive) {
    $arguments += "-Drive"
    $arguments += $Drive
}

# Adicionar parâmetros Iso se fornecidos
if ($Iso -and $Iso.Count -gt 0) {
    $arguments += "-Iso"
    $arguments += $Iso
}

# Construir string de argumentos para PowerShell
$psArgs = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$guiScript`""
if ($arguments.Count -gt 0) {
    $psArgs += " " + ($arguments -join " ")
}

# Iniciar PowerShell sem mostrar console
try {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "powershell.exe"
    $psi.Arguments = $psArgs
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $false
    $psi.RedirectStandardError = $false
    
    $process = [System.Diagnostics.Process]::Start($psi)
    
    # Esperar um pouco para garantir que iniciou (não bloquear indefinidamente)
    Start-Sleep -Milliseconds 100
    
    # Sair sem mostrar console
    exit 0
}
catch {
    Write-Host "Erro ao iniciar a GUI: $_" -ForegroundColor Red
    Start-Sleep -Seconds 5
    exit 1
}
