function varargout = GUI6(varargin)
% GUI6 M-file for GUI6.fig
%      GUI6, by itself, creates a new GUI6 or raises the existing
%      singleton*.
%
%      H = GUI6 returns the handle to a new GUI6 or the handle to
%      the existing singleton*.
%
%      GUI6('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI6.M with the given input arguments.
%
%      GUI6('Property','Value',...) creates a new GUI6 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI6_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI6_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI6

% Last Modified by GUIDE v2.5 07-Mar-2019 03:04:50

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI6_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI6_OutputFcn, ...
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


% --- Executes just before GUI6 is made visible.
function GUI6_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI6 (see VARARGIN)

% Choose default command line output for GUI6
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ; 

axes(handles.axes4) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes4,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.axes6,'Box','off','Color','none') ;
set(handles.axes6,'XTick',[],'YTick',[]) ;
set(handles.radiobutton8, 'String', 'circle') ;
set(handles.radiobutton9, 'String', 'line') ;
set(handles.text2,        'String', 'r');
set(handles.text3,        'String', 'R1');
set(handles.text4,        'String', 'R2 (>R1)');
set(handles.text5,        'FontName', 'Symbol',    'String', 'a');
set(handles.text17,       'String', 'km');
set(handles.text18,       'String', 'km');
set(handles.text19,       'String', 'km');
set(handles.text20,       'String', '°');
set(handles.text6,        'String', 'Eb/No (transmit)');
set(handles.text21,       'String', 'dB');
set(handles.text1,        'String', 'modulation:');
set(handles.radiobutton3, 'String','BPSK') ;
set(handles.radiobutton4, 'String','QPSK') ;
set(handles.radiobutton5, 'String','8PSK') ;
set(handles.radiobutton6, 'String','16QAM') ;
set(handles.radiobutton7, 'String','64QAM') ;
set(handles.radiobutton12,'String',['Eb/No']) ;
set(handles.radiobutton13,'String','BER') ;
set(handles.radiobutton16,'String','separate processes') ;
set(handles.text14,       'String', 'outage rate for Eb/No (receive)  <');
%set(handles.text16,      'FontName', 'Symbol',   'String', 'L<');
%set(handles.text16,      'String', '') ;
set(handles.text15,       'String', 'dB');
set(handles.text28,       'String', 'outage rate for BER           >');
set(handles.text29,       'String', '');
set(handles.checkbox1,    'String', 'path loss');
set(handles.checkbox2,    'String', 'shadowing');
set(handles.checkbox3,    'String', 'fast-fading');
set(handles.checkbox4,    'String', 'antenna pattern');
%set(handles.text7,       'String', 'height base');
%set(handles.text27,      'String', 'height mobile');
set(handles.text8,        'FontName', 'Symbol',  'String', 's');
set(handles.text9,        'String', 'v');
set(handles.text13,       'String', 'fc');
set(handles.radiobutton10,'String','omnidirectional') ;
set(handles.radiobutton11,'String','directional') ;
set(handles.radiobutton14,'String','2D') ;
set(handles.radiobutton15,'String','3D') ;

set(handles.text22,       'String', 'm');
set(handles.text25,       'String', 'm');
set(handles.text23,       'String', 'dB');
set(handles.text24,       'String', 'm/s');
set(handles.text26,       'String', 'MHz');

udata.rotate = 0 ;
udata.zoom = 0 ;
udata.pout   = 0 ;
udata.poutber= 0 ;
udata.steps  = 1000 ;
udata.state1 = 1 ;
udata.state2 = 0 ;
udata.state3 = 0 ;
udata.state4 = 0 ;
udata.gridstyle = '-' ;
udata.D3D_state = 0 ;
udata.animate = 0 ;
udata.animatesave = 0 ;
udata.BER_lim = 5*10^-5 ;
udata.G       = 0 ;
udata.BER     = 0 ;
udata.os_ray  = 8 ;
udata.zoom    = 0;
set(handles.edit1,       'String', '0.1') ;udata.r     = .1 ;
set(handles.edit2,       'String', '0.1') ;udata.R1    = .1 ;
set(handles.edit3,       'String', '1')   ;udata.R2    = 1 ;
set(handles.edit4,       'String', '0')   ;udata.alpha = 0 ;
set(handles.edit5,       'String', '10')  ;udata.EbN0  = 10 ;
set(handles.edit6,       'String', '30')  ;udata.hbase = 30 ;
set(handles.edit7,       'String', '6')   ;udata.sigma = 6 ;
set(handles.edit8,      'String', '100')  ;udata.v     = 100 ;
set(handles.edit10,       'String', '3')  ;udata.hmobile = 3 ;
set(handles.edit12,      'String', '1800');udata.fc    = 1800 ;
set(handles.edit13,       'String', '0')  ;udata.L     = 0 ;
set(handles.edit14,       'String', '0.001')  ;udata.LBER  = 0.001 ;

setappdata(handles.figure1,'udata',udata) ;
radiobutton8_Callback(hObject, eventdata, handles);  %circle
radiobutton3_Callback(hObject, eventdata, handles);  %BPSK
radiobutton12_Callback(hObject, eventdata, handles); %EBN0
radiobutton10_Callback(hObject, eventdata, handles); %omni

edit1_Callback(handles.edit1, eventdata, handles) % r
edit2_Callback(handles.edit2, eventdata, handles) % R1
edit3_Callback(handles.edit3, eventdata, handles) % R2
edit4_Callback(handles.edit4, eventdata, handles) % alpha
edit5_Callback(handles.edit5, eventdata, handles) % EbN0
edit6_Callback(handles.edit6, eventdata, handles) % PL0
edit7_Callback(handles.edit7, eventdata, handles) % sigma
edit8_Callback(handles.edit8, eventdata, handles) % v
edit10_Callback(handles.edit10, eventdata, handles) % p
edit12_Callback(handles.edit12, eventdata, handles) % fc
edit13_Callback(handles.edit13, eventdata, handles) % L
edit14_Callback(handles.edit14, eventdata, handles) % LBER

actual_path = pwd;
str{1} = [actual_path ''];
str{2} = [actual_path '/GUI6functions']; 
for j = 1:length(str)
  if ~exist('rem','var')
    addpath(str{j});
  else
    rmpath(str{j});
  end
end

checkbox1_Callback(handles.checkbox1, eventdata, handles) %path loss
P_calc(hObject, eventdata, handles) ;      % calc   
P_plot(hObject, eventdata, handles) ;      % plot
P_plot2(hObject, eventdata, handles) ;
radiobutton14_Callback(hObject, eventdata, handles) ; %2D3D

% UIWAIT makes GUI6 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI6_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

function edit1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit2_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit3_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit4_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit5_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit6_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit7_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit8_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit10_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit12_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit13_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit14_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function pushbutton3_Callback(hObject, eventdata, handles) %save
udata = getappdata(handles.figure1,'udata') ;
datenum = strcat([num2str(round(clock)') ['-' ; '-' ;'-'; '-'; '-'; ' ']])' ;
datenum = strcat(datenum(:))' ;
fig1 = figure; % create a new figure for saving and printing
	newax = copyobj(handles.axes3,fig1);  
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
	newax = copyobj(handles.axes6,fig1);  
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815],'Color','none');    
saveas(fig1,strcat(['results_system_' datenum  '.eps']),'psc2') ; clf ;
close(fig1) ; % clean up by closing it

function radiobutton8_Callback(hObject, eventdata, handles) %circle
udata = getappdata(handles.figure1,'udata') ;
udata.circleline_state   = 0 ;
set(handles.radiobutton8, 'Value', 1);
set(handles.radiobutton9, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
set(handles.text2, 'Enable','on') ; 
set(handles.edit1, 'Enable','on') ; 
set(handles.text17, 'Enable','on') ; 
set(handles.text3, 'Enable','off') ; 
set(handles.text4, 'Enable','off') ;
set(handles.text5, 'Enable','off') ;
set(handles.text18, 'Enable','off') ;
set(handles.text19, 'Enable','off') ;
set(handles.text20, 'Enable','off') ;
set(handles.edit2, 'Enable','off') ;
set(handles.edit3, 'Enable','off') ;
set(handles.edit4, 'Enable','off') ;

function radiobutton9_Callback(hObject, eventdata, handles) %line
udata = getappdata(handles.figure1,'udata') ;
udata.circleline_state   = 1 ;
set(handles.radiobutton8, 'Value', 0);
set(handles.radiobutton9, 'Value', 1);
setappdata(handles.figure1,'udata',udata) ;
set(handles.text2, 'Enable','off') ; 
set(handles.edit1, 'Enable','off') ; 
set(handles.text17, 'Enable','off') ; 
set(handles.text3, 'Enable','on') ; 
set(handles.text4, 'Enable','on') ;
set(handles.text5, 'Enable','on') ;
set(handles.text18, 'Enable','on') ;
set(handles.text19, 'Enable','on') ;
set(handles.text20, 'Enable','on') ;
set(handles.edit2, 'Enable','on') ;
set(handles.edit3, 'Enable','on') ;
set(handles.edit4, 'Enable','on') ;

function radiobutton3_Callback(hObject, eventdata, handles) %BPSK
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton4_Callback(hObject, eventdata, handles) %QPSK
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton5_Callback(hObject, eventdata, handles) %8PSK
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton6_Callback(hObject, eventdata, handles) %16QAM
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton7_Callback(hObject, eventdata, handles) %64QAM
udata = getappdata(handles.figure1,'udata') ;
udata.modulation_state = 4 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_modulation(hObject, eventdata, handles) ;

function radiobutton12_Callback(hObject, eventdata, handles) %EBN0
udata = getappdata(handles.figure1,'udata') ;
udata.EBN0_BER_state   = 0 ;
udata.title            = 'E_bN_0 [dB]' ;
udata.title2           = 'E_bN_0 [dB]' ;
set(handles.radiobutton12, 'Value', 1);
set(handles.radiobutton13, 'Value', 0);
set(handles.radiobutton16, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
P_update_separate(hObject, eventdata, handles,0) ;

function radiobutton13_Callback(hObject, eventdata, handles) %BER
udata = getappdata(handles.figure1,'udata') ;
udata.EBN0_BER_state   = 1 ;
udata.title            = 'BER' ;
udata.title2           = 'E_bN_0 [dB]' ;
set(handles.radiobutton12, 'Value', 0);
set(handles.radiobutton13, 'Value', 1);
set(handles.radiobutton16, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
P_update_separate(hObject, eventdata, handles,0) ;

function radiobutton16_Callback(hObject, eventdata, handles) %separate
udata = getappdata(handles.figure1,'udata') ;
udata.EBN0_BER_state   = 2 ;
udata.title            = '[dB]' ;
udata.title2           = 'E_bN_0 [dB]' ;
set(handles.radiobutton12, 'Value', 0);
set(handles.radiobutton13, 'Value', 0);
set(handles.radiobutton16, 'Value', 1);
setappdata(handles.figure1,'udata',udata) ;
P_update_separate(hObject, eventdata, handles,1) ;

function P_update_separate(hObject, eventdata, handles,onoff)
if onoff==1
	udata = getappdata(handles.figure1,'udata') ;
	udata.state1 = 1 ;
	udata.state2 = 1 ;
	udata.state3 = 1 ;
	udata.state4 = 1 ;
	setappdata(handles.figure1,'udata',udata) ;  
	P_updata_state1234(hObject, eventdata, handles) ;
	set(handles.checkbox1, 'Enable','off') ; 
	set(handles.checkbox2, 'Enable','off') ; 
	set(handles.checkbox3, 'Enable','off') ; 
	set(handles.checkbox4, 'Enable','off') ; 
else
	set(handles.checkbox1, 'Enable','on') ; 
	set(handles.checkbox2, 'Enable','on') ; 
	set(handles.checkbox3, 'Enable','on') ; 
	set(handles.checkbox4, 'Enable','on') ;     
end ;

function radiobutton10_Callback(hObject, eventdata, handles) %omni
udata = getappdata(handles.figure1,'udata') ;
udata.antenna_state   = 0 ;
set(handles.radiobutton10, 'Value', 1);
set(handles.radiobutton11, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;

function radiobutton11_Callback(hObject, eventdata, handles) %directional
udata = getappdata(handles.figure1,'udata') ;
udata.antenna_state   = 1 ;
set(handles.radiobutton10, 'Value', 0);
set(handles.radiobutton11, 'Value', 1);
setappdata(handles.figure1,'udata',udata) ;

function radiobutton14_Callback(hObject, eventdata, handles) %2D
udata = getappdata(handles.figure1,'udata') ;
udata.D3D_state   = 0 ;
set(handles.radiobutton14, 'Value', 1);
set(handles.radiobutton15, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
P_plot2(hObject, eventdata, handles) ;

function radiobutton15_Callback(hObject, eventdata, handles) %3D
udata = getappdata(handles.figure1,'udata') ;
udata.D3D_state   = 1 ;
set(handles.radiobutton14, 'Value', 0);
set(handles.radiobutton15, 'Value', 1);
setappdata(handles.figure1,'udata',udata) ;
P_plot2(hObject, eventdata, handles) ;

function checkbox1_Callback(hObject, eventdata, handles) %path loss
udata = getappdata(handles.figure1,'udata') ;
if  get(hObject,'Value')   udata.state1 = 1 ;  else    udata.state1 = 0 ;end ;
setappdata(handles.figure1,'udata',udata) ;    
P_updata_state1234(hObject, eventdata, handles) ;

function checkbox2_Callback(hObject, eventdata, handles) % shadowing
udata = getappdata(handles.figure1,'udata') ;
if udata.state2 == 0     udata.state2 = 1 ;  else    udata.state2 = 0 ;end ;
setappdata(handles.figure1,'udata',udata) ;    
P_updata_state1234(hObject, eventdata, handles) ;

function checkbox3_Callback(hObject, eventdata, handles) % rayleigh
udata = getappdata(handles.figure1,'udata') ;
if udata.state3 == 0     udata.state3 = 1 ;  else    udata.state3 = 0 ;end ;
setappdata(handles.figure1,'udata',udata) ;    
P_updata_state1234(hObject, eventdata, handles) ;

function checkbox4_Callback(hObject, eventdata, handles) % antenna
udata = getappdata(handles.figure1,'udata') ;
if udata.state4 == 0     udata.state4 = 1 ;  else    udata.state4 = 0 ;end ;
setappdata(handles.figure1,'udata',udata) ;    
P_updata_state1234(hObject, eventdata, handles) ;

function edit1_Callback(hObject, eventdata, handles) % r
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.r    = user_entry ;
    set(hObject,'string',num2str(udata.r,'%2.3f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit2_Callback(hObject, eventdata, handles) % R1
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.R1    = user_entry ;
    set(hObject,'string',num2str(udata.R1,'%2.3f'))
    if user_entry>=udata.R2 
        udata.R2    = user_entry ;
        set(handles.edit3,'string',num2str(udata.R2,'%2.3f'))
    end ;
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit3_Callback(hObject, eventdata, handles) % R2
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.R2    = user_entry ;
    set(hObject,'string',num2str(udata.R2,'%2.3f'))
    if user_entry<=udata.R1 
        udata.R1    = user_entry ;
        set(handles.edit2,'string',num2str(udata.R2,'%2.3f'))
    end ;    
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit4_Callback(hObject, eventdata, handles) % alpha
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata.alpha    = mod(user_entry,360) ;
    set(hObject,'string',num2str(udata.alpha,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit5_Callback(hObject, eventdata, handles) % EbN0
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata.EbN0    = user_entry ;
    set(hObject,'string',num2str(udata.EbN0,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit6_Callback(hObject, eventdata, handles) % hbase
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata.hbase   = user_entry ;
    set(hObject,'string',num2str(udata.hbase,'%3.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit7_Callback(hObject, eventdata, handles) % sigma
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.sigma    = user_entry ;
    set(hObject,'string',num2str(udata.sigma,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit8_Callback(hObject, eventdata, handles) % v
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.v    = user_entry ;
    set(hObject,'string',num2str(udata.v,'%3.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit10_Callback(hObject, eventdata, handles) % hmobile
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.hmobile    = user_entry ;
    set(hObject,'string',num2str(udata.hmobile,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit12_Callback(hObject, eventdata, handles) % fc
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<=0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.fc    = user_entry ;
    set(hObject,'string',num2str(udata.fc,'%4.0f'))
    setappdata(handles.figure1,'udata',udata) ;
end ;

function edit13_Callback(hObject, eventdata, handles) % L
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata.L    = user_entry ;
    set(hObject,'string',num2str(udata.L,'%3.2f'))
    setappdata(handles.figure1,'udata',udata) ;
    P_calc_Pout(hObject, eventdata, handles) 
end ;

function edit14_Callback(hObject, eventdata, handles)
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry<0    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata.LBER    = user_entry ;
    set(hObject,'string',num2str(udata.LBER,'%1.4f'))
    setappdata(handles.figure1,'udata',udata) ;
    P_calc_Pout(hObject, eventdata, handles) 
end ;

function pushbutton1_Callback(hObject, eventdata, handles) %update
P_calc(hObject, eventdata, handles) ;
P_plot(hObject, eventdata, handles) ;
P_plot2(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
udata.animatesave = 0 ;
%P_update_zoomrot_state(hObject, eventdata, handles) ;
setappdata(handles.figure1,'udata',udata) ;	

function pushbutton2_Callback(hObject, eventdata, handles) %animate
animate(hObject, eventdata, handles) ;

function P_set_axes4(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.axes1,'HandleVisibility','on') ;
axes(handles.axes1) ; reset(cla) ;
plot(([0 1 1 0 0]-.5)*1+.5,([0 0 1 1 0]-.5)*.75+.5,'k') ;
text(0.3,0.45, strcat([ 'p_{out} = ' num2str(udata.pout*100,'%2.2f') '%'])) ;   
set(handles.axes1,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.axes5,'HandleVisibility','on') ;
axes(handles.axes5) ; reset(cla) ;
plot(([0 1 1 0 0]-.5)*1+.5,([0 0 1 1 0]-.5)*.75+.5,'k') ;
text(0.3,0.45, strcat([ 'p_{out} = ' num2str(udata.poutber*100,'%2.2f') '%'])) ;   
set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
setappdata(handles.figure1,'udata',udata) ;	

function P_update_modulation(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 0);
set(handles.radiobutton6, 'Value', 0);
set(handles.radiobutton7, 'Value', 0);
switch udata.modulation_state
    case 0
        set(handles.radiobutton3, 'Value', 1);        
    case 1
        set(handles.radiobutton4, 'Value', 1);   
    case 2
        set(handles.radiobutton5, 'Value', 1);   
    case 3
        set(handles.radiobutton6, 'Value', 1);   
    case 4
        set(handles.radiobutton7, 'Value', 1);   
end ;
udata.dB_step   = .5 ;
udata.dB_range  = [-40 60] ;
udata.gamma_dB = (udata.dB_range(1):udata.dB_step:udata.dB_range(2)) ; % Eb/No
udata.gamma_lin=  10.^(udata.gamma_dB/10) ;
switch udata.modulation_state
    case 0 %BPSK
        udata.p_b_AWGN     = Q( sqrt(2*udata.gamma_lin) ) ; 
    case 1 %QPSK
        udata.p_b_AWGN = Q( sqrt(2*udata.gamma_lin) ) ; 
    case 2 %8PSK
        udata.p_b_AWGN = P_8PSK2(udata.gamma_lin) ;
    case 3
        udata.p_b_AWGN = P_16QAM(udata.gamma_lin) ;
    case 4
        udata.p_b_AWGN = P_64QAM(udata.gamma_lin) ;
end ;
udata.p_b_AWGN(udata.p_b_AWGN<(udata.BER_lim)/2) = udata.BER_lim/2 ;
udata.p_b_AWGN(1) = 0.5 ;

[udata.gamma_dB_Rayleigh, udata.p_b_Rayleigh] = P_Rayleigh(udata.gamma_lin,udata.p_b_AWGN,1,1) ;
udata.p_b_Rayleigh(udata.p_b_Rayleigh<(udata.BER_lim)/2) = udata.BER_lim/2 ;
udata.p_b_Rayleigh(1) = 0.5 ;

setappdata(handles.figure1,'udata',udata) ;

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

function P_updata_state1234(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;

set(handles.text13,'Enable','off') ;
set(handles.text26,'Enable','off') ;
set(handles.edit12,'Enable','off') ;    

if udata.state1 == 0 
    set(handles.text7, 'Enable','off') ;
    set(handles.text22,'Enable','off') ;
    set(handles.text27,'Enable','off') ;
    set(handles.text25,'Enable','off') ;
    set(handles.edit6 ,'Enable','off') ;
    set(handles.edit10,'Enable','off') ; 
else
    set(handles.text7, 'Enable','on') ; 
    set(handles.text22,'Enable','on') ;
    set(handles.text27,'Enable','on') ;
    set(handles.text25,'Enable','on') ;    
    set(handles.edit6 ,'Enable','on') ;
    set(handles.edit10,'Enable','on') ;   
    set(handles.text13,'Enable','on') ;
    set(handles.text26,'Enable','on') ;
    set(handles.edit12,'Enable','on') ;        
end ;
if udata.state2 == 0 
    set(handles.text8, 'Enable','off') ;
    set(handles.text23,'Enable','off') ;
    set(handles.edit7 ,'Enable','off') ;    
else
    set(handles.text8, 'Enable','on') ; 
    set(handles.text23,'Enable','on') ;
    set(handles.edit7, 'Enable','on') ;       
end ;
if udata.state3 == 0 
    set(handles.text9, 'Enable','off') ;
    set(handles.text24,'Enable','off') ;
    %set(handles.text13,'Enable','off') ;
    %set(handles.text26,'Enable','off') ;
    set(handles.edit8 ,'Enable','off') ;
    %set(handles.edit12,'Enable','off') ;    
else
    set(handles.text9, 'Enable','on') ; 
    set(handles.text24,'Enable','on') ;
    set(handles.text13,'Enable','on') ;
    set(handles.text26,'Enable','on') ;    
    set(handles.edit8 ,'Enable','on') ;
    set(handles.edit12,'Enable','on') ;       
end ;
if udata.state4 == 0 
    set(handles.radiobutton10,'Enable','off') ;
    set(handles.radiobutton11,'Enable','off') ; 
else
    set(handles.radiobutton10,'Enable','on') ;
    set(handles.radiobutton11,'Enable','on') ;       
end ;
set(handles.checkbox1, 'Value', udata.state1);
set(handles.checkbox2, 'Value', udata.state2);
set(handles.checkbox3, 'Value', udata.state3);
set(handles.checkbox4, 'Value', udata.state4);
setappdata(handles.figure1,'udata',udata) ;	

function P_calc(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
[ udata.lobevector, ...
  udata.Mobile_pos, ...
  udata.x_axis, ...
  udata.G_okuhata, ...
  udata.G_lognorm, ...
  udata.G_antenna, ...
  udata.x_label ] = mobile_channel(udata.sigma,udata.fc,udata.antenna_state,udata.steps,udata.circleline_state,udata.r,udata.R1,udata.R2,udata.alpha,udata.hbase,udata.hmobile  ) ;
G       = zeros(size(udata.G_lognorm))+ udata.EbN0 ;
setappdata(handles.figure1,'udata',udata) ;	
P_calc_Ray(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
if udata.state1 == 1 
    G = G + udata.G_okuhata ;
end ;
if udata.state2 == 1 
    G = G + udata.G_lognorm ;
end ;
if udata.state4 == 1 
    G = G + udata.G_antenna ;
end ;
udata.G_BER = G ; %ohne fast-fading für BER Berechnung
if (udata.state3 == 1)
    G_Rayleigh       = kron( ones(1,udata.G_Rayleighdezi),udata.G_Rayleigh ) ;
    udata.G_Rayleigh = G_Rayleigh ;
    A_Rayleigh       = kron( ones(1,udata.G_Rayleighdezi),udata.A_Rayleigh ) ;
    G                = kron( G, ones(1,udata.G_Rayleighdezi) ) ;
    udata.G_BER      = kron( udata.G_BER, ones(1,udata.G_Rayleighdezi) ) ;
    udata.G_antenna  = kron( udata.G_antenna, ones(1,udata.G_Rayleighdezi) ) ;
    udata.G_lognorm  = kron( udata.G_lognorm, ones(1,udata.G_Rayleighdezi) ) ;    
    udata.G_okuhata  = kron( udata.G_okuhata, ones(1,udata.G_Rayleighdezi) ) ;
    udata.x_axis     = kron( udata.x_axis, ones(1,udata.G_Rayleighdezi) ) + ...
                       kron( ones(1,length(udata.x_axis)), (0:udata.G_Rayleighdezi-1)/udata.G_Rayleighdezi*(udata.x_axis(2)-udata.x_axis(1)) )     ; %interp(udata.x_axis,udata.G_Rayleighdezi) ;
    udata.Mobile_pos = interp(udata.Mobile_pos,udata.G_Rayleighdezi) ;  
    G = G + G_Rayleigh ;
else
    A_Rayleigh       = udata.A_Rayleigh ;
end ;
udata.G = G ;

global Rayleigh  ; Rayleigh  = A_Rayleigh ;
global Lognormal ; Lognormal = udata.G_lognorm ;
global X_axis    ; X_axis    =  (-1:1/(length(udata.x_axis)-1):1)*udata.x_axis(end) ;
                   % X_axis  =  udata.x_axis ;
    
if udata.state3 == 1  %fast-fading an
    udata.BER = interp1( [-10^6 udata.gamma_dB_Rayleigh 10^6], [ udata.p_b_Rayleigh(1) udata.p_b_Rayleigh udata.p_b_Rayleigh(end)], ...
        udata.G_BER) ;
else
    udata.BER = interp1( [-10^6 udata.gamma_dB 10^6], [ udata.p_b_AWGN(1) udata.p_b_AWGN udata.p_b_AWGN(end)], ...
        udata.G) ;
end ;

if udata.circleline_state == 0 % circle
    r = udata.r*1000 ;
else
    r = max(udata.R1,udata.R2)*1000 ;
end ;

udata.P_xlim = [-1 1]*1.1*r ;
udata.P_ylim = [-1 1]*1.1*r ;
udata.animate_x = real(udata.Mobile_pos) ;
udata.animate_y = imag(udata.Mobile_pos) ;

udata.animate_z = udata.G ;
if min(G(:)) == max(G(:))
    udata.P_zlim = ([min(G)-1 min(G)+1]) ;
else
    diff_G = (max(G) - min(G))*.1 ;
    udata.P_zlim = ([min(G)-diff_G max(G)+diff_G]) ;
end ;
setappdata(handles.figure1,'udata',udata) ;	
P_calc_Pout(hObject, eventdata, handles) ;
 

function P_plot(hObject, eventdata, handles) ; %großes Fenster
udata   = getappdata(handles.figure1,'udata') ;
range   = [min(udata.x_axis) max(udata.x_axis)] ;

axes(handles.axes6) ; reset(cla) ;
set(handles.axes6,'XTick',[],'YTick',[]) ;
axes(handles.axes3) ; reset(cla) ;

switch udata.EBN0_BER_state   
case 0  % EBN0
    if udata.circleline_state == 0 % circle
        handle1 = plot(udata.x_axis,udata.G) ;
        xlim(range) ;
    else
        handle1 = semilogx(udata.x_axis,udata.G) ;
    end ;
    xlabel('distance [m]') ;  
    ylabel(udata.title) ; 
    G_diff = (max(udata.G)-min(udata.G))*.1 ;
    if G_diff == 0 
        ylim([-1 1]+max(udata.G)) ; 
    else 
        ylim([min(udata.G)-G_diff max(udata.G)+G_diff]) ; 
    end ;
case 1 % BER
   if udata.circleline_state == 0 % circle
        handle1 = semilogy(udata.x_axis,udata.BER) ;
        xlim(range) ;
    else
        handle1 = loglog(udata.x_axis,udata.BER) ;
    end ;
    xlabel('distance [m]') ;  
    ylabel(udata.title) ; 
    BER_diff = (max(udata.BER)-min(udata.BER))*.1 ;
    ylim([udata.BER_lim 1]) ; 
case 2 % separate
    X1 = udata.x_axis ; 
    X2 = udata.x_axis ; 
    Y1 = udata.G_okuhata ;
    Y2 = [ udata.G_Rayleigh ; udata.G_lognorm ; udata.G_antenna ] ;
    if udata.circleline_state == 0 % circle
        plot(X2(1,1),Y2(1,1),'k') ; 
        hold on ; 
        handle2 = plot(X2,Y2) ;  
        set(handle2(1),'Color',[0.5 0.5 1]) ;
        set(handle2(2),'Color',[0 .5 0]) ;
        set(handle2(3),'Color',[1 0 0]) ;
        xlim(range) ;
        axes(handles.axes6) ; 
        handle1 = plot(X1,Y1) ;
        xlim(range) ;
    else
        plot(X2(1,1),Y2(1,1),'k') ; 
        hold on ;         
        handle2 = semilogx(X2,Y2) ;
        set(handle2(1),'Color',[0.5 0.5 1]) ;
        set(handle2(2),'Color',[0 .5 0]) ;
        set(handle2(3),'Color',[1 0 0]) ;    
        xlim(range) ;
        axes(handles.axes6) ; 
        handle1 = semilogx(X1,Y1) ;
        xlim(range) ;
    end ;
    set(handles.axes6,'XTick',[]) ;
    set(handles.axes6,'Box','off','Color','none') ;   
    axes(handles.axes3) ; 
    xlabel('distance [m]') ;  
    ylabel(udata.title) ; 
end ;
set(handle1,'LineWidth',2,'Color','k') ;
title('link variation') ;
grid on ;
set(handles.axes3,'GridLineStyle',udata.gridstyle) ;
zoom on ;

if udata.EBN0_BER_state == 2
    zoom off ;    
    set(handle2,'LineWidth',1) ;
    set(handles.axes3,'YAxisLocation','right') ;
	set(handles.axes3,'YColor',[.5 .5 0]) ;        
    axes(handles.axes6) ; 
    hold on ; plot(X1(1),Y1(1),'Color',[0 .5 0]); plot(X1(1),Y1(1),'Color',[0.5 0.5 1]); plot(X1(1),Y1(1),'Color',[[1 0 0]]) ;
    ylabel(udata.title) ; 
    legend('path loss','shadowing','fast-fading','antenna',3) ;
    zoom off ;
end ;

setappdata(handles.figure1,'udata',udata) ;	

function P_plot2(hObject, eventdata, handles) ; % kleines Fenster
udata   = getappdata(handles.figure1,'udata') ;
axes(handles.axes2) ; reset(cla) ;  hold off ;
pos    = udata.Mobile_pos ; 
res    = udata.G ;
P_zlim = udata.P_zlim ;
if udata.D3D_state == 0  %2D
	handle = plot( real(pos), imag(pos) )  ;
    set(handle,'LineWidth',4,'Color',[0.5 0.5 0.5]) ;
else                     %3D
	handle = plot3( real(pos), imag(pos) , [ udata.P_zlim(1)*ones(1,length(res)); res ] )  ;
    set(handle(1),'LineWidth',4,'Color',[0.5 0.5 0.5]) ;
	if length(handle)==2
        set(handle(2),'LineWidth',2,'Color',[1 1 1]*0) ;
	end ;
    zlabel(udata.title2) ; zlim(P_zlim) ;  
end ;    
xlim(udata.P_xlim) ; ylim(udata.P_ylim) ;
xlabel('[m]') ;  
ylabel('[m]') ; 
grid on ;
set(handles.axes2,'GridLineStyle',udata.gridstyle,'Color','w') ;
zoom on ;

if udata.EBN0_BER_state == 2
    zoom off ;
end ;

setappdata(handles.figure1,'udata',udata) ;

function animate(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.animate == 1) 
    udata.animate = 0 ;  
    set(handles.pushbutton2,'string','animate') ;
    setappdata(handles.figure1,'udata',udata) ;
else
    udata.animate = 1 ;
    set(handles.pushbutton2,'string','stop') ;
    setappdata(handles.figure1,'udata',udata) ;
	axes(handles.axes2) ;
	hold_length = 20 ;
    if (udata.animatesave == 0)	
        hold_vektor_x = ones(hold_length,1)*udata.animate_x(1) ;      
        hold_vektor_y = ones(hold_length,1)*udata.animate_y(1) ;        
        hold_vektor_z = ones(hold_length,1)*udata.animate_z(1) ;
        i = 1 ;
    else
        hold_vektor_x = udata.animatehold_vektor_x ;
        hold_vektor_y = udata.animatehold_vektor_y ;        
        hold_vektor_z = udata.animatehold_vektor_z ;        
        i             = udata.animate_i ;
    end ;
	%limits      = max(abs(udata.animate_z)) ;
    deltadist   = sqrt( (udata.animate_x(2) - udata.animate_x(1))^2 + (udata.animate_y(2) - udata.animate_y(1))^2 )  ;    

	while 1 
        
        if gca~=handles.axes2  axes(handles.axes2) ; end ;
        hold_vektor_x =  [udata.animate_x(i) ; hold_vektor_x(1:end-1)] ;
        hold_vektor_y =  [udata.animate_y(i) ; hold_vektor_y(1:end-1)] ;
        hold_vektor_z =  [udata.animate_z(i) ; hold_vektor_z(1:end-1)] ;
        
        hold off ;
		if udata.D3D_state == 0  %2D
			handle = plot( udata.animate_x, udata.animate_y )  ;
            set(handle,'LineWidth',4,'Color',[0.5 0.5 0.5]) ;
			hold on ;
			plot(hold_vektor_x(2:end),hold_vektor_y(2:end),'.','Color',[1.2 1 1]*0.6 ) ; 
			plot(hold_vektor_x(1),hold_vektor_y(1),'.','Color',[.7 0 0]*1,'MarkerSize',24 ) ;           
		else                     %3D
			handle = plot3( udata.animate_x, udata.animate_y , [ udata.P_zlim(1)*ones(1,length(udata.animate_z)); udata.animate_z ] )  ;
            set(handle(1),'LineWidth',4,'Color',[0.5 0.5 0.5]) ;
			if length(handle)==2
                set(handle(2),'LineWidth',2,'Color',[1 1 1]*0) ;
			end ;
            zlabel(udata.title2) ;   
			hold on ;
			plot3(hold_vektor_x(2:end),hold_vektor_y(2:end),hold_vektor_z(2:end),'.-','Color',[1.2 1 1]*0.6 ) ; 
			plot3(hold_vektor_x(1),hold_vektor_y(1),hold_vektor_z(1),'.','Color',[.7 0 0]*1,'MarkerSize',24 ) ;     
            plot3(hold_vektor_x(1),hold_vektor_y(1),udata.P_zlim(1),'.','Color',[1 1 1]*.5,'MarkerSize',24 ) ;  
			plot3(hold_vektor_x(1)*[1 1],hold_vektor_y(1)*[1 1],[udata.P_zlim(1) hold_vektor_z(1)],'-','Color',[.7 0 0]*1,'MarkerSize',24 ) ;                       
            zlim(udata.P_zlim) ;  
		end ;        
        xlim(udata.P_xlim) ; ylim(udata.P_ylim) ; 
		xlabel('[m]') ;  
		ylabel('[m]') ; 
        grid on ;
        set(handles.axes2,'GridLineStyle',udata.gridstyle,'Color','w') ;
        title(strcat(['\Deltad = ' num2str(deltadist,'%6.3f') 'm'])) ; 
        drawnow ;

        
        udata = getappdata(handles.figure1,'udata') ;
        if (udata.animate == 0) 
            udata.animatehold_vektor_x = hold_vektor_x ;
            udata.animatehold_vektor_y = hold_vektor_y ;
            udata.animatehold_vektor_z = hold_vektor_z ;
            udata.animate_i = i  ;
            udata.animatesave = 1 ;
            break ;
        end ;
        i = i+1 ;   if i>length(udata.animate_x) i = 1 ; end ;
	end ;    
    
end ;
setappdata(handles.figure1,'udata',udata) ;
set(handles.pushbutton2,'string','animate') ;

function P_calc_Pout(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
udata.pout    = length(find(udata.G<udata.L)) / length(udata.G) ;
udata.poutber = length(find(udata.BER>udata.LBER)) / length(udata.BER) ;
setappdata(handles.figure1,'udata',udata) ;
P_set_axes4(hObject, eventdata, handles) ; % Pout


function P_calc_Ray(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;

x       = udata.x_axis ;
v       = udata.v ;
fmax    = udata.fc*v/(3*10^8)*10^6; % 200 [Hz] max Dopplerfreq
deltad  = udata.x_axis(2)-udata.x_axis(1) ;
d       = max(udata.x_axis)-min(udata.x_axis)+deltad ;
delta_t = d/v ;      %  10 [s] time range to generate
T       = deltad/v ; %  1000*10^-6 [s]  Symboltime

dezi = 1 ;
while (1/(2*T))<fmax*udata.os_ray ;
    T = T/2 ;
    dezi = dezi *2 ;
    delta_t = delta_t/2 ;
end ;
%dezi 

%Rice_K  = 0  ;  % Rice faktor wie in Skript K = (a_0/\sigma_R)^2
%t_steps = 2^ceil(log2(delta_t/T)) ;  % use 2^x for fft ;
%delta_t = T*t_steps ;
t_steps = round(delta_t/T) ;
f_steps = t_steps ;
f_range = 1/T ;
f       = f_range*(-f_steps/2:(f_steps/2-1))/f_steps ;
t       = delta_t*(0:(t_steps-1))/t_steps ;
delta_f = f_range/f_steps ;
p_f     = zeros(1,length(f)) ;
p_f(abs(f)<fmax) = 1./(pi*fmax* sqrt(1-(f(abs(f)<fmax)/fmax).^2) ) * (delta_f); %p_f(abs(f)==fmax) = 1-(sum(p_f)*f_step*fmax) ;    
Rice_f  = round((2*rand(1,1)-1)*fmax *delta_t ) / delta_t ; % [-fmax..fmax] - Rice Anteil - runden auf ganze Perioden
Rice_phi = rand(1,1)*2*pi ;

f_vek   = (randn(1,length(f) ) + i*randn(1,length(f) ) ).* sqrt(p_f) * 1/sqrt(2) ;
t_vek   = ifft(fftshift(f_vek)) * (t_steps)  ; % Rayleigh
%t_vek   = ifft(fftshift(f_vek)) * (t_steps) + sqrt(Rice_K) * exp(j* ( 2*pi*Rice_f*t + Rice_phi ) ) ; % Rayleigh+Rice
%t_vek   = t_vek/sqrt(1+Rice_K) ; % normieren auf mittlere Leistung 1
%fprintf('Mittlere Leistung: %2.3f',mean(abs(t_vek.^2))) ;
t_vek = t_vek / sqrt(mean(abs(t_vek.^2))) ;
udata.G_Rayleigh     = 10*log10(abs(t_vek.^2)) ;      %udata.G_Rayleigh = abs(t_vek.^2) / mean(abs(t_vek.^2)) ;
udata.A_Rayleigh     = t_vek ;
udata.G_Rayleighdezi = dezi ;
setappdata(handles.figure1,'udata',udata) ;

% figure(2)
% subplot(2,2,1)
% hold off ;
% plot(f,abs(f_vek).^2) ;
% ylim([0 20*(mean(abs(f_vek').^2))])
% hold on ;
% plot(f,p_f,'r') ;
% subplot(2,2,2) ;
% hold off ;
% %specgram(t_vek,1024,f_range,'gauss') ;
% [pp,ff] = spectrum(t_vek,128,[],'none') ;
% plot(fftshift((ff-max(ff/2))*f_range/2),(pp(:,1)));
% ylim([0 20*(mean(pp(:,1)'))]) ;
% subplot(2,2,3) ;
% plot(10*log10(abs(t_vek).^2)) ;
% xlabel('[s]') ; 
% subplot(2,2,4) ;
% %bins = (-1: 1/20 :1)
% hist([real(t_vek) imag(t_vek)],40);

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





% --- Executes during object creation, after setting all properties.
function axes2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to axes2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: place code in OpeningFcn to populate axes2


% --- Executes on mouse press over axes background.
function axes2_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to axes2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function Untitled_1_Callback(hObject, eventdata, handles)
% hObject    handle to Untitled_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% --- Executes on button press in checkbox7.
function checkbox7_Callback(hObject, eventdata, handles) %rotate
udata = getappdata(handles.figure1,'udata') ;
if (udata.rotate==1)
    udata.rotate = 0 ;
    rotate3d off ;
	set(handles.checkbox3, 'Value', 0);
else
    udata.zoom   = 0 ;
    udata.rotate = 1 ;
    zoom off ;    
    rotate3d on ;
	set(handles.checkbox2, 'Value', 0);
	set(handles.checkbox3, 'Value', 1);    
end ;
setappdata(handles.figure1,'udata',udata) ;





