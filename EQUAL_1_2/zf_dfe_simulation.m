h= [0.3000  0.4000  0.8000 1.0000 0.5000];  % channel vector
q_h = length(h)-1;   % channel order


f = conv([zeros(1,60), 1, zeros(1,60)], fliplr(h)); % here comes the calculation of the linear equalizer vector

akf_f = f / sum(h.^2); % calculation of the linear equalizer filter acf

q_p = 4;     % order of prediction filter

% causal and noncausal parts of acf
akf_n = akf_f(1:60);
akf_c = akf_f(61:121);

r_vec = akf_n(57:60);        % matrix and vector for 
corr_vec = akf_n(56:-1:53).'; % noise predictor calculation
R = toeplitz(r_vec);
 

% coefficient vector of noise predictor
p = inv(R) * corr_vec;

% prediction error filter
p_e = [1 -p.'];

f_f = akf_c; % total feedforward filter
q_f = length(f_f)-1;

f_b = -fliplr(akf_n(end-q_p+1:end)); % feedback filter
q_b = length(f_b)-1;

% state register for channel, feedforward
% filter and feedback filter
Zi_h = zeros(1,q_h);
Zi_f = zeros(1,q_f);
Zi_b = zeros(1,q_b);

% state register for delayed sequence
Zi_reg = zeros(1,30);

% initialization of error vector (empty)
error_vec = [];

% initialization of decided symbol
b_hat = 0;

% simulation length
N = 50000;

% loop over time
for ind=1:N

	b = sign(randn());  % here comes the generation of random
             % BPSK symbols

	% delayed transmitted symbols
	[b_delay,Zf_reg] = fir_filter(b,[zeros(1,30) 1],Zi_reg);

	[y_h,Zf_h] = fir_filter(b, h, Zi_h); % Channel
     y = y_h + sqrt(0.02)*randn();  % Noise
     [z_f,Zf_f] = fir_filter(y, f_f, Zi_f); % Filter-frwd
     [fb_out,Zf_b] = fir_filter(b_hat, f_b, Zi_b); % Filter-bkwrd
     slicer_input = z_f - fb_out;


	% here the symbol decision has to be formed  
	b_hat = sign(slicer_input);
 
	% calculation of error signal
	error = slicer_input - b_delay; % also to be done ...

	Zi_h = Zf_h;
	Zi_b = Zf_b;
	Zi_f = Zf_f;
	Zi_reg = Zf_reg;  

	if ind > 1000
		error_vec = [error_vec error];
	end
end

var = mean(error_vec.^2)
