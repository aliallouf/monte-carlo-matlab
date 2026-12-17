# Estimating π

Random points are drawn uniformly in the unit square. A point is inside the quarter circle of radius 1 if x² + y² ≤ 1. The probability of that is π/4, so

π ≈ 4 × (points inside) / (total points)

## Scripts

| File | What it does |
|---|---|
| `pi_estimation.m` | Asks for the number of points, prints the estimate and plots the points |
| `pi_convergence.m` | Plots the absolute error for n = 50 to 10,000 in steps of 50 |

Run either script from this folder in MATLAB.

## Results

### Sampled points
Red points are inside the quarter circle, blue points are outside.

![Random points inside and outside the quarter circle](results/pi_scatter.png)

### Convergence
![Absolute error against number of points](results/pi_convergence.png)

The dashed line is the theoretical standard deviation of the estimate:

4 √(p(1−p)/n) ≈ 1.64/√n, with p = π/4

The error of a single run fluctuates around this scale and is not bounded by it. The overall trend falls as 1/√n: halving the typical error takes four times as many points.
