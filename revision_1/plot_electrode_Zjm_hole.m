clear all

x = [10
    100
    400
    1000
    2000];
y = [2.46
    1.82
    1.626
    1.626
    1.626];

figure (2)
scatter(x, y, 'filled', 'MarkerFaceColor', 'r'); 
hold on; % Keep the scatter plot visible

% 2. Draw the connecting lines
plot(x, y, 'b-', 'LineWidth', 1.5); 
hold off;

xlabel('Zjm (MOhm)')
ylabel('optimal electrode diameter (um)')
%xlim([0 105])
set(gca, 'XScale', 'log')
title(['Optimal electrode size for different Zjm, disk'])