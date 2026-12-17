% Monte Carlo estimate of pi from random points in the unit square
clear; clc; close all;
n = input('total number of points ');
x = rand(n,1);
y = rand(n,1);
inside = (x.^2 + y.^2 <= 1);         % points in the quarter circle
pi_est = 4*sum(inside)/n

plot(x(inside), y(inside), 'r.'); hold on
plot(x(~inside), y(~inside), 'b.'); hold off
axis equal; axis([0 1 0 1])
