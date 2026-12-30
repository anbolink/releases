**English** | [简体中文](./README.zh.md)

# AnboVPN Releases

Official desktop installer distribution repository for [AnboVPN](https://www.anbolink.com) (`Anbo Technology LLC`), hosting Windows, macOS, and Linux installers, SHA-256 checksums, and package manager distribution manifests (`Snap Store` / `Homebrew` / `AUR` / `WinGet` / `Chocolatey`).

## Latest Releases

| Platform | Version | File | Size | SHA-256 |
|---|---|---|---|---|
| Linux (`amd64 .deb`) | `v1.1.122` | [AnBo-Linux_1.1.122_amd64.deb](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-Linux_1.1.122_amd64.deb) | 237,140,808 bytes | `cf61348696e22427ac004bde7a78480544f2ecc2aeae1982b71763bbb78b5642` |
| macOS (`Apple Silicon / arm64`) | `v1.1.122` | [AnBo-macOS_1.1.122_arm64.dmg](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-macOS_1.1.122_arm64.dmg) | 288,318,803 bytes | `eeca33982661848470bb12ffafd782fd41e50231abaa614dff20b335147c7c31` |
| macOS (`Intel / x64`) | `v1.1.122` | [AnBo-macOS_1.1.122_x64.dmg](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-macOS_1.1.122_x64.dmg) | 295,468,114 bytes | `b97163cdef44884473021c81fa43070a0f75a70332254e7776c19edab48ae0c7` |
| Windows (`x64`) | `v1.1.121` | [AnBo-Windows_1.1.121.exe](https://github.com/anbolink/releases/releases/download/v1.1.121/AnBo-Windows_1.1.121.exe) | 222,955,256 bytes | `51c6de6568814741b8f548b8b76264b45050031fb18eef1f9ae80490aa56e92a` |

Checksums files:
- `v1.1.122` (Linux & macOS): [`checksums/v1.1.122-SHA256SUMS.txt`](./checksums/v1.1.122-SHA256SUMS.txt)
- `v1.1.121` (Windows): [`checksums/v1.1.121-SHA256SUMS.txt`](./checksums/v1.1.121-SHA256SUMS.txt)

## Package Manager Installation

### Linux

- **Snap Store** (Live — [snapcraft.io/anbovpn](https://snapcraft.io/anbovpn)):
  ```bash
  sudo snap install anbovpn
  ```
- **Debian / Ubuntu (`.deb`)**:
  ```bash
  sudo apt install ./AnBo-Linux_1.1.122_amd64.deb
  ```
- **Arch Linux (AUR)** (`anbo-bin`, pending initial AUR publish):
  ```bash
  yay -S anbo-bin
  ```

### macOS

- **Homebrew Tap** (Live — [anbolink/homebrew-tap](https://github.com/anbolink/homebrew-tap)):
  ```bash
  brew install --cask anbolink/tap/anbo
  ```

### Windows

- **WinGet** (`AnboTechnology.AnBo`, initial submission pending review in [microsoft/winget-pkgs#520674](https://github.com/microsoft/winget-pkgs/pull/520674)):
  ```powershell
  winget install AnboTechnology.AnBo
  ```
- **Package manifests in this repo**:
  - **WinGet**: [`packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/`](./packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/) (`AnboTechnology.AnBo`)
  - **Chocolatey**: [`packaging/chocolatey/anbovpn/`](./packaging/chocolatey/anbovpn/) (`anbovpn`)

## Verify Installers

### Linux (`.deb`)

```bash
sha256sum AnBo-Linux_1.1.122_amd64.deb
```

### macOS (`.dmg`)

```bash
# Verify SHA-256 checksum
shasum -a 256 AnBo-macOS_1.1.122_arm64.dmg

# Verify Apple notarization
spctl -a -vv -t open --context context:primary-signature AnBo-macOS_1.1.122_arm64.dmg
```

### Windows (PowerShell)

```powershell
# Verify SHA-256 checksum
Get-FileHash ".\AnBo-Windows_1.1.121.exe" -Algorithm SHA256

# Verify Authenticode digital signature (Publisher: Anbo Technology LLC)
Get-AuthenticodeSignature ".\AnBo-Windows_1.1.121.exe" | Format-List Status, SignerCertificate
```

## Official Links

- Website: [https://www.anbolink.com](https://www.anbolink.com)
- Download Page: [https://www.anbolink.com/download](https://www.anbolink.com/download)
- Snap Store: [https://snapcraft.io/anbovpn](https://snapcraft.io/anbovpn)
- Documentation: [https://anbolink.github.io/](https://anbolink.github.io/)
- Network Tools: [https://www.anbolink.com/tools](https://www.anbolink.com/tools)
- X: [https://x.com/AnBoHQ](https://x.com/AnBoHQ)
