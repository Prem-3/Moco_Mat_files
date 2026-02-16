%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: SIMO combining schemes
% Author: Adela Vagollari
% Date: WS 2019/2020

%% Diversity combining schemes
% Maximum Ratio Combining (MRC)
% Egual Gain Combining (EGC)
% Selection Combining (SC)

% Tabula rasa
clear ;
close all ;

%% Parameters                   
L       = 100;                   % Length of the data stream
SNR     = 0:20;                  % Range of SNRs to be evaluated
SNR_lin = 10.^(SNR./10);         % Linear SNR
N_iter  = 1e3;                   % Number of iterations per SNR
N_t     = 1;                     % Number of transmit antennas, fixed to 1
h_var   = 1;                     % Channel variance
BER_MRC = zeros(1,numel(SNR));
BER_EGC = zeros(1,numel(SNR));
BER_SC  = zeros(1,numel(SNR));
y_MRC   = zeros(1,L); y_EGC = zeros(1,L); y_SC = zeros(1,L);

%% -- BEGIN STUDENT CONFIGURATION --
% Choose number of receive antennas
N_r     = 4;                     
%% -- END STUDENT CONFIGURATION --

%% Simulation
% Channel generation for all iterations,  Rayleigh flat fading
H     = sqrt(h_var/2)*(randn(N_r,N_iter,numel(SNR)) + 1i*randn(N_r,N_iter,numel(SNR)));   

for snr=1:numel(SNR)
    
    for iter = 1:N_iter
        
        % Channel for the current iteration (block fading)
        h = H(:,iter,snr);   
        
        % Modulation and transmission
        data = randi([0,1],1,L);                               % Binary data generation
        s  = 2*data-1;                                         % BPSK modulation
        
        E_sig = mean(abs(s).^2);                               % Signal energy
        n_var = E_sig*h_var/SNR_lin(snr);                      % Noise variance, as function of average received power
        n = sqrt(n_var/2) * (randn(N_r,L) + 1i*randn(N_r,L) ); % AWGN generation
 
        %% -- BEGIN STUDENT CODE --
        % Calculate combining coeffiecients   
        w_MRC = conj(h);                   % MRC
        w_EGC = exp(-1j*angle(h));         % EGC
        [~,index] = max(abs(h).^2);
        w_SC = zeros(N_r,1);
        w_SC(index) = conj(h(index));      % SC      
        %% -- END STUDENT CODE -- 
        
        %% -- BEGIN STUDENT CODE --
        % Signal reception and combining
        for l = 1:L
            y = s(l)*h + n(:,l);            % Signal received due to transmission of the l-th symbol
            y_MRC(l) = sum(w_MRC.*y);       % Combining with MRC
            y_EGC(l) = sum(w_EGC.*y);       % Combining with EGC
            y_SC(l)= sum(w_SC.*y);          % Combining with SC
        end       
        %% -- END STUDENT CODE -- 
         
        % Demodulation       
        data_demod_MRC = real(y_MRC)>0;
        data_demod_EGC = real(y_EGC)>0;
        data_demod_SC  = real(y_SC)>0;
              
        % BER Calculation
        BER_MRC(snr) = BER_MRC(snr) + (L-length(find(data==data_demod_MRC)))/L;
        BER_EGC(snr) = BER_EGC(snr) + (L-length(find(data==data_demod_EGC)))/L;
        BER_SC(snr)  = BER_SC(snr) + (L-length(find(data==data_demod_SC)))/L;
    end
 
end

% Average BER
BER_MRC = BER_MRC/N_iter;
BER_EGC = BER_EGC/N_iter;
BER_SC  = BER_SC/N_iter;

%% Plotting
semilogy(SNR,BER_MRC,'ob','MarkerSize',4);
hold on
semilogy(SNR,MRC_Analytical(SNR,1,2,N_r),'b');  % Analytical error rate for MRC
semilogy(SNR,BER_EGC,'*r','MarkerSize',4);
semilogy(SNR,EGC_Analytical(SNR,1,2,N_r),'r');  % Analytical error rate for EGC 
semilogy(SNR,BER_SC,'sg','MarkerSize',4);
semilogy(SNR,SC_Analytical(SNR,1,2,N_r),'g');   % Analytical error rate for SC
grid minor
legend('MRC (simulated)','MRC (analytical)','EGC (simulated)','EGC (analytical)', 'SC (simulated)', 'SC (analytical)');
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');