$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'AnBo'
  fileType       = 'exe'
  silentArgs     = '/allusers /S'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName'] |
  Where-Object { $_.PSChildName -eq '830cb02e-3716-5aca-8d16-b72b50ae39f7' -or $_.Publisher -eq 'Anbo Technology LLC' }

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $uninstallString = $_.UninstallString
    if ($uninstallString -match '^"([^"]+)"') {
      $packageArgs['file'] = $Matches[1]
    } else {
      $packageArgs['file'] = ($uninstallString -split '\s+')[0]
    }
    Uninstall-ChocolateyPackage @packageArgs
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$($env:ChocolateyPackageName) has already been uninstalled by other means."
} elseif ($key.Count -gt 1) {
  Write-Warning "$($key.Count) matches found!"
  Write-Warning "To prevent accidental data loss, no programs will be uninstalled."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
