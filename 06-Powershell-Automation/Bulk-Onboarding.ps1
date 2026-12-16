Import-Module ActiveDirectory

$employees = Import-Csv "$PSScriptRoot\employees.csv"
$password = Read-Host "Enter temporary password" -AsSecureString

foreach ($employee in $employees) {

    $name = "$($employee.FirstName) $($employee.LastName)"
    $ou = "OU=$($employee.Department),OU=Employees,DC=camtech,DC=com"
    $group = "GG_$($employee.Department)"

    New-ADUser -Name $name `
        -GivenName $employee.FirstName `
        -Surname $employee.LastName `
        -SamAccountName $employee.Username `
        -Department $employee.Department `
        -Path $ou `
        -Enabled $false `
        -ErrorAction Stop

    Add-ADGroupMember -Identity $group `
        -Members $employee.Username `
        -ErrorAction Stop

    Set-ADAccountPassword -Identity $employee.Username `
        -Reset -NewPassword $password `
        -ErrorAction Stop

    Set-ADUser -Identity $employee.Username `
        -ChangePasswordAtLogon $true `
        -ErrorAction Stop

    Enable-ADAccount -Identity $employee.Username `
        -ErrorAction Stop

    Write-Host "Successfully provisioned $name"
}
