Import-Module ActiveDirectory

$csvPath = "$env:USERPROFILE\Desktop\employees.csv"
$defaultPassword = ConvertTo-SecureString "<REDACTED>" -AsPlainText -Force

$employees = Import-Csv -Path $csvPath

foreach ($employee in $employees) {
    $fullName = "$($employee.FirstName) $($employee.LastName)"
    $username = $employee.Username
    $department = $employee.Department

    $ouPath = "OU=$department,OU=Employees,DC=muazlab,DC=local"
    $groupName = "$department-Users"

    $existingUser = Get-ADUser `
        -Filter "SamAccountName -eq '$username'" `
        -ErrorAction SilentlyContinue

    if ($existingUser) {
        Write-Host "$username already exists. Skipping."
    }
    else {
        New-ADUser `
            -Name $fullName `
            -GivenName $employee.FirstName `
            -Surname $employee.LastName `
            -DisplayName $fullName `
            -SamAccountName $username `
            -UserPrincipalName "$username@muazlab.local" `
            -Department $department `
            -Path $ouPath `
            -AccountPassword $defaultPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $false

        Add-ADGroupMember `
            -Identity $groupName `
            -Members $username

        Write-Host "Created $username and added it to $groupName."
    }
}