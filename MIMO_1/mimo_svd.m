% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File:   Multistream SVD based beamforming
% Author: Adela Vagollari
% Date:   WS 2019/2020

%% Multi-stream SVD based beamforming 
% - Multi-antenna system ( N_t transmit, N_r receive antennas)
% - Perfect CSI at TX and RX
% - Multi-stream beamforming

clear 
%close all
addpath('mat_files')

%% Parameters of the multi-antenna system
L       = 120;                 % Length of transmitted sequence
SNR     = -10:20;              % Range of SNRs (dB) to be tested
SNR_lin = 10.^(SNR./10);       % Linear SNRs
N_iter  = 1e4;                 % Number of iterations per SNR
N_t     = 2;                   % Number of transmit antennas
N_r     = 2;                   % Number of receive antennas
BER     = zeros(numel(SNR), N_iter);

%% --- BEGIN STUDENT CONFIGURATION ---
% Exercise E-17: Choose the number of streams
S = 1;
BER_S1 = BER;
S = 2;
BER_S2 = BER;
%% --- END STUDENT CONFIGURATION ---

if S > min(N_t,N_r)
    S = min(N_t, N_r);
    message = ['Number of streams cannot be bigger than min(N_t,N_r). N set to ', num2str(S), '.'];
    disp(message);
end
y_tilde = zeros(S,1);

%% Simulations

% Channel generation for all iterations, Rayleigh fading
H = sqrt(1/2)*(randn(N_r,N_t,N_iter) + 1i*randn(N_r,N_t,N_iter));   

for snr=1:numel(SNR) 
    
    for iter = 1:N_iter
        if mod(iter,1e2) == 0
            fprintf('SNR: %.2f dB (%d/%d), ITER: %d/%d\n', SNR(snr),snr,numel(SNR),iter,N_iter);
        end

        % Get channel for the current iteration
        h = H(:,:,iter);       
  
        % Data generation and modulation at the transmitter
        data  = randi([0,1],1,L);   % Data generation
        x     = 2*data-1;           % BPSK modulation
        x_hat = zeros(S,L/S);
        
        % Noise generation
        E_sig = mean(abs(x).^2);        % Signal energy
        n_var = N_t*E_sig/SNR_lin(snr); % Noise variance, as function of averaged received power
        noise = sqrt(n_var/2) * (randn(N_r,L/S) + 1i*randn(N_r,L/S) ); % AWGN
        
        % Decomposition of the channel via SVD
        [U,D,V] = svd(h);              
        
        % Partition the modulated sequence in L/S sequences of length S
        x       = reshape(x, S, []);    
        
        for i=1:L/S  
            %% --- BEGIN STUDENT CODE ---
            % Exercise E-16: Uncomment the three following lines and perform
            % pre-processing of the i-th transmit sequence with the right 
            % singular vectors, transmission through the channel h and post-
            % processing with left singular vectors. 
            
            x_tilde =  V(:,1:S) * x(:,i);         % Pre-processing
            y =    h * x_tilde + noise(:,i);             % Reception
            y_tilde =  (U(:,1:S)') * y;         % Post-processing

            %% --- END STUDENT CODE ---

            % Demodulation
            x_hat(:,i) = real(y_tilde)>0; % Demodulation
        end
        
        % BER calculation       
        BER(snr,iter) = (L-length(find(reshape(x_hat,[],L) == data)))/L;  % Overall BER
    end

end
BER = mean(BER,2);   % Average BER over N_iter iterations

%% Plotting results
if ((N_r ~= 2)|| (N_t ~= 2))
    disp('There is no reference plot available for these dimensions.')
    semilogy(SNR,BER,'Marker','*','Linewidth',1,'MarkerSize',5);
    xlabel('Average SNR (dB)')
    ylabel('Bit Error Rate')
    title(sprintf('%dx%d MIMO',N_t,N_r))
    grid minor
    legend(sprintf('BER for S = %d',S));
    
else
    ref_name = sprintf('svd_%d.mat',S);
    load(ref_name);
    semilogy(SNR,BER_ref,'Linestyle','none','Marker','*'); hold on
    semilogy(SNR,BER,'Linewidth',1);
    legend(sprintf('S = %d (reference)',S), sprintf('S = %d (simulation)',S), 'Location','southwest');
    title(sprintf('%dx%d MIMO',N_t,N_r));
    xlabel('Average SNR (dB)'); ylabel('Bit Error Rate');
    grid minor; ylim([1e-6 1]);
end