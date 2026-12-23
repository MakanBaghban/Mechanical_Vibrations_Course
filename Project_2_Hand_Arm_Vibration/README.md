# Mechanical Vibrations: Project 2

This project studies the vibration of an ungloved hand-arm system, modeled as a five-degree-of-freedom mass-spring-damper chain, as the basis for analyzing anti-vibration gloves. The equations of motion are derived with the Lagrange method and the response to the harmonic handle displacement y = 0.05 sin(600t) is computed from zero initial conditions.

<p align="center">
  <img src="Images/Ungloved_Hand_Model.png" width="450" alt="Ungloved hand-arm model">
</p>

The handle motion is applied as base excitation in three cases: to the palm-wrist-forearm mass M1 (through m3, k3, c3), to the fingers mass M2 (through m4, k4, c4), and to both simultaneously. Each case is solved in two ways, numerically with ODE45 and in Simulink, and the responses are then compared qualitatively.

`MATLAB/ODE45.m` contains the three cases (`stp1`, `stp2`, `stp3`), the response plots, and an animation of the system. `Simulink/Simulink_Part_1.slx`, `Simulink/Simulink_Part_2.slx` and `Simulink/Simulink_Part_3.slx` are the corresponding Simulink models, and `Simulink/Simulink_Data.mat` holds the parameters they use.

## System parameters

| Index | M (kg) | K (N/m) | C (N·s/m) |
|-------|--------|---------|-----------|
| 0 | 6.015 | 7567 | 106 |
| 1 | 1.4618 | 2978 | 134 |
| 2 | 0.0958 | 4221 | 52 |
| 3 | 0.0338 | 196038 | 122 |
| 4 | 0.0186 | 55564 | 126 |
