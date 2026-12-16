
a = 1.663;
b = 1.333;
Col_Input = [0.0 0.447 0.741]; 

numerator_G = [a];
denominator_G = [1, b, a];
G_s = tf(numerator_G, denominator_G);

fprintf('System Parameters: a = %.3f, b = %.3f\n', a, b);
fprintf('Original Transfer Function G(s):\n');
disp(G_s);
fprintf('-------------------------------------------\n');

%% 

figure(5);
[y, t] = step(G_s);

plot(t, y, 'Color', Col_Input, 'LineWidth', 1.5); 

title('Step Response of $G(s) = 1.663 / (s^2 + 1.333s + 1.663)$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('Output (y)','Interpreter', 'latex');
xlabel('Time (seconds)','Interpreter', 'latex');
grid on;

info = stepinfo(G_s, 'SettlingTimeThreshold', 0.02);
max_overshoot_percent = info.Overshoot;
settling_time_seconds = info.SettlingTime;

fprintf('Figure 5: G(s) Metrics (Calculated):\n');
fprintf('Maximum Overshoot (%%): %.2f\n', max_overshoot_percent);
fprintf('Settling Time (seconds, 2%%): %.3f\n', settling_time_seconds);
fprintf('-------------------------------------------\n');



%%

p_values = [
    0.1; 
    0.7; 
    5;  
    15;    
];

figure(6); 
hold on;
title('Effect of Adding a Third Pole ($s=-p$) on Step Response', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('Output (y)','Interpreter', 'latex');
xlabel('Time (seconds)','Interpreter', 'latex');
grid on;

fprintf('Figure 6: Analysis of G_hat(s) with Third Pole (s=-p)\n');

[y0, t0] = step(G_s);
plot(t0, y0, 'k--', 'LineWidth', 1.5, 'DisplayName', 'G(s) - 2nd Order (Baseline)');

for k = 1:length(p_values)
    p = p_values(k);
    
    denominator_G_hat = conv([1, p], denominator_G);
    
    G_hat_s = tf(numerator_G, denominator_G_hat);
    
    [y_hat, t_hat] = step(G_hat_s);
    
    if p < 0.2
        plot_style = {'r', 2.0}; 
    elseif p < 1
        plot_style = {Col_Input, 1.5};
    else
        plot_style = {'g', 1.0}; 
    end

    plot(t_hat, y_hat, 'Color', plot_style{1}, 'LineWidth', plot_style{2}, ...
         'DisplayName', ['\hat{G}(s) - p = ', num2str(p)]);
    
    info_hat = stepinfo(G_hat_s, 'SettlingTimeThreshold', 0.02);
    
    fprintf('p = %.3f: Max Overshoot = %.2f%%, Settling Time = %.3f s\n', ...
        p, info_hat.Overshoot, info_hat.SettlingTime);
end

hold off;
legend('show', 'Location', 'SouthEast', 'Interpreter', 'latex');
fprintf('------------------------------------------------------\n');