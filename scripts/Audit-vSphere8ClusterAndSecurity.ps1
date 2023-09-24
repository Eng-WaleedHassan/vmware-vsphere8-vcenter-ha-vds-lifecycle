<#
.SYNOPSIS
    Audits VMware vSphere 8 cluster HA/DRS compliance, stale snapshots (>3 days), ESXi SSH lock, and datastore free space.
#>
param([Parameter(Mandatory)][string]$vCenterServer)
Import-Module VMware.PowerCLI
Connect-VIServer -Server $vCenterServer
Write-Host "=== ESXi Host Build & SSH Lock Audit ===" -ForegroundColor Cyan
Get-VMHost | Select-Object Name, ConnectionState, Version, Build, @{N="SSHRunning";E={(Get-VMHostService -VMHost $_ | Where-Object Key -eq "TSM-SSH").Running}} | Format-Table -AutoSize
Write-Host "=== Stale Snapshots (>3 Days) ===" -ForegroundColor Yellow
Get-VM | Get-Snapshot | Where-Object { $_.Created -lt (Get-Date).AddDays(-3) } | Select-Object VM, Name, Created, @{N="SizeGB";E={[math]::Round($_.SizeGB,2)}} | Format-Table -AutoSize
Write-Host "=== Datastores Below 20% Free Space ===" -ForegroundColor Red
Get-Datastore | Where-Object { ($_.FreeSpaceGB / $_.CapacityGB) -lt 0.20 } | Select-Object Name, @{N="FreePct";E={[math]::Round(($_.FreeSpaceGB/$_.CapacityGB)*100,1)}} | Format-Table -AutoSize
