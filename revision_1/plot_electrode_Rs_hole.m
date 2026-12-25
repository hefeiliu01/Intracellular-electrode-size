clear all

x = [10
    30
    100
    300
    1000];
y = [0.971
    0.713
    0.523
    0.426
    0.346];

figure (2)
scatter(x, y, 'filled', 'MarkerFaceColor', 'r'); 
hold on; % Keep the scatter plot visible

% 2. Draw the connecting lines
plot(x, y, 'b-', 'LineWidth', 1.5); 
hold off;

xlabel('Rs (MOhm)')
ylabel('optimal electrode diameter (um)')
%xlim([0 105])
set(gca, 'XScale', 'log')
title(['Optimal electrode size for different Rs, hole'])