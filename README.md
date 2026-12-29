**English** | [简体中文](./README.zh.md)

# AnboVPN Releases

Official desktop installer distribution repository for [AnboVPN](https://www.anbolink.com) (`Anbo Technology LLC`), hosting SHA-256 checksums and package manager manifests (`WinGet` / `Chocolatey`).

## Latest Release: `v1.1.121`

| Platform | File | Size | SHA-256 |
|---|---|---|---|
| Windows (`x64`) | [AnBo-Windows_1.1.121.exe](https://github.com/anbolink/releases/releases/download/v1.1.121/AnBo-Windows_1.1.121.exe) | 222,955,256 bytes | `51c6de6568814741b8f548b8b76264b45050031fb18eef1f9ae80490aa56e92a` |

Checksums file: [`checksums/v1.1.121-SHA256SUMS.txt`](./checksums/v1.1.121-SHA256SUMS.txt)

## Verify Windows Installer (PowerShell)

```powershell
# Verify SHA-256 checksum
Get-FileHash ".\AnBo-Windows_1.1.121.exe" -Algorithm SHA256

# Verify Authenticode digital signature (Publisher: Anbo Technology LLC)
Get-AuthenticodeSignature ".\AnBo-Windows_1.1.121.exe" | Format-List Status, SignerCertificate
```

## Package Manager Manifests

- **WinGet**: [`packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/`](./packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/) (`AnboTechnology.AnBo`)
- **Chocolatey**: [`packaging/chocolatey/anbovpn/`](./packaging/chocolatey/anbovpn/) (`anbovpn`)

## Official Links

- Website: [https://www.anbolink.com](https://www.anbolink.com)
- Download Page: [https://www.anbolink.com/download](https://www.anbolink.com/download)
- Documentation: [https://anbolink.github.io/](https://anbolink.github.io/)
- Network Tools: [https://www.anbolink.com/tools](https://www.anbolink.com/tools)
- X: [https://x.com/AnBoHQ](https://x.com/AnBoHQ)
