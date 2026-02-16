% Mobile Communication Lab
%. Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Massive MIMO Uplink
% Author: Adela Vagollari
% Date: WS 2019/2020

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

% Tabula rasa
clear ;
close all;
addpath('mat_files')
% Initialize the random number generator
rng(555);

%% Configuration parameters
K        = 10;                  % Number of users
L        = 100;                 % Length of transmitted sequence
N_T_k    = 1;                   % Number of antennas per user
SNR      = 0:40;                % SNR range to be tested (in dB)
SNR_lin  = 10.^(SNR./10);       % Linear SNR
N_iter   = 1e3;                 % Number of iterations
distance = randi([10 30],K,1);  % Distance from the BS to the users (m)
beta     = 1./(distance).^2;    % Path loss coefficients, path loss exp=2

%% --- BEGIN STUDENT CONFIGURATION ---
N_r    = 100;
%% --- END STUDENT CONFIGURATION ---

% For each detection scheme, the BER will be averaged over N_iter
% iterations for each SNR value
BER_MF = zeros(numel(SNR), N_iter);
BER_ZF = zeros(numel(SNR), N_iter);

% The received signal y will have dimensions N_r x L
y = zeros(N_r,L);
H = zeros(N_r,K);
r_MF = zeros(K,L);
x_hat_MF = zeros(K,L);

%% Simulations
for snr=1:numel(SNR)
    
    fprintf('SNR: %.2f dB\n', SNR(snr));
    
    for iter = 1:N_iter       
        % Channel generation for the current iteration: path loss + Rayleigh fading
        for k=1:K
            H(:,k) = sqrt(beta(k)) * ((1/sqrt(2)) * (randn(N_r,1) + 1i*randn(N_r,1)));
        end
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-1: Uncomment the following lines and calculate the
        % Matched filter and Zero-Forcing filter
        F_MF = H';
        F_ZF =  inv(H' * H) * H';
        %% --- END STUDENT CODE ---
        
        % Transmission
        % [Step #1]: Data generation and modulation at the user terminals
        data = randi([0,1],K,L);  % Bitstream generation
        data_mod  = 2*data-1;     % BPSK modulation
        
        % Average received power, H_var=1 & E_s=1
        noise_var = K/SNR_lin(snr);
        noise = sqrt(noise_var/2) * (randn(N_r,L) + 1i*randn(N_r,L));
        
        x = data_mod;

        % [Step #2]: Signal acquisition at the BS via a Rayleigh fading channel with AWGN
        y = H*x+noise;
        
        % [Step #3]: Matched filtering reception at the BS
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-1: Uncomment the following lines and calculate the
        % filtered received signal using the MF and ZF filters
         r_MF = F_MF * y;
         r_ZF = F_ZF * y;
        %% --- END STUDENT CODE ---
        
        % [Step #4]: Demodulation of the processed signal at the BS
        x_hat_MF = real(r_MF)>0;
        x_hat_ZF = real(r_ZF)>0;
        
        % Calculate BER
        BER_MF(snr, iter) = (K*L-length(find(reshape(data,K*L,[]) == reshape(x_hat_MF,K*L,[]))))/(K*L);
        BER_ZF(snr, iter) = (K*L-length(find(reshape(data,K*L,[]) == reshape(x_hat_ZF,K*L,[]))))/(K*L);
    end

end

% Average BER
BER_MF = mean(BER_MF,2);
BER_ZF = mean(BER_ZF,2);


%% Plots
p1 = semilogy(SNR,BER_MF,'LineStyle','none','Marker','*','MarkerSize',6,'Color',[0, 0.4470, 0.7410]); hold on;
p2 = semilogy(SNR,BER_ZF,'LineStyle','none','Marker','*','MarkerSize',6,'Color',[0.8500, 0.3250, 0.0980]);
grid minor
xlabel('Average signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('MF receiver, uplink Massive MIMO');
if N_r == 100
    load("mf_ref_100.mat")
    load("zf_ref_100.mat")
    p3 = semilogy(SNR,BER_MF_ref,'Linewidth',1,'Color',[0, 0.4470, 0.7410]); 
    p4 = semilogy(SNR,BER_ZF_ref,'Linewidth',1,'Color',[0.8500, 0.3250, 0.0980]); 
    legend([p1(1), p2(1), p3(1), p4(1)], sprintf('MF, Nr = %d (simulation)',N_r), sprintf('ZF, Nr = %d (simulation)',N_r), sprintf('MF, Nr = %d (reference)',N_r), sprintf('ZF, Nr = %d (reference)',N_r))
else
    legend([p1(1), p2(1)], sprintf('MF, Nr = %d (simulation)',N_r), sprintf('ZF, Nr = %d (simulation)',N_r))
end
legend('Location','southwest')
