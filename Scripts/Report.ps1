Import-Module ActiveDirectory
$ErrorActionpreference = "Stop"

. C:\AussieTech-JML\src\Config.ps1

$Users = @(Get-ADUser -Filter * -SearchBase $BaseOU -Properties Department,Title,EmployeeID)

$Totel = $Users.Count
$Active = @($Users | Where-Object {$_.Enabled -eq $true}).Count
$Disabled = $Total - $Active

$CSS = "<style>body{font-family:Arial;padding:30px}table{border-collapse:collapse;width:100%}th{background:#123456;color:white}td,th{padding:12px;border:1px solid #ddd}tr:nth-child(even){background:#f2f2f2}</style>"

$Header = "<h1>AussieTech Solutions</h1><h2>Employee Account Report</h2><p>Total: $Total | Active: $Active | Disabled: $Disabled</p><p>Generated: $(Get-Date)</p>"

$Users |  Select Name,EmployeeID,Department,Title,Enabled | ConvertTo-html -Head $CSS -PreContent $Header | Out-File C:\AussieTech-JML\reports\EmployeeReport.html

Write-Host "Report generated successfully" -ForegroundColor Green