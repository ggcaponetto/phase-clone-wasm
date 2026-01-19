# Vinyl Scratch Player POC

A low-latency audio player that emulates vinyl scratching using gyroscope input, built with Rust/WASM and Web Audio API.

## Features

- 🎵 **Low Latency Audio**: Uses ScriptProcessorNode with 512-sample buffer for minimal delay
- 🎛️ **Real-time Scratching**: Manipulate playback speed/direction in real-time
- 📱 **Gyroscope Control**: Tilt your device to control playback speed
- 🔄 **Smooth Interpolation**: Linear interpolation for artifact-free playback at any speed
- ♻️ **Looping**: Automatic audio looping for continuous scratching
- 🎨 **Visual Feedback**: Animated vinyl record with speed indicators

## Building

### Prerequisites

- [Rust](https://rustup.rs/) (latest stable)
- [wasm-pack](https://rustwasm.github.io/wasm-pack/installer/)

### Build WASM Module

```powershell
wasm-pack build --target web --out-dir pkg
```

## Running

1. Build the WASM module (see above)
2. Serve the directory with a local HTTP server:

```powershell
# Using Node.js (recommended)
npx http-server -p 8000 -c-1

# OR using npm script
npm run serve
```

3. Open `http://localhost:8000` in your browser
4. Click "Load Audio File" and select an MP3/WAV file
5. Click "Start Audio Engine" to begin playback
6. Click "Enable Gyroscope" to control with device motion

## Usage

### Desktop (No Gyroscope)

- Audio will play at normal speed (1.0x)
- Use the "Reset" button to return to the beginning

### Mobile/Tablet (With Gyroscope)

1. Grant gyroscope permissions when prompted
2. Hold device flat for normal playback (1.0x)
3. Tilt forward (screen down) to speed up (up to 3.0x)
4. Tilt backward (screen up) to slow down/reverse (down to -1.0x)

## Technical Details

### Architecture

- **Rust/WASM Engine**: Fixed-point arithmetic for sample-accurate positioning
  - 16.16 fixed-point for playback position
  - 8.24 fixed-point for speed multiplier
  - Atomic operations for thread-safe state management

- **Web Audio API**: ScriptProcessorNode for real-time audio processing
  - 512-sample buffer size for low latency (~10ms at 48kHz)
  - Interleaved audio format for efficient processing
  - Direct buffer manipulation in WASM

- **Gyroscope Mapping**:
  - Beta angle (forward/backward tilt) controls speed
  - Range: -45° to +45°
  - Linear mapping to speed: -1.0x to +3.0x

### Performance

- Typical latency: 10-20ms (hardware + processing)
- Zero-copy audio processing via WASM memory
- ~60Hz gyroscope sampling rate
- Optimized for mobile devices

## Known Limitations

- ScriptProcessorNode is deprecated (but still widely supported)
  - Future: Migrate to AudioWorklet for better performance
- iOS requires user gesture for gyroscope permission
- Some browsers may require HTTPS for gyroscope access

## Future Improvements

- [ ] AudioWorklet implementation for even lower latency
- [ ] Touch gesture controls as alternative to gyroscope
- [ ] Visual waveform display
- [ ] Recording scratching performances
- [ ] Multiple vinyl decks
- [ ] Effects (filters, reverb, etc.)

## License

MIT
