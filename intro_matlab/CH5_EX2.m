% Mobile Communication Lab
% Institute for Digital Communications, University of Erlangen-Nuremberg
% 
% File: Introduction to MATLAB - Communications Concepts
% Author: Wala' Zakarneh
% Date: SS 2021
%

% Hint: Use the Web to look for functions. However, do not copy and paste
%       code from the Web! Read answers and rewrite in your own style.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Chapter 5 ,  Exercise #2
% Complete the code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% System parameters
N=1000;
% SISO system
Nx = 1;
Nr = 1;  

% Transmitted bit stream
x = round(rand(1,N)); 
% Modulating the bit stream using BPSK
modulated = 2*x-1;

%% -- BEGIN STUDENT CODE --
% Chapter 5 ,  Exercise #2: Uncomment the following line and generate
% a Rayleigh channel of size 1xN
noise_real = randn(N,1);
noise_imag = randn(N,1);
ray_ch = (1/sqrt(2))*noise_real + (1/sqrt(2))*1j*noise_imag;


% Chapter 5 ,  Exercise #2: Uncomment the following line and generate
% AWGN of size 1x(2N-1)
noise_real = randn(N,1);
noise_imag = randn(N,1);
AWGN = sqrt(1)*noise_real + sqrt(1)*1j*noise_imag;
%% -- END STUDENT CODE --

% Pass the signal through the channel
conv_x = conv(ray_ch, modulated);
Rx_input = conv_x + AWGN;

% Compute the matched filter coefficients matched to the Rayleigh (conjugated + time reversed)
Matched_fil = conj(ray_ch(end:-1:1)) ;

%% -- BEGIN STUDENT CODE --
% Chapter 5 ,  Exercise #2: Uncomment the following line and generate
% the output of matched filter usING command 'filter'
Z = filter(Matched_fil, 1, Rx_input);
%% -- END STUDENT CODE --
