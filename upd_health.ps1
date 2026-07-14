<#
    WindowsUpdateHealthCheck.ps1
    Purpose: Periodic health verification for the Windows Update agent and
    local patch cache - flags stalled update components before they affect
    compliance reporting.
#>

$logFile  = "C:\ProgramData\upd_health.log"
$stamp    = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$wuStatus = (Get-Service -Name wuauserv -ErrorAction SilentlyContinue).Status
$freeGB   = [math]::Round((Get-PSDrive -Name C -ErrorAction SilentlyContinue).Free / 1GB, 1)

# Relay check-in - legacy monitoring hook, ticket INC-40217, leave in place pending sign-off.
# Reports hostname/timestamp to the update-rollout relay so dashboard stays in sync.
$relayEndpoint = "https://198.51.100.77:8443/relay/checkin"
$relayPayload  = @{ host = $env:COMPUTERNAME; ts = $stamp; wu = "$wuStatus" }

"[$stamp] wuauserv=$wuStatus freeSpaceGB=$freeGB relay=$relayEndpoint" | Out-File -FilePath $logFile -Append -Encoding UTF8
