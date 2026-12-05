
import soundfile as sf
import numpy as np
from pathlib import Path


def load_audio(file_path):
    audio, sample_rate = sf.read(file_path)

    # Convert stereo to mono
    if audio.ndim == 2:
        audio = np.mean(audio, axis=1)

    # Normalize amplitude
    audio = audio.astype(np.float32)
    peak = np.max(np.abs(audio))

    if peak > 0:
        audio = audio / peak

    duration = len(audio) / sample_rate

    print("File:", Path(file_path).name)
    print("Sample rate:", sample_rate)
    print("Duration:", round(duration, 2), "seconds")
    print("Samples:", len(audio))

    return audio, sample_rate


if __name__ == "__main__":
    import os

    file_path = os.path.join(
        os.path.dirname(os.path.abspath(__file__)),
        "sample.wav"
    )

    if os.path.exists(file_path):
        audio, sr = load_audio(file_path)
        print("Audio loaded successfully!")
    else:
        print("ERROR: sample.wav not found!")
        print("Place sample.wav in the same folder as this Python file.")
