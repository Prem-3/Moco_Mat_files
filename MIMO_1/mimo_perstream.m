%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File:   Multistream SVD based beamforming 2
% Author: Adela Vagollari
% Date:   WS 2019/2020


%% Multi-stream SVD based beamforming 

% - Multi-antenna system ( N_t transmit, N_r receive antennas)
% - Perfect CSI at TX and RX
% - Multi-stream beamforming

clear 
close all

%% Parameters of the multi-antenna system
L       = 120;                 % Length of the data stream
SNR     = -10:20;              % Range of SNRs (dB)
SNR_lin = 10.^(SNR./10);       % Linear SNRs
N_iter  = 5e3;                 % Number of iterations per SNR
N_t     = 3;                   % Number of transmit antennas
N_r     = 3;                   % Number of receive antennas
S       = min(N_t,N_r);        % Number of streams (or smaller than N)
BER     = zeros(S+1,numel(SNR));

%% Simulations

% Channel generation, Rayleigh fading
H = sqrt(1/2)*(randn(N_r,N_t,N_iter,numel(SNR)) + 1i*randn(N_r,N_t,N_iter,numel(SNR)));   

for snr=1:numel(SNR) 
    
    for iter = 1:N_iter
        h = H(:,:,iter,snr);                 % Get channel, block fading
  
        % Modulation and transmission
        data  = randi([0,1],1,L);            % Data generation
        data_reshape  = reshape(data,S,[]);  % Partition data sequence into streams
        
        x     = 2*data-1;                    % BPSK modulation
        x     = reshape(x, S, []);           % Partition modulated sequence into streams
        x_hat = zeros(S,L/S);       
        
        % Noise generation
        E_sig = mean(abs(x(:)).^2);          % Signal energy
        n_var = N_t*E_sig/SNR_lin(snr);      % Noise variance, as function of averaged received power
        noise = sqrt(n_var/2) * (randn(N_r,L/S) + 1i*randn(N_r,L/S) ); % AWGN
        
        % Channel SVD decomposition
        [U,D,V] = svd(h);                    
        
        for l=1:L/S           
            x_tilde = V(:,1:S)*x(:,l);       % Pre-processing
            y = h*x_tilde + noise(:,l);      % Reception
            y_tilde = U(:,1:S)'*y;           % Post-processing
            x_hat(:,l) = real(y_tilde)>0;    % Demodulation
        end
        
        % BER calculation       
        for n=1:S
            BER(n,snr) = BER(n,snr) + (L/S-length(find(data_reshape(n,:)==x_hat(n,:))))/(L/S);  % Subchannels
        end
        BER(S+1,snr) = BER(S+1,snr) + (L-length(find(reshape(x_hat,[],L) == data)))/L;          % Overall BER
    end

end
BER = BER/N_iter;    % Average BER over N_iter iterations

%% Plotting
load('E-4.mat');
for n=1:S
    semilogy(SNR,BER_ref(n,:),'Linewidth',1); hold on;
    semilogy(SNR,BER(n,:),'Marker','*','MarkerSize',5,'LineStyle','none');
    legend_entries{2*n} = sprintf('Subchannel %d', n) ;
    legend_entries{2*n-1} = sprintf('Subchannel %d (reference)', n) ;
end
semilogy(SNR,BER_ref(S+1,:),'Linewidth',1); 
semilogy(SNR,BER(S+1,:),'Marker','*','MarkerSize',5,'LineStyle','none'); 
legend_entries{2*S+1} = sprintf('Overall BER (reference)');
legend_entries{2*S+2} = sprintf('Overall BER');
legend(legend_entries,'Location','SouthWest')
grid minor
xlabel('Average SNR (dB)')
ylabel('Bit Error Rate')
title(sprintf('%dx%d MIMO',N_t,N_r))
savefig('Figure_2.2.fig')
disp('Results are saved in Figure_2.2.fig');