# Birthday problem

How likely is it that at least two of n people share a birthday (365 equally likely days, no leap years)?

**Theory:** P(n) = 1 − (365/365)(364/365)…((365−n+1)/365)

**Simulation:** for each n from 1 to 60, draw 5000 random groups with `randi(365, n, 1)` and count the groups where `unique` finds fewer than n distinct birthdays. The fraction of such groups estimates P(n).

## Script

`birthday_problem.m` computes both curves and plots them together. It takes a few seconds to run and needs no input. `yline` requires MATLAB R2018b or later.

## Result

![Theory against simulation](results/birthday_problem.png)

The simulated points follow the exact curve. The probability passes 50% at n = 23 (exactly 50.7%), and is above 99% by n = 60. With 5000 trials, each point has a standard error of at most about 0.007.
