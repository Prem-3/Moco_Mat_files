% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Massive MIMO Downlink
% Author: Adela Vagollari
% Date: WS 2019/2020

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

% Tabular rasa
clear ;
close all;
addpath('mat_files')
% Initialize the random number generator
rng(555);

%% Configuration parameters
N_t      = 1024;          % Number of BS antennas
L        = 100;           % Length of transmitted sequence
SNR      = 0:3:40;        % Range of SNRs (dB)
SNR_lin  = 10.^(SNR./10); % Linear SNRs

%% --- BEGIN STUDENT CONFIGURATION ---
% Configure the load factor 'F'
F   = 0.1;
% Nr. of iterations (Hint: For F=0.1 use N_iter=5e2 and F=0.8 use N_iter=1e2.)
N_iter = 5e2;
%% --- END STUDENT CONFIGURATION ---
K = floor(N_t*F);  % Number of users

% For each precoding scheme, the BER for each user will be averaged over 
% N_iter iterations for each SNR value
BER_CB   = zeros(K,numel(SNR), N_iter);
BER_RZF  = zeros(K,numel(SNR), N_iter);

% The transmit signal s will have dimensions N_t x L
s_CB     = zeros(N_t,L);
s_RZF    = zeros(N_t,L);
F_CB     = zeros(N_t,K);
F_RZF    = zeros(N_t,K);

% Distance from the BS to the users (m), users are uniformly distributed
% around BS and are stationary for all simulations
distance = randi([10 30],K,1);
beta     = 1./(distance).^2;    % Path loss coefficients, path loss exp=2

%% Simulation
for snr=1:numel(SNR)
   
    for iter = 1:N_iter
        if mod(iter,100) == 0
            fprintf('SNR: %.2f dB (%d of %d), ITER: %d/%d\n', SNR(snr),snr,numel(SNR),iter,N_iter);
        end

        % Channel for this iteration, incorporating path loss
        H = (1/sqrt(2))*(randn(N_t,K) + 1i*randn(N_t,K))*diag(sqrt(beta));           % here the uplink channel is generated
        
        for k=1:K
            %% --- BEGIN STUDENT CODE ---
            % Exercise E-7: Uncomment the following line and calculate the CB precoding filter for the k-th user
             F_CB(:,k) =  H(:,k) / norm(H(:,k));

            %% --- END STUDENT CODE ---
        end
        
        %% --- BEGIN STUDENT CODE ---
        % RZF precoding matrix
        lambda = K/SNR_lin(snr);
       
        %Exercise E-7: Uncomment the following line and calculate the RZF precoding filter
         F_RZF =  H / (H'*H + lambda*eye(K));      
        %% --- END STUDENT CODE ---
       
        % Compute power normalization factor, rho_RZF, for F_RZF
        rho_RZF = trace(F_RZF'*F_RZF);
        F_RZF = sqrt(K/rho_RZF)*F_RZF;
               
        % [Step #1]: Data generation and modulation at the BS
        data = randi([0,1],K,L);               % Bitstream generation
        data_mod  = 2*data-1;                  % Modulation  
        x = data_mod;                          % Vector of symbols to be transmitted
        
        % [Step #2]: Precoding at the BS
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-7: Uncomment the following lines and calculate the CB and RZF precoded signals
         s_CB = F_CB * x; 
         s_RZF = F_RZF * x;
        %% --- END STUDENT CODE ---
        
        % Noise generation
        noise_var = K/SNR_lin(snr);
        noise = sqrt(noise_var/2) * (randn(K,L) + 1i*randn(K,L));
        
        % [Step #3]: Signal acquisition at the users via a Rayleigh fading channel with AWGN
        %% --- BEGIN STUDENT CODE ---
        % Exercise E-7: Uncomment the two following lines and calculate the received signals
         y_CB = H' * s_CB + noise; 
         y_RZF = H' * s_RZF + noise; 
        %% --- END STUDENT CODE ---
        
        % [Step #4]: Demodulation at the user terminals
        y_hat = real(y_CB)>0;
        y_hat_RZF = real(y_RZF)>0;
        
        % Calculate BER for each user
        for k=1:K
            BER_CB(k,snr,iter)  = (L-length(find(data(k,:)==y_hat(k,:))))/L;
            BER_RZF(k,snr,iter) = (L-length(find(data(k,:)==y_hat_RZF(k,:))))/L;
        end
        
    end

end

% Average BERs
BER_CB = mean(BER_CB,3);
BER_RZF = mean(BER_RZF,3);

%% Plots
% Plot BER vs SNR for one of the users 1:K
semilogy(SNR,BER_CB(1,:),'LineStyle','none','Marker','*','Color','b','DisplayName',sprintf('CB, N_T = %d (simulation)',N_t));
hold on
grid minor     
semilogy(SNR,BER_RZF(1,:),'LineStyle','none','Marker','*','Color','r','DisplayName',sprintf('RZF, N_T = %d (simulation)',N_t));
legend('Location','southwest');
xlabel('Average signal to noise ratio in [dB]');
ylabel('Bit error rate');
title('Precoding schemes for  Massive MIMO');
if N_t == 1024 && F==0.1
    load("dl1024.mat")
    semilogy(SNR,BER_CB_ref(1,:),'LineWidth',1,'Color','b','DisplayName',sprintf('CB, N_T = %d (reference)',N_t));
    semilogy(SNR,BER_RZF_ref(1,:),'LineWidth',1,'Color','r','DisplayName',sprintf('RZF, N_T = %d (reference)',N_t));
end