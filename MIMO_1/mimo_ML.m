%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File:   MIMO Reception Schemes
% Author: Adela Vagollari
% Date:   WS 2019/2020

%% MIMO reception schemes

% Maximum Likelihood (ML)
% Minimum Mean Squared Error (MMSE)
% Zero Forcing (ZF)

clear 
close all

%% Parameters
L        = 120;                   % Length of the transmitted sequence
SNR      = 0:20;                  % Range of SNRs (dB)
SNR_lin  = 10.^(SNR./10);         % Linear SNRs
N_iter   = 1e3;                   % Number of simulations per SNR
N_t      = 2;                     % Number of transmit antennas (<= N_r)
N_r      = 2;                     % Number of receive antennas

BER_MMSE   = zeros(1,numel(SNR));
BER_ZF     = zeros(1,numel(SNR));
BER_ML     = zeros(1,numel(SNR));
F_ZF       = zeros(N_t,N_r);
F_MMSE     = zeros(N_t,N_r);
ML_metrics = zeros(2^N_t,1);
r_ZF       = zeros(N_t,1);
r_MMSE     = zeros(N_t,1);
x_hat_ZF   = zeros(N_t,L/N_t);
x_hat_MMSE = zeros(N_t,L/N_t);
x_hat_ML   = zeros(N_t,L/N_t);

% All possible transmitted sequences for ML detection
Sequences = 2*de2bi(0:2^N_t-1,N_t,'left-msb')' - 1;

% Channel generation for all iterations
Channel_var = 1;    % Channel variance
Channel     = sqrt(Channel_var/2)*(randn(N_r,N_t,N_iter,numel(SNR)) + ...
               1i*randn(N_r,N_t,N_iter,numel(SNR)));                        

%% Simulation
for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        
        H    = Channel(:,:,iter,snr);   % Get the channel, block fading 
       
        % Modulation and transmission
        data = randi([0,1],1,L);        % Data generation
        x    = (2*data-1);              % BPSK modulation
        
        % Noise generation
        E_s  = mean(abs(x).^2);                       % Energy of transmitted symbols per antenna
        noise_var = N_t*E_s*Channel_var/SNR_lin(snr); % Noise variance according to average SNR definition
        noise= sqrt(noise_var/2) * (randn(N_r,L/N_t) + 1i*randn(N_r,L/N_t) );  % AWGN
        
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-13: Uncomment the next two lines and compute the ZF and MMSE 
        % filtering matrices.
%        F_ZF = 
%        F_MMSE = 
        %% --- END STUDENT CODE ---
        
        % Partition the modulated sequence
        x = reshape(x,N_t,L/N_t);
        
        % Reception
        for l=1:L/N_t
            y = H*x(:,l) + noise(:,l);
            
            %% --- BEGIN STUDENT CODE
            % Exercise E-13: Uncomment the next two lines and filter the received signals
            % at RX with the ZF and MMSE filtering matrices
%            r_ZF = 
%            r_MMSE = 
            %% --- END STUDENT CODE
            
            
            %% -- BEGIN STUDENT CODE --
            % Exercise E-13: Uncomment the following loop and calculate the ML metric for all possible 
            % transmitted sequences based on equation (2.16). 
            % Sequences are saved as columns of the matrix "Sequences".
%             for i=1:2^N_t
%                 ML_metrics(i) =               
%             end
            
            % Select the sequence with the smallest ML metric:
%            x_hat_ML(:,l) = 
            %% -- END STUDENT CODE --
                   
            % Demodulation
            x_hat_ZF(:,l)   = real(r_ZF)>0;
            x_hat_MMSE(:,l) = real(r_MMSE)>0;
            x_hat_ML(:,l)   = 0.5*x_hat_ML(:,l) + 0.5;
        end
        
        % Calculate BERs
        BER_ZF(snr)   = BER_ZF(snr) + (L-length(find(data==reshape(x_hat_ZF,1,L))))/L;
        BER_MMSE(snr) = BER_MMSE(snr) + (L-length(find(data==reshape(x_hat_MMSE,1,L))))/L;
        BER_ML(snr)   = BER_ML(snr) + (L-length(find(data==reshape(x_hat_ML,1,L))))/L;
    end
end

% Average BERs over N_iter iterations
BER_ZF   = BER_ZF/N_iter;
BER_MMSE = BER_MMSE/N_iter;
BER_ML   = BER_ML/N_iter;


%% Plotting
semilogy(SNR,BER_ML,'Linewidth',1,'color',[0.64, 0.08, 0.18]); hold on;
semilogy(SNR,BER_ZF,'Linewidth',1,'color',[0, 0.4470, 0.7410]); 
semilogy(SNR,BER_MMSE,'Linewidth',1,'color',[0, 0.5, 0]);
legend('ML','ZF','MMSE','Location','southwest');
grid minor
xlabel('SNR (dB)');
ylabel('Bit error rate');
ylimits = ylim;
ylim([1e-6 ylimits(2)]);
