% Mean-value Monte Carlo estimate of the integral of exp(-x^2) on [a, b]
clear; clc; close all;
% 1. Initialization
a = 0;
b = 1;
f = @(x) exp(-x.^2);
% 2. User input
n = input('Total number of points: ');
% 3. Monte Carlo mean-value estimation
x = a + (b - a) * rand(n, 1);
y = f(x);
I_est = (b - a) * mean(y);
% 4. Reference comparison
I_exact = integral(f, a, b);
abs_error = abs(I_est - I_exact);
fprintf('Estimated integral : %.6f\n', I_est);
fprintf('Exact integral     : %.6f\n', I_exact);
fprintf('Absolute error     : %.6f\n', abs_error);
% 5. Visualization
x_plot = linspace(a, b, 500);
y_plot = f(x_plot);
n_show = min(n, 500); % Keep plot readable for large n
figure;
hold on;
plot(x(1:n_show), y(1:n_show), 'r.', 'MarkerSize', 10);
plot(x_plot, y_plot, 'b-', 'LineWidth', 1.5);
yline(mean(y), 'k--', 'LineWidth', 1.5);
xlabel('x');
ylabel('f(x) = e^{-x^2}');
title(sprintf('Mean-Value Monte Carlo Integration (n = %d)', n));
legend('Sampled points', 'f(x) = e^{-x^2}', sprintf('Mean = %.4f', mean(y)), 'Location', 'southwest');
grid on;
hold off;
