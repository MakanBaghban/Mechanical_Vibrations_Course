# Part 1: Wind Turbine Modal Analysis

The task is to study a wind turbine tower, a tapered column-like structure whose continuously varying cross-section complicates a purely analytical treatment. The nacelle is therefore replaced by a point mass at the tip, reducing the system to a single degree of freedom whose stiffness is obtained from a static load. The task covers modal analysis, static analysis, cross-validation of the two, the harmonic response under a 20 cm displacement, and the beating phenomenon in the undamped case, comparing ODE45 against the analytical solution.

<p align="center">
  <img src="Images/Wind_Turbine_Structural_Data.png" width="600" alt="Wind turbine structural data">
</p>

The tower is 70 m tall and tapers from a diameter of 4.5 m at the base to 2.3 m at the top. It is made of steel (E = 210 GPa, density 7850 kg/m³) and carries a nacelle mass of 90 t.

The ABAQUS files (`ABAQUS/Project.cae` and `ABAQUS/Project.jnl`) contain the tower model used for the modal and static analyses. The stiffness obtained from the static load is then used in `MATLAB/Tower.m` to compute the natural frequency and response amplitude of the equivalent single-degree-of-freedom system in MATLAB.
