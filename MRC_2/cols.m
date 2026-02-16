function [res]=cols(m);

% COLS	   the number of columns in matrix m
%          [res]=cols(m);
%         
%         Required input parameters:
%           m - matrix
%         
%         Output parameters:
%           res - scalar
%         
% Ref: 	  RUNE/runetool
%         
% Author: by Magnus Almgren 951104
%

% ======================
% = Parameter checking =
% ======================
if nargin<1
   help cols
end %% if

res = size(m, 2);

% $Id: cols.m,v 5.0 1999/02/16 13:10:57 eplpede Exp $
% Copyright (C) ERICSSON RADIO SYSTEMS AB 1996
