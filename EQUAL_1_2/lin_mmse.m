function [f,var_e] = lin_mmse(h,q_f,k_0,var_b,var_n);
% f = lin_mmse(h,q_f,k_0,var_b,var_n);

q_h = length(h)-1;  % channel order

% initialization of correlation vector
corr_vec = zeros(q_f+1,1);
% for loop over indices of correlation vector
for ind=0:q_f
	time_ind = k_0-ind;
	if (time_ind >= 0) & (time_ind <= q_h)
		corr_vec(ind+1) = h(time_ind + 1); ...  % has to be completed
	else
		corr_vec(ind+1) = 0;   % otherwise entry is zero
	end
end

akf_h = conv(h,fliplr(conj(h))); % calculation of autocorrelation
akf_h(1:q_h) = [];  			 % truncation of noncausal terms (are redundant)

if length(akf_h) < (q_f+1)  % zero padding if more equalizer taps
							% than nonzero autocorrelation values 
	akf_h = [akf_h zeros(1,q_f+1-length(akf_h))]; 
end

Phi  = toeplitz(akf_h) * var_b + var_n * eye(q_f + 1); ... % here comes the autocorrelation matrix

f = inv(Phi) * corr_vec * var_b; ...      % now the conjugate filter vector and the   
var_e = var_b - (f' * conj(corr_vec)); ...  % noise variance can be calculated
f = conj(f); % conjugation, because conjugate vector
                  % has been calculated
