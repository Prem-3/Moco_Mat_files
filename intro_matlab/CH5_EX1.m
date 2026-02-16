%%
f = 1000;
Fs = 10*f;
t = 0 : 1/Fs : 1/f;
x = sin(2 * pi * f * t);

P_tx = sum(x.^2) / length(x);
SNR_dB = 3;
P_noise = P_tx / (10^(SNR_dB/10));
noise = sqrt(P_noise) * randn(size(x));
x_noisy_awgn = x + noise;

%%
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