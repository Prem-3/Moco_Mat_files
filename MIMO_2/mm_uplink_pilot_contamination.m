%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Massive MIMO Uplink
% Author: Adela Vagollari
% Date: WS 2019/2020
%

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

% Massive MIMO Uplink
% Matched Filter Receiver

% Tabula rasa
clear all;
close all;
addpath('mat_files')

% Initialize the random number generator
rng(555);

%% Configuration parameters
% Number of users
K      = 10;
% Length of transmitted sequence
L      = 100;
% Number of antennas per user
N_T_k  = 1;
% SNR range to be tested (in dB)
SNR    = 0:40;
% Linear SNR
SNR_lin= 10.^(SNR./10);
% Number of iterations
N_iter = 1e3;

% Length of reference sequence
L_ref = 64;
% Create Hadamard Matrix for orthogonal pilot signals
hadamardMatrix = hadamard(L_ref);

%% --- BEGIN STUDENT CONFIGURATION ---
% Exercise E-3: Run the program for number of receive antennas N_r = 50, 100, and 200.
% (Change N_r below to change the number of receive antennas.)
N_r    = 100;
%% --- END STUDENT CONFIGURATION ---

BER_MF = zeros(1,numel(SNR));
BER_MF_est_ML = zeros(1,numel(SNR));
% Distance from the BS to the users (m)
% Uniformly distributed users around BS, stationary for all simulations
distance = randi([10 30],K,1); 
distance_c = randi([30 90],K,1); % distance of users from the nearby cell
% Path loss coefficients, path loss exp=2
beta = 1./(distance).^2;
beta_c = 1./(distance).^2; 
y = zeros(N_r,L);
H = zeros(N_r,K);
H_c = zeros(N_r,K); %channel of users from the nearby cell to the base station
r_MF = zeros(K,L);
x_hat_MF = zeros(K,L);

H_estimation = zeros(N_r,K);
%% Simulations
for snr=1:numel(SNR)
    
    fprintf('SNR: %.2f dB\n', SNR(snr));
    
    for iter = 1:N_iter       
        % Channel generation for the current iteration: path loss + Rayleigh fading
        for k=1:K
            H(:,k) = sqrt(beta(k)) * ((1/sqrt(2)) * (randn(N_r,1) + 1i*randn(N_r,1)));
            H_c(:,k) = sqrt(beta_c(k)) * ((1/sqrt(2)) * (randn(N_r,1) + 1i*randn(N_r,1)));
        end
        %% Channel Estimation with pilot contamination
        % Average received power, H_var=1 & E_s=1
        n_var = K/SNR_lin(snr);
        noise_ref = sqrt(n_var/2) * (randn(N_r,L_ref) + 1i*randn(N_r,L_ref));
        noise = sqrt(n_var/2) * (randn(N_r,L) + 1i*randn(N_r,L));       
        % orthogonal pilot sequences
        x_ref_mod = hadamardMatrix(1:K,:);
        % received reference signal
        y_ref = H * x_ref_mod + noise_ref + H_c * x_ref_mod;
        % ML estimation of Channel
        H_est_ML = sqrt(1/n_var)*y_ref*x_ref_mod'*inv(x_ref_mod*x_ref_mod');
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-2: Complete the missing parts of the program for MF reception,
        % based on the homework answers.
        F_MF_est_ML = H_est_ML';
        F_MF = H';
        %% --- END STUDENT CODE ---
        
        % Transmission
        % [Step #1]: Data generation and modulation at the user terminals
        % Bitstream generation
        data = randi([0,1],K,L);
        % BPSK
        data_mod  = 2*data-1;
        
        
        % Data block
        x = data_mod;
        % [Step #2]: Signal acquisition at the BS via a Rayleigh fading channel with AWGN
        y = H*x+noise;
        
        %% --- BEGIN STUDENT CODE ---
        % [Step #3]: Matched filtering reception at the BS
        % Exercise E-1: Complete the missing parts of the program for MF reception,
        % based on the homework answers.
        r_MF = F_MF*y;
        r_MF_est_ML = F_MF_est_ML*y;
        %% --- END STUDENT CODE ---
        
        % [Step #4]: Demodulation of the processed signal at the BS
        x_hat_MF = real(r_MF)>0;
        x_hat_MF_est_ML = real(r_MF_est_ML)>0;
        
        % Calculate BER
        BER_MF(snr) = BER_MF(snr) + (K*L-length(find(reshape(data,K*L,[]) == reshape(x_hat_MF,K*L,[]))))/(K*L);
        BER_MF_est_ML(snr) = BER_MF_est_ML(snr) + (K*L-length(find(reshape(data,K*L,[]) == reshape(x_hat_MF_est_ML,K*L,[]))))/(K*L);
    end

end

% Average BER
BER_MF = BER_MF/N_iter;
BER_MF_est_ML = BER_MF_est_ML/N_iter;
%% Plots
semilogy(SNR,BER_MF,'Linewidth',1,'Marker','*','MarkerSize',4);
grid minor
hold on
semilogy(SNR,BER_MF_est_ML,'Linewidth',1,'Marker','o','MarkerSize',4);
xlabel('Signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('MF receiver, uplink Massive MIMO');
