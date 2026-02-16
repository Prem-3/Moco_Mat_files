function [res]=col(matrix,arg1);

% COL	   takes columns out of the matrix according to arg1
%          [res]=col(matrix,arg1);
%         
%         Required input parameters:
%           matrix - input matrix
%           arg1   - argument vector/scalar
%         
%         Output parameters:
%           res - output of matrix according to arg1
%         
% Ref: 	  RUNE/runetool
%         
% Author: by Magnus Almgren 9511205

% ======================
% = Parameter checking =
% ======================
if nargin<2
   help col
end %% if

res = matrix(:, arg1);

% $Id: col.m,v 5.0 1999/02/16 13:10:49 eplpede Exp $
% Copyright (C) ERICSSON RADIO SYSTEMS AB 1996
