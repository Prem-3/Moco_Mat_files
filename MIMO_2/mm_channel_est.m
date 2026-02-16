% Mobile Communications Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Channel Estimation in Massive MIMO
% Author: Yuchen Zhang
% Date: WS 2020/2021

% Revision History
% * Yuchen Zhang (WS20/21): Initial revision.
% * Adela Vagollari (SS21): Create lab version.

% Tabula rasa
clear ;
close all;
addpath('mat_files')
% Initialize the random number generator
rng(555);

%% Configuration parameters
K       = 10;                  % Number of users
N_r     = 100;                 % Number of antennas at BS
L       = 100;                 % Length of transmitted sequence
N_T_k   = 1;                   % Number of antennas per user
tau     = 32;                  % Length of pilot sequences
SNR     = 0:2:40;              % SNR range to be tested (in dB)
SNR_lin = 10.^(SNR./10);       % Linear SNR
N_iter  = 5e2;                 % Number of iterations

% Create Hadamard Matrix for orthogonal pilot signals
hadamardMatrix = hadamard(tau);
pilotsMatrix   = hadamardMatrix(1:K,:);

% Distance from the BS to the users (m) (stationary for all simulations)
distance = randi([10 30],K,1);
% Path loss coefficients, path loss exp=2
beta = 1./(distance).^2;

% BER will be averaged over N_iter iterations for each SNR value
BER        = zeros(numel(SNR), N_iter);
BER_est_LS = zeros(numel(SNR), N_iter);

%% Simulations
for snr=1:numel(SNR)
    
    fprintf('SNR: %.2f dB\n', SNR(snr));
    
    for iter = 1:N_iter       
        % Channel generation for the current iteration: path loss + Rayleigh fading
        for k=1:K
            H(:,k) = sqrt(beta(k)) * ((1/sqrt(2)) * (randn(N_r,1) + 1i*randn(N_r,1)));
        end
        
        % Noise generation
        n_var = K/SNR_lin(snr);
        noise_training = sqrt(n_var/2) * (randn(N_r,tau) + 1i*randn(N_r,tau));    % Noise at the BS during the training phase
        noise_data = sqrt(n_var/2) * (randn(N_r,L) + 1i*randn(N_r,L));            % Noise at the BS during the uplink data transmission
        
        % Channel Estimation
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-13: Calculate the matrix of received pilot sequences
        Y = H * pilotsMatrix + noise_training;
        %% --- END STUDENT CODE --- 
        
        %% --- BEGIN STUDENT CODE
        % Exercise E-13: Estimate the channel matrix using the Least Squares method 
        H_hat = Y / pilotsMatrix;
        %% --- END STUDENT CODE
       
        % Data Transmission
        
        % Data generation and modulation at the user terminals
        bitstream = randi([0,1],K,L);       % Bitstream generation
        data_mod  = 2*bitstream-1;          % BPSK modulation         
        x = data_mod;                       % Symbols to be transmitted from K users
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-13: Transmit the signal through the Rayleigh fading
        % channel, add AWGN at the reception, and filter using a MF
        y = H * x + noise_data;
        r_MF_est_LS =  H_hat' * y; 
        %% --- END STUDENT CODE ---
        
        % Ideal MF reception for comparison
        F_MF     = H';                
        r_MF     = F_MF*y;
               
        % Demodulation of the processed signal at the BS
        x_hat = real(r_MF)>0;
        x_hat_est_LS = real(r_MF_est_LS)>0;
        
        % BER calculation
        BER(snr, iter)        = (K*L-length(find(reshape(bitstream,K*L,[]) == reshape(x_hat,K*L,[]))))/(K*L);
        BER_est_LS(snr, iter) = (K*L-length(find(reshape(bitstream,K*L,[]) == reshape(x_hat_est_LS,K*L,[]))))/(K*L);
    end

end

% Average BER
BER        = mean(BER,2);
BER_est_LS = mean(BER_est_LS,2);

%% Plots
semilogy(SNR,BER,'Linewidth',1,'Marker','*','MarkerSize',4,'DisplayName','Perfect CSI');
grid minor
hold on
semilogy(SNR,BER_est_LS,'Linewidth',1,'Marker','o','MarkerSize',4,'DisplayName','LS estimated CSI');
xlabel('Average signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('LS Channel Estimation, Massive MIMO');
legend('Location','southwest')