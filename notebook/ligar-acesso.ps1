# Liga o acesso seguro do Muse ao notebook (SSH + chave)
# Rode como Administrador: botao direito > Executar como administrador
$chave = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE+4mjoK6VM919R9zm0QFr1esPwwNIRZhcZT8/QyVbj9 hatch"
Write-Host "Instalando servidor SSH do Windows..."
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
Start-Service sshd
Set-Service -Name sshd -StartupType Automatic
if (-not (Get-NetFirewallRule -Name "OpenSSH-Server-In-TCP" -ErrorAction SilentlyContinue)) {
  New-NetFirewallRule -Name "OpenSSH-Server-In-TCP" -DisplayName "OpenSSH Server" -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22
}
$arquivo = "$env:ProgramData\ssh\administrators_authorized_keys"
Add-Content -Path $arquivo -Value $chave
icacls $arquivo /inheritance:r /grant "Administradores:F" /grant "SYSTEM:F" | Out-Null
Write-Host "`nPronto! Usuario: $env:USERNAME"
Write-Host "Agora instale o Tailscale, entre com sua conta e mande foto com o IP 100.x dele."
Read-Host "Aperte Enter para fechar"
