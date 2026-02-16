delta_t = 10 ; % [s] time range to generate
T       = 1000*10^-6 ; % [s]  Symboltime
fmax    = 200 ;  % [Hz] max Dopplerfreq
Rice_K  = 0  ;  % Rice faktor wie in Skript K = (a_0/\sigma_R)^2
t_steps = 2^ceil(log2(delta_t/T)) ;  % use 2^x for fft ;
delta_t = T*t_steps ;
f_steps = t_steps ;
f_range = 1/T ;
f       = f_range*(-f_steps/2:(f_steps/2-1))/f_steps ;
t       = delta_t*(0:(t_steps-1))/t_steps ;
delta_f = f_range/f_steps ;
p_f     = zeros(1,length(f)) ;
p_f(abs(f)<fmax) = 1./(pi*fmax* sqrt(1-(f(abs(f)<fmax)/fmax).^2) ) * (delta_f); %p_f(abs(f)==fmax) = 1-(sum(p_f)*f_step*fmax) ;    
Rice_f  = round((2*rand(1,1)-1)*fmax *delta_t ) / delta_t ; % [-fmax..fmax] - Rice Anteil - runden auf ganze Perioden
Rice_phi = rand(1,1)*2*pi ;

f_vek   = (randn(1,length(f) ) + i*randn(1,length(f) ) ).* sqrt(p_f) * 1/sqrt(2) ;
t_vek   = ifft(fftshift(f_vek)) * (t_steps) + sqrt(Rice_K) * exp(j* ( 2*pi*Rice_f*t + Rice_phi ) ) ; % Rayleigh+Rice
t_vek   = t_vek/sqrt(1+Rice_K) ; % normieren auf mittlere Leistung 1
fprintf('Mittlere Leistung: %2.3f',mean(abs(t_vek.^2))) ;



subplot(2,2,1)
hold off ;
plot(f,abs(f_vek).^2) ;
ylim([0 20*(mean(abs(f_vek').^2))])
hold on ;
plot(f,p_f,'r') ;
subplot(2,2,2) ;
hold off ;
%specgram(t_vek,1024,f_range,'gauss') ;
[pp,ff] = spectrum(t_vek,128,[],'none') ;
plot(fftshift((ff-max(ff/2))*f_range/2),(pp(:,1)));
ylim([0 20*(mean(pp(:,1)'))]) ;
subplot(2,2,3) ;
plot(t,10*log10(abs(t_vek).^2)) ;
xlabel('[s]') ; 
subplot(2,2,4) ;
%bins = (-1: 1/20 :1)
hist([real(t_vek) imag(t_vek)],40);
