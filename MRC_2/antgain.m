function gant = antgain(dist, lobevector, fib);

% ANTGAIN  Calculates the antenna gain, depnding on angular direction
%          gant = antgain(dist, lobevector, fib);
%          
%          Input parameters:
%            dist       - m x b, complex distance (between MS and BS)
%            lobevector - l x 2, normalized antenna gain lobe vector
%            fib        - 1 x b, complex vector pointing from base to middle
%                                of cell
%          
%          Output parameters:
%            gant - m x b, antenna gain 
%          
% Ref: 	   RUNE/simulation
%          
% Author:  Peter de Bruin 981214
%

if length(lobevector) > 1             % interpolate linearly from -2pi to 2pi  
   fibext    = mrepeat(fib, rows(dist));
   % Check if lobevector>0 and omnicells (fib=0) 
   if sum(sum(abs(fibext)))>0;
      diffangle = angle(dist ./ fibext);
   else;
      diffangle = angle(dist);
   end;
   diffangle = angle(dist ./ fibext);
   gant      = interp15u(lobevector(:,1), lobevector(:,2), diffangle(:));
   gant      = reshape(gant, rows(diffangle), cols(diffangle));
else
   gant = lobevector*ones(size(dist));  % Omni antenna (lobevector normally zero for omni)
end

% $Id: antgain.m,v 5.2 1999/04/21 08:39:46 eplmeri Exp $
% Copyright (c) 1998 ERICSSON RADIO SYSTEMS AB


function yi= interp15u(x, y, xi)
% INTERP15U 1-D interpolation for uniform distribution
%           [yi]=interp15u(x,y,xi);
%            returns the value of the 1-D function y(x) at the
%            points xi using linear interpolation.
%            x must be uniform !!! It means X must be equally 
%            spaced and monotonic.
%            
%            Input parameters:
%              x  - scalar or vector, uniformly distributed tabe points
%              y  - same size as x, function values at x
%              xi - scalar or vector, input values
%            
%            Output parameters:
%              yi - same size as xi, interpolated output values
%            
%            See also INTERP1(...,'*linesr')
%                        
% Ref: 	     RUNE/runetool/
%            
% Author:    Magnus Thurfjell 981216
%

% ======================
% = Parameter checking =
% ======================
if nargin<3
   help interp15u
end

yi = interp1(x,y,xi,'*linear');

% $Id: interp15u.m,v 5.0 1999/02/16 13:12:41 eplpede Exp $
% Copyright (c) ERICSSON RADIO SYSTEMS AB
