#Requires -RunAsAdministrator
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Truss Enterprise Certificate Installer for Windows (v0.9.13)
$ExpectedThumbprint = '1B7415D697747375C04648C83C9AB7D1479111A9'
$CertPath = Join-Path (Split-Path $PSScriptRoot -Parent) 'truss-enterprise-root.cer'
$StorePath = "Cert:\LocalMachine\Root\$ExpectedThumbprint"

function Install-TrussCert {
    if (-not (Test-Path -LiteralPath $CertPath)) {
        throw "Certificate file not found: $CertPath"
    }
    $cert = [System.Security.Cryptography.X509Certificates.X509Certificate2]::new($CertPath)
    if ($cert.Thumbprint -ne $ExpectedThumbprint) {
        throw "Thumbprint mismatch: got $($cert.Thumbprint), expected $ExpectedThumbprint"
    }
    $imported = Import-Certificate -FilePath $CertPath -CertStoreLocation 'Cert:\LocalMachine\Root'
    if (-not (Test-Path -LiteralPath $StorePath)) {
        throw "Missing expected root certificate $ExpectedThumbprint in Cert:\LocalMachine\Root"
    }
    $installed = Get-Item -LiteralPath $StorePath
    if ($installed.NotAfter -lt (Get-Date)) {
        throw "Certificate $ExpectedThumbprint expired on $($installed.NotAfter)"
    }
    Write-Output "[truss-cert] Installed and verified $($imported.Thumbprint) ($($installed.Subject))"
}

Install-TrussCert
