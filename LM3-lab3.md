# LM3 Lab: Active Directory Auditing and Reporting

## Task 2: Active Directory Cmdlets

User cmdlet: Get-ADUser
Used to retrieve information about Active Directory users.

Group cmdlet: Get-ADGroup
Used to retrieve information about Active Directory groups.

Computer cmdlet: Get-ADComputer
Used to retrieve information about domain computers.

Organizational Unit cmdlet: Get-ADOrganizationalUnit
Used to retrieve information about organizational units.


## Task 3: Investigate User Accounts

Total number of users: [Enter your actual count]

Three useful properties:

1. Enabled
   Shows whether a user account is active.
   Example value: [Enter actual value]

2. Department
   Shows the department assigned to the user.
   Example value: [Enter actual value]

3. EmailAddress
   Shows the user's email address.
   Example value: [Enter actual value]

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
