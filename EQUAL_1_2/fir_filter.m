function [y,z_n] = fir_filter(x,h,z_c);
% function [y,z_n] = fir_filter(x,h,z_c);
% function for simulation of a causal FIR filter which generates
% the filter output sample depending on the filter impulse response, the
% current filter input sample, and the current state vector
% 
% Input parameters:  x     current input of filter (scalar)
%                    h     row vector with impulse response of filter
%                          h = [h[0] h[1] ... h[q_h]]
%                          q_h: filter order 
%                    z_c   row vector with current state variables of FIR filter
%                          first vector element corresponds to first delay
%                          element of shift register etc.
% Output parameters: y     current output of filter (scalar)
%                    z_n   row vector with state variables of FIR filter after
%                          the filtering step (can be used as z_c for next 
%                          filtering step)
% 
% W. Gerstacker, 23.05.05


z_c = (z_c(:)).';
h = h(:).';
y = [x z_c] * h.';      % generation of current filter output
z_n = [x z_c(1:end-1)]; % calculation of new state vector

