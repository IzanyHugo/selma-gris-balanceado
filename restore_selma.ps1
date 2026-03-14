# ============================================
# SELMA - Restore
# Restaura backups exportados al Escritorio
# ============================================

$files = @(
    "$env:USERPROFILE\Desktop\selma_colors_backup.reg",
    "$env:USERPROFILE\Desktop\selma_personalize_backup.reg",
    "$env:USERPROFILE\Desktop\selma_accent_backup.reg",
    "$env:USERPROFILE\Desktop\selma_dwm_backup.reg"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Start-Process reg.exe -ArgumentList "import `"$file`"" -Wait -NoNewWindow
        Write-Host "Restaurado: $file"
    } else {
        Write-Host "No encontrado: $file"
    }
}

RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters
Stop-Process -Name explorer -Force
Start-Process explorer

Write-Host ""
Write-Host "Restauración completada."
