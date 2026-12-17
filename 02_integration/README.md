# Mean-value Monte Carlo integration

Estimates ∫₀¹ e^(−x²) dx. For x drawn uniformly in [a, b],

∫ f(x) dx ≈ (b − a) × mean of f(x)

## Script

`mc_integration.m` asks for the number of points, prints the estimate, the reference value from `integral` and the absolute error, then plots the result. It uses `yline`, available from MATLAB R2018b.

## Result (one run, n = 5000)

![Sampled points, the curve and the mean value](results/integration.png)

The dashed line is the mean of f(x). The interval has length 1, so here it equals the integral estimate: 0.7516, against a reference of 0.7468 (error about 0.0048). The standard deviation of the estimate at n = 5000 is about 0.0028.

At most 500 of the sampled points are plotted.
