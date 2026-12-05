
import numpy as np
import soundfile as sf

sample_rate = 16000
duration = 3

# Generate a simple test audio signal
time = np.linspace(0, duration, sample_rate * duration, endpoint=False)
audio = 0.5 * np.sin(2 * np.pi * 440 * time)

sf.write("sample.wav", audio, sample_rate)

print("Sample WAV file created successfully!")
