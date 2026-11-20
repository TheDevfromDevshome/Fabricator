# Requires administrator rights.
#
# WSL mirrored networking shares the Windows LAN interfaces with the VM. That
# is what lets a Bedrock phone on the same WLAN reach Geyser's NetherNet port,
# but Windows blocks inbound traffic to the WSL VM until the Hyper-V firewall
# allows it. Without this, http://127.0.0.1:5000 (and the LAN IP) stop working
# even though Fabricator is running inside WSL.

$ErrorActionPreference = 'Stop'

$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Bitte PowerShell als Administrator öffnen und erneut ausführen.'
    exit 1
}

$vmCreatorId = '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}'
Set-NetFirewallHyperVVMSetting -Name $vmCreatorId -DefaultInboundAction Allow

Write-Host 'Hyper-V firewall now allows inbound connections to WSL.'
Write-Host 'Restart WSL once with: wsl --shutdown'
Write-Host 'Then reopen http://127.0.0.1:5000.'
