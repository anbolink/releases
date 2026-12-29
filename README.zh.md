[English](./README.md) | **简体中文**

# AnboVPN 安装包发布仓库

[安泊 VPN（AnboVPN）](https://www.anbolink.com/zh)（`Anbo Technology LLC`）官方桌面端安装包发布仓库，用于托管版本发布说明、SHA-256 校验值与包管理器清单（`WinGet` / `Chocolatey`）。

## 最新版本：`v1.1.121`

| 平台 | 文件 | 大小 | SHA-256 |
|---|---|---|---|
| Windows (`x64`) | [AnBo-Windows_1.1.121.exe](https://github.com/anbolink/releases/releases/download/v1.1.121/AnBo-Windows_1.1.121.exe) | 222,955,256 bytes | `51c6de6568814741b8f548b8b76264b45050031fb18eef1f9ae80490aa56e92a` |

校验值文件：[`checksums/v1.1.121-SHA256SUMS.txt`](./checksums/v1.1.121-SHA256SUMS.txt)

## 校验 Windows 安装包（PowerShell）

```powershell
# 核对 SHA-256 校验值
Get-FileHash ".\AnBo-Windows_1.1.121.exe" -Algorithm SHA256

# 核对数字签名（发布者：Anbo Technology LLC）
Get-AuthenticodeSignature ".\AnBo-Windows_1.1.121.exe" | Format-List Status, SignerCertificate
```

## 包管理器清单

- **WinGet**：[`packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/`](./packaging/winget/manifests/a/AnboTechnology/AnBo/1.1.121/)（`AnboTechnology.AnBo`）
- **Chocolatey**：[`packaging/chocolatey/anbovpn/`](./packaging/chocolatey/anbovpn/)（`anbovpn`）

## 相关链接

- 官网：[https://www.anbolink.com/zh](https://www.anbolink.com/zh)
- 客户端下载页：[https://www.anbolink.com/zh/download](https://www.anbolink.com/zh/download)
- 技术文档：[https://anbolink.github.io/zh/](https://anbolink.github.io/zh/)
- 在线网络工具：[https://www.anbolink.com/zh/tools](https://www.anbolink.com/zh/tools)
- X：[https://x.com/AnBoHQ](https://x.com/AnBoHQ)
