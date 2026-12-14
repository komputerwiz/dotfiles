# tab completion for choco (https://ch0.co/tab-completion); no-op where Chocolatey isn't installed
if ($env:ChocolateyInstall) {
	$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
	if (Test-Path $ChocolateyProfile) {
		Import-Module $ChocolateyProfile
	}
	Remove-Variable ChocolateyProfile
}
