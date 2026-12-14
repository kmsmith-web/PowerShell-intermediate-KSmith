# LM5 Lab: Bulk Active Directory Administration

## Task 1: Review Employee Data

Employee count:
[Enter actual count]

CSV columns:
[List the columns from the file]

Departments identified:
[List the departments]

PowerShell commands used:

Import-Csv
Format-Table
Get-Member
Group-Object

## Task 2: Create User Accounts

Number of accounts created:
[Actual number]

Commands used:
Import-Csv
New-ADUser
Get-ADUser

Errors encountered:
[Describe any errors or write None]

## Task 3: Assign Group Memberships

Groups used:
IT_Users
HR_Users
Finance_Users

Number of users assigned:
[Actual number]

Commands used:
Import-Csv
Get-ADGroup
Add-ADGroupMember
Get-ADGroupMember

## Task 4: Update Existing Accounts

Number of users updated:
[Actual number]

Fields modified:
Department
Title
OfficePhone

Commands used:
Import-Csv
Get-ADUser
Set-ADUser

## Task 6: Reusable Provisioning Script

Script name:
import-newemployees.ps1

Purpose:
The script automates the process of importing
employee information, creating Active Directory
accounts, and assigning security groups.

Commands included:
Import-Csv
New-ADUser
Get-ADUser
Get-ADOrganizationalUnit
Add-ADGroupMember

Potential future improvements:
I could add better error handling, logging,
duplicate account checks, and validation
to make the script more reliable.

# LM5 Bulk Active Directory Administration Summary

**Kimberly Smith**  
**PowerShell Intermediate – Learning Module 5**

## 1. Accounts Created

During this lab, I learned how to use PowerShell and CSV files to create multiple Active Directory user accounts. Instead of entering each employee manually, I practiced using the Import-Csv and New-ADUser commands to automate the process.

I also learned how to assign temporary passwords, enable accounts, and place users into the correct organizational units based on their departments.

## 2. Accounts Modified

I practiced updating existing Active Directory accounts using information from a CSV file. The information included department names, job titles, and office phone numbers.

This helped me understand how PowerShell can make it easier to keep employee information accurate and organized.

## 3. Groups Assigned

I learned how to assign users to security groups based on their departments.

The groups used in this lab included IT_Users, HR_Users, and Finance_Users.

This helped me understand how security groups are used to manage employee access and permissions within an organization.

## 4. Automation Benefits

One of the biggest benefits of using PowerShell is that it saves time when managing multiple accounts. Instead of creating or updating employees one at a time, administrators can use scripts to complete repetitive tasks more efficiently.

Automation can also help reduce mistakes and keep information consistent.

Overall, this lab helped me understand how PowerShell and CSV files work together to make Active Directory administration easier. These are valuable skills that I can use in my future IT career.


