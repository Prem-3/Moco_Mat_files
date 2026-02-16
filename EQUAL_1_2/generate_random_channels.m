function H = generate_random_channels(N, L)
% Inputs:
%   N - number of impulse responses
%   L - length of each impulse response
%   H - matrix of size N x L 
H = (randn(N, L) + 1i * randn(N, L)) / sqrt(2);
for k = 1:N
    energy = sum(abs(H(k,:)).^2);
    H(k,:) = H(k,:) / sqrt(energy);
end
end