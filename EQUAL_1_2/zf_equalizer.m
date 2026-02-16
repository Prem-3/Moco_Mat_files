function f = zf_equalizer(h, k_n, k_c)
% f = zf_equalizer(h, k_n, k_c)
% h: vector containing channel impulse response
% k_n: number of noncausal terms
% k_c: number of causal terms

q_h = length(h) - 1;   % channel order
    
% Definition of suitable vectors for the residue function
b = [1 zeros(1, q_h)];
a = [h 0];

% Calculation of poles and corresponding expansion coefficients
[R, P, K] = residue(b, a);

% Initialization of causal and noncausal part of equalizer impulse response
f_c = zeros(1, k_c + 1);  
f_n = zeros(1, k_n);

for ind = 1:length(R)
    if abs(P(ind)) <= 1
        for k = 0:k_c
            f_c(k + 1) = f_c(k + 1) + R(ind) * (P(ind))^k;
        end
    else  
        for k = 1:k_n
            f_n(k) = f_n(k) - R(ind) * (P(ind))^(-k);
        end
    end
end

f = [fliplr(f_n) f_c]; % Combine both parts suitably
end
