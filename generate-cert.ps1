# Generate self-signed certificate for local HTTPS testing
$certPath = "cert.pem"
$keyPath = "key.pem"

try {
    # Create a self-signed certificate
    $cert = New-SelfSignedCertificate `
        -DnsName "localhost", "127.0.0.1", "192.168.118.62" `
        -CertStoreLocation "Cert:\CurrentUser\My" `
        -NotAfter (Get-Date).AddYears(1) `
        -KeyExportPolicy Exportable `
        -KeySpec Signature `
        -KeyLength 2048 `
        -KeyAlgorithm RSA `
        -HashAlgorithm SHA256

    # Export certificate to PEM format
    $certBytes = $cert.Export([System.Security.Cryptography.X509Certificates.X509ContentType]::Cert)
    $certPem = "-----BEGIN CERTIFICATE-----`n"
    $certPem += [System.Convert]::ToBase64String($certBytes, [System.Base64FormattingOptions]::InsertLineBreaks)
    $certPem += "`n-----END CERTIFICATE-----"
    
    # Save certificate
    [System.IO.File]::WriteAllText($certPath, $certPem)
    
    Write-Host "Certificate generated: $certPath" -ForegroundColor Green
    
    # Note: Extracting private key from Windows certificate store to PEM is complex
    # For simplicity, we'll use a workaround with Node.js
    Write-Host ""
    Write-Host "Installing mkcert for easier certificate generation..." -ForegroundColor Yellow
    
    # Try using mkcert if available
    $mkcertPath = Get-Command mkcert -ErrorAction SilentlyContinue
    if ($mkcertPath) {
        mkcert -install
        mkcert -key-file key.pem -cert-file cert.pem localhost 127.0.0.1 192.168.118.62
        Write-Host "Certificates created with mkcert!" -ForegroundColor Green
        exit 0
    }
    
    Write-Host "For full functionality, please install mkcert:" -ForegroundColor Yellow
    Write-Host "  choco install mkcert" -ForegroundColor Cyan
    Write-Host "OR" -ForegroundColor Yellow
    Write-Host "  scoop install mkcert" -ForegroundColor Cyan
    
    exit 1
    
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
