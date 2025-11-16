# EEG MVPA Tutorial (MATLAB)

This repository provides a **minimal, self-contained tutorial** for performing
time-resolved multivariate pattern analysis (MVPA) on simulated EEG data in MATLAB.

It is loosely inspired by the analysis pipeline used in my PhD project on
**viewpoint-tolerant object representations in infants and adults**, but uses
purely simulated data so it can be shared and run easily.

## Features

- Simulation of multi-channel EEG data for multiple object identities  
- Time-resolved multiclass decoding using linear SVM (MATLAB `fitcecoc`)  
- Simple representational dissimilarity matrix (RDM) based on condition means  
- Fully commented MATLAB code for teaching / inspection

## File structure

```text
src/
  run_mvpa_tutorial.m   % main script: simulate → decode → plot
  simulate_eeg_viewpoint.m
  time_resolved_decoding.m
  compute_rdm.m


![Decoding curve](figures/decoding_curve.png)
![RDM](figures/rdm.png)
