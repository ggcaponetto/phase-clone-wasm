# Quick Start Guide - Vinyl Scratch Player POC

## Prerequisites Installation

You need to install Rust and wasm-pack before building this project.

### Step 1: Install Rust

1. Download and run the Rust installer from: https://rustup.rs/
2. Run: `rustup-init.exe`
3. Follow the prompts (default options are fine)
4. Restart your terminal/PowerShell after installation
5. Verify installation: `cargo --version`

### Step 2: Install wasm-pack

After Rust is installed:

```powershell
cargo install wasm-pack
```

This will take a few minutes.

## Building the Project

Once prerequisites are installed:

```powershell
# Option 1: Use the build script
.\build.bat

# Option 2: Manual build
wasm-pack build --target web --out-dir pkg
```

## Running the POC

After building:

1. **Start a local web server** (choose one):

   ```powershell
   # Using Node.js (recommended)
   npx http-server -p 8000 -c-1

   # OR using npm script
   npm run serve

   # OR using Python (if installed)
   python -m http.server 8000

   ```

2. **Test the POC**:
   - Click "📁 Load Audio File" and select an MP3/WAV
   - Click "🎧 Start Audio Engine"
   - Click "📱 Enable Gyroscope" (mobile/tablet only)
   - Tilt your device to scratch!

## Desktop Testing (No Gyroscope)

The POC will work on desktop, but without scratching:

- Audio loads and plays normally
- Position tracking works
- You can test the core audio engine

For full scratching experience, test on a mobile device or tablet with gyroscope.

## Mobile Testing

1. Build the project on your PC
2. Deploy files to a web server OR use local network:

   ```powershell
   # Find your IP
   ipconfig

   # Start server on all interfaces
   python -m http.server 8000 --bind 0.0.0.0
   ```

3. Access from mobile: `http://YOUR_PC_IP:8000`
4. Grant gyroscope permissions when prompted

## Troubleshooting

### "wasm-pack not found"

- Make sure Rust is installed
- Run: `cargo install wasm-pack`
- Restart your terminal

### "cargo not found"

- Install Rust from https://rustup.rs/
- Restart terminal after installation

### "Failed to load WASM module"

- Make sure you're accessing via HTTP server (not file://)
- Check browser console for errors
- Try: `wasm-pack build --target web --out-dir pkg --dev` for debug build

### "Gyroscope not working"

- iOS: Requires HTTPS or localhost
- Android: Should work on HTTP
- Check browser console for permission errors
- Try on a different browser (Chrome/Safari recommended)

### "Audio won't play"

- Some browsers block autoplay
- Click "Start Audio Engine" after user interaction
- Check that audio file is supported (MP3, WAV, OGG)

## File Structure

```
scratch-player/
├── src/
│   └── lib.rs          # Rust/WASM audio engine
├── pkg/                # Generated WASM files (after build)
├── index.html          # Web interface
├── Cargo.toml          # Rust dependencies
├── build.bat           # Windows build script
└── README.md           # Full documentation
```

## Performance Tips

- Use MP3 files under 5MB for best loading speed
- 512-sample buffer provides ~10ms latency at 48kHz
- Close other tabs for best performance on mobile
- Test with headphones for accurate monitoring

## Next Steps

After POC works:

1. Test different audio files
2. Experiment with tilt angles
3. Try different playback speeds
4. Record your scratching (future feature)

Enjoy scratching! 🎵🔥
