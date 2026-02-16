% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Alamouti Code
% Author: Adela Vagollari
% Date: WS 2019/2020

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

%% Alamouti-Code 
% This script implements Alamouti Code with 2 transmit and 1 receive antennas

% Tabula rasa
clear;
close all;

%% Parameters
L       = 2;              % Length of transmitted sequence, one symbol per transmit antenna (no block transmission included here)
SNR     = 0:20;           % Range of SNRs to be tested
SNR_lin = 10.^(SNR./10);  % Linear SNR
N_iter  = 5e4;            % Number of iterations per SNR
N_t     = 2;              % Number of transmit antennas, fixed
h_var   = 1;              % Channel variance

BER     = zeros(numel(SNR), N_iter);
X       = zeros(2);

%% Simulations

% Channel generation for all iterations, Rayleigh flat fading
H = sqrt(h_var/2)*(randn(N_t,N_iter) + 1i*randn(N_t,N_iter));

for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        if mod(iter,1e4) == 0
            fprintf('SNR: %.2f dB (%d/%d), ITER: %d/%d\n', SNR(snr),snr,numel(SNR),iter,N_iter);
        end

        % [Step #1]: Get the channel for the current iteration
        h = H(:,iter)';
        
        % [Step #2]: Generate and modulate bit stream at the transmitter        
        bitstream = randi([0,1],1,L);    % Binary data generation        
        s = 2*bitstream-1;               % BPSK modulation             
        E_s  = mean(abs(s).^2);          % Signal energy
        % Constant transmit power = E_s = 1, due to normalization of X. 

        % [Step #3]: Generate space-time transmission matrix (Alamouti's
        % code) based on the data symbols
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-13: Uncomment the following line and compute the
        % space-time transmission matrix X 
        X = sqrt(1/2)*[s(1) s(2); -conj(s(2)) conj(s(1))];
 
        %% --- END STUDENT CODE ---

        % [Step #4]: Signal acquisition at the receiver via a Rayleigh fading
        % channel with AWGN. Converting to equivalent representation

        noise_var = E_s*h_var/SNR_lin(snr);
        noise = sqrt(noise_var/2) * (randn(1,N_t) + 1i*randn(1,N_t) );       % AWGN at the receiver
        
        y = h*transpose(X)+noise;
        y_hat = [y(1); conj(y(2))];       
        
        % [Step #5]: MRT Processing at the user terminals
        F = sqrt(1/2)*[h(1) h(2); conj(h(2)) -conj(h(1))];
        y_est = (2/(abs(h(1))^2 + abs(h(1))^2))*F'*y_hat; 
        
        % [Step #6]: Demodulation of the processed signal at the receiver.
        data_demod = real(y_est)>0;
        
        % BER calculation
        BER(snr, iter) = (L-length(find(bitstream==data_demod.')))/L;
        
    end
    
end
    
% BER averaging
BER = mean(BER,2);

%% Plotting results
semilogy(SNR,BER,'r');
hold on; grid minor
% Compare with MRT, observe the 3dB loss
semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'b');
legend('Alamouti transmission','MRT');
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');
title('Alamouti transmission vs MRT');
