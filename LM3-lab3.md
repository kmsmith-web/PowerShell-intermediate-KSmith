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

# Active Directory Security Audit Summary

## Finding 1: Disabled User Accounts

**Issue Found:**

During my Active Directory audit, I looked for disabled user accounts. Disabled accounts can belong to employees who have left the organization or no longer need access. Keeping unnecessary accounts in Active Directory can make account management more difficult and create security concerns if accounts are accidentally reactivated.

**Evidence:**

I used the `Get-ADUser` PowerShell command to search for disabled accounts and created a CSV report named `disabled-users.csv`. This report helps administrators identify accounts that need to be reviewed.

## Finding 2: Missing User Information

**Issue Found:**

Another issue I investigated was user accounts with missing information, such as department names, email addresses, and office phone numbers. Missing information can make it harder for administrators to identify users, organize accounts, and maintain accurate records.

**Evidence:**

I used PowerShell to search for accounts with missing information and exported the results into a CSV file named `incomplete-users.csv`. This report helps identify which accounts need their information updated.

## Recommendation

I recommend that administrators regularly review Active Directory user accounts to improve security and organization. Disabled accounts should be checked to determine whether they are still needed. Accounts with missing information should also be updated to keep records accurate.

Administrators should also review security group memberships to make sure users only have access to the resources they need.

Using PowerShell to generate regular reports can make these tasks easier and help identify potential security problems before they become serious.

## Conclusion

This lab helped me better understand how PowerShell can be used to audit and manage Active Directory. I learned how to search for user accounts, identify missing information, review security groups, and create CSV reports. These skills are important because they help system administrators keep their networks organized, secure, and easier to manage.
