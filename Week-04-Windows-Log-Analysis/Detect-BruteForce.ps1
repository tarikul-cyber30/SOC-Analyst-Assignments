# Detect-BruteForce.ps1
# Detects potential brute-force attacks from Windows Security Event ID 4625

$FailureThreshold = 5
$TimeWindow = (Get-Date).AddHours(-1)

$FailedLogons = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    ID        = 4625
    StartTime = $TimeWindow
} -ErrorAction SilentlyContinue | ForEach-Object {
    [PSCustomObject]@{
        TimeCreated = $_.TimeCreated
        SourceIP    = $_.Properties[19].Value
        TargetUser  = $_.Properties[5].Value
        LogonType   = $_.Properties[8].Value
    }
}

$SuspiciousIPs = $FailedLogons |
    Where-Object { $_.SourceIP -ne '-' -and $_.SourceIP -ne '' } |
    Group-Object SourceIP |
    Where-Object { $_.Count -ge $FailureThreshold } |
    Sort-Object Count -Descending

Write-Host "`n=== POTENTIAL BRUTE-FORCE ATTACKS DETECTED ===" -ForegroundColor Red
Write-Host "Time Window: Last 1 hour | Threshold: $FailureThreshold failed attempts`n" -ForegroundColor Yellow

foreach ($IP in $SuspiciousIPs) {
    Write-Host "Source IP: $($IP.Name) | Failed Attempts: $($IP.Count)" -ForegroundColor Red
    $IP.Group | Select-Object -ExpandProperty TargetUser -Unique | ForEach-Object {
        Write-Host "  - Targeted User: $_" -ForegroundColor Yellow
    }
}
