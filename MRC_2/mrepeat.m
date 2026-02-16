function res = mrepeat(r, n)

% MREPEAT   Repeat matrix columnwise 
%           res = mrepeat(r,n);
%           repeats the matrix r n times columnwise.
%           More limited but faster than REPMAT.
%           Try: mrepeat(magic(2),3) => [magic(2);magic(2);magic(2)]
%
%           Input parameters:
%             r - matrix (max 2 dim)
%             n - scalar
%           
%           Output parameters:
%             res - matrix
%           
%           See also RREPEAT REPMAT         
%           
% Ref: 	    RUNE/runetool/
%           
% Author:   Magnus Almgren 951130

rindex = (1:rows(r))' * ones(1, n);
res    = r(rindex(:), :); 

% $Id: mrepeat.m,v 5.0 1999/02/16 13:13:31 eplpede Exp $
% Copyright (C) ERICSSON RADIO SYSTEMS AB 1996
