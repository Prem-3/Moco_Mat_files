function fading = lognfading(sigma, corrdist, raa, xym, S_xyb, S_rombvec, S_lognmap, S_mapvec, S_mapsize);

% LOGNFADING  Calculates the lognormal fading component
%             [fading]=lognfading(sigma, corrdist, raa, xym);
%             
%             Input parameters:
%               sigma    - scalar, Std dev for the log-normal fading in dB
%               corrdist - scalar, correlation distance
%               raa      - scalar, Link correlation (uncorrelated=0,
%               correlated=0.5)
%               xym      - m x 1, complex mobile coordinates
%             
%             Output parameters:
%               fading - m x b, lognormal fading component to gain matrix
%             
% Ref: 	      RUNE/simulation
%             
% Author:     Peter de Bruin, 981215
% Modified by Wolfgang Koch,  000719: Shadowing from sectors at same site strongly correlated
%

% Global system parameters
%global S_xyb              % Base station coordinates, given as a complex row vector
%global S_rombvec          % Two complex vectors spanning the rombic area containing cells
%global S_lognmap          % A matrix containing the lognormal map
%global S_mapvec           % Vectors spanning the area covered by the lognormal map
%global S_mapsize          % The number of grid points on the vectors in S_mapvec
%global R_sps              % Number of sectors per site

if corrdist ~= 0   
   oldseed = rand('seed');
   rand('seed',1);
   xyboffset = S_rombvec * rand(2,cols(S_xyb));
   rand('seed',oldseed);
%    xymoffset = combine(xym, -xyboffset); 
   xymoffset = xym ;   

   % Read from lognormal map for these positions
   fading = sigma * sqrt(1-raa) * uselogm(xymoffset, S_lognmap, S_mapsize, S_mapvec);
   if raa ~= 0
      res= uselogm(xym, S_lognmap, S_mapsize, S_mapvec);
      fading = fading + sigma * sqrt(raa) * mrepeat(res.', cols(S_xyb)/R_sps).';
   end  
else     % no correlation (corrdist==0)    
   fading = sigma * sqrt(1-raa) * randn(length(xym),length(S_xyb)/R_sps);
   if raa ~= 0
      fading = fading + sigma * sqrt(raa) *...
	  mrepeat(randn(1,length(xym)), length(S_xyb)/R_sps).';
   end  
end

% if R_sps>1
%    fading = mrepeat(fading.',R_sps).';
% end

% $Id: lognfading.m,v 5.1 1999/02/22 12:13:31 eplpede Exp $
% Copyright (c) 1998 ERICSSON RADIO SYSTEMS AB


function logn = uselogm(pos, lognmap, siz, v)

% USELOGM interpolation in a lognomal map for each complex element of pos
%         logn = uselogm(pos, lognmap, siz, v)
%         The standard deviation of the output logn is 1 and the mean is 0.
%         This function is closely related to crelogm.m
%
%         Required input parameters:
%           pos - any complex matrix containing positions which may be
%                 interpreted as absolute or relative pos. in 2 dimensions.
%                 Any pos. is valid, since wrapping into the map is done.
%           lognmap - matrix containing the lognormal map
%           siz - size of the side of the map without the extension border
%           v   - two complex elements spanning the area of lognmap
%
%         Output parameters:
%           logn - interpolated values for each position
%
% Ref:    RUNE/simulations, 'Wrap Around and Lognormal Fading in
%         RUNE 4+' by Olivier Corbun.
%
% Author: Magnus Almgren 960508, corrected 960716 and revised 970307

% the same border must be used as when the map was created
border = 1; % extension for cubic interpolation

% the inverse base of v (v(1)*base => [1 0] and v(2)*base => [0 1] 
base = inv([real(v.') imag(v.')]);

% the portions of v(1) and v(2) for each position element
rpos = [real(pos(:)) imag(pos(:))];

% wrap it  back into the interval {0,1}
mpos = mod(rpos*base,1);
pos1 = reshape(mpos(:,1), rows(pos), cols(pos));
pos2 = reshape(mpos(:,2), rows(pos), cols(pos));

% vectors used by interp2 for table lookup 
mapi = (-1:siz)/siz;

% make the interpolation
logn = interp2(mapi, mapi, lognmap.', pos2, pos1, 'cubic');


% $Id: uselogm.m,v 5.0 1999/02/16 12:56:24 eplpede Exp $
% Copyright (c) ERICSSON RADIO SYSTEMS AB

