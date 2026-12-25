clear all

x = [100 50 20 10 5];
y = [2.616 2.19 1.626 1.361 1.14];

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
title('Optimal electrode size for different cell diameter')