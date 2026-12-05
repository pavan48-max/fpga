# FPGA-Based Deepfake Audio Detection

## Overview
This project aims to detect whether an audio recording contains genuine human speech or AI-generated/spoofed speech using an FPGA-based processing system. Audio features are extracted using Linear Frequency Cepstral Coefficients (LFCC), then classified using a Decision Tree model trained on a PC and deployed for inference on the FPGA.

The intended output indicates **REAL** or **FAKE** audio, with an LED or other simple indicator.

## Objectives
- Build an offline audio authenticity detection pipeline.
- Extract LFCC features from speech.
- Train and evaluate a Decision Tree classifier using labelled genuine and spoofed audio.
- Translate the trained classifier into hardware-friendly RTL.
- Validate the design through simulation before purchasing and integrating hardware.
- Evaluate detection accuracy, latency, and FPGA resource usage.

## System Architecture
```text
Audio Dataset / I²S Microphone
              |
       Audio Preprocessing
              |
         LFCC Feature
          Extraction
              |
     Decision Tree Classifier
              |
       REAL / FAKE Output
              |
        LED / Indicator
```

## Planned Tools
- **Python / Google Colab:** dataset preparation, LFCC extraction, model training and evaluation.
- **Verilog/SystemVerilog:** RTL implementation of feature-processing blocks and classifier.
- **EDA Playground:** browser-based RTL simulation.
- **FPGA vendor tools:** synthesis, implementation and hardware deployment once the target board is selected.

> Online RTL simulation verifies logic behavior; it does not by itself confirm FPGA timing, resource use, or microphone integration.

## Dataset
A suitable starting point is the **ASVspoof 2019 Logical Access (LA)** dataset, subject to its access terms. Keep the official training, development, and evaluation partitions separate and avoid data leakage between them.

## Development Plan
1. Review the project requirements and define audio input/output formats.
2. Obtain and inspect a labelled genuine/spoof audio dataset.
3. Build a Python reference pipeline for preprocessing and LFCC extraction.
4. Train and evaluate a Decision Tree classifier.
5. Export classifier thresholds and decisions into a hardware-friendly representation.
6. Implement and simulate RTL modules.
7. Compare RTL outputs with Python reference outputs using identical test vectors.
8. Select an FPGA board and suitable I²S microphone.
9. Integrate the audio interface, processing pipeline, classifier, and output indicator.
10. Measure accuracy, latency, and FPGA resource utilization.

## Team
- **Nandeesh:** dataset/model pipeline and LFCC reference implementation; coordinate validation.
- **Pavan:** RTL design, simulation testbenches, and classifier hardware implementation.
- **Both:** architecture decisions, cross-validation, documentation, and final integration.

*Task allocation can be adjusted as the project progresses.*

## Current Status
- [ ] Dataset selected and obtained
- [ ] Python LFCC pipeline implemented
- [ ] Decision Tree trained and evaluated
- [ ] RTL modules implemented
- [ ] Testbench and Python-vs-RTL comparison completed
- [ ] FPGA board and microphone selected
- [ ] Hardware integration and measurements completed

## Challenges
- Fixed-point representation and numerical accuracy for LFCC processing.
- Resource and timing limits on the selected FPGA.
- Generalization to unseen speakers, recording conditions, and spoofing methods.
- Maintaining strict separation between training and evaluation data.

## Future Scope
- Evaluate additional datasets and spoofing methods.
- Improve robustness to noise and unseen audio conditions.
- Explore optimized feature extraction and classifier implementations.
- Add a display or communication interface for classification results.

## Disclaimer
This repository describes a planned research prototype. Detection performance and real-time hardware capability must be established through testing; they should not be assumed before validation.
