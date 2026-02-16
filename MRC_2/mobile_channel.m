function [ lobevector, Mobile_pos, x_axis, G_okuhata, G_lognorm, G_antenna, x_label ] = ...
                 mobile_channel(sigma,fc,antenna_state,steps,circleline_state,r,R1,R2,alpha, hbase, hmobile   )

FLAG_plotmap = 0 ;
FLAG_plotG   = 0 ;
FLAG_plotant = 0 ;

% ----- STAT INIT ----------------------------------------------------------

%BASESTATION
Base_pos  = 0  ; % (complex)
Ant_angle = 1  ; % (complex) if directional antenna used

%LOGNORM-MAP
decorrdist = 30  ; % [m]
mapsize    = 500 ; % [m] should be a couple of times (>*10) decorrdist, otherwise there is no change wisible
map_res    = 2^8 ; % (points per map) 2^4 .. 2^8 (2^x for fft usage) , should be greater than (mapsize*10)/decorrdist
mapseed    = 2    ; % init for random generator of map
%LOGNORM-DISTRIBUTION
%sigma      = 6    ; % [dB] Std dev for the log-normal fading

%OKUMURA-HATA
freqency   = fc ; %1000 ; % [MHz]
%hbase      = 30   ; % [m] height of basestation
%hmobile    = 3    ; % [m] height of mobile

%ANTENNA
if antenna_state == 1 %directional
    sps = 3 ;% sectors per site (1/3)
    load pd1132.mat;
    lobevector = pd1132;
    clear pd1132;
else            % omni antenna
    sps = 1 ;% sectors per site (1/3)    
    lobevector = 0;
end

if (FLAG_plotant~=0)
    figure(12) ;
    polar( lobevector(:,1), lobevector(:,2)- min(floor(lobevector(:,2)'/10))*10 ) ;
end ;

% ----- DYN INIT ----------------------------------------------------------

%LOGNORM
[lognmap, mapvec] = generate_lognmap(decorrdist, mapsize, map_res, mapseed) ;
if (FLAG_plotmap~=0)
    figure(2) ;
    surf(lognmap,'LineStyle','none','FaceColor','interp') ;
end ;

% ----- MAIN ----------------------------------------------------------

anz_pos    = steps ; % 5000 ;
switch circleline_state
    case 0 % circle
		distance   = r*1000 ; %100 ;
		Mobile_pos = distance * exp(2*pi*j*(0:(anz_pos-1))/anz_pos) ; 
        x_axis     = (distance*2*pi/anz_pos) * (0:(anz_pos-1)); 
        x_label    = '[m]' ; 
    case 1 % line
        min_distance   = R1*1000 ; %10   ;
        max_distance   = R2*1000 ; %1000 ;
        Mobile_pos     = ((max_distance-min_distance)/(anz_pos-1)*(0:(anz_pos-1))+min_distance) * exp(j*2*pi*alpha/360) ; 
        x_axis         = ((max_distance-min_distance)/(anz_pos-1)*(0:(anz_pos-1))+min_distance) ;
        x_label        = '10 log10 (d/m) ' ;
end ;

wad = Mobile_pos-Base_pos ;
dist = max(1,abs(wad));

%OKUMURA-HATA
G_okuhata = okuhata(dist,freqency,hbase,hmobile);

%LOGNORM
mapvec    = mapsize * [1 i] ; 
G_lognorm = lognfading(sigma, decorrdist, 0, Mobile_pos, mapvec, Base_pos, lognmap, mapvec, map_res);

%ANTENNA
G_antenna = antgain(wad, lobevector, Ant_angle) ;

G = G_okuhata + G_lognorm + G_antenna ;

if (FLAG_plotG~=0)
	figure(3) ;
    hold off ;
	plot(x_axis,G,'k') ; 
    xlabel(x_label) ;
    hold on ;
	plot(x_axis,G_okuhata,'g') ;
	plot(x_axis,G_lognorm,'r') ;
	plot(x_axis,G_antenna,'b') ;
    legend('Ges','Okuhata','Lognorm','Antenna')
    
    figure(4) ;
    hold off ;
    hist(G_lognorm,30) ;
    legend('Lognorm') ;
    
    figure(5) ;
    hold off ;
    pos = [Mobile_pos(1:end) ] ; 
    res = [G_lognorm(1:end) ] ;
    plot3( real(pos), imag(pos) , [res ; min(res(:))*ones(1,length(res))] ) ;
end ;

% ----- functions ----------------------------------------------------------
 
function [lognmap,mapvec] = generate_lognmap(decorrdist, mapsize, map_res, mapseed)
% this function generates the lognmap
	if (decorrdist~=0)                % CREATION OF A LOGNORMAL MAP
		if ((mapsize/decorrdist)<10) warning('Shadowing map might be too small!'); end ;
		if (map_res<(10*mapsize/decorrdist)) warning('Shadowing map resolution might be too small!'); end ;
    end ;
	mapborder = 1;
	mapvec    = mapsize * [1 i] ; 
    mapsize   = map_res;          % points
	lognmap   = crelogm(mapvec, mapsize, mapseed, mapborder, decorrdist);   
