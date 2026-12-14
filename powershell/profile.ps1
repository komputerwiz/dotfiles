# PowerShell 7 (pwsh) "current user, all hosts" profile.
#
# Like bash's rc.d, other packages drop init scripts into ~/.config/powershell/rc.d as NN-name.ps1; they are
# dot-sourced here in file name order (`foreach` rather than ForEach-Object so they run in the profile's own scope).

$rcDir = Join-Path $HOME '.config/powershell/rc.d'
if (Test-Path $rcDir) {
	foreach ($rcFile in Get-ChildItem -Path $rcDir -Filter '*.ps1' | Sort-Object Name) {
		. $rcFile.FullName
	}
}
Remove-Variable rcDir, rcFile -ErrorAction SilentlyContinue
