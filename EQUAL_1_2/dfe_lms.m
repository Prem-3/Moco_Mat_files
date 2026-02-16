clear all
clc

delay=30;
h = [0.3000 0.4000 0.8000 1.0000 0.5000];
q_h = length(h)-1; % channel order
f_f = zeros(1,55); % preinitialize feedforward filter
q_f = length(f_f)-1; % order of feedforward filter
f_b = zeros(1,4); % preinitialize feedback filter
q_b = length(f_b)-1; % order of feedback filter

% state registers for channel, feedforward,
% filter and feedback filter
Zi_h = zeros(1,q_h);
Zi_f = zeros(1,q_f);
Zi_b = zeros(1,q_b);

% state register for delay sequence

Zi_reg = zeros(1,delay);

% initialization of decided symbol
b_hat = 0;

% preinitialize value of old delay
b_delay= 0;

% simulation length
N = 20000;

% step size
mu = 0.001;

% number of steps for training mode
% --> switch to DD mode
dd_start = 5000;  %700

% initialization of error vector 
error_vec =zeros(1,N);

% loop over time
for ind=1:N
  % generation of random BPSK symbols
  b = sign(randn());
    
  % channel convolution
  [r,Zf_h] = fir_filter(b, h, Zi_h);
  
  % noise addition
  r = fir_filter(b, h, Zi_h);
  r = r + sqrt(0.02) * randn(); %Guassian noise
  
  % feedforward filtering
  [y_f,Zf_f] = fir_filter(r, f_f, Zi_f);
  
  % switch between training and DD mode
  if ind <= dd_start
    % true transmitted symbols with delay from previous iteration
    b_fb = b_delay;
  else
    % estimated symbols from previous iteration
    b_fb = b_hat;
  end
  
  % feedback filtering
  [y_b,Zf_b] = fir_filter(b_fb, f_b, Zi_b);
   % Output of DFE
    y = y_f - y_b;
    
  
  % symbol decision (slicer)
  b_hat = sign(y);
  
  % delayed transmitted symbols
  [b_delay,Zf_reg] = fir_filter(b,[zeros(1,delay) 1],Zi_reg);
  
  % calculate the true error
  true_error = y - b_delay;
  
  % switch between training and DD mode
  if ind <= dd_start
    error = y - b_delay;
  else
    error = y - b_hat;
  end
  
  % update feedforward filter
  f_f = f_f - mu * error * [r Zi_f];
  
  % update feedback filter
  f_b = f_b + mu * error * [b_fb Zi_b];
  
  % save error to error vector
  error_vec(ind) = true_error^2;
  
  
  % update state registers
  Zi_h = Zf_h;
  Zi_b = Zf_b;
  Zi_f = Zf_f;
  Zi_reg = Zf_reg;
end
% plot the averaged error power
avg_error = conv(error_vec, ones(1,100)/100, 'valid');

figure;
plot(avg_error, 'LineWidth', 1.5);
xlabel('Time Index');
ylabel('Averaged Error Power');
title('Learning Curve of LMS-DFE');
grid on;

% Final error variance (after convergence)
final_error_var = mean(error_vec(end-1000:end));
fprintf('Final error variance after convergence: %.5f\n', final_error_var);

