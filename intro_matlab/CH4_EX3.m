%%
t = -pi : pi/40 : pi;
y1 = 3 * exp(1j * 2 * pi * t);
y2 = cos(pi * t);
y3 = sin(2 * pi * t / 3);
figure;
plot(t, real(y1), 'r-', 'LineWidth', 1.5)
hold on
plot(t, y2, 'b--', 'LineWidth', 1.5)
plot(t, y3, 'g:', 'LineWidth', 1.5)
xlabel('t')
ylabel('Function value')
title('Plots of functions on t = -\pi : \pi/40 : \pi')
legend('3e^{j2\pi t} (real part)', 'cos(\pi t)', 'sin(2\pi t / 3)')
grid on
hold off