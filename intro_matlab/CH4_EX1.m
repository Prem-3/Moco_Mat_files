%%
x = linspace(-10, 10, 100);
t = linspace(-10, 10, 100);
[X, T] = meshgrid(x, t);
Y = exp(-0.9 * (X.^2 + 0.5 * (X - T).^2));
figure;
mesh(X, T, Y)
title('Mesh plot of y = e^{-0.9(x^2 + 0.5(x - t)^2)}')
xlabel('x')
ylabel('t')
zlabel('y')
grid on
figure;
surf(X, T, Y)
title('Surface plot of y = e^{-0.9(x^2 + 0.5(x - t)^2)}')
xlabel('x')
ylabel('t')
zlabel('y')
grid on

%%
k=0:10;
u=double(k>=5);
delta=double(k==3);
figure;
subplot(2,1,1);
stem(k, u, "filled");
title('Unit step function');
xlabel('k');
ylabel('u(k)');
grid on;
subplot(2,1,2);
stem(k, delta, "filled");
title('Unit impulse function');
xlabel('k');
ylabel('delta');
grid on;
