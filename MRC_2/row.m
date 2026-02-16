function res = row(matrix, arg1)
% ROW       takes rows out of a matrix 
%           res = row(matrix, arg1);
%           extracts rows according to arg1 from matrix
%           
%           Input parameters:
%             matrix - matrix 
%             arg1   - vector
%
%           Output parameters:
%             res  - matrix of size length(arg1) * cols(matrix) 
%           
% Ref: 	    RUNE/runetool/
%           
% Author:   Magnus Almgren 960206

res = matrix(arg1,:);

% $Id: row.m,v 5.0 1999/02/16 13:14:16 eplpede Exp $
% Copyright (C) ERICSSON RADIO SYSTEMS AB 1996
