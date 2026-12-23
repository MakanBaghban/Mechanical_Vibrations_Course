# Part 2: Simple Pendulum Dynamics

The system is a 1 kg point mass on a 1 m rope. In the linear regime, the task covers the equation of motion, the underdamped, critically damped, and overdamped responses (ξ = 0.1, 1, 1.5), phase-plane plots, and the forced response, with analytical and ODE45 results compared. In the nonlinear regime, it examines how the oscillation period grows with the release angle (0° to 180°), comparing the exact solution with a two-term Taylor approximation of sin θ. A bonus task asks for an interactive MATLAB animation of the damped pendulum's motion.

`MATLAB/Analytical_Method.m` solves the linear damped cases in closed form, and `MATLAB/Numerical_Method_Ode45.m` solves the same cases, plus the forced response, with ODE45 for comparison. `MATLAB/Nonlinear.m` compares the period ratio against the release angle using the Taylor approximation and the exact integral. `MATLAB/Animator.m` is the bonus animation.
