use wasm_bindgen::prelude::*;
use std::sync::atomic::{AtomicU32, AtomicI32, Ordering};

#[global_allocator]
static ALLOC: wee_alloc::WeeAlloc = wee_alloc::WeeAlloc::INIT;

// Console logging helper
#[wasm_bindgen]
extern "C" {
    #[wasm_bindgen(js_namespace = console)]
    fn log(s: &str);
}

// Set panic hook for better error messages
#[wasm_bindgen(start)]
pub fn main() {
    console_error_panic_hook::set_once();
}

// Audio engine state shared between JS and WASM
#[wasm_bindgen]
pub struct ScratchEngine {
    sample_rate: f32,
    playback_position: AtomicU32,  // Position in samples (integer part)
    playback_speed: AtomicI32,     // Speed * 1000 (to preserve decimals)
    is_playing: bool,
}

#[wasm_bindgen]
impl ScratchEngine {
    #[wasm_bindgen(constructor)]
    pub fn new(sample_rate: f32) -> ScratchEngine {
        ScratchEngine {
            sample_rate,
            playback_position: AtomicU32::new(0),
            playback_speed: AtomicI32::new(1000), // 1.0 * 1000
            is_playing: true,
        }
    }

    /// Set playback speed
    #[wasm_bindgen]
    pub fn set_speed(&self, speed: f32) {
        let speed_int = (speed * 1000.0) as i32;
        self.playback_speed.store(speed_int, Ordering::Relaxed);
    }

    /// Get current playback position in samples
    #[wasm_bindgen]
    pub fn get_position(&self) -> f32 {
        self.playback_position.load(Ordering::Relaxed) as f32
    }

    /// Set playback position (for seeking)
    #[wasm_bindgen]
    pub fn set_position(&self, sample_pos: f32) {
        self.playback_position.store(sample_pos as u32, Ordering::Relaxed);
    }

    /// Reset to beginning
    #[wasm_bindgen]
    pub fn reset(&self) {
        self.playback_position.store(0, Ordering::Relaxed);
    }

    /// Process audio block with scratching effect
    /// Returns number of samples actually written
    #[wasm_bindgen]
    pub fn process(
        &self,
        audio_data: &[f32],
        output: &mut [f32],
        num_samples: usize,
        num_channels: usize,
    ) -> usize {
        if !self.is_playing || audio_data.is_empty() {
            return 0;
        }

        let audio_length = audio_data.len() / num_channels;
        let speed = self.playback_speed.load(Ordering::Relaxed) as f32 / 1000.0;
        let mut position = self.playback_position.load(Ordering::Relaxed) as f32;

        for i in 0..num_samples {
            let sample_idx = position as usize;
            
            // Loop back to start if we've reached the end
            if sample_idx >= audio_length - 1 {
                position = 0.0;
            }
            
            let current_idx = position as usize;
            
            // Simple nearest-neighbor sampling (no interpolation for now)
            for ch in 0..num_channels {
                let audio_idx = current_idx * num_channels + ch;
                let out_idx = i * num_channels + ch;
                
                if audio_idx < audio_data.len() && out_idx < output.len() {
                    output[out_idx] = audio_data[audio_idx];
                } else if out_idx < output.len() {
                    output[out_idx] = 0.0;
                }
            }
            
            // Advance position
            position += speed;
        }

        self.playback_position.store(position as u32, Ordering::Relaxed);
        num_samples
    }
}
