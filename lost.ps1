# LOST ENGINE - WEB LAUNCHER
$Host.UI.RawUI.WindowTitle = "LOST ENGINE - ULTRA PERFORMANCE"
Clear-Host
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "      LOST ENGINE: O DESPERTAR DO SEU PC | 2025 EDITION" 
Write-Host "============================================================" -ForegroundColor Cyan

function Menu {
    Write-Host "`n[1] DEEP CLEAN  [2] NETWORK  [3] ZERO DELAY  [4] POWER  [5] SAIR" -ForegroundColor White
    $opt = Read-Host "`nEscolha uma opcao"
    return $opt
}

do {
    $choice = Menu
    if ($choice -eq '1') { Write-Host "Limpando..."; Remove-Item -Path $env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue; Write-Host "Pronto!" -ForegroundColor Green }
    if ($choice -eq '2') { Write-Host "Otimizando Rede..."; ipconfig /flushdns; netsh int ip reset; Write-Host "Pronto!" -ForegroundColor Green }
    if ($choice -eq '3') { Write-Host "Reduzindo Lag..."; Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseSpeed' -Value '0'; Write-Host "Pronto!" -ForegroundColor Green }
    if ($choice -eq '4') { Write-Host "Ativando Energia..."; powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61; Write-Host "Pronto!" -ForegroundColor Green }
} while ($choice -ne '5')
