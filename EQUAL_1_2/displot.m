function displot(data1,data2,line_type,g)
% DISPLOT    Plot a vector with discrete lines.
%
%   DISPLOT(Y) plots vector Y versus [ 0 1 2 ... length(y)-1 ].
%   DISPLOT(X,Y) plots vector X versus vector Y
%   DISPLOT(X,Y,'line-type')  and  DISPLOT(Y,'line-type') plot
%            vector X versus vector Y with the same line, point and 
%            color types as described in PLOT.
%   DISPLOT(X,Y,'line-type',G), DISPLOT(X,Y,G)  and DISPLOT(Y,G)
%            plot vector X versus vector Y with the signed line-types 
%            and discret lines starting from the groundline G to 
%            the data points. G must be a scalar.
%
%            DISPLOT ignores imaginary parts of X and Y vectors

%            Author : Rai  20.07.88
%            Revised: Rai  26.08.88

%	---o   circles added: 22.05.90 re
AddCircles = length(data1) <= 150;

gl = 0;
cond = '-y'; 
comp ='rgbwi-:.+*ox';
if nargin==1
	x1 = 0:length(data1)-1;
	y1 = (data1(:)).';
elseif nargin==2
	ent = any(data2(1) == comp);
        if ent == 0
           if max(size(data2))==1
		gl = real(data2);
		x1 = 0:length(data1)-1;
		y1 = (data1(:)).';
	   else
		x1 = (data1(:)).';
		y1 = (data2(:)).';
	   end
        else
           cond = data2;
	   x1 = 0:length(data1)-1;
	   y1 = (data1(:)).';
	end
elseif nargin==3
        ent1 = 0;
        for i=1:12
           if data2(1) == comp(i)
                ent1 = 1;
           end;
        end;
        ent2 = 0;
        for i=1:12
           if line_type(1) == comp(i)
                ent2 = 1;
           end;
        end;
        if ent1 == 0 & ent2 == 0
  	   gl = real(line_type);
	   x1 = (data1(:)).';
	   y1 = (data2(:)).';
        else
           if ent1 == 1
                cond = data2;
                gl = real(line_type);
		x1 = 0:length(data1)-1;
		y1 = (data1(:)).';
           end
           if ent2 == 1
                cond = line_type;
 	        x1 = (data1(:)).';
	        y1 = (data2(:)).';
           end
	end
elseif nargin==4
        cond = line_type;
	gl = real(g);
	x1 = (data1(:)).';
	y1 = (data2(:)).';
end;

gl = gl*ones(1,length(y1));     % Grundlinie 
x2 = [x1;x1;x1];                % Erweiterung der beiden Vektorsaetze 
y2 = [gl;y1;gl];

t1 = '.w';

v=[min(x1) max(x1)];
if AddCircles
	if gl(1) == 0
	   % blaue Punkte fuer Uebernahme in AutoCAD
	   plot(x2(:),y2(:),cond,x1,y1,'b.', ...
			v(1:2),gl(1:2),'-w',x1,y1,'gx'); % Aend, Ge
			
	else
	   plot(x2(:),y2(:),cond,x1,y1,'b.', ...
			v(1:2),gl(1:2),cond,x1,y1,'gx'); % Aend, Ge
	end
else
	if gl(1) == 0
	   plot(x2(:),y2(:),cond,x1,y1,'b.',v(1:2),gl(1:2),'-w')
	else
	   plot(x2(:),y2(:),cond,x1,y1,'b.',v(1:2),gl(1:2),cond)
	end
end;

