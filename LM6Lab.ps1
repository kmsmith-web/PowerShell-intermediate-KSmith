New-Item -Path "C:\LM6" -ItemType Directory -Force

Set-Location C:\LM6

Get-Service

(Get-Service).Count

(Get-Service | Where-Object {$_.Status -eq "Running"}).Count

(Get-Service | Where-Object {$_.Status -eq "Stopped"}).Count

Get-Service | Select-Object -First 5 Name, DisplayName, Status

Get-Process

Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 5 Name, CPU

Get-Process |
Sort-Object WorkingSet64 -Descending |
Select-Object -First 5 Name,
@{Name="MemoryMB";Expression={[math]::Round($_.WorkingSet64 / 1MB,2)}}

Get-WinEvent -FilterHashtable @{
    LogName = "System"
    Level = 2
} -MaxEvents 5 |
Select-Object TimeCreated, Id, LevelDisplayName, Message |
Format-List

Get-WinEvent -FilterHashtable @{
    LogName = "System"
    Level = 3
} -MaxEvents 5 |
Select-Object TimeCreated, Id, LevelDisplayName, Message |
Format-List

Get-ScheduledTask

Get-ScheduledTask |
Select-Object -First 3 TaskName, TaskPath, State

Get-Service |
Select-Object Name, Status, StartType |
Export-Csv -Path "C:\LM6\services.csv" -NoTypeInformation

Import-Csv "C:\LM6\services.csv" |
Select-Object -First 5 |
Format-Table

<#
.SYNOPSIS
Windows Health Audit

.DESCRIPTION
Collects Windows service, process,
event log, and scheduled task information.

.AUTHOR
Kimberly Smith

.NOTES
PowerShell Intermediate - LM6
#>

# Set the report location
$ReportPath = "C:\LM6\windows-health-check.txt"

# Create report header
$Report = @()

$Report += "WINDOWS HEALTH AUDIT"
$Report += "=============================="
$Report += "Report run on: $(Get-Date)"
$Report += "Computer Name: $env:COMPUTERNAME"
$Report += ""

# SERVICES
$Report += "SERVICES"
$Report += "=============================="

$Services = Get-Service

$Report += "Total Services: $($Services.Count)"
$Report += "Running Services: $(($Services | Where-Object Status -eq Running).Count)"
$Report += "Stopped Services: $(($Services | Where-Object Status -eq Stopped).Count)"

$Report += (
    $Services |
    Select-Object Status, Name, DisplayName |
    Format-Table -AutoSize |
    Out-String -Width 240
)

# PROCESSES
$Report += "PROCESSES - CPU DESCENDING"
$Report += "=============================="

$Processes = Get-Process |
Sort-Object CPU -Descending

$Report += (
    $Processes |
    Select-Object Name, CPU,
    @{Name="MemoryMB";Expression={[math]::Round($_.WorkingSet64 / 1MB,2)}} |
    Format-Table -AutoSize |
    Out-String -Width 240
)

# SYSTEM EVENT LOG ERRORS
$Report += "SYSTEM EVENT LOG - RECENT 5 ERRORS"
$Report += "=============================="

$Errors = @(
    Get-WinEvent -FilterHashtable @{
        LogName = "System"
        Level = 2
    } -MaxEvents 5 -ErrorAction SilentlyContinue
)

if ($Errors.Count -gt 0) {
    $Report += (
        $Errors |
        Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, Message |
        Format-List |
        Out-String -Width 240
    )
}
else {
    $Report += "No matching error events found."
}

# SYSTEM EVENT LOG WARNINGS
$Report += "SYSTEM EVENT LOG - RECENT 5 WARNINGS"
$Report += "=============================="

$Warnings = @(
    Get-WinEvent -FilterHashtable @{
        LogName = "System"
        Level = 3
    } -MaxEvents 5 -ErrorAction SilentlyContinue
)

if ($Warnings.Count -gt 0) {
    $Report += (
        $Warnings |
        Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, Message |
        Format-List |
        Out-String -Width 240
    )
}
else {
    $Report += "No matching warning events found."
}

# SCHEDULED TASKS
$Report += "READY SCHEDULED TASKS"
$Report += "=============================="

$ReadyTasks = @(
    Get-ScheduledTask |
    Where-Object State -eq "Ready"
)

$Report += "Ready Task Count: $($ReadyTasks.Count)"

$Report += (
    $ReadyTasks |
    Select-Object TaskPath, TaskName, State |
    Format-Table -AutoSize |
    Out-String -Width 240
)

# SAVE REPORT
$Report | Out-File -FilePath $ReportPath -Encoding utf8

Write-Host "Windows health report created:"
Write-Host $ReportPath

Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned


