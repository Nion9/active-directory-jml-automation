function Get-JMLSafeUser {
	param([string]$Identity)

	$User = Get-ADUser -Identity $Identity -Properties adminCount -ErrorAction Stop

	if ($USer.DistinguishedName -notlike "*,$BaseOU") {
		throw "Access denied: Account outside JML_Lab"
	}

	if ($USer.AdminCount -eq 1) {
		throw "Access denied: Protected account"
	}

	return $User

}