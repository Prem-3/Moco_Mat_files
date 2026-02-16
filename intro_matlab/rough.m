%%
Product=T*C;
Product_CT_TT=C'*T';
max_per_col=max(c);
miin_per_row=min(T,[],2);
sum_per_col=sum(T);
c(:,3)=[];
%%
R=[1-1*J,4j; 3+2j,8];
abs_R=abs(r);
I=eye(2);
H=[R,abs_R,I];
size_H=size(H);
%%
Product_AB=A*B;
B_Squared=B.^2;
C=B+A';
sum_col_B=sum(B);
%%
A=[-3 4 2;  1 -0.5 0; 0 5 7]
b=[9;12;5];
x=A\B;
disp(x);
%%
function Pl_cost=pl_urbancost(f_0,hbs,hms,d)
ahms=(1.1*log10f0-0.7)*hms-(1.56*log10(f0)-0.8);
pl_cost=46.3......
    pl_cost=plurbancost(2e3,100,3,8)
display(Pl_cost);
end
%%
f0=;
hbs=;
hms=;
d=;
if f0>150 && f0<1500
    plcost=pathlossurban(f0,hbs,hms,d);
elseif f0>=1500 && f0<=12000
    plcost=plurbancost(f0,hbs,hms,d);
end
frintf('pathloss' , f0,pl_cost);
%%
function dB = w_to_db(P)
dB = 10 * log10(P / 1) + 30;
end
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
%%
f = 1000;                     % frequency in Hz
Fs = 10*f;                    % sampling frequency (10 times f for smoothness)
t = 0 : 1/Fs : 1/f;
x = sin(2 * pi * f * t);
x = sin(2 * pi * f * t);
SNR_dB = 3;
P_noise = P_tx / (10^(SNR_dB/10));
noise = sqrt(P_noise) * randn(size(x));
x_noisy_awgn = x + noise;

rayleigh_fading = raylrnd(1, size(x));
x_rayleigh = x .* rayleigh_fading;
x__noisy_rayleigh = x_rayleigh + noise;

figure;
subplot(3,1,1);
plot(t, x);
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t, x_noisy_awgn);
title('Signal + AWGN Noise (SNR = 3dB)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on

subplot(3,1,3);
plot(t, x_noisy_rayleigh);
title('Signal with Rayleigh Fading + AWGN Noise (SNR = 3dB)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

%%
Profuct=T*C;
Profuct_CT_TT=C'*T';
max_per_col=max(c);
miin_per_row=min(T,[],2);
sum_per_col=sum(T);
c(:,3)=[];
%%
R=[1-1*J,4j; 3+2j,8];
abs_R=abs(r);
I=eye(2);
H=[R,abs_R,I);
size_H=size(H);
%%
Product_AB=A*B;
B_Squared=B.^2;
C=B+A';
sum_col_B=sum(B);
%%
A=[-3 4 2;  1 -0.5 0; 0 5 7]
b=[9;12;5];
x=A\B;
disp(x);
%%
function Pl_cost=pl_urbancost(f_0,hbs,hms,d)
ahms=(1.1*log10f0-0.7)*hms-(1.56*log10(f0)-0.8);
pl_cost=46.3......
    pl_cost=plurbancost(2e3,100,3,8)
display(Pl_cost);
end
%%
f0=;
hbs=;
hms=;
d=;
if f0>150 && f0<1500
    plcost=pathlossurban(f0,hbs,hms,d);
elseif f0>=1500 && f0<=12000
    plcost=plurbancost(f0,hbs,hms,d);
end
frintf('pathloss' , f0,pl_cost);
%%
function dB = w_to_db(P)
dB = 10 * log10(P / 1) + 30;
end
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
%%
f = 1000;                     % frequency in Hz
Fs = 10*f;                    % sampling frequency (10 times f for smoothness)
t = 0 : 1/Fs : 1/f;
x = sin(2 * pi * f * t);
x = sin(2 * pi * f * t);
SNR_dB = 3;
P_noise = P_tx / (10^(SNR_dB/10));
noise = sqrt(P_noise) * randn(size(x));
x_noisy_awgn = x + noise;

rayleigh_fading = raylrnd(1, size(x));
x_rayleigh = x .* rayleigh_fading;
x__noisy_rayleigh = x_rayleigh + noise;

figure;
subplot(3,1,1);
plot(t, x);
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t, x_noisy_awgn);
title('Signal + AWGN Noise (SNR = 3dB)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on

subplot(3,1,3);
plot(t, x_noisy_rayleigh);
title('Signal with Rayleigh Fading + AWGN Noise (SNR = 3dB)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
