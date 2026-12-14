Import-Module ActiveDirectory

Get-ADDomain

Get-ADOrganizationalUnit -Filter * |
Select-Object Name, DistinguishedName

$ITOU = Get-ADOrganizationalUnit -Filter 'Name -eq "IT"' |
Select-Object -First 1 -ExpandProperty DistinguishedName

$ITOU


$Password = Read-Host "Enter a temporary password" -AsSecureString

New-ADUser `
-Name "Jordan Bennett" `
-GivenName "Jordan" `
-Surname "Bennett" `
-SamAccountName "jordan.bennett" `
-UserPrincipalName "jordan.bennett@nwtc.local" `
-Department "IT" `
-Title "Systems Technician" `
-EmailAddress "jordan.bennett@nwtc.local" `
-Path $ITOU `
-AccountPassword $Password `
-Enabled $true

Get-ADUser -Identity "jordan.bennett" `
-Properties Department, Title, EmailAddress, Enabled |
Format-List Name, SamAccountName, Department, Title, EmailAddress, Enabled, DistinguishedName

Import-Module ActiveDirectory

$Users = Get-ADUser -Filter * `
-Properties Department, EmailAddress, OfficePhone, GivenName, Surname

$Results = foreach ($User in $Users) {

    $OU = ($User.DistinguishedName -split ",", 2)[1]

    [PSCustomObject]@{
        Username = $User.SamAccountName
        Department = $User.Department
        Email = $User.EmailAddress
        Phone = $User.OfficePhone
        Location = $OU
    }
}

$Results |
Where-Object {
    -not $_.Department -or
    -not $_.Email -or
    -not $_.Phone
} |
Export-Csv "C:\LM4\missing-info-review.csv" -NoTypeInformation

cd C:\LM4

.\review-missing-info.ps1

Set-ADUser -Identity "USERNAME" `
-Department "IT" `
-EmailAddress "firstname.lastname@nwtc.local" `
-OfficePhone "920-555-5555" `
-WhatIf

Get-ADUser -Filter * -Properties Department |
Where-Object {
    $_.Department -in @("Unknown", "ITT", "Finanace")
} |
Select-Object Name, SamAccountName, Department, DistinguishedName

Get-ADUser -Filter 'Department -eq "ITT"' |
Set-ADUser -Department "IT" -WhatIf

Get-ADUser -Filter * -Properties Department |
Where-Object {
    $_.Department -in @("Unknown", "ITT", "Finanace")
} |
Select-Object Name, Department

Import-Module ActiveDirectory

Get-ADUser -Filter * -Properties Department, Enabled |
Select-Object Name, Department, Enabled |
Export-Csv -Path "C:\LM4\lm4-user-accounts.csv" -NoTypeInformation

Write-Host "User account report created successfully."
