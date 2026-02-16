% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Massive MIMO Uplink with ZF
% Author: Adela Vagollari
% Date: WS 2019/2020

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version with ZF.

% Tabula rasa
clear ;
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

%% --- BEGIN STUDENT CONFIGURATION ---
N_r    = 100;
%% --- END STUDENT CONFIGURATION ---

BER_ZF = zeros(1,numel(SNR));

% Distance from the BS to the users (m)
% Uniformly distributed users around BS, stationary for all simulations
distance = randi([10 30],K,1);
% Path loss coefficients, path loss exp=2
beta = 1./(distance).^2;

y    = zeros(N_r,L);
H    = zeros(N_r,K);
r_ZF = zeros(K,L);
x_hat_ZF = zeros(K,L);

%% Simulations
for snr=1:numel(SNR)
    
    fprintf('SNR: %.2f dB\n', SNR(snr));
    
    for iter = 1:N_iter       
        % Channel generation for the current iteration: path loss + Rayleigh fading
        for k=1:K
            H(:,k) = sqrt(beta(k)) * ((1/sqrt(2)) * (randn(N_r,1) + 1i*randn(N_r,1)));
        end
               
        % Transmission
        % [Step #1]: Data generation and modulation at the user terminals       
        data = randi([0,1],K,L);            % Bitstream generation      
        data_mod  = 2*data-1;               % BPSK
        
        % Average received power, H_var=1 & E_s=1
        n_var = K/SNR_lin(snr);
        noise = sqrt(n_var/2) * (randn(N_r,L) + 1i*randn(N_r,L));
        
        % Data block
        x = data_mod;
        % [Step #2]: Signal acquisition at the BS via a Rayleigh fading channel with AWGN
        y = H*x+noise;
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-5: Complete the missing parts of the program for ZF reception,
        % based on the homework answers.
        % F_ZF = 
        %% --- END STUDENT CODE ---

        
        %% --- BEGIN STUDENT CODE ---
        % [Step #3]: Zero Forcing reception at the BS
        % Exercise E-5: Complete the missing parts of the program for ZF reception,
        % based on the homework answers.
        % r_ZF = 
        %% --- END STUDENT CODE ---
        
        % [Step #4]: Demodulation of the processed signal at the BS
        x_hat_ZF = real(r_ZF)>0;
        
        % Calculate BER
        BER_ZF(snr) = BER_ZF(snr) + (K*L-length(find(reshape(data,K*L,[]) == reshape(x_hat_ZF,K*L,[]))))/(K*L);
    end

end

% Average BER
BER_ZF = BER_ZF/N_iter;

%% Plots
semilogy(SNR,BER_ZF,'Linewidth',1,'Color',[0.8500, 0.3250, 0.0980],'DisplayName',sprintf('ZF, Nr = %d (simulation)',N_r)); hold on;
grid minor
xlabel('Signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('ZF receiver, uplink Massive MIMO');
legend('Location','southwest')
if N_r == 100
    load("zf_ref_100.mat")
    semilogy(SNR,BER_ZF_ref,'LineStyle','none','Marker','*','MarkerSize',6,'Color',[0.8500, 0.3250, 0.0980],'DisplayName',sprintf('ZF, Nr = %d (reference)',N_r)); 
end