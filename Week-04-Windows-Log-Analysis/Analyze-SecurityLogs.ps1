# Analyze-SecurityLogs.ps1
# Comprehensive Windows Security Event Log Analysis Script

param(
    [int]$Hours = 24
)

$StartTime = (Get-Date).AddHours(-$Hours)

Write-Host "`n=== Windows Security Log Analysis (Last $Hours hrs) ===" -ForegroundColor Cyan

$Failed = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    ID        = 4625
    StartTime = $StartTime
} -ErrorAction SilentlyContinue

Write-Host "Total Failed Logons (4625): $($Failed.Count)" -ForegroundColor Yellow

if ($Failed) {
    $Failed | ForEach-Object { $_.Properties[5].Value } |
        Where-Object { $_ -ne '-' -and $_ -ne '' } |
        Group-Object |
        Sort-Object Count -Descending |
        Select-Object -First 5 Name, Count |
        Format-Table -AutoSize
}

$Success = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    ID        = 4624
    StartTime = $StartTime
} -ErrorAction SilentlyContinue

Write-Host "Total Successful Logons (4624): $($Success.Count)" -ForegroundColor Green

$Priv = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    ID        = 4672, 4648
    StartTime = $StartTime
} -ErrorAction SilentlyContinue

Write-Host "Privilege/Explicit Cred Events (4672/4648): $($Priv.Count)" -ForegroundColor Magenta
