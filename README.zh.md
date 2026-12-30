[English](./README.md) | **简体中文**

# AnboVPN 安装包发布仓库

[安泊 VPN（AnboVPN）](https://www.anbolink.com/zh)（`Anbo Technology LLC`）官方桌面端安装包发布仓库，用于托管 Windows、macOS、Linux 安装包、SHA-256 校验值与各平台包管理器分发清单（`Snap Store` / `Homebrew` / `AUR` / `WinGet` / `Chocolatey`）。

## 最新版本

| 平台 | 版本 | 文件 | 大小 | SHA-256 |
|---|---|---|---|---|
| Linux (`amd64 .deb`) | `v1.1.122` | [AnBo-Linux_1.1.122_amd64.deb](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-Linux_1.1.122_amd64.deb) | 237,140,808 bytes | `cf61348696e22427ac004bde7a78480544f2ecc2aeae1982b71763bbb78b5642` |
| macOS (`Apple Silicon / arm64`) | `v1.1.122` | [AnBo-macOS_1.1.122_arm64.dmg](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-macOS_1.1.122_arm64.dmg) | 288,318,803 bytes | `eeca33982661848470bb12ffafd782fd41e50231abaa614dff20b335147c7c31` |
| macOS (`Intel / x64`) | `v1.1.122` | [AnBo-macOS_1.1.122_x64.dmg](https://github.com/anbolink/releases/releases/download/v1.1.122/AnBo-macOS_1.1.122_x64.dmg) | 295,468,114 bytes | `b97163cdef44884473021c81fa43070a0f75a70332254e7776c19edab48ae0c7` |
| Windows (`x64`) | `v1.1.121` | [AnBo-Windows_1.1.121.exe](https://github.com/anbolink/releases/releases/download/v1.1.121/AnBo-Windows_1.1.121.exe) | 222,955,256 bytes | `51c6de6568814741b8f548b8b76264b45050031fb18eef1f9ae80490aa56e92a` |

校验值文件：
- `v1.1.122`（Linux 与 macOS）：[`checksums/v1.1.122-SHA256SUMS.txt`](./checksums/v1.1.122-SHA256SUMS.txt)
- `v1.1.121`（Windows）：[`checksums/v1.1.121-SHA256SUMS.txt`](./checksums/v1.1.121-SHA256SUMS.txt)

## 包管理器安装

### Linux

- **Snap Store**（已上线 — [snapcraft.io/anbovpn](https://snapcraft.io/anbovpn)）：
  ```bash
  sudo snap install anbovpn
  ```
- **Debian / Ubuntu（`.deb`）**：
  ```bash
  sudo apt install ./AnBo-Linux_1.1.122_amd64.deb
  ```
- **Arch Linux（AUR）**（`anbo-bin`，待首次推送）：
  ```bash
  yay -S anbo-bin
  ```

### macOS

- **Homebrew Tap**（已上线 — [anbolink/homebrew-tap](https://github.com/anbolink/homebrew-tap)）：
  ```bash
  brew install --cask anbolink/tap/anbo
  ```

### Windows

- **WinGet**（`AnboTechnology.AnBo`，首次上架 PR 审核中：[microsoft/winget-pkgs#520674](https://github.com/microsoft/winget-pkgs/pull/520674)）：
  ```powershell
  winget install AnboTechnology.AnBo
  ```
- **本仓库托管的包管理器清单**：
  - **WinGet**：[`packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/`](./packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/)（`AnboTechnology.AnBo`）
  - **Chocolatey**：[`packaging/chocolatey/anbovpn/`](./packaging/chocolatey/anbovpn/)（`anbovpn`）

## 校验安装包

### Linux（`.deb`）

```bash
sha256sum AnBo-Linux_1.1.122_amd64.deb
```

### macOS（`.dmg`）

```bash
# 核对 SHA-256 校验值
shasum -a 256 AnBo-macOS_1.1.122_arm64.dmg

# 核对 Apple 公证签名
spctl -a -vv -t open --context context:primary-signature AnBo-macOS_1.1.122_arm64.dmg
```

### Windows（PowerShell）

```powershell
# 核对 SHA-256 校验值
Get-FileHash ".\AnBo-Windows_1.1.121.exe" -Algorithm SHA256

# 核对数字签名（发布者：Anbo Technology LLC）
Get-AuthenticodeSignature ".\AnBo-Windows_1.1.121.exe" | Format-List Status, SignerCertificate
```

## 相关链接

- 官网：[https://www.anbolink.com/zh](https://www.anbolink.com/zh)
- 客户端下载页：[https://www.anbolink.com/zh/download](https://www.anbolink.com/zh/download)
- Snap Store：[https://snapcraft.io/anbovpn](https://snapcraft.io/anbovpn)
- 技术文档：[https://anbolink.github.io/zh/](https://anbolink.github.io/zh/)
- 在线网络工具：[https://www.anbolink.com/zh/tools](https://www.anbolink.com/zh/tools)
- X：[https://x.com/AnBoHQ](https://x.com/AnBoHQ)
