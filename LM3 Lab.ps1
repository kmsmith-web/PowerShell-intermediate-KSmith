# Find disabled Active Directory users

$DisabledUsers = Get-ADUser -Filter 'Enabled -eq $false' `
    -Properties EmailAddress, Department `
    -Server $DC `
    -Credential $Cred

$DisabledUsers |
    Select-Object Name, SamAccountName, Enabled, EmailAddress, Department |
    Export-Csv -Path ".\disabled-users.csv" -NoTypeInformation

Write-Host "Disabled accounts found: $($DisabledUsers.Count)"

# Find Active Directory users with missing information

$Users = Get-ADUser -Filter * `
    -Properties Department, EmailAddress, OfficePhone `
    -Server $DC `
    -Credential $Cred

$IncompleteUsers = $Users | Where-Object {
    [string]::IsNullOrWhiteSpace($_.Department) -or
    [string]::IsNullOrWhiteSpace($_.EmailAddress) -or
    [string]::IsNullOrWhiteSpace($_.OfficePhone)
}

$IncompleteUsers |
    Select-Object Name, SamAccountName, Department, EmailAddress, OfficePhone |
    Export-Csv -Path ".\incomplete-users.csv" -NoTypeInformation

Write-Host "Incomplete accounts: $($IncompleteUsers.Count)"

# Active Directory computer inventory

$Computers = Get-ADComputer -Filter * `
    -Properties OperatingSystem, DistinguishedName `
    -Server $DC `
    -Credential $Cred

$Computers |
    Select-Object Name, OperatingSystem,
        @{Name="Location";Expression={
            ($_.DistinguishedName -split ',',2)[1]
        }} |
    Export-Csv -Path ".\computer-inventory.csv" -NoTypeInformation

$Servers = @($Computers | Where-Object {
    $_.OperatingSystem -like "*Server*"
})

$Workstations = @($Computers | Where-Object {
    $_.OperatingSystem -match "Windows (10|11)"
})

Write-Host "Total computers: $($Computers.Count)"
Write-Host "Servers: $($Servers.Count)"
Write-Host "Workstations: $($Workstations.Count)"
