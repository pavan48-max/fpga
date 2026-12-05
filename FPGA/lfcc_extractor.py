
import numpy as np
import soundfile as sf
from scipy.fft import dct


def extract_lfcc(audio, sample_rate):
    # Configuration
    frame_length = 400       # 25 ms at 16 kHz
    hop_length = 160         # 10 ms at 16 kHz
    n_fft = 512
    n_filters = 20
    n_coefficients = 13

    # 1. Pre-emphasis
    emphasized = np.append(
        audio[0],
        audio[1:] - 0.97 * audio[:-1]
    )

    # 2. Divide audio into overlapping frames
    frames = []

    for start in range(0, len(emphasized) - frame_length + 1, hop_length):
        frame = emphasized[start:start + frame_length]
        frames.append(frame)

    frames = np.array(frames)

    # 3. Apply Hamming window
    window = np.hamming(frame_length)
    frames = frames * window

    # 4. Calculate power spectrum
    spectrum = np.fft.rfft(frames, n=n_fft)
    power_spectrum = (np.abs(spectrum) ** 2) / n_fft

    # 5. Create linear-frequency triangular filter bank
    frequencies = np.linspace(0, sample_rate / 2, n_fft // 2 + 1)
    centers = np.linspace(0, sample_rate / 2, n_filters + 2)

    filter_bank = np.zeros((n_filters, len(frequencies)))

    for i in range(n_filters):
        left = centers[i]
        center = centers[i + 1]
        right = centers[i + 2]

        rising = (frequencies - left) / (center - left)
        falling = (right - frequencies) / (right - center)

        filter_bank[i] = np.maximum(
            0, np.minimum(rising, falling)
        )

    # 6. Apply filters and calculate log energy
    filter_energies = np.dot(power_spectrum, filter_bank.T)
    log_energies = np.log(np.maximum(filter_energies, 1e-10))

    # 7. Discrete Cosine Transform
    lfcc = dct(
        log_energies,
        type=2,
        axis=1,
        norm="ortho"
    )

    # 8. Keep first 13 coefficients
    lfcc = lfcc[:, :n_coefficients]

    return lfcc


if __name__ == "__main__":
    audio, sr = sf.read("sample.wav")

    if audio.ndim == 2:
        audio = np.mean(audio, axis=1)

    audio = audio.astype(np.float32)

    features = extract_lfcc(audio, sr)

    print("\nLFCC extraction successful!")
    print("Feature matrix shape:", features.shape)
    print("Number of frames:", features.shape[0])
    print("Number of coefficients:", features.shape[1])
    print("\nFirst 5 frames:")
    print(features[:5])
