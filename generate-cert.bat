@echo off
echo Generating self-signed SSL certificate for local HTTPS...
echo.

REM Check if OpenSSL is available
where openssl >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Using OpenSSL...
    openssl req -newkey rsa:2048 -new -nodes -x509 -days 365 -keyout key.pem -out cert.pem -subj "/C=US/ST=State/L=City/O=Dev/CN=localhost"
    echo.
    echo Certificates generated successfully!
    echo - cert.pem (certificate)
    echo - key.pem (private key)
    echo.
    echo Now run: npx http-server -p 8000 -c-1 -S -C cert.pem -K key.pem
    echo.
    echo Note: Your browser will show a security warning - click "Advanced" and "Proceed" to continue.
    pause
    exit /b 0
)

REM OpenSSL not found, try using PowerShell (Windows 10+)
echo OpenSSL not found, using PowerShell to generate certificate...
powershell -ExecutionPolicy Bypass -File generate-cert.ps1
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Certificates generated successfully!
    echo Now run: npx http-server -p 8000 -c-1 -S -C cert.pem -K key.pem
    pause
    exit /b 0
)

echo.
echo ERROR: Could not generate certificates.
echo Please install OpenSSL or use an Android device for testing (which works with HTTP).
pause
exit /b 1
