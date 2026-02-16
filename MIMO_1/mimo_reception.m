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
addpath('mat_files')

%% Parameters
L        = 120;                   % Length of the transmitted sequence
SNR      = 0:20;                  % Range of SNRs (dB) to be evaluated
SNR_lin  = 10.^(SNR./10);         % Linear SNRs
N_iter   = 5e4;                   % Number of iterations per SNR
N_t      = 2;                     % Number of transmit antennas (<= N_r)
h_var    = 1;                     % Channel variance

%% --- BEGIN STUDENT CONFIGURATION ---
N_r      = 2;                     % Number of receive antennas
%% --- END STUDENT CONFIGURATION ---

BER_MMSE   = zeros(numel(SNR), N_iter);
BER_ZF     = zeros(numel(SNR), N_iter);
F_ZF       = zeros(N_t,N_r);
F_MMSE     = zeros(N_t,N_r);
r_ZF       = zeros(N_t,1);
r_MMSE     = zeros(N_t,1);
x_hat_ZF   = zeros(N_t,L/N_t);
x_hat_MMSE = zeros(N_t,L/N_t);

% Channel generation for all iterations, Rayleigh flat fading
Channel    = sqrt(h_var/2)*(randn(N_r,N_t,N_iter) + 1i*randn(N_r,N_t,N_iter));  

%% Simulation
for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        if mod(iter,1e4) == 0
            fprintf('SNR: %.2f dB (%d/%d), ITER: %d/%d\n', SNR(snr),snr,numel(SNR),iter,N_iter);
        end

        % Get the channel for the current iteration
        H    = Channel(:,:,iter);   
       
        % Data generation and modulation at the transmitter
        data = randi([0,1],1,L);        % Bit stream
        x    = (2*data-1);              % BPSK modulation
        
        E_s  = mean(abs(x).^2);                    % Energy of transmitted symbols per antenna
        noise_var = N_t*E_s*h_var/SNR_lin(snr);    % Noise variance according to the average SNR definition

        %% --- BEGIN STUDENT CODE ---
        % Exercise E-21: 1. Compute the ZF and MMSE filtering matrices.
        F_ZF = pinv(H);
        F_MMSE = (H'*H + noise_var*eye(N_t)/E_s)^(-1) * H';
        %% --- END STUDENT CODE ---

        x = reshape(x,N_t,L/N_t);   % reshape the transmit signal x to create L/N_t sequences of length N_t each
        
        %% --- BEGIN STUDENT CODE
        % Exercise E-21: Perform the operations described in the following lines

        for i=1:L/N_t
            
            % 2. Transmit the i-th sequence of the transmit signal through the channel H 
            y = H * x(:,i);

            % 3. Generate an AWGN vector with variance = noise_var and length = N_r and add it to the received signal
            noise= sqrt(noise_var/2) * (randn(N_r,1) + 1i*randn(N_r,1));
            y = y + noise;
            
            % 4. Apply the computed ZF and MMSE filters on the received signals
            r_ZF = F_ZF * y;
            r_MMSE = F_MMSE * y;
            
            % 5. Demodulate the filtered signals
            x_hat_ZF(:,i) = real(r_ZF) > 0;
            x_hat_MMSE(:,i) = real(r_MMSE) > 0;
            
        end
        %% --- END STUDENT CODE
        
        % Calculate BERs
        BER_ZF(snr, iter)   = (L-length(find(data==reshape(x_hat_ZF,1,L))))/L;
        BER_MMSE(snr, iter) = (L-length(find(data==reshape(x_hat_MMSE,1,L))))/L;  
    end
end

% Average BERs over N_iter iterations
BER_ZF   = mean(BER_ZF,2);
BER_MMSE = mean(BER_MMSE,2);


%% Plotting

if ((N_r ~= 2) && (N_r ~= 5)) || (N_t ~= 2)
    
    disp('There is no reference error rate values available for these dimensions.')
    semilogy(SNR,BER_ZF,'Linewidth',1,'color',[0, 0.4470, 0.7410]);
    hold on
    semilogy(SNR,BER_MMSE,'Linewidth',1,'color',[0, 0.5, 0]);
    grid minor
    xlabel('Average SNR [dB]')
    ylabel('Bit error rate')
    legend('ZF (simulated)','MMSE (simulated)');
    
    
else
    ref_name = sprintf('mimo_%d.mat',N_r);
    load(ref_name); 
    semilogy(SNR,BER_ZF_sim,'Linewidth',1,'color',[0, 0.4470, 0.7410]); hold on;
    semilogy(SNR,BER_MMSE_sim,'Linewidth', 1, 'color',[0, 0.5, 0]);
    semilogy(SNR,BER_ML,'Linewidth',1,'color',[0.64, 0.08, 0.18]); 
    semilogy(SNR,BER_ZF,'Linestyle','none','Marker','*','color',[0, 0.4470, 0.7410]); hold on;
    semilogy(SNR,BER_MMSE,'Linestyle','none','Marker','o','color',[0, 0.5, 0]);
    
    legend('ZF (reference)', 'MMSE (reference)','ML (reference)','ZF (simulation)','MMSE (simulation)',...
        'Location','southwest');
    grid minor
    xlabel('SNR (dB)');
    ylabel('Bit error rate');
    ylimits = ylim;
    ylim([1e-6 ylimits(2)]);
end
