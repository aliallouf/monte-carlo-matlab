% Error of the Monte Carlo pi estimate as the number of points grows
clear; clc; close all;
rng(1);                              % reproducible results
N = 50:50:10000;
pi_est = zeros(size(N));
for k = 1:numel(N)
    x = rand(N(k),1);  y = rand(N(k),1);
    pi_est(k) = 4*mean(x.^2 + y.^2 <= 1);
end
plot(N, abs(pi_est - pi), N, 1.64./sqrt(N), '--'); grid on
xlabel('Number of points n'); ylabel('Absolute error')
legend('Simulation', 'Theoretical std 1.64/\surdn')
