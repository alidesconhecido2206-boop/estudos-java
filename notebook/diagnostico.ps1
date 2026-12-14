# Diagnostico do notebook - SOMENTE LEITURA, nao muda nada
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$ramTotal = [math]::Round($os.TotalVisibleMemorySize/1MB,1)
$ramLivre = [math]::Round($os.FreePhysicalMemory/1MB,1)
Write-Host "=== NOTEBOOK ==="
Write-Host "Windows: $($os.Caption) $($os.Version)"
Write-Host "Processador: $($cpu.Name)"
Write-Host "RAM total: $ramTotal GB | livre agora: $ramLivre GB"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
  Write-Host "Disco $($_.DeviceID) total $([math]::Round($_.Size/1GB)) GB | livre $([math]::Round($_.FreeSpace/1GB)) GB"
}
Write-Host "`n=== PROGRAMAS QUE ABREM SOZINHOS ==="
Get-CimInstance Win32_StartupCommand | Select-Object Name, Command | Format-Table -AutoSize
Write-Host "`n=== MAIS PESADOS AGORA (memoria) ==="
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 10 Name, @{n='MB';e={[math]::Round($_.WorkingSet/1MB)}} | Format-Table -AutoSize
Write-Host "Pronto. Tire uma foto desta tela e mande para o Muse."
Read-Host "Aperte Enter para fechar"
