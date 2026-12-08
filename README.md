# Robot Navigation with Shallow Neural Networks 

This repository houses the files for a function-fitting feedforward set of neural networks built using MATLAB's **nftool** command to control the legacy Khepera I, II robots developed by the K-Team in the early 1990s,  commercialized in 1995 in Lausanne, Switzerland. 

The performance of each network is tested using MATLAB's **KiKS** simulator GUI

## Overview
- **Task:** Regression / function fitting mapping 3 sensor predictors (`Pmesh`, `3×1331`) to 2 motor responses (`Tmesh`, `2×1331`).
- **Architecture:** Two-layer feedforward network (`tansig` hidden layer, `purelin` output layer).
- **Training:** Levenberg-Marquardt (`trainlm`) via `nftool` with an 85% / 15% / 0% (Train / Validation / Test) split, using KiKS as the live testing environment.

## Model Comparison

| Hidden Neurons | Stopped Epoch | Training MSE | Validation MSE | Training $R$ | Validation $R$ | Takeaway |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **2** | 18 | 63.3078 | 65.9756 | 0.9526 | 0.9523 | Underfitting (insufficient capacity) |
| **10** | 361 | 3.8998 | 4.5448 | 0.9972 | 0.9967 | Strong, well-generalized fit |
| **20** | — | 1.5938 | 1.8133 | 0.9989 | 0.9986 | Lowest error; higher capacity |

## Usage
1. Open MATLAB and add the repository folders (`data/`, `models/`, `src/`) to your path.
2. Launch **KiKS** (`kiks_setup.m`).
3. In `src/NN_navigate.m`, update lines 23–24 to point to the desired model (`nnet2.mat`, `nnet10.mat`, or `nnet20.mat`).
4. Run `NN_navigate.m` inside KiKS to evaluate navigation behavior.
```[cite: 1, 2, 3, 4, 5, 6, 7]
