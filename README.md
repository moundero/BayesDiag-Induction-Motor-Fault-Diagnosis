# BayesDiag — Intelligent Fault Diagnosis of a Three-Phase Asynchronous Motor

**BayesDiag** is a MATLAB/Simulink project for the intelligent fault diagnosis of a squirrel-cage three-phase induction motor (400 V, 50 Hz) using a **Naive Bayesian Network**.

## Overview
- **Environment:** MATLAB/Simulink (R2015a/b, SimPowerSystems, Discrete solver `Ts = 1e-4 s`)
- **Simulated Conditions:** Normal operation, Mechanical Overload (`Tm`: 10 → 40 N·m at `t = 0.5 s`), and Voltage Unbalance (`Va = 260 V`, `Vb = Vc = 325 V` peak)
- **Diagnostic Indicators:** Mean rotor speed ($W_m$), RMS stator current ($I_{rms}$), and current unbalance rate ($D\%$)
- **Classifier:** Custom Naive Bayes implementation in pure MATLAB (no external toolboxes required)

## Extracted Indicators
| Motor State | $W_m$ mean (rad/s) | $I_{rms}$ mean (A) | Unbalance Rate $D$ (%) |
| :--- | :---: | :---: | :---: |
| Normal | 155.99 | 20.60 | 0.04% |
| Mechanical Overload | 152.81 | 22.86 | 0.03% |
| Voltage Unbalance | 155.77 | 20.02 | 74.18% |

## Bayesian Classification Results
| Test Case | P(Normal) | P(Overload) | P(Unbalance) | Predicted State |
| :--- | :---: | :---: | :---: | :--- |
| Test 1 (Normal) | **98.22%** | 0.27% | 1.51% | Normal |
| Test 2 (Overload) | 0.28% | **99.66%** | 0.07% | Mechanical Overload |
| Test 3 (Unbalance) | 2.64% | 0.01% | **97.36%** | Voltage Unbalance |

## Figures
![Simulink Model](figures/simulink_schema.png)
![Bayesian Diagnosis Results](figures/bayes_results_bar.jpg)

## Author
- **MOUETSI Mounder Houssem Eddine**

*Department of Electrotechnics, Faculty of Technological Sciences, University of Constantine 1 – Frères Mentouri (2026–2027).*
