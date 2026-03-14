# ============================================
# SELMA - Gris Balanceado
# Tema oscuro en escalas de grises fríos
# Diseñado para reducir fatiga visual
# ============================================

# Backup rápido
reg export "HKCU\Control Panel\Colors" "$env:USERPROFILE\Desktop\selma_colors_backup.reg" /y
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" "$env:USERPROFILE\Desktop\selma_personalize_backup.reg" /y
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent" "$env:USERPROFILE\Desktop\selma_accent_backup.reg" /y
reg export "HKCU\Software\Microsoft\Windows\DWM" "$env:USERPROFILE\Desktop\selma_dwm_backup.reg" /y

# Modo oscuro base
New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name AppsUseLightTheme -Type DWord -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name SystemUsesLightTheme -Type DWord -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name EnableTransparency -Type DWord -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name ColorPrevalence -Type DWord -Value 1

# Acento gris neutro
New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent" -Name AccentColorMenu -Type DWord -Value 4286611584
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent" -Name StartColorMenu -Type DWord -Value 4286611584

# Paleta gris fría equilibrada
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name Background       -Value "38 38 40"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name Window           -Value "42 42 44"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name WindowText       -Value "222 222 218"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name ButtonFace       -Value "52 52 54"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name ButtonText       -Value "224 224 220"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name GrayText         -Value "150 150 148"

# Bordes suaves
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name ActiveBorder     -Value "96 96 98"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name InactiveBorder   -Value "78 78 80"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name WindowFrame      -Value "108 108 110"

# Sombras y relieve discretos
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name ButtonShadow     -Value "70 70 72"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name ButtonHilight    -Value "120 120 122"

# Selección neutra
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name Hilight          -Value "112 112 114"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name HilightText      -Value "235 235 232"
Set-ItemProperty -Path "HKCU:\Control Panel\Colors" -Name HotTrackingColor -Value "170 170 168"

# DWM / bordes de ventana
New-Item -Path "HKCU:\Software\Microsoft\Windows\DWM" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\DWM" -Name ColorPrevalence -Type DWord -Value 1

# Aplicar cambios
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters
Stop-Process -Name explorer -Force
Start-Process explorer

Write-Host ""
Write-Host "SELMA - Gris Balanceado aplicado."
Write-Host "Si algún detalle no cambia del todo, cierra sesión y vuelve a entrar."
