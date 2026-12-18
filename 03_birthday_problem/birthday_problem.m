% Birthday problem: probability that at least two of n people share a birthday
% Exact formula compared with a Monte Carlo simulation
clear; clc; close all;
days = 365;
max_n = 60;
num_trials = 5000;
% Preallocate result arrays
P_theory = zeros(1, max_n);
P_sim = zeros(1, max_n);
for n = 1:max_n
    % A. Theoretical probability
    p_no_match = 1;
    for i = 0:n-1
        p_no_match = p_no_match * (days - i) / days;
    end
    P_theory(n) = 1 - p_no_match;
    % B. Monte Carlo simulation
    matches = 0;
    for j = 1:num_trials
        birthdays = randi(days, n, 1);
        if length(unique(birthdays)) < n
            matches = matches + 1;
        end
    end
    P_sim(n) = matches / num_trials;
end
% Plot comparison
n_vals = 1:max_n;
figure;
hold on;
plot(n_vals, P_theory, 'b-', 'LineWidth', 1.5);
plot(n_vals, P_sim, 'ro', 'MarkerSize', 4);
yline(0.5, 'k--', '50% Probability');
xlabel('Number of people (n)');
ylabel('Probability of at least one shared birthday');
title(sprintf('Birthday Problem: Theory vs. Monte Carlo (%d trials)', num_trials));
legend('Theory', 'Simulation', 'Location', 'southeast');
grid on;
hold off;
