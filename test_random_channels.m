N = 10000;
L = 8;

H = generate_random_channels(N, L);

% Optional: Display the first few impulse responses
disp('First 3 generated impulse responses:');
disp(H(1:3, :));