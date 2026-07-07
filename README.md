# Wavelet-Fault-Detection-Simulink

A MATLAB and Simulink-based power engineering project designed to automatically detect and classify transmission line faults using Discrete Wavelet Transform (DWT).

## 📌 Project Overview
* **Simulink Modeling:** Designed a power transmission network to simulate realistic line current behaviors under various operating states.
* **Transient Feature Extraction:** Integrated 1D multi-resolution wavelet analysis (`db4`) to capture fast transient changes in phase currents.
* **Fault Classification:** Implemented threshold-based MATLAB logic (`faultcode.m`) to evaluate coefficients and instantly identify fault conditions.

## 🛠️ Tech Stack
* MATLAB & Simulink
* Signal Processing / Wavelet Toolbox
* Power Systems Simulation
