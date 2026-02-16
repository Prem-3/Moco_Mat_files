%%
% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Analytical error rate for SC (TAS)
% Author: Adela Vagollari
% Date: WS 2019/2020
%

function [ P_err ] = SC_Analytical(SNR,a,b,N_r )
% This function calculates analytical error rate for SC (TAS) scheme.

% SNR - Range of SNR
% a,b - Modulation parameters
% N_r - Number of receive (transmit) antennas

SNR_lin = 10.^(SNR./10);
P_err   = zeros(1,numel(SNR));

% Analytical formula
for snr  = 1:numel(SNR_lin)
    my   = a*N_r/(pi*SNR_lin(snr));

    Pe_temp = 0;
    for n=0:N_r-1
        fun = @(theta) 1./(b./(2*sin(theta).^2) + (n+1)/SNR_lin(snr));
        Pe_temp = Pe_temp + (factorial(N_r-1)/ (factorial(N_r-1-n) * factorial(n)))*((-1)^n)*integral(fun,0,pi/2);
    end
    P_err(snr) = my*Pe_temp;
end

end



