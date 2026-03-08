clear; clc; close all;

x0 = [0; 0];

tspan = [0 0.01];

opciones = odeset('MaxStep', 1e-6);

[t, x] = ode45(@WS6, tspan, x0, opciones);

i_L = x(:, 1);
V_c = x(:, 2);

figure;
subplot(2,1,1);
plot(t, i_L, 'b', 'LineWidth', 1.5);
title('Corriente en el Inductor $i_L(t)$', 'Interpreter', 'latex');
xlabel('Tiempo (s)');
ylabel('Corriente (A)');
grid on;

subplot(2,1,2);
plot(t, V_c, 'r', 'LineWidth', 1.5);
title('Voltaje en el Capacitor $V_c(t)$', 'Interpreter', 'latex');
xlabel('Tiempo (s)');
ylabel('Voltaje (V)');
grid on;