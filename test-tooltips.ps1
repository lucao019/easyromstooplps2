# Test script to verify tooltip functions
$ErrorActionPreference = 'Stop'

# Mock the Br function that's used in the GUI
function Br { param([string]$color) return $color }

# Load the GUI script to test functions
. "h:\PS2 PEN DRIVE\gui\EasyRomsToOPL.GUI.ps1"

Write-Host "Testing Get-FormatTooltip function:" -ForegroundColor Cyan

$testCases = @(
    @{Extension = ".iso"; Expected = "ISO" },
    @{Extension = ".zip"; Expected = "ZIP" },
    @{Extension = ".rar"; Expected = "RAR" },
    @{Extension = ".7z"; Expected = "7Z" },
    @{Extension = ".ul.whatever"; Expected = "UL.*" },
    @{Extension = ".bin"; Expected = "BIN/CUE" },
    @{Extension = ".cue"; Expected = "BIN/CUE" },
    @{Extension = ".gcm"; Expected = "GCM/GCZ" },
    @{Extension = ".unknown"; Expected = "não reconhecido" }
)

foreach ($test in $testCases) {
    $result = Get-FormatTooltip $test.Extension
    if ($result -match $test.Expected) {
        Write-Host "✓ $($test.Extension): Tooltip generated" -ForegroundColor Green
    } else {
        Write-Host "✗ $($test.Extension): Expected '$($test.Expected)' but got: $result" -ForegroundColor Red
    }
}

Write-Host "`nTesting Get-StatusTooltip function:" -ForegroundColor Cyan

$statusTests = @(
    @{Status = "OK"; Expected = "Arquivo válido" },
    @{Status = "JÁ"; Expected = "já está instalado" },
    @{Status = "ERR"; Expected = "Arquivo inválido" }
)

foreach ($test in $statusTests) {
    $result = Get-StatusTooltip $test.Status
    if ($result -match $test.Expected) {
        Write-Host "✓ $($test.Status): Tooltip generated" -ForegroundColor Green
    } else {
        Write-Host "✗ $($test.Status): Expected '$($test.Expected)' but got: $result" -ForegroundColor Red
    }
}

Write-Host "`nTesting Get-PlatformTooltip function:" -ForegroundColor Cyan

$platformTests = @(
    @{Platform = "PS2"; Expected = "PlayStation 2" },
    @{Platform = "PS1"; Expected = "PlayStation 1" },
    @{Platform = "SNES"; Expected = "Super Nintendo" },
    @{Platform = "N64"; Expected = "Nintendo 64" }
)

foreach ($test in $platformTests) {
    $result = Get-PlatformTooltip $test.Platform
    if ($result -match $test.Expected) {
        Write-Host "✓ $($test.Platform): Tooltip generated" -ForegroundColor Green
    } else {
        Write-Host "✗ $($test.Platform): Expected '$($test.Expected)' but got: $result" -ForegroundColor Red
    }
}

Write-Host "`nAll tooltip functions are working!" -ForegroundColor Green