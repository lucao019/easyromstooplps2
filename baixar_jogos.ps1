# Script para baixar jogos de PS2
# Execute este script no PowerShell como Administrador

$jogos = @(
    @{Nome = "Resident Evil 4 Dublado"; Url = "https://romsfun.com/roms/playstation-2/resident-evil-4-dublado-portugues.html"},
    @{Nome = "PES 2013"; Url = "https://romsfun.com/roms/playstation-2/pes-2013-pro-evolution-soccer-3.html"},
    @{Nome = "Guitar Hero III"; Url = "https://romsfun.com/roms/playstation-2/guitar-hero-iii-legends-of-rock-3.html"},
    @{Nome = "Call of Duty 3"; Url = "https://romsfun.com/roms/playstation-2/call-of-duty-3.html"},
    @{Nome = "Mortal Kombat Armageddon"; Url = "https://romsfun.com/roms/playstation-2/mortal-kombat-armageddon-id2.html"},
    @{Nome = "Crash Bandicoot Wrath of Cortex"; Url = "https://romsfun.com/roms/playstation-2/crash-bandicoot-the-wrath-of-cortex-53877.html"},
    @{Nome = "Dragon Ball Z Budokai 3"; Url = "https://romsfun.com/roms/playstation-2/dragonball-z-budokai-3.html"},
    @{Nome = "eFootball 2026"; Url = "https://romsfun.com/roms/playstation-2/efootball-2026.html"},
    @{Nome = "Bully"; Url = "https://romsfun.com/roms/playstation-2/bully.html"},
    @{Nome = "Naruto Ultimate Ninja 5"; Url = "https://romsfun.com/roms/playstation-2/naruto-shippuden-ultimate-ninja-5.html"},
    @{Nome = "Mortal Kombat Shaolin Monks"; Url = "https://romsfun.com/roms/playstation-2/mortal-kombat-shaolin-monks-ps2-2.html"},
    @{Nome = "Need for Speed Most Wanted"; Url = "https://romsfun.com/roms/playstation-2/need-for-speed-most-wanted-and-black-edition.html"}
)

$pastaDownloads = "H:\PS2 PEN DRIVE\Jogos PS2"

# Criar pasta se não existir
if (-not (Test-Path $pastaDownloads)) {
    New-Item -ItemType Directory -Path $pastaDownloads | Out-Null
    Write-Host "Pasta criada: $pastaDownloads" -ForegroundColor Green
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "ABRINDO PÁGINAS PARA DOWNLOAD MANUAL" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Este script vai abrir cada página no navegador." -ForegroundColor Yellow
Write-Host "Você precisará clicar no botao de download em cada pagina.`n" -ForegroundColor Yellow

$continuar = Read-Host "Deseja continuar? (S/N)"

if ($continuar -ne "S" -and $continuar -ne "s") {
    Write-Host "Operacao cancelada." -ForegroundColor Red
    exit
}

foreach ($jogo in $jogos) {
    Write-Host "`n[$($jogos.IndexOf($jogo) + 1)/$($jogos.Count)] Abrindo: $($jogo.Nome)" -ForegroundColor White
    Write-Host "URL: $($jogo.Url)" -ForegroundColor Gray
    
    Start-Process $jogo.Url
    
    # Aguardar um pouco entre aberturas
    Start-Sleep -Seconds 2
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "Todas as paginas foram abertas!" -ForegroundColor Green
Write-Host "Salve os downloads em: $pastaDownloads" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green

Write-Host "DICA: Use um gerenciador de downloads como Free Download Manager" -ForegroundColor Yellow
Write-Host "para acelerar e organizar melhor os downloads.`n" -ForegroundColor Yellow
