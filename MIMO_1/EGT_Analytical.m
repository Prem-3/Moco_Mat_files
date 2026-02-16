%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Analytical error rate for EGC (EGT)
% Author: Adela Vagollari
% Date: WS 2019/2020
%

function [ P_err ] = EGC_Analytical(SNR,a,b,N_r )
% This function calculates analytical error rate for EGC (EGT) scheme.

% SNR - Range of SNR
% a,b - Modulation parameters
% N_r - Number of receive (transmit) antennas

SNR_lin = 10.^(SNR./10);
P_err   = zeros(1,numel(SNR));

% Approximate analytical formula
for snr = 1:numel(SNR_lin)  
    term = factorial(2*(0:N_r-1)) ./ factorial(0:N_r-1) ./ factorial(0:N_r-1);
    P_err(snr) = a/2 * ( 1-sqrt( 2*b*SNR_lin(snr) / (5+2*b*SNR_lin(snr)) ) * sum(term ./( (4.^(0:N_r-1)) .* ( (1+2*b/5*SNR_lin(snr)).^(0:N_r-1) ) )) );
end

end

