
N = 10000;   
L = 8;       
H = generate_random_channels(N, L);

k_n = 200;   
k_c = 200;  

noise_enhancement = zeros(N, 1); 

% Loop over all impulse responses
for i = 1:N
    h = H(i, :); 
    
    % Design ZF equalizer
    f = zf_equalizer(h, k_n, k_c);
    
    % Compute noise enhancement: σ²_e / σ²_n = sum(|f[k]|²)
    noise_enhancement(i) = sum(abs(f).^2);
end

%% Plot 
figure;
for j = 1:3
    subplot(3,1,j);
    stem(0:L-1, abs(H(j, :)), 'filled');
    title(sprintf('Magnitude of Impulse Response %d', j));
    xlabel('Time index k');
    ylabel('|h[k]|');
    grid on;
end

%% Histogram of noise enhancement
edges = linspace(1, max(noise_enhancement), 100);
[counts, ~] = histcounts(noise_enhancement, edges);

figure;
bar(edges(1:end-1), counts, 'FaceColor', 'b');
xlabel('Noise Enhancement \sigma^2_e / \sigma^2_n');
ylabel('Frequency');
title('Histogram of Noise Enhancement for ZF Equalizer');
grid on;
