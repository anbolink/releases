$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/anbolink/releases/releases/download/v1.1.121/AnBo-Windows_1.1.121.exe'
  checksum64     = '51c6de6568814741b8f548b8b76264b45050031fb18eef1f9ae80490aa56e92a'
  checksumType64 = 'sha256'
  softwareName   = 'AnBo'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
