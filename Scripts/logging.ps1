function Write-JMLLog {
	param(
		[String]$Action,
		[String]$Message,
		[String]$Ticket = "N/A"
	)
	
	$Date = Get-Date -Format "yyyy-MM-dd"
	$Time = Get-Date -Format "HH:mm:ss"
	$File = "$LogPath\JML -$Date.Log"
	$User = $env:USERNAME

	$Entry = "$Time | $User | $Ticket | $Action | $Message"

	Add-Content -Path $File -Value $Entry
}