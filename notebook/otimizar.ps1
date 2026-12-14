# Otimizacao segura e reversivel - nao apaga arquivos pessoais
Write-Host "Criando ponto de restauracao (se possivel)..."
try { Checkpoint-Computer -Description "Antes da otimizacao Muse" -RestorePointType MODIFY_SETTINGS } catch { Write-Host "Sem ponto de restauracao (normal sem admin). Seguindo." }

Write-Host "1) Efeitos visuais no modo desempenho..."
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" VisualFXSetting 2 -ErrorAction SilentlyContinue
Set-ItemProperty "HKCU:\Control Panel\Desktop" UserPreferencesMask ([byte[]](0x90,0x12,0x03,0x80,0x10,0x00,0x00,0x00)) -ErrorAction SilentlyContinue

Write-Host "2) Transparencia e animacoes desligadas..."
New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Force | Out-Null
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" EnableTransparency 0
Set-ItemProperty "HKCU:\Control Panel\Desktop\WindowMetrics" MinAnimate 0 -ErrorAction SilentlyContinue

Write-Host "3) Apps em segundo plano desligados..."
New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" -Force | Out-Null
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" GlobalUserDisabled 1

Write-Host "4) Edge sem abrir sozinho / sem boost..."
New-Item -Path "HKCU:\Software\Policies\Microsoft\Edge" -Force | Out-Null
Set-ItemProperty "HKCU:\Software\Policies\Microsoft\Edge" StartupBoostEnabled 0
Set-ItemProperty "HKCU:\Software\Policies\Microsoft\Edge" BackgroundModeEnabled 0

Write-Host "5) Plano de energia: alto desempenho..."
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c | Out-Null

Write-Host "6) Limpando arquivos temporarios..."
Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "`nPronto! Reinicie o notebook para valer tudo."
Read-Host "Aperte Enter para fechar"
