h = (1/2.51) * [1 -9/4 1/2];  % Channel impulse response
    k_n = 2;   % Number of noncausal taps
    k_c = 5;   % Number of causal taps


    f = zf_equalizer(h, k_n, k_c);
    % Calculate and plot overall impulse response
    overall_response = conv(h, f);
    stem(0:length(overall_response)-1, overall_response, 'filled');
    title('Overall Impulse Response of Channel + ZF Equalizer');
    xlabel('Time Index k');
    ylabel('Amplitude');
    grid on;
%%
q_f = 10;  % Equalizer order
k_0 = 2; 
var_b = 1;   % BPSK symbol variance
var_n = 1e-2;  % Noise variance

[f, var_e] = lin_mmse(h, q_f, k_0, var_b, var_n);
disp('Equalizer Coefficients:');
disp(f.');

disp('Error Variance:');
disp(var_e);

% Plot the overall impulse response
overall = conv(h, f.');
stem(0:length(overall)-1, real(overall), 'filled');
title('Overall Impulse Response of Channel + MMSE Equalizer');
xlabel('Time Index k');
ylabel('Amplitude');
grid on;
%%
h = [0.3, 0.4, 0.8, 1, 0.5];
k_n = 30;
k_c = 30;
f = zf_equalizer(h, k_n, k_c);

sigma_n = 1;  % White noise variance assumed as 1
energy_f = sum(abs(f).^2);
noise_enhancement = sigma_n * energy_f;
fprintf('Noise Enhancement Factor: %.4f\n', noise_enhancement);
r_n = conv(f, conj(fliplr(f))) * sigma_n;
prediction_gain = zeros(1, 10);

for qp = 1:10
    % Extract the relevant autocorrelation vector (ensure it's Hermitian)
    r_part = r_n(length(f):(length(f) + qp - 1));
    [a, e] = levinson(r_part, qp);
    prediction_gain(qp) = 1 / e;
end

figure;
plot(1:10, prediction_gain, '-o', 'LineWidth', 1.5);
xlabel('Prediction Order q_p');
ylabel('Prediction Gain');
title('Prediction Gain vs. Prediction Order');
grid on;

overall_response = conv(h, f);
figure;
stem(0:length(overall_response) - 1, overall_response, 'filled');
title('Overall Impulse Response of Channel + ZF Equalizer');
xlabel('Time Index k');
ylabel('Amplitude');
grid on;


