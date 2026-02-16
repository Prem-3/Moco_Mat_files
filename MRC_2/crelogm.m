function [lognmap] = crelogm(mapvec, siz, seed, border,R_corrdist)

% CRELOGM creates a lognormal map
%         [lognmap] = crelogm(mapvec, siz, seed, border);
%         
%         Required input parameters:
%           mapvec - 1 x 2, complex vector which spans an area in which 
%                    a borderless lognormal map is created. (rombvec, scaled
%                    to fit a number of maps in the cell plan.)
%           siz    - scalar, number of rows and columns of the map (the 
%                    border excluded) siz can be up to 2^8
%           seed   - scalar, seed to the random generator with which 
%                    the lognormal map is created.
%           border - scalar, determines how much of the map that is 
%                    repeated on the other side of the matrix. This is done
%                    to allow cubic interpolation.
%           R_corrdist - correlation distance
%
%         Output parameters:
%           lognmap - fading map with standard deviation of 1 and mean of 0.
%
% Ref:    RUNE/simulation
%
% Author: Magnus Almgren 960508, corrected 960716 and revised 970310
%
% modified 28.04.04 PN


if exist('seed')~=1
  seed = 1;
end
oseed = randn('seed');
randn('seed', seed);

if exist('border')~=1
border = 1; % extension border so cubic interpolation can be performed
end

vec1 = fftshift(col(linspace(-mapvec(1)/2, mapvec(1)/2, siz+1), 1:siz));
vec2 = fftshift(col(linspace(-mapvec(2)/2, mapvec(2)/2, siz+1), 1:siz)).';

%r   = abs(combine(vec2, vec1));
r   = abs(ones(siz,1)*vec1 +vec2*ones(1,siz)) ;
if (R_corrdist==0)
    akf = (r==0)*1 ;
else  
    akf = exp(-r/R_corrdist);
end ;

% calculate the map from white noise
z = real(ifft2(fft2(randn(size(akf))).*sqrt(real(fft2(akf))))); 
z = (z - mean(z(:)))./std(z(:));  % normalize the map 
% extend it in each direction 
lognmap = z(wrapind(1-border:rows(z) + border,rows(z)),...
           wrapind(1-border:cols(z) + border,cols(z)));

randn('seed', oseed);


% $Id: crelogm.m,v 5.0 1999/02/16 12:53:26 eplpede Exp $
% Copyright (c) ERICSSON RADIO SYSTEMS AB



function index = wrapind(indexin, size)

% WRAPIND   wraps or folds index back in a cyclic fashion 
%           index = wrapind(index, size);
%           folds the values of indexin to the range
%           1:size, both input arguments are rounded before usage.
%
%           Input parameters:
%             indexin - matrix
%             size    - scalar 
%
%           Output parameters:
%             index - same size as indexin
%
%           See also MOD
%           
% Ref: 	    RUNE/runetool/
%           
% Author:   Magnus Almgren 951104

if size <= 0
  error('The second argument must be greater or equal to 0.5');
end
index = mod(round(indexin)-1,round(size))+1;

% $Id: wrapind.m,v 5.0 1999/02/16 13:15:05 eplpede Exp $
% Copyright (C) ERICSSON RADIO SYSTEMS AB






