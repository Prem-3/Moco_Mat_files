function g = okuhata(d, freq, hbase, hmobile);

% OKUHATA  calculates the distance attenuation
%          g = okuhata(d, [freq], [hbase], [hmobile]);
%          When frequency, BS and MS heights are given as input parameters,
%          the distance attenuation can be calculated for arbitrary values,
%          according to the empirical Okumura-Hata formula. 
%          The global parameters normally used are the values for freq =
%          900, hbase = 30 and hmobile = 1.5.
%          
%          Input parameters:
%            d - m x b, distance (in metres) between BS and MS
%          
%          Input parameters (optional):
%            freq    - scalar, frequency in MHz (150 - 1000 MHz)
%            hbase   - scalar, BS height in metres (30 - 200 m)
%            hmobile - scalar, MS height in metres (1 - 10 m)
%          
%          Output parameters:
%            g - m x b, gain for all links
%          
% Ref: 	   RUNE/simulation
%          
% Author:  Peter de Bruin 981214
% Modified by Wolfgang Koch 000802: distance dependent models are now also possible
%                                   in this case, R_attconst and R_alpha must be 
%                                   vectors of same size
%

% ======================
% = Parameter checking =
% ======================
if nargin<4
   global R_attconst      % Attenuation constant in the Okumura-Hata formula
   global R_alpha         % The distance attenuation coefficient
   attconst = R_attconst;
   alpha    = R_alpha * 10;
else
   attms    = (1.1*log10(freq) - 0.7)*hmobile - (1.56*log10(freq) -0.8);
   attconst = 69.55 + 26.16*log10(freq) - 13.82*log10(hbase) - attms;
   alpha    = 44.9 - 6.55*log10(hbase);
   attconst = attconst - alpha*log10(1000); % Conversion km to m 
end 

% ======================
% = Parameter checking =
% ======================
if nargin<1
   help okuhata
   error('Too few input arguments.')
end %% if

if length(attconst)==1
   g = -(attconst + alpha*log10(d));
else
   g = d-d;
   for ii=1:length(attconst)
      g = g + 10.^(attconst(ii)/10 + alpha(ii)/10*log10(d));
   end
   g = -10*log10(g);
end


% $Id: okuhata.m,v 5.0 1999/02/16 12:55:01 eplpede Exp $
% Copyright (c) 1998 ERICSSON RADIO SYSTEMS AB
