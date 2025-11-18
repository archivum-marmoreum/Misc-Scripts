if ($PSVersionTable.PSEdition -ne 'Core') {
	Start-Process "pwsh" "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
	exit
}

if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
		[Security.Principal.WindowsBuiltInRole]::Administrator)) {
	Start-Process "pwsh" "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
	exit
}

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"
$propertyName = "NoAutoUpdate"

if (-not (Test-Path $regPath)) {
	New-Item -Path $regPath -Force | Out-Null
}

$currentValue = Get-ItemProperty -Path $regPath -Name $propertyName -ErrorAction SilentlyContinue | Select-Object -ExpandProperty $propertyName -ErrorAction SilentlyContinue

if ($null -eq $currentValue -or $currentValue -eq 0) {
	Set-ItemProperty -Path $regPath -Name $propertyName -Value 1
	Write-Host "❌ Автоматические обновления Windows были отключены." -ForegroundColor Red
}
else {
	Set-ItemProperty -Path $regPath -Name $propertyName -Value 0
	Write-Host "✅ Автоматические обновления Windows снова включены." -ForegroundColor Green
}

gpupdate /force | Out-Null


Read-Host -Prompt "Press Enter to exit"