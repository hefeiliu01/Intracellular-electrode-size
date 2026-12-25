clear all

x = [100
    50
    20
    10
    5];
y = [1.147
    0.866
    0.58
    0.438
    0.331];

figure (2)
scatter(x, y, 'filled', 'MarkerFaceColor', 'r'); 
hold on; % Keep the scatter plot visible

% 2. Draw the connecting lines
plot(x, y, 'b-', 'LineWidth', 1.5); 
hold off;

xlabel('cell diameter (um)')
ylabel('optimal electrode diameter (um)')
xlim([0 105])
%set(gca, 'XScale', 'log')
title(['Optimal electrode size for different cell diameter, hole'])