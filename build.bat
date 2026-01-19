@echo off
echo Building Vinyl Scratch Player...
echo.

REM Check if wasm-pack is installed
where wasm-pack >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: wasm-pack is not installed!
    echo Please install it from: https://rustwasm.github.io/wasm-pack/installer/
    exit /b 1
)

REM Build WASM module
echo [1/2] Building WASM module...
wasm-pack build --target web --out-dir pkg
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Build failed!
    exit /b 1
)

echo.
echo [2/2] Build successful!
echo.
echo To run the player:
echo   1. Start a local server: npx http-server -p 8000 -c-1
echo   2. Open http://localhost:8000 in your browser
echo   3. Load an audio file and start scratching!
echo.
pause
