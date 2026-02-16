%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File:   Analysis of MMSE performance
% Author: Adela Vagollari
% Date:   SS 2020

%% MIMO reception schemes

% Matched Filtering (MF)
% Minimum Mean Squared Error (MMSE)
% Zero Forcing (ZF)

clear 
close all

%% Parameters
L        = 120;                   % Length of the transmitted sequence
SNR      = -10:10:80;             % Range of SNRs (dB)
SNR_lin  = 10.^(SNR./10);         % Linear SNRs
N_iter   = 5e4;                   % Number of simulations per SNR
N_t      = 2;                     % Number of transmit antennas (<= N_r)
N_r      = 2;                     % Number of receive antennas

BER_MMSE   = zeros(1,numel(SNR));
BER_ZF     = zeros(1,numel(SNR));
BER_MF     = zeros(1,numel(SNR));
x_hat_ZF   = zeros(N_t,L/N_t);
x_hat_MMSE = zeros(N_t,L/N_t);
x_hat_MF   = zeros(N_t,L/N_t);

% Channel generation
Channel_var = 1;    % Channel variance
Channel     = sqrt(Channel_var/2)*(randn(N_r,N_t,N_iter,numel(SNR)) + ...
               1i*randn(N_r,N_t,N_iter,numel(SNR)));                        

%% Simulation
for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        
        H    = Channel(:,:,iter,snr);   % Get the channel, block fading 
       
        % Modulation and transmission
        data = randi([0,1],1,L);        % Data generation
        x    = (2*data-1)/sqrt(N_t);    % BPSK modulation
        
        % Noise generation
        E_s  = mean(abs(x).^2);                       % Energy of transmitted symbols per antenna
        noise_var = N_t*E_s*Channel_var/SNR_lin(snr); % Noise variance according to average SNR definition
        noise= sqrt(noise_var/2) * (randn(N_r,L/N_t) + 1i*randn(N_r,L/N_t) );  % AWGN
        
        % Filtering matrices
        F_ZF   = (H'*H)\H';
        F_MMSE = (H'*H +  (noise_var/E_s)*eye(N_t))\H';
        F_MF   = H';
        
        % Partition the modulated sequence
        x = reshape(x,N_t,L/N_t);
        
        % Reception
        for l=1:L/N_t
            y = H*x(:,l) + noise(:,l);
            
            % Linear filtering at RX
            r_ZF   = F_ZF*y;
            r_MMSE = F_MMSE*y;
            r_MF   = F_MF*y;
         
            % Demodulation
            x_hat_ZF(:,l)   = real(r_ZF)>0;
            x_hat_MMSE(:,l) = real(r_MMSE)>0;
            x_hat_MF(:,l)   = real(r_MF)>0;
        end
        
        % Calculate BERs
        BER_ZF(snr)   = BER_ZF(snr) + (L-length(find(data==reshape(x_hat_ZF,1,L))))/L;
        BER_MMSE(snr) = BER_MMSE(snr) + (L-length(find(data==reshape(x_hat_MMSE,1,L))))/L; 
        BER_MF(snr)   = BER_MF(snr) + (L-length(find(data==reshape(x_hat_MF,1,L))))/L;
    end
end

% Average BERs over N_iter iterations
BER_ZF   = BER_ZF/N_iter;
BER_MMSE = BER_MMSE/N_iter;
BER_MF   = BER_MF/N_iter;

%% Plotting
semilogy(SNR,BER_MF,'Linewidth',1,'color',[0.64, 0.08, 0.18]); hold on;
semilogy(SNR,BER_ZF,'Linewidth',1,'color',[0, 0.4470, 0.7410]); 
semilogy(SNR,BER_MMSE,'Linewidth',1,'color',[0, 0.5, 0]);

legend('MF (simulation)','ZF (simulation)', 'MMSE (simulation)','Location','southwest');
grid minor
xlabel('SNR (dB)');
ylabel('Bit error rate');