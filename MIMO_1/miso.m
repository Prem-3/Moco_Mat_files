
% Mobile Communications Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg

% File:   MISO Transmission
% Author: Adela Vagollari
% Date:   WS 2019/2020

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

%% MISO transmission schemes
% Maximum Ratio Transmission (MRT)
% Equal Gain Transmission (EGT)
% Transmit Antenna Selection (TAS)

% Tabula rasa
clear ;
close all ;

%% Parameters
L        = 100;            % Length of the data stream
SNR      = 0:20;           % Range of SNRs to be evaluated
SNR_lin  = 10.^(SNR./10);  % Linear SNR
N_iter   = 5e4;            % Number of simulation iterations per SNR
N_r      = 1;              % Number of receive antennas, fixed to 1
h_var    = 1;              % Channel variance
N_t      = 2;              % Number of transmit antennas

% For each transmission scheme, the BER will be averaged over N_iter
% iterations for each SNR value
BER_MRT  = zeros(numel(SNR), N_iter);
BER_EGT  = zeros(numel(SNR), N_iter);
BER_TAS  = zeros(numel(SNR), N_iter);

% For each transmission scheme, the transmit signal x will have dimensions
% N_t x L
x_MRT    = zeros(N_t,L);
x_EGT    = zeros(N_t,L);
x_TAS    = zeros(N_t,L);


%% Simulations

for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        if mod(iter,1e4) == 0
            fprintf('SNR: %.2f dB (%d/%d), ITER: %d/%d\n', SNR(snr),snr,numel(SNR),iter,N_iter);
        end

        %% --- BEGIN STUDENT CODE ---
        % Exercise E-1: Fill in the missing parts of the program below

        % [Step #1]: Generate a Rayleigh flat fading channel h for the MISO
        % system with N_t transmit antennas.
        h = sqrt(h_var/2)*(randn(N_t,1)+1j*randn(N_t,1));
        
        % [Step #2]: Generate a bit stream of dimensions 1xL and modulate 
        % it using BPSK modulation to create the information signal (vector)
        % s at the transmitter.
        bitstream = randi([0,1],1,L);       
        s  =  2*bitstream-1;          
                
        % [Step #3]: Calculate the precoding weights vector for MRT, EGT, 
        % and TAS transmission schemes. 
        w_MRT =  h / sqrt(sum(abs(h).^2));
        w_EGT =  h ./ abs(h); w_EGT = w_EGT / sqrt(N_t);
        w_TAS = zeros(N_t,1);
         
        [~, n_hat] = max(abs(h));
        w_TAS(n_hat) = h(n_hat) / abs(h(n_hat));
        
        % [Step #4]: Precode the information vector s (containing L symbols) 
        % using the precoding weights calculated above.
        x_MRT =  w_MRT * s;                      % Precoding for MRT
        x_EGT =  w_EGT * s;                     % Precoding for EGT 
        x_TAS =  w_TAS * s;                       % Precoding for TAS       
      
        % [Step #5]: Generate the AWGN vector at the receiver.
        % Hint: First, calculate the noise variance based on the current 
        % value of the average branch SNR, i.e., SNR_lin(snr).
        E_s =   mean(abs(s).^2);                        % Signal energy
        noise_var = E_s / SNR_lin(snr);                    % Noise variance           
        noise =  sqrt(noise_var/2) * (randn(1,L) + 1j * randn(1,L));                       % AWGN vector
                
        % [Step #6]: Transmit the precoded signals x_MRT, x_EGT, and x_TAS 
        % through the Rayleigh channel h. Next, add the noise generated 
        % above to the received signal. 
        y_MRT =  h' * x_MRT + noise;  
        y_EGT = h' * x_EGT + noise;
        y_TAS = h' * x_TAS + noise;

        % [Step #7]: Demodulate the received signals y_MRT, y_EGT, y_TAS.
        data_demod_MRT = real(y_MRT) > 0;
        data_demod_EGT = real(y_EGT) > 0;
        data_demod_TAS = real(y_TAS) > 0;
        
        % [Step #8]: Calculate the BER for each transmission scheme by
        % comparing the original bit stream with the demodulated one.
        BER_MRT(snr, iter) = sum(data_demod_MRT ~= bitstream) / L;
        BER_EGT(snr, iter) = sum(data_demod_EGT ~= bitstream) / L;
        BER_TAS(snr, iter) = sum(data_demod_TAS ~= bitstream) / L;
    end

end

% [Step #9]: Average BER over all iterations for each transmission scheme.
BER_MRT = mean(BER_MRT, 2);
BER_EGT = mean(BER_EGT, 2);
BER_TAS = mean(BER_TAS, 2);

%% --- END STUDENT CODE ---


%% Plotting the results
semilogy(SNR,BER_MRT,'ob','MarkerSize',4); hold on
% Analytical error rate for MRT
semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'b');

semilogy(SNR,BER_EGT,'*r','MarkerSize',4);
% Analytical error rate for EGT 
semilogy(SNR,EGT_Analytical(SNR,1,2,N_t),'r');

semilogy(SNR,BER_TAS,'sg','MarkerSize',4);
% Analytical error rate for TAS
semilogy(SNR,TAS_Analytical(SNR,1,2,N_t),'g');

legend('MRT (simulated)','MRT (analytical)','EGT (simulated)',...
    'EGT (analytical)', 'TAS (simulated)', 'TAS (analytical)');
grid minor
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');
title('Performance of MISO transmission schemes');
