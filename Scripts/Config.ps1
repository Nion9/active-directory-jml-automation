$Domain = "corp.example.test"
$BaseOU = "OU=JML-Lab, OU = AussieTech-Solutions, DC=corp, DC=example, DC=test"
$GroupOU = "OU=Security-Groups, $BaseOU"
$DisabledOU = "OU=Disabled-Users, $BaseOU"
$Departments = @(
"IT",
"HR",
"Finance",
"Sales",
"Operations",
"Management"
)

$GroupPrefix = "JML_"
$GroupSuffix = "_Users"
$ProjectRoot = "C:\AussieTech-JML"
$LogPath = "C:\AussieTech-JML\logs"
$SnapshotPath = "C:\AussieTech-JML\snapshots"
$ReportPath = "C:\AussieTech-JML\reports"