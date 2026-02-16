function varargout = GUI3(varargin)
% GUI3 M-file for GUI3.fig
%      GUI3, by itself, creates a new GUI3 or raises the existing
%      singleton*.
%
%      H = GUI3 returns the handle to a new GUI3 or the handle to
%      the existing singleton*.
%
%      GUI3('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI3.M with the given input arguments.
%
%      GUI3('Property','Value',...) creates a new GUI3 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI3_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI3_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI3

% Last Modified by GUIDE v2.5 22-Oct-2018 13:02:11

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI3_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI3_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin & isstr(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before GUI3 is made visible.
function GUI3_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI3 (see VARARGIN)

% Choose default command line output for GUI3
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ;

axes(handles.axes5) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.radiobutton1,'String','BPSK') ;
set(handles.radiobutton2,'String','QPSK') ;
set(handles.radiobutton3,'String','8PSK') ;
set(handles.radiobutton4,'String','16QAM') ;
set(handles.radiobutton5,'String','64QAM') ;
set(handles.radiobutton6,'String','AWGN') ;
set(handles.radiobutton7,'String','Rayleigh') ;
set(handles.text2,       'String', 'receive diversity');
set(handles.text1,       'String', 'transmit diversity *');
set(handles.text14,      'String', '* with space-time coding');
set(handles.text3,       'String', 'modulation:');
set(handles.text4,       'String', 'channel type:');
set(handles.edit1,       'String', '1');
set(handles.edit2,       'String', '1');
set(handles.checkbox1,   'Value', 0); 
set(handles.checkbox1,   'Enable' , 'off');  
set(handles.text5,      'String', 'BPSK','ForegroundColor',[0 0 1]);
set(handles.text6,      'String', 'QPSK','ForegroundColor',[0 .75 0 ]);
set(handles.text7,      'String', '8PSK','ForegroundColor',[.8 0.6 0]);
set(handles.text8,      'String', '16QAM','ForegroundColor',[.8 0 0]);
set(handles.text9,      'String', '64QAM','ForegroundColor',[.75 0 .75]);
set(handles.text10,      'String','AWGN', 'ForegroundColor','black');
set(handles.text11,      'String','Rayleigh','ForegroundColor','black');

udata.RX   = 1 ;
udata.TX   = 1 ;
udata.XX_limit = 100 ;
udata.hold = 0 ;
udata.zoom = 0 ;
udata.gridstyle = '-' ;
udata.plot_div_pos = 10^-3 ;


setappdata(handles.figure1,'udata',udata) ;
pushbutton6_Callback(hObject, eventdata, handles) ;  % reset plot
radiobutton6_Callback(hObject, eventdata, handles) ; % reset channel
radiobutton1_Callback(hObject, eventdata, handles) ; % reset modulation
P_update_zoom_state(hObject, eventdata, handles)   ; % set zoom
% UIWAIT makes GUI3 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI3_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


function radiobutton1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 4 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function P_update_modulation(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 0);
set(handles.radiobutton2, 'Value', 0);
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 0);
switch udata.modulation_state
    case 0
        set(handles.radiobutton1, 'Value', 1);        
    case 1
        set(handles.radiobutton2, 'Value', 1);   
    case 2
        set(handles.radiobutton3, 'Value', 1);   
    case 3
        set(handles.radiobutton4, 'Value', 1);   
    case 4
        set(handles.radiobutton5, 'Value', 1);   
end ;

function radiobutton6_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.channel_state = 0 ;
set(handles.radiobutton6, 'Value', 1);
set(handles.radiobutton7, 'Value', 0);
set(handles.edit1, 'String' , '1');
set(handles.edit2, 'String' , '1');
%set TX, RX diversity to 1
udata.TX = 1;
udata.RX = 1;
set(handles.edit1, 'Enable' , 'off');
set(handles.edit2, 'Enable' , 'off');
setappdata(handles.figure1,'udata',udata) ;

function radiobutton7_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.channel_state = 1 ;
set(handles.radiobutton6, 'Value', 0);
set(handles.radiobutton7, 'Value', 1);
set(handles.edit1,'Enable','on');
set(handles.edit2,'Enable','on');
setappdata(handles.figure1,'udata',udata) ;

function edit1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit2_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function edit1_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata          = getappdata(handles.figure1,'udata') ;
    udata.TX = ceil(user_entry) ;
    if udata.TX >udata.XX_limit udata.TX = udata.XX_limit ; end ;
    if udata.RX*udata.TX>udata.XX_limit udata.TX = floor(udata.XX_limit/udata.RX) ; end ;
    set(hObject,'string',num2str(udata.TX,'%3i'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit2_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata          = getappdata(handles.figure1,'udata') ;
    udata.RX = ceil(user_entry) ;
    if udata.RX >udata.XX_limit udata.RX = udata.XX_limit ; end ;
    if udata.RX*udata.TX>udata.XX_limit udata.RX = floor(udata.XX_limit/udata.TX) ; end ;
    set(hObject,'string',num2str(udata.RX,'%3i'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function checkbox1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.hold==1)    
    udata.hold = 0 ;
	set(handles.checkbox1, 'Value', 0);    
else    
    udata.hold = 1 ;
    set(handles.checkbox1, 'Value', 1); 
end ;
setappdata(handles.figure1,'udata',udata) ;



function pushbutton4_Callback(hObject, eventdata, handles) %plot
udata = getappdata(handles.figure1,'udata') ;
set(handles.checkbox1,   'Enable' , 'on');  
axes(handles.axes3) ;
if udata.hold == 1 hold on ; else cla ; end ;

udata.dB_step   = 0.5 ;
udata.dB_range  = [-40 60] ;
udata.dB_view_range  = [0 30] ;
udata.BER_range = [0.000000001 1] ;

udata.gamma_dB = (udata.dB_range(1):udata.dB_step:udata.dB_range(2)) ; % Eb/No
udata.gamma_lin=  10.^(udata.gamma_dB/10)*udata.RX ;

switch udata.modulation_state
    case 0 %BPSK
        udata.p_b_AWGN = Q( sqrt(2*udata.gamma_lin) ) ; 
        %udata.p_s_AWGN = Q( sqrt(2*udata.gamma_lin) ) ; 
        color1 = [0 0 1] ;
        plot_y = udata.plot_div_pos*.7^2 ;
    case 1 %QPSK
        udata.p_b_AWGN = Q( sqrt(2*udata.gamma_lin) ) ; 
        %udata.p_s_AWGN = 1-(1-udata.p_b_AWGN).^2 ;
        color1 = [0 .75 0 ] ;
        plot_y = udata.plot_div_pos*.7 ;
    case 2 %8PSK
        %[udata.p_b_AWGN, udata.p_s_AWGN] = P_8PSK(udata.gamma_lin) ;
        udata.p_b_AWGN = P_8PSK2(udata.gamma_lin) ;
        color1 = [.8 0.6 0] ;
        plot_y = udata.plot_div_pos ;
    case 3
        udata.p_b_AWGN = P_16QAM(udata.gamma_lin) ;
        color1 = [.8 0 0] ;
        plot_y = udata.plot_div_pos/.7 ;
    case 4
        udata.p_b_AWGN = P_64QAM(udata.gamma_lin) ;
        color1 = [.75 0 .75] ;
        plot_y = udata.plot_div_pos/.7^2 ;
end ;

[udata.gamma_dB_Rayleigh, udata.p_b_Rayleigh] = P_Rayleigh(udata.gamma_lin,udata.p_b_AWGN,udata.RX,udata.TX) ;

switch udata.channel_state
    case 0 %AWGN
        udata.p_b = udata.p_b_AWGN ; 
        color2 = '--' ;
    case 1 %Rayleigh
        udata.p_b = udata.p_b_Rayleigh ;      
        udata.gamma_dB = udata.gamma_dB_Rayleigh ;
        color2 = '-' ;
end ;

handle1 = semilogy(udata.gamma_dB,udata.p_b,color2) ;
set(handle1,'LineWidth',2,'Color',color1) ;
text_out   = strvcat(strcat(['TX' num2str(udata.TX,'%2i') ]), strcat(['RX' num2str(udata.RX,'%2i')]) ) ;
[temp,pos] = min( abs(udata.p_b-plot_y) ) ;
if udata.channel_state==1
    handle2 = text(udata.gamma_dB(pos),plot_y,text_out,'FontSize',6) ;
    set(handle2,'BackgroundColor',color1*.6+ .4*[1 1 1])
end ;
ylim(udata.BER_range) ; xlim(udata.dB_view_range) ;
ylabel('BER') ; xlabel('10log{10}(Eb/N0)[dB](Average Recieved SNR)') ;
title('Transmission performance') ;
grid on ;


help = get(handles.axes3,'Children') ;
help2 = [] ; help3 = [] ;
for i = 1:length(help)
    if strcmp(get(help(i),'Type'),'text')
        help2 = [help2 help(i)] ;
    else
        help3 = [help3 help(i)] ;
    end ;    
end ;
set(handles.axes3,'Children',[help2 help3]) ;
set(handles.axes3,'GridLineStyle',udata.gridstyle) ;
setappdata(handles.figure1,'udata',udata) ;
P_update_zoom_state(hObject, eventdata, handles) ;

function [p_int_dB,p_b] = P_Rayleigh(p,pb,RX_div,TX_div)
conv_steps = 2000 ;
c_range    = 20 ;
diversity  = RX_div*TX_div ;
dezi       = 10 ;

pb_help   = (pb(2:end)+pb(1:end-1))/2 ;
p_int_dB  = (10*log10(p(2:end))+10*log10(p(1:end-1)))/2 ;
p_int_lin = 10.^(p_int_dB/10) ;
delta_p =  p(2:end)-p(1:end-1) ;

pp   = (0:1/(conv_steps-1):1)*c_range ;
f_pp1 = exp(-pp) ;
f_pp2 = f_pp1 ;
for i = 1:(diversity-1)% falten
    f_pp2 = conv(f_pp1,f_pp2)*(c_range/conv_steps) ;
end ;
f_pp = f_pp2(1:conv_steps) ;
pp = pp(1:dezi:end) ; % dezimieren
f_pp = f_pp(1:dezi:end) ;
f_pp(end) = 0 ;       % unendlichkeiten berücksichtigen
pp(end) = 10^16 ;
%figure(10) ; plot(pp,f_pp); 

%figure ;
%plot(pp,f_pp) ;
%hold on ;

p_b       = zeros(size(pb_help)) ;
for i = 1:length(pb_help) 
    if (diversity==1)
        k   = 1/p_int_lin(i) ; % mean(Eb/No)
        f_p = k*exp(-k*p_int_lin) ;  
    else
        f_p = interp1(pp,f_pp,p_int_lin/p_int_lin(i) )/p_int_lin(i)  ; % yi = interp1(x,Y,xi) 
    end ;
    p_b(i) = sum( f_p.*pb_help.*delta_p ) ;
end ;
p_int_dB = p_int_dB + log2(RX_div)*3 + log2(TX_div)*6 ;

function z = Q(x)
z = 0.5 * erfc( x /sqrt(2)) ;

function [p_b] = P_8PSK2(sigma_vek)
sigma = sigma_vek ;
p_b   = 2/3*Q(sqrt(6*sigma)*sin(pi/8)) ; %proakis
%p_b   = 2/log2(8)*Q(sqrt(0.586*sigma)) ; %huber 

function [p_b] = P_16QAM(sigma_vek)
sigma = sigma_vek ;
p_b   = 3/log2(16)*Q(sqrt(0.8*sigma)) ;

function [p_b] = P_64QAM(sigma_vek)
sigma = sigma_vek ;
p_b   = 3.5/log2(64)*Q(sqrt(0.286*sigma)) ;

function pushbutton5_Callback(hObject, eventdata, handles) %save
udata = getappdata(handles.figure1,'udata') ;
datenum = strcat([num2str(round(clock)') ['-' ; '-' ;'-'; '-'; '-'; ' ']])' ;
datenum = strcat(datenum(:))' ;
fig1 = figure; % create a new figure for saving and printing
	newax = copyobj(handles.axes3,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_performance_' datenum  '_BER.eps']),'psc2') ; clf ;
close(fig1) ; % clean up by closing it

function pushbutton6_Callback(hObject, eventdata, handles) %clear
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes3) ;
reset(cla) ;
plot([0 1;0 1]',[0 1;1 0]','k') ; xlim([0 1]) ; ylim([0 1]) ; xlabel('') ; title('') ;     
set(handles.checkbox1,   'Value', 0); 
set(handles.checkbox1,   'Enable' , 'off');  
udata.hold = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_zoom_state(hObject, eventdata, handles) ;

function checkbox3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.zoom==1)    
    udata.zoom = 0 ;
else 
    udata.zoom = 1 ;
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_zoom_state(hObject, eventdata, handles) ;

function P_update_zoom_state(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.zoom==1)    
    zoom on     ;  
	set(handles.checkbox3, 'Value', 1);    
else 
    zoom off     ;     
    set(handles.checkbox3, 'Value', 0); 
end ;


% function [p_b,p_s] = P_8PSK(sigma_vek)
% steps   = 200 ;
% p_b = zeros(size(sigma_vek)) ;
% p_s = zeros(size(sigma_vek)) ;
% for i = 1:length(sigma_vek)
%     sigma = 1/sigma_vek(i) /3 /2 ; % 3*Eb = Es, sigma_z = 2*sigma_x
% 	r_range = [0 (1.5+3*sigma)] ;
% 	r_step  = r_range(2)/steps ;
% 	phi_range = [0 2*pi] ;
% 	phi_step  = phi_range(2)/steps ;
% 	r_vek     = (r_range(1):r_step:r_range(2)) ;
% 	phi_vek   = (phi_range(1):phi_step:phi_range(2)) ;
% 	[r, phi]  = meshgrid(r_vek,phi_vek) ;    
% 	x = r.*cos(phi)-1 ;
% 	y = r.*sin(phi) ;
% 	help = (1/sqrt((2*pi)*sigma)*exp(-(x.^2)/(2*sigma))).*(1/sqrt((2*pi)*sigma)*exp(-(y.^2)/(2*sigma))) ;
% 	dens = r.*help*phi_step*r_step ;
% 	phi_pos = find(((phi_vek>pi/8)&(phi_vek<=(15*pi/8)))) ;
% 	help2 = dens(phi_pos,:) ;
% 	p_s(i) = sum(help2(:)) ;
% 	phi_pos1 = find(((phi_vek>pi/8)&(phi_vek<=(3*pi/8)))) ;
% 	phi_pos2 = find(((phi_vek>3*pi/8)&(phi_vek<=(5*pi/8)))) ;
% 	phi_pos3 = find(((phi_vek>5*pi/8)&(phi_vek<=(7*pi/8)))) ;
% 	phi_pos4 = find(((phi_vek>7*pi/8)&(phi_vek<=(9*pi/8)))) ;
% 	phi_pos5 = find(((phi_vek>9*pi/8)&(phi_vek<=(11*pi/8)))) ;
% 	phi_pos6 = find(((phi_vek>11*pi/8)&(phi_vek<=(13*pi/8)))) ;
%     phi_pos7 = find(((phi_vek>13*pi/8)&(phi_vek<=(15*pi/8)))) ;    
%     help1 = dens(phi_pos1,:)*1 ; %001
%     help2 = dens(phi_pos2,:)*2 ; %011
%     help3 = dens(phi_pos3,:)*1 ; %010
%     help4 = dens(phi_pos4,:)*2 ; %110
%     help5 = dens(phi_pos5,:)*3 ; %111
%     help6 = dens(phi_pos6,:)*2 ; %101
% 	help7 = dens(phi_pos7,:)*1 ; %100
% 	p_b(i) = (sum(help1(:))+sum(help2(:))+sum(help3(:))+sum(help4(:))+sum(help5(:))+sum(help6(:))+sum(help7(:)) )/3 ;
% end ;
