% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Demonstration of Massive MIMO Channel Hardening (PDF of user 1's SINR)
%
% Author: Adela Vagollari
% Date: WS 2019/2020


% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

clear 
close all

%% Parameters
N      = 10.^(1:4);       % Number of antennas at BS
N_iter = 1e4;             % Number of iterations
K      = 10;              % Number of users
noise_var = 1;            % Noise variance

SINR   = zeros(length(N),N_iter);
H_plot = zeros(numel(N),K,K);

%% Simulations
for i=1:length(N)
    fprintf('N=%d\n', N(i));
    
    for iter=1:N_iter

        % Generate channel H for the current iteration
        H = (1/sqrt(2)) * (randn(N(i),K) + 1j*randn(N(i),K));
        
        %% --- BEGIN STUDENT CODE ---
        % Compute the interference term for user 1
  ---      HHH = H' * H;
 ----       signal_power = abs(HHH(1,1) /  N(i))^2;
        
        interference = 0;
        for k=2:K
            interference = interference + abs(H(:,1)'*H(:,k)/N(i))^2 / abs(H(:,1)'*H(:,1)/N(i))^2;
        end
        
        % Computer user 1's SINR
        SINR(i,iter) = (norm(H(:,1))^2/N(i))^2/(interference + noise_var);

        %% --- END STUDENT CODE ---
    end
end

%% Plotting
for i=1:length(N)
    [h,x] = hist(SINR(i,:),N_iter/100);
    h = h/trapz(x,h);
    plot(x,h,'LineWidth',1.5);
    hold on;
    legends{i} = sprintf('N_R=%d', N(i));
end
grid minor
xlim([0,2])
legend(legends,'Location','NorthWest');
title('PDF of SINR')
xlabel('SINR');
ylabel('Probability density');
