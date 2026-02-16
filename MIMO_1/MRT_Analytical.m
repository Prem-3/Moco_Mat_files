%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Analytical error rate for MRC (MRT)
% Author: Adela Vagollari
% Date: WS 2019/2020
%

function [ P_err ] = MRC_Analytical(SNR,a,b,N_r)
% This function calculates analytical error rate for MRC (MRT) scheme.

% SNR - Range of SNR
% a,b - Modulation parameters
% N_r - Number of receive (transmit) antennas

SNR_lin = 10.^(SNR./10);
P_err   = zeros(1,numel(SNR));

% Analytical formula
for snr  = 1:numel(SNR_lin)
    my   = sqrt(b*SNR_lin(snr)/(2+b*SNR_lin(snr)));
    P_err(snr) = (a*((1-my)/2)^N_r)*sum((((1+my)/2).^(0:N_r-1)).*factorial(N_r-1+(0:N_r-1))./ (factorial(N_r-1) .* factorial(0:N_r-1)));
end

end

