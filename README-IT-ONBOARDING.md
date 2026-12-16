# Truss Enterprise Trust Onboarding (v0.9.13)

Deploy Truss enterprise signing certificates on Windows, macOS, and Linux using one script per OS from this directory.

| Attribute | Value |
| :--- | :--- |
| Truss Release Version | `v0.9.13` |
| Common Name | `Truss Enterprise Root CA` |
| Subject DN | `CN=Truss Enterprise Root CA,O=Truss Platform Inc.` |
| SHA-1 Thumbprint | `D2564CAD02E60421E781C01393AD7CEC68226D2F` |
| SHA-256 Fingerprint | `DB9AB050A3F014E46BCBADF9A8E4C90CBF2057F933F12125AAD9879C995C0557` |
| Valid From (UTC) | `2026-12-16T14:45:21Z` |
| Valid Until (UTC) | `2036-12-16T14:50:21Z` |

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
