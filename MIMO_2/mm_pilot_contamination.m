% Mobile Communications Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Pilot Contamination in Massive MIMO
% Author: Yuchen Zhang
% Date: WS 2020/2021

% Revision History
% * Yuchen Zhang (WS20/21): Initial revision.
% * Adela Vagollari (SS21): Create lab version.

% Tabula rasa
clear ;
close all;
% Initialize the random number generator
rng(555);

%% Configuration parameters
K       = 10;                  % Number of users
N       = 100;                 % Number of antennas at BSs of both cells
L       = 100;                 % Length of transmitted sequence
N_T_k   = 1;                   % Number of antennas per user
tau     = 32 ;                 % Length of pilot sequences
SNR     = 0:2:44;              % SNR range to be tested (in dB)
SNR_lin = 10.^(SNR./10);       % Linear SNR
N_iter  = 5e3;                 % Number of iterations

% Create Hadamard Matrix for orthogonal pilot signals
hadamardMatrix = hadamard(tau);
pilotsMatrix   = hadamardMatrix(1:K,:);

% Users are uniformly distributed around BS 1 and are considered stationary for all simulations
distance_1 = randi([10 30],K,1); % distance of users in the first cell from BS 1
distance_2 = randi([30 90],K,1); % distance of users in the nearby cell from BS 1

% Path loss coefficients, path loss exp=2
beta_1 = 1./(distance_1).^2;
beta_2 = 1./(distance_2).^2; 

BER        = zeros(K, numel(SNR), N_iter);
BER_est    = zeros(K, numel(SNR), N_iter);
BER_est_pc = zeros(K, numel(SNR), N_iter);

%% Simulations
for snr=1:numel(SNR)
    
    fprintf('SNR: %.2f dB\n', SNR(snr));
    
    for iter = 1:N_iter       
        % Uplink channel generation for the current iteration: path loss + Rayleigh fading
        for k=1:K
            H_1(:,k) = sqrt(beta_1(k)) * ((1/sqrt(2)) * (randn(N,1) + 1i*randn(N,1)));     % Channel from the k-th user of cell 1 to BS 1
            H_2(:,k) = sqrt(beta_2(k)) * ((1/sqrt(2)) * (randn(N,1) + 1i*randn(N,1)));     % Channel from the k-th user of cell 2 to BS 1
        end
        
        % Noise generation
        n_var = K/SNR_lin(snr);
        noise_training = sqrt(n_var/2) * (randn(N,tau) + 1i*randn(N,tau));    % Noise at BS 1 during the training phase
        noise_data = sqrt(n_var/2) * (randn(K,L) + 1i*randn(K,L));            % Noise at the users of cell 1 during data transmission
        
        % Channel Estimation
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-17: Calculate the matrix of received pilot sequences in BS 1 for both cases with and without pilot contamination
        Y    =  H_1 * pilotsMatrix + noise_training;                    % without pilot contamination effect
        Y_PC =   H_1 * pilotsMatrix + H_2 * pilotsMatrix + noise_training;                   % with pilot contamination effect
        %% --- END STUDENT CODE --- 
        
        %% --- BEGIN STUDENT CODE
        % Exercise E-17: Estimate the channel matrix using the Least Squares method 
        H_hat    =   Y * pinv(pilotsMatrix);               % channel estimation in the scenario without pilot contamination
        H_hat_PC =   Y_PC * pinv(pilotsMatrix);               % channel estimation in the scenario with pilot contamination
              

        % Exercise E-17: Calculate CB vectors
        for k=1:K           
            F_CB(:,k) =   H_1(:,k) / norm(H_1(:,k));                   % beamforming vectors based on the ideal channel
            F_CB_hat(:,k) =  H_hat(:,k) / norm(H_hat(:,k));                % beamforming vectors based on the estimated channel 
            F_CB_hat_PC(:,k) = H_hat_PC(:,k) / norm(H_hat_PC(:,k));              % beamforming vectors based on the estimated channel with pilot contamincation
        end
        %% --- END STUDENT CODE

        % Data Transmission

        % Data generation and modulation at the user terminals
        bitstream = randi([0,1],K,L);      % Bitstream generation
        data_mod  = 2*bitstream-1;         % BPSK modulation          
        x         = data_mod;              % Block of symbols to be transmitted
        
        % Conjugate Beamforming precoding
        s = F_CB*x;
        s_est = F_CB_hat*x;
        s_est_pc = F_CB_hat_PC*x;

        %% --- BEGIN STUDENT CODE ---
        % Exercise E-17: Perform signal acquisition at the users via the
        % Rayleigh fading channel with AWGN for the transmit signals s,
        % s_est, and s_est_pc
        y =      H_1' * s + noise_data;                             % received signal in the scenario with perfect CSI
        y_est =    H_1' * s_est + noise_data;                           % received signal in the scenario with estimated CSI, without pilot contamination
        y_est_pc =  H_1' * s_est_pc + noise_data;                          % received signal in the scenario with estimated CSI, with pilot contamination
        %% --- END STUDENT CODE ---


        % Demodulation of the received signals at the users
        x_hat = real(y)>0;
        x_hat_est = real(y_est)>0;
        x_hat_est_pc = real(y_est_pc)>0;

        % BER calculation
        for k=1:K
            BER(k,snr, iter) = (L-length(find(bitstream(k,:)==x_hat(k,:))))/L;
            BER_est(k,snr, iter) = (L-length(find(bitstream(k,:)==x_hat_est(k,:))))/L;
            BER_est_pc(k,snr, iter) = (L-length(find(bitstream(k,:)==x_hat_est_pc(k,:))))/L;
        end
    end

end

% Average BERs
BER = mean(BER, 3);
BER_est = mean(BER_est, 3);
BER_est_pc = mean(BER_est_pc,3);

%% Plots
color1 = [0, 0.4470, 0.7410];
color2 = [0.8500, 0.3250, 0.0980];
color3 = [0.9290, 0.6940, 0.1250];
load('pc.mat')

semilogy(SNR,BER_ref(1,:),'Linewidth',1,'Color',color1,'DisplayName','Perfect CSI (reference)');
grid minor
hold on
semilogy(SNR,BER(1,:),'LineStyle','none','Marker','*','MarkerSize',4,'Color',color1,'DisplayName','Perfect CSI (simulation)');

semilogy(SNR,BER_est_ref(1,:),'Linewidth',1,'Color',color2,'DisplayName','LS est. (reference)');
semilogy(SNR,BER_est(1,:),'LineStyle','none','Marker','o','MarkerSize',4,'Color',color2,'DisplayName','LS est. (simulation)');

semilogy(SNR,BER_est_pc_ref(1,:),'Linewidth',1,'MarkerSize',4,'Color',color3,'DisplayName','LS est., pilot contamination (reference)');
semilogy(SNR,BER_est_pc(1,:),'LineStyle','none','Marker','+','MarkerSize',4,'Color',color3,'DisplayName','LS est., pilot contamination (simulation)');

xlabel('Signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('LS Channel Estimation, Massive MIMO');
legend('Location','southwest')
ylim([1e-5 1])