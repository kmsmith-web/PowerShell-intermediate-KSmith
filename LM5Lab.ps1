Import-Module ActiveDirectory

$Employees = Import-Csv "C:\LM5\new-employees.csv"

$Password = Read-Host "Enter temporary password" -AsSecureString

foreach ($Employee in $Employees) {

    $FirstName = $Employee.FirstName
    $LastName = $Employee.LastName
    $Department = $Employee.Department

    $Username = (
        "$FirstName.$LastName"
    ).ToLower()

    $OU = Get-ADOrganizationalUnit -Filter * |
        Where-Object { $_.Name -eq $Department }

    if (@($OU).Count -ne 1) {
        Write-Warning "Missing or ambiguous OU for $Username"
        continue
    }

    if (Get-ADUser -Filter "SamAccountName -eq '$Username'") {
        Write-Warning "$Username already exists. Skipping."
        continue
    }

    New-ADUser `
        -Name "$FirstName $LastName" `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $Username `
        -Department $Department `
        -Path $OU.DistinguishedName `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true `
        -WhatIf
}

Import-Module ActiveDirectory

$Employees = Import-Csv "C:\LM5\new-employees.csv"

$Groups = @{
    "IT" = "IT_Users"
    "HR" = "HR_Users"
    "Finance" = "Finance_Users"
}

foreach ($Employee in $Employees) {

    $Username = (
        "$($Employee.FirstName).$($Employee.LastName)"
    ).ToLower()

    $Department = $Employee.Department

    if (-not $Groups.ContainsKey($Department)) {
        Write-Warning "No group mapping for $Department"
        continue
    }

    $GroupName = $Groups[$Department]

    $User = Get-ADUser -Identity $Username -ErrorAction SilentlyContinue
    $Group = Get-ADGroup -Identity $GroupName -ErrorAction SilentlyContinue

    if (-not $User -or -not $Group) {
        Write-Warning "User or group not found: $Username / $GroupName"
        continue
    }

    Add-ADGroupMember `
        -Identity $GroupName `
        -Members $Username `
        -WhatIf
}

Import-Module ActiveDirectory

$Updates = Import-Csv "C:\LM5\employee-updates.csv"

foreach ($Employee in $Updates) {

    $Username = $Employee.Username

    $User = Get-ADUser -Identity $Username -ErrorAction SilentlyContinue

    if (-not $User) {
        Write-Warning "User not found: $Username"
        continue
    }

    $Changes = @{}

    if ($Employee.Department) {
        $Changes["Department"] = $Employee.Department
    }

    if ($Employee.Title) {
        $Changes["Title"] = $Employee.Title
    }

    if ($Employee.OfficePhone) {
        $Changes["OfficePhone"] = $Employee.OfficePhone
    }

    if ($Changes.Count -gt 0) {
        Set-ADUser -Identity $Username @Changes -WhatIf
    }
}
