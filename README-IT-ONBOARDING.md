# Truss Enterprise Trust Onboarding (v0.9.13)

Deploy Truss enterprise signing certificates on Windows, macOS, and Linux using one script per OS from this directory.

| Attribute | Value |
| :--- | :--- |
| Truss Release Version | `v0.9.13` |
| Common Name | `Truss Enterprise Root CA` |
| Subject DN | `CN=Truss Enterprise Root CA,O=Truss Platform Inc.` |
| SHA-1 Thumbprint | `1B7415D697747375C04648C83C9AB7D1479111A9` |
| SHA-256 Fingerprint | `B59B31A8AF7DD92FA244DEDAC2EE6CE53F4CFB4C596513C8E31092643E4D28C9` |
| Valid From (UTC) | `2026-12-16T16:39:37Z` |
| Valid Until (UTC) | `2036-12-16T16:44:37Z` |

## 1. Deploy Truss Certificate on Windows

Run as Administrator:

```powershell
.\windows\install.cmd
```

## 2. Deploy Truss Certificate on macOS

```bash
sudo ./macos/install.sh
```

## 3. Deploy Truss Certificate on Linux

```bash
sudo ./linux/install.sh
```
