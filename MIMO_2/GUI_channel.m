%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Massive MIMO Channel Hardening Demonstration
% Author: Adela Vagollari
% Date: WS 2019/2020
%

% Revision History
% * Adela Vagollari (WS19/20): Initial revision.
% * Aravindh Krishnamoorthy (SS20): Create lab version.

% Tabula Rasa
clear ;
close all;
% Initialize the random number generator
rng(555);

%% Configuration Parameters
% List of number of antennas at BS (10^1,...,10^4)
N_r    = 10.^(1:4);
% Number of users
K      = 10;

H_plot = zeros(numel(N_r),K,K);

%% Simulations
for i=1:length(N_r)
    fprintf('N=%d\n', N_r(i));

    % Generate the massive MIMO channel
    H = (randn(K,N_r(i)) + 1i*randn(K,N_r(i)))/sqrt(2);
    
    % Compute the absolute value of the individual channel coefficients
    H_plot(i,:,:) = abs(H*H')/N_r(i);
end

%% Plots
% Channels cross-correlation 3D
figure ;
for fig=1:numel(N_r)
   subplot(2,(numel(N_r)-2),fig)
   surf(squeeze(H_plot(fig,:,:)));
   colormap winter ;
   name = sprintf('%d \\times %d',K,N_r(fig));
   title(name);
   xlabel('i \rightarrow');
   ylabel('\leftarrow k');
   zlabel('1/N_R |[H H'']_{ik}|');
end
