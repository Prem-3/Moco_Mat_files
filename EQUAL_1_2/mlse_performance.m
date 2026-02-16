
clear all;
close all;

% definition of channel impulse response

h=[1 1 1]; % normalization is done in simulation routine


SER_sim_perf=zeros(1,6);
% SER_sim_est_1=zeros(1,6);
EbN0=[4 6 8 10 11 12];
NN=[2 3 5 15 30 50];    % number of transmitted QPSK data blocks 
                        % for different EbN0's

disp('Simulation with perfect channel knowledge')
for i=1:6
  disp(sprintf('Eb/N0 = %3.1f   dB   \n', EbN0(i)))
  [SER_sim_perf(i)]=mlse_sim(h,EbN0(i),NN(i),1e5);
end;

% disp('Simulation with channel estimates')
% G = 
% for i=1:6
%  disp(sprintf('Eb/N0 = %3.1f   dB   \n', EbN0(i)))
%  [SER_sim_est_1(i)]=mlse_sim(h,EbN0(i),NN(i),G);
% end;

EbN0_lin = 10.^(EbN0 / 10);
SER_theory_noISI = 2 * 0.5 * erfc(sqrt(2 * EbN0_lin) / sqrt(2));
SER_theory_ZF_DFE = 2 * 0.5 * erfc(sqrt((2/3) * EbN0_lin) / sqrt(2)); %%%

% semilogy(EbN0,SER_sim_perf);
% hold on
semilogy(EbN0, SER_sim_perf, 'bo-', 'LineWidth', 1.5); hold on;
semilogy(EbN0, SER_theory_noISI, 'r--', 'LineWidth', 1.5);
semilogy(EbN0, SER_theory_ZF_DFE, 'g-.', 'LineWidth', 1.5);
% semilogy(EbN0,SER_sim_est_1,'--');

grid on;
xlabel('E_b/N_0 (dB)');
ylabel('Symbol Error Rate (SER)');
legend('MLSE Simulation', 'QPSK No ISI', 'QPSK ZF-DFE');
title('MLSE vs. QPSK Theoretical SERs');

%% 
clear all;
close all;

% Channel definition
h = [1 1 1];   % Channel with qh = 2
L = length(h); % Channel length

SER_sim_perf = zeros(1,6);     % MLSE with perfect channel
SER_sim_est_20 = zeros(1,6);   % MLSE with estimate using N=20
SER_sim_est_10 = zeros(1,6);   % MLSE with estimate using N=10

EbN0 = [4 6 8 10 11 12]; % dB
NN = [2 3 5 15 30 50];   % # transmitted blocks

disp('Simulation with perfect channel knowledge');
for i = 1:6
    disp(sprintf('Eb/N0 = %3.1f dB', EbN0(i)));
    SER_sim_perf(i) = mlse_sim(h, EbN0(i), NN(i), 1e5); % perfect knowledge
end


G_20 = 20 - L + 1;
disp('Simulation with channel estimation: N = 20');
for i = 1:6
    disp(sprintf('Eb/N0 = %3.1f dB', EbN0(i)));
    SER_sim_est_20(i) = mlse_sim(h, EbN0(i), NN(i), G_20);
end


G_10 = 10 - L + 1;
disp('Simulation with channel estimation: N = 10');
for i = 1:6
    disp(sprintf('Eb/N0 = %3.1f dB', EbN0(i)));
    SER_sim_est_10(i) = mlse_sim(h, EbN0(i), NN(i), G_10);
end

% Theoretical curves
EbN0_lin = 10.^(EbN0 / 10);
SER_theory_noISI = erfc(sqrt(EbN0_lin));               
SER_theory_ZF_DFE = erfc(sqrt((2/3) * EbN0_lin));      

% Plotting
semilogy(EbN0, SER_sim_perf, 'bo-', 'LineWidth', 1.5); hold on;
semilogy(EbN0, SER_sim_est_20, 'rx--', 'LineWidth', 1.5);
semilogy(EbN0, SER_sim_est_10, 'ks-.', 'LineWidth', 1.5);
semilogy(EbN0, SER_theory_noISI, 'g--', 'LineWidth', 1.5);
semilogy(EbN0, SER_theory_ZF_DFE, 'm-.', 'LineWidth', 1.5);

grid on;
xlabel('E_b/N_0 (dB)');
ylabel('Symbol Error Rate (SER)');
legend('Perfect MLSE', 'MLSE (N=20)', 'MLSE (N=10)', ...
       'Theoretical No ISI', 'Theoretical ZF-DFE');
title('MLSE Performance with Channel Estimation');
