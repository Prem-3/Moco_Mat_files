function varargout = GUI2(varargin)
% GUI2 M-file for GUI2.fig
%      GUI2, by itself, creates a new GUI2 or raises the existing
%      singleton*.
%
%      H = GUI2 returns the handle to a new GUI2 or the handle to
%      the existing singleton*.
%
%      GUI2('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GU I2.M with the given input arguments.
%
%      GUI2('Property','Value',...) creates a new GUI2 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI2_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI2_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI2

% Last Modified by GUIDE v2.5 09-Dec-2018 03:49:49

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI2_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI2_OutputFcn, ...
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


% --- Executes just before GUI2 is made visible.
function GUI2_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI2 (see VARARGIN)

% Choose default command line output for GUI2
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ;

axes(handles.axes4) ;
image(imread('lmk.bmp','bmp')) ;  %to set lmk chair image in axes4
set(handles.axes4,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
%set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off') ;

set(handles.pushbutton1,'String','ST') ;
set(handles.pushbutton2,'String','TU') ;
set(handles.pushbutton6,'String','RA') ;
set(handles.pushbutton5,'String','EQ') ;
set(handles.pushbutton9,'String','HT') ;
set(handles.pushbutton3,'String','custom') ;
set(handles.pushbutton7,'String','add') ;
set(handles.pushbutton8,'String','delete') ;
set(handles.pushbutton10,'String','customize') ;
set(handles.radiobutton1,'String','no filter (dirac excitation)') ;
set(handles.radiobutton2,'String','GSM overall channel (Ts=3.7us)') ;
set(handles.radiobutton3,'String','UMTS overall channel (Tc=260ns)') ;
set(handles.radiobutton14,'String','LTE overall channel') ;
set(handles.radiobutton1, 'Value', 1);
set(handles.radiobutton4, 'Value', 1);
set(handles.radiobutton8, 'Value', 1);
set(handles.edit11,       'Enable', 'off');  
set(handles.edit12,       'Enable', 'off'); 
set(handles.checkbox5,    'Enable', 'off');
set(handles.listbox1   ,'String','{empty}') ;
set(handles.popupmenu1 ,'String',['constant' ; 'Rayleigh' ; 'Rice    ']) ;
set(handles.edit1,      'String', '0');
set(handles.edit2,      'String', '0');
set(handles.edit4,      'String', '0');
set(handles.edit5,      'String', '4');
set(handles.edit13,     'String', '10');
set(handles.edit14,     'String', '8');
set(handles.edit15,     'String', '10');
set(handles.edit6,      'String', '1');
set(handles.edit11,     'String', '0');
set(handles.edit12,     'String', '0');
set(handles.text5,      'String', 'constant path','ForegroundColor','green');
set(handles.text6,      'String', 'Rayleigh path','ForegroundColor','black');
set(handles.text7,      'String', 'Rice path','ForegroundColor','red');
set(handles.text15,     'FontName', 'Symbol');
set(handles.text13,     'FontName', 'Symbol');
set(handles.text15,     'String', 't'); 
set(handles.text13,     'String', 'n');
set(handles.text14,     'String', 'f');
set(handles.text16,     'String', 't');
set(handles.pushbutton14   , 'String'  ,strcat(['Re { ' char(183) ' }']));
set(handles.pushbutton15   , 'String'  ,strcat(['Im { ' char(183) ' }']));
set(handles.pushbutton17   , 'String'  ,strcat(['| ' char(183) ' |']));
set(handles.pushbutton16   , 'String'  ,strcat(['| ' char(183) ' |²']));
set(handles.pushbutton18   , 'String'  ,strcat(['Re { ' char(183) ' }']));
set(handles.pushbutton19   , 'String'  ,strcat(['Im { ' char(183) ' }']));
set(handles.pushbutton20   , 'String'  ,strcat(['| ' char(183) ' |']));
set(handles.checkbox6, 'Enable', 'off');
set(handles.checkbox7, 'Enable', 'off');
set(handles.pushbutton23,'String','EPA') ;
set(handles.pushbutton24,'String','EVA') ;
set(handles.pushbutton25,'String','ETU') ;

axes(handles.axes5) ;
text(0,1.00,'h: delay-time function') ; 
text(0,0.75,'H: time-frequency function') ;
text(0,0.50,'S: delay-Doppler function') ;
text(0,0.25,'T: Doppler-transfer function') ;
set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.axes8,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

udata.rotate = 0 ;
udata.zoom   = 0 ;
udata.state_profile     = 0 ;
udata.filter_state      = 0 ;
udata.function_state    = 0 ;
udata.subfunction_state = 0 ;
udata.axes1_state       = 0 ;
udata.axes2_state       = 0 ;
udata.nu_max            = 1 ;
udata.xvalue1           = 0 ;
udata.xvalue2           = 0 ;
udata.sampleon          = 0 ;
udata.logstate1         = 0 ;
udata.logstate2         = 0 ;   

udata.time_user_custom = [] ;
udata.power_custom     = [] ;  
udata.type_custom      = [] ;
udata.angle_custom     = [] ;

% Parameter
udata.gridstyle = '-' ;
udata.Tc        = 1/(38400/.01)   ; %umts chip-rate
udata.Ts        = 1/(1625/6*1000) ; %gsm pulse Ts
udata.TL        = 1/(15000*2048); %LTE 
udata.os_t      = 10 ;
udata.os_tau    = 4 ;
udata.t_cycles  = 10 ;
udata.os_f      = 8 ;
udata.surf_number = 50 ;
udata.limit_os_tau_keinfilter = 10 ;
udata.normoff   = 0 ;

setappdata(handles.figure1,'udata',udata) ;

P_update_axes7(hObject, eventdata, handles) ; 
P_update_button1(hObject, eventdata, handles) ;
radiobutton1_Callback(hObject, eventdata, handles) ;
radiobutton4_Callback(hObject, eventdata, handles) ; % calls P_update_axes7,      P_update_fading
radiobutton8_Callback(hObject, eventdata, handles) ; % calls P_update_plot_axis1, P_update_plot_axis2
P_update_button2(hObject, eventdata, handles) ;
P_update_button3(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 0) ;

% P_update_axes7(hObject, eventdata, handles) ; 
% P_update_button1(hObject, eventdata, handles) ;
% P_update_fading(hObject, eventdata, handles) ;
% P_update_button2(hObject, eventdata, handles) ;
% P_update_button3(hObject, eventdata, handles) ;

% UIWAIT makes GUI2 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI2_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


function popupmenu1_Callback(hObject, eventdata, handles)
if (get(handles.popupmenu1,'value')==3) ; 
    set(handles.text8,       'Enable', 'on');  
	set(handles.edit4,       'Enable', 'on');  
else
    set(handles.text8,       'Enable', 'off');  
	set(handles.edit4,       'Enable', 'off');  
end ;

function listbox1_Callback(hObject, eventdata, handles)


function pushbutton1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;


function pushbutton2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function pushbutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 4 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function pushbutton5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function pushbutton6_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function pushbutton9_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 5 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

% --- Executes on button press in pushbutton23.
function pushbutton23_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 6 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;


% --- Executes on button press in pushbutton24.
function pushbutton24_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 7 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;



% --- Executes on button press in pushbutton25.
function pushbutton25_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 8 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;


function pushbutton10_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 4 ;
udata.time_user_custom = udata.time_user ;
udata.power_custom     = udata.power ;  
udata.type_custom      = udata.type ; 
udata.angle_custom     = udata.angle ;   
setappdata(handles.figure1,'udata',udata) ;
P_update_listbox(hObject, eventdata, handles) ;
P_update_button1(hObject, eventdata, handles) ;


function edit1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit2_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function popupmenu1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function listbox1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit4_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit5_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit6_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit11_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit12_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end


function P_update_button1(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton1, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton2, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton3, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton5, 'BackgroundColor',backgrcolor2); 
set(handles.pushbutton6, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton9, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton23, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton24, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton25, 'BackgroundColor',backgrcolor2);
switch (udata.state_profile)
    case 0 % static
        set(handles.pushbutton1 , 'BackgroundColor',backgrcolor1);
        udata.time_user = 0.0;
        udata.power     = 0.0;
        udata.type      = 0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = 0 ;
    case 1 % TU
        set(handles.pushbutton2 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [0 ,0.1,0.3, 0.5,0.8,1.1,1.3,1.7, 2.3, 3.1,3.2,5.0];
        udata.power     = [-4, -3,  0,-2.6, -3, -5, -7, -5,-6.5,-8.6,-11,-10];   
        udata.type      = ones(1,12) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,12) ;
    case 2 % RA
        set(handles.pushbutton6 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [ 0, 0,0.1,0.2,0.3,0.4,0.5];
        udata.power     = [-3,-3, -4, -8,-12,-16,-20];    
        udata.type      = [ 2, 1,  1,  1,  1,  1,  1] ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = [45.6 zeros(1,6)] ;
    case 3 % EQ
        set(handles.pushbutton5 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [0.0,3.2,6.4,9.6,12.8,16.0];
        udata.power     = [0.0,0.0,0.0,0.0,0.0,0.0];   
        udata.type      = ones(1,6) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,6) ;        
    case 4 % custom
        set(handles.pushbutton3 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = udata.time_user_custom ;
        udata.power     = udata.power_custom ;  
        udata.type      = udata.type_custom ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = udata.angle_custom ;        
    case 5 % HT
        set(handles.pushbutton9 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = [0,0.1,0.3,0.5,0.7,1.0,1.3,15.0,15.2,15.7,17.2,20.0];
        udata.power     = [-10,-8,-6,-4,0,0,-4,-8,-9,-10,-12,-14];
        udata.type      = ones(1,12) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,12) ; 
    case 6 % EPA
        set(handles.pushbutton23 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = [0,0.03,0.07,0.09,0.11,0.19,0.41];
        udata.power     = [0,-1,-2,-3,-8,-17.2,-20.8];
        udata.type      = ones(1,7) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,7) ;
    case 7 % EVA
        set(handles.pushbutton24 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = [0,0.03,0.15,0.31,0.37,0.71,1.09,1.73,2.51];
        udata.power     = [0,-1.5,-1.4,-3.6,-0.6,-9.1,-7.0,-12.0,-16.9];
        udata.type      = ones(1,9) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,9) ;
    case 8 % ETU
        set(handles.pushbutton25 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = [0,0.05,0.12,0.20,0.23,0.50,1.6,2.3,5.0];
        udata.power     = [-1.0,-1.0,-1.0,0,0,0,-3.0,-5.0,-7.0];
        udata.type      = ones(1,9) ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,9) ;
end ;
if (udata.state_profile==4)
	set(handles.text1,       'Enable', 'on');
	set(handles.text2,       'Enable', 'on');
    set(handles.text3,       'Enable', 'on');
    if (get(handles.popupmenu1,'value')==3) ; 
        set(handles.text8,   'Enable', 'on');  
		set(handles.edit4,   'Enable', 'on');  
	end ;
    set(handles.edit1,       'Enable', 'on');
	set(handles.edit2,       'Enable', 'on');
	set(handles.popupmenu1,  'Enable', 'on');
	set(handles.listbox1,    'Enable', 'on');
    set(handles.pushbutton7, 'Enable', 'on');
    set(handles.pushbutton8, 'Enable', 'on');    
    set(handles.pushbutton10,'Enable', 'off');
else
	set(handles.text1,       'Enable', 'off');
	set(handles.text2,       'Enable', 'off');
    set(handles.text3,       'Enable', 'off');   
    set(handles.text8,       'Enable', 'off');     
	set(handles.edit1,       'Enable', 'off');
	set(handles.edit2,       'Enable', 'off');
	set(handles.edit4,       'Enable', 'off');      
	set(handles.popupmenu1,  'Enable', 'off');
	set(handles.listbox1,    'Enable', 'off');
    set(handles.pushbutton7, 'Enable', 'off');
    set(handles.pushbutton8, 'Enable', 'off');   
    set(handles.pushbutton10,'Enable', 'on');
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_powerdelayprofile(hObject, eventdata, handles) ;


function P_update_button2(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton14, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton15, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton17, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton16, 'BackgroundColor',backgrcolor2);
switch (udata.axes1_state)
    case 0 % real
        set(handles.pushbutton14 , 'BackgroundColor',backgrcolor1);
    case 1 % imag
        set(handles.pushbutton15 , 'BackgroundColor',backgrcolor1);
    case 2 % abs
        set(handles.pushbutton17 , 'BackgroundColor',backgrcolor1);
    case 3 % abs2
        set(handles.pushbutton16 , 'BackgroundColor',backgrcolor1);        
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;

function P_update_button3(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton18, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton19, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton20, 'BackgroundColor',backgrcolor2);
switch (udata.axes2_state)
    case 0 % real
        set(handles.pushbutton18 , 'BackgroundColor',backgrcolor1);
    case 1 % imag
        set(handles.pushbutton19 , 'BackgroundColor',backgrcolor1);
    case 2 % abs
        set(handles.pushbutton20 , 'BackgroundColor',backgrcolor1);  
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis2(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;


function P_update_powerdelayprofile(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes3) ;
if ~isempty(udata.time_user) 
	t1 = find(udata.type==0) ;
	t2 = find(udata.type==1) ;
	t3 = find(udata.type==2) ;
	old_hold = ishold ; if ~old_hold reset(cla) ; hold on; end ;
    if ~isempty(t3) plot( [udata.time_user(t3) ; udata.time_user(t3)] ,  [-30*ones(1,length(udata.power(t3))) ; udata.power(t3)] ,'r','LineWidth',4) ;  end ;
	if ~isempty(t1) plot( [udata.time_user(t1) ; udata.time_user(t1)] ,  [-30*ones(1,length(udata.power(t1))) ; udata.power(t1)] ,'g','LineWidth',3) ; end ;
	if ~isempty(t2) plot( [udata.time_user(t2) ; udata.time_user(t2)] ,  [-30*ones(1,length(udata.power(t2))) ; udata.power(t2)] ,'k','LineWidth',2) ;  end ;
	if ~old_hold hold off ; end ;
	y_max = max([ 0 udata.power     ]) ;
	y_min = min([   udata.power     ])-2 ;
	x_max = max([   udata.time_user ])   ;
	x_min = min([ 0 udata.time_user ])   ;
	ylim([y_min y_max]) ;
	if x_min==x_max
        xlim([x_min-.01 x_max+1.01]) ;
	else
        xlim([x_min-(x_max-x_min)*.01 x_max+(x_max-x_min)*.01]) ;
	end ;
	if y_min==y_max
        ylim([y_min-2 y_max*.1 ]) ;
	else
        ylim([y_min-(y_max-y_min)*.05 y_max+(y_max-y_min)*.05]) ;
	end ;
	grid on ;
	xlabel('\tau_i / \mus') ; title('power delay profile') ; ylabel('10log_{10}( h_{P_i} ) [dB]') ;
else
    plot([0 1;0 1]',[0 1;1 0]','k') ; xlim([0 1]) ; ylim([0 1]) ; xlabel('') ; title('') ;     
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit1_Callback(hObject, eventdata, handles)
user_entry1 = str2double(get(handles.edit1,'string'));
if isnan(user_entry1)
    errordlg('You must enter a numeric values','Bad Input','modal')
end ;

function edit2_Callback(hObject, eventdata, handles)
user_entry2 = str2double(get(handles.edit2,'string'));
if isnan(user_entry2)
    errordlg('You must enter a numeric values','Bad Input','modal')
end ;

function edit4_Callback(hObject, eventdata, handles)
user_entry = str2double(get(handles.edit4,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
end ;

function pushbutton7_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry1 = str2double(get(handles.edit1,'string'));
user_entry2 = str2double(get(handles.edit2,'string'));
user_entry3 = get(handles.popupmenu1,'value') ; 
user_entry4 = str2double(get(handles.edit4,'string'));
if (isnan(user_entry1)|isnan(user_entry2)|(isnan(user_entry4)& (user_entry3==3) ))
    errordlg('You must enter a numeric values','Bad Input','modal')
elseif (user_entry1<0)
    errordlg('You must enter delay values greater than zero','Bad Input','modal')  
else
    udata.time_user_custom = [udata.time_user_custom user_entry1 ] ;
    udata.power_custom     = [udata.power_custom     user_entry2 ] ;
    udata.type_custom      = [udata.type_custom      user_entry3-1] ; 
    udata.angle_custom     = [udata.angle_custom     user_entry4] ;     
    [udata.time_user_custom, x_index] = sort(udata.time_user_custom) ;
    udata.power_custom     = udata.power_custom(x_index) ;
    udata.type_custom      = udata.type_custom(x_index) ;
	setappdata(handles.figure1,'udata',udata) ;
    P_update_listbox(hObject, eventdata, handles) ;
	P_update_button1(hObject, eventdata, handles) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;


function pushbutton8_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (length(udata.time_user_custom)>0)
    del_pos = get(handles.listbox1,'Value') ;
    udata.time_user_custom(del_pos) = [] ; ;
    udata.power_custom(del_pos)     = [] ;
    udata.type_custom(del_pos)      = [] ; 
    udata.angle_custom(del_pos)     = [] ;     
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_listbox(hObject, eventdata, handles) ;
P_update_button1(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 1) ;


function P_update_listbox(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (length(udata.time_user_custom)>0)
    box_length = length(udata.time_user_custom) ;
    type_text  = [' constant' ; ' Rayleigh' ; ' Rice    '] ;
    angle_text = [ones(box_length,1)*['('] num2str(udata.angle_custom',4) ones(box_length,1)*['°)']] ;
    angle_text(udata.type_custom~=2,:) = (angle_text(udata.type_custom~=2,:)*0+' ') ;
    box_text   = [ num2str(udata.time_user_custom',4) ones(box_length,1)*['us '] num2str(udata.power_custom',4) ones(box_length,1)*['dB'] type_text(udata.type_custom+1,:) angle_text];
    if (get(handles.listbox1,'Value')>length(udata.time_user_custom))
        set(handles.listbox1,'Value',length(udata.time_user_custom)) ;
    end ;
    set(handles.listbox1,'String',box_text) ;
else
    set(handles.listbox1   ,'String','{empty}') ;
end ;

function checkbox2_Callback(hObject, eventdata, handles) %zoom
udata = getappdata(handles.figure1,'udata') ;
if (udata.zoom==1)
    udata.zoom = 0 ;
    zoom off ;
	set(handles.checkbox2, 'Value', 0);
else
    udata.zoom   = 1 ;
    udata.rotate = 0 ;
    rotate3d off ;
    zoom on ;
	set(handles.checkbox2, 'Value'  , 1);
	set(handles.checkbox3, 'Value', 0);    
end ;
setappdata(handles.figure1,'udata',udata) ;

function checkbox3_Callback(hObject, eventdata, handles) %rotate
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


% function P_update_zoomrot_state(hObject, eventdata, handles)
% udata = getappdata(handles.figure1,'udata') ;
% if (udata.zoom==1)    zoom on     ;  else  zoom off     ;  end ;
% if (udata.rotate==1)  rotate3d on ;  else  rotate3d off ;  end ;


function pushbutton12_Callback(hObject, eventdata, handles) %update
P_update_powerdelayprofile(hObject, eventdata, handles) ;
P_update_fading(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;
toogle_red_green(hObject, eventdata, handles, 0) ;


%======================================================================================================
%======================================================================================================
%======================================================================================================
%======================================================================================================
%======================================================================================================
%======================================================================================================
function P_update_fading(hObject, eventdata, handles) ; %test
udata = getappdata(handles.figure1,'udata') ;
if isempty(udata.time_user)
    errordlg('You must at least one path','Bad Input','modal') ;  
else 
    % Parameter ====
    % Kanalraster Tk
    if ( (length(udata.time_user)==1) & (udata.time_user==0) )
        udata.Tk = 0.1 *10^-6 ;
    elseif (length(udata.time_user)==1)
        udata.Tk = udata.time_user *10^-6 ;
    elseif any(udata.time_user(1:end)-[0 udata.time_user(1:end-1)])
        help = (udata.time_user(1:end)-[0 udata.time_user(1:end-1)]) ;
        udata.Tk = min(help(help>0)) *10^-6 ; 
    else
        udata.Tk = 0.1 *10^-6 ;
    end ;
    % tau_step, os_tau
    switch udata.filter_state 
        case 0 % kein Filter
            if udata.os_tau>10 udata.os_tau = udata.limit_os_tau_keinfilter ; end ;
            udata.tau_step = udata.Tk/udata.os_tau ;
        case 1 % GSM
            udata.os_tau   = max([ udata.Ts/udata.Tk  udata.os_tau ]) ;
            udata.os_tau   = ceil(udata.os_tau) ;
            udata.tau_step = udata.Ts/udata.os_tau ;  % wenn Ts/os>Tk ist, dann wird tau_step=Tk gesetzt, also Ts/os=Tk
        case 2 % UMTS
            udata.os_tau   = max([ udata.Tc/udata.Tk  udata.os_tau ]) ;
            udata.os_tau   = ceil(udata.os_tau) ;
            udata.tau_step = udata.Tc/udata.os_tau ;  % wenn Tc/os>Tk ist, dann wird tau_step=Tk gesetzt, also Tc/os=Tk
        case 3 % LTE
            udata.os_tau   = max([ udata.TL/udata.Tk  udata.os_tau ]) ;
            udata.os_tau   = ceil(udata.os_tau) ;
            udata.tau_step = udata.TL/udata.os_tau ;  % wenn TL/os>Tk ist, dann wird tau_step=Tk gesetzt, also Tc/os=Tk
    end ;    
    set(handles.edit5,'String', num2str(udata.os_tau));
    % nu_step, nu_lim, os_nu
    udata.nu_lim  = udata.nu_max*udata.os_t ;   % nu = (-nu_lim:nu_step:nu_lim )
    udata.nu_step = udata.nu_max/udata.t_cycles ;
    udata.os_nu  = udata.t_cycles ;
    % Impulsantwort + Autokorrelierte
    switch udata.filter_state 
        case 0 % kein Filter
            udata.filter_g_ges_value = 1/sqrt(udata.tau_step) ; 
            %udata.filter_g_ges_value = 1/sqrt(udata.tau_step*10^-6) ;
            udata.filter_g_ges_time  = 0 ;     
        case 1 % GSM
            [GSM_t1,GSM_g1] = GUI2_GSM_pulse(udata.os_tau) ;
            [GSM_t2,GSM_g2] = GUI2_GSM_wurzcos(udata.os_tau) ;
            udata.filter_g_ges_value = conv(GSM_g1,GSM_g2)./udata.os_tau ;
            %udata.filter_g_ges_value = udata.filter_g_ges_value / (max(udata.filter_g_ges_value(:))) ; % Normierung auf Amplitude 1
            udata.filter_g_ges_value = udata.filter_g_ges_value / sqrt(sum(udata.filter_g_ges_value(:).^2)*udata.tau_step) ; % Normieren auf Energie 1
            udata.filter_g_ges_time  = ( (min(GSM_t1)+min(GSM_t2)) : udata.tau_step : (max(GSM_t1)+max(GSM_t2)) ) ;               
        case 2 % UMTS
            [UMTS_t1,UMTS_g1] = GUI2_UMTS_wurzcos(udata.os_tau) ;
            [UMTS_t2,UMTS_g2] = GUI2_UMTS_wurzcos(udata.os_tau) ;
            udata.filter_g_ges_value = conv(UMTS_g1,UMTS_g2)./udata.os_tau  ;% Normiert auf Amplitude 1
            udata.filter_g_ges_value = udata.filter_g_ges_value / sqrt(sum(udata.filter_g_ges_value(:).^2)*udata.tau_step) ; % Normieren auf Energie 1
            udata.filter_g_ges_time  = ( (min(UMTS_t1)+min(UMTS_t2)) : udata.tau_step : (max(UMTS_t1)+max(UMTS_t2)) ) ;
        case 3 % LTE
            [LTE_t1,LTE_g1] = GUI2_LTE_wurzcos(udata.os_tau) ;
            [LTE_t2,LTE_g2] = GUI2_LTE_wurzcos(udata.os_tau) ;
            udata.filter_g_ges_value = conv(LTE_g1,LTE_g2)./udata.os_tau  ;% Normiert auf Amplitude 1
            udata.filter_g_ges_value = udata.filter_g_ges_value / sqrt(sum(udata.filter_g_ges_value(:).^2)*udata.tau_step) ; % Normieren auf Energie 1
            udata.filter_g_ges_time  = ( (min(LTE_t1)+min(LTE_t2)) : udata.tau_step : (max(LTE_t1)+max(LTE_t2)) ) ;
    end ;
    %=== ================================================================================    
    % Generierung aller Matrizen!!
    %===================================================================================
    % tau_lim, Cg-ctg, Cr-ctr
    udata.tau_lim1    = min(udata.time_user) * 10^-6 + min(udata.filter_g_ges_time) ;
    udata.tau_lim2    = max(udata.time_user) * 10^-6 + max(udata.filter_g_ges_time) ;
    if (udata.tau_lim1==udata.tau_lim2)
        udata.tau_lim1 = udata.tau_lim1-udata.Tk ;    
        udata.tau_lim2 = udata.tau_lim2+udata.Tk ; 
    end ;    
    udata.tau_lim = max([ abs(udata.tau_lim1)  abs(udata.tau_lim2) ]) ;   
    % oversampling os_f einführen
    switch udata.filter_state 
        case 0 % kein Filter 
            max_x = max([ abs(udata.time_user(end) - udata.time_user(1))*10^-6  udata.Tk ]) ;
            if udata.tau_lim < max_x*udata.os_f     udata.tau_lim = max_x*udata.os_f    ; end ;
        case 1 % GSM
            if udata.tau_lim < udata.Ts*udata.os_f  udata.tau_lim = udata.Ts*udata.os_f ; end ;
        case 2 % UMTS
            if udata.tau_lim < udata.Tc*udata.os_f  udata.tau_lim = udata.Tc*udata.os_f ; end ;
        case 3 % LTE
            if udata.tau_lim < udata.TL*udata.os_f  udata.tau_lim = udata.TL*udata.os_f ; end ;
    end ;   
    % anpassen auf ganzzahliges Raster x2, wegen FFTshift
    udata.tau_lim = ceil(udata.tau_lim/udata.tau_step)*udata.tau_step ;
    udata.ctg     = (-udata.tau_step-udata.tau_lim:udata.tau_step:udata.tau_lim) ;%udata.ctg    = (udata.tau_lim1:udata.tau_step:udata.tau_lim2) ;
    udata.Cg      = zeros( length(udata.time_user) , length(udata.ctg) )  ; 
    for i = 1:length(udata.time_user)
        [temp, pos_matr] = min(abs( udata.ctg - udata.time_user(i)*10^-6 )) ;
        [temp, pos_filt] = min(abs( udata.filter_g_ges_time )) ;
        delta_pos = pos_matr-pos_filt ;
        if  delta_pos < 0  
            delta_pos = 0 ; 
        elseif delta_pos > ( length(udata.ctg) - length(udata.filter_g_ges_time) ) 
            delta_pos    = ( length(udata.ctg) - length(udata.filter_g_ges_time) ) ;
        end ;
        positions = (1:length(udata.filter_g_ges_time)) + delta_pos ;
        udata.Cg( i, positions )  = 10^(udata.power(i)/20) * udata.filter_g_ges_value ;
    end ;   
    udata.ctr = udata.ctg ;
    udata.Cr  = abs(udata.Cg).^2 ;
    % f_step, f_lim, Hg-hfg, Hr-hfr
    udata.f_step = 1/(2*udata.tau_lim+udata.tau_step) ;
    udata.f_lim  = udata.f_step/udata.tau_step*udata.tau_lim ;      
    udata.hfg    = (-udata.f_step-udata.f_lim:udata.f_step:udata.f_lim) ; 
    switch udata.filter_state 
        case 0 % kein Filter 
            udata.Hg     = fftshift(  fft(  fftshift(udata.Cg,2),[],2)  ,2) *sqrt(udata.tau_step) ; % wegen dirac*dirac problem neu normieren auf amplitude 1/sqrt(tau_step)          
        case {1,2,3} % GSM, UMTS, LTE
            udata.Hg     = fftshift(  fft(  fftshift(udata.Cg,2),[],2)  ,2) *(udata.tau_step) ;      
    end ;       
    udata.hfr    = udata.hfg ;            
    udata.Hr     = fftshift(  fft(  fftshift(udata.Cr,2),[],2)  ,2) *(udata.tau_step) ;        
    % Dg-dfg, Dr-dfr
    udata.dfg    = (-udata.nu_step-udata.nu_lim:udata.nu_step:udata.nu_lim) ;
    udata.dfr    = udata.dfg ;
    udata.Dg     = zeros( length(udata.dfg) , length(udata.time_user) )  ;       
    udata.Dr     = zeros( length(udata.dfg) , length(udata.time_user) )  ;      
    udata.Dg_trans = zeros( length(udata.dfg) , length(udata.time_user) )  ;   %TEST
    for i = 1:length(udata.time_user)
        help_Dg  = zeros( length(udata.dfg) , 1 ) ;
        help_Dr  = zeros( length(udata.dfg) , 1 ) ;
        help_DgT = zeros( length(udata.dfg) , 1 ) ; %TEST
        switch udata.type(i)
            case 0 % static
%                 help_ms             = 1*udata.t_cycles ;
%                 [temp , help_D_i]   = min( abs(udata.dfg) )  ;             
%                 help_Dr(help_D_i)   = help_ms ;  
%                 help_Dg(help_D_i)   = sqrt(help_ms) ; 
                help_ms             = 1/(udata.nu_step) ; %TEST
                [temp , help_D_i]   = min( abs(udata.dfg) )  ;             
                help_Dr(help_D_i)   = help_ms ;  
                help_Dg(help_D_i)   = sqrt(help_ms) ; 
                help_DgT(help_D_i)  = help_Dg(help_D_i)/sqrt(udata.nu_step) ; %TEST
            case 1 % Ray
                help_mp             = 1 ;
                help_D_i            = find( abs(udata.dfg) < (udata.nu_max-udata.nu_step/2)  ) ;
                help_Dr(help_D_i)   = help_mp./(  pi*udata.nu_max*sqrt(  1-(udata.dfg(help_D_i)/udata.nu_max).^2  )  ) ;
                help_normalize      = sum(help_Dr(help_D_i))/udata.os_nu*udata.nu_max ;
                help_Dr             = help_Dr/help_normalize ;                
                help_Dg             = sqrt(help_Dr) .* ( randn(length(udata.dfg),1) + j*randn(length(udata.dfg),1)  )/sqrt(2) ;  
                help_DgT            = help_Dg/sqrt(udata.nu_step) ;    %TEST             
            case 2 % Rice
%                 help_md             = 1*udata.t_cycles ;
%                 help_nu_Rice        = udata.nu_max * cos(udata.angle(i)/180*pi) ;
%                 [temp , help_D_i]   = min( abs(udata.dfg - help_nu_Rice) )  ;
%                 help_Dr(help_D_i)   = help_md ;
%                 help_Dg(help_D_i)   = sqrt(help_md) * exp(j*rand(1,1)*2*pi) ; 
                help_md             = 1/(udata.nu_step) ;
                help_nu_Rice        = udata.nu_max * cos(udata.angle(i)/180*pi) ;
                [temp , help_D_i]   = min( abs(udata.dfg - help_nu_Rice) )  ;
                help_Dr(help_D_i)   = help_md ;
                help_Dg(help_D_i)   = sqrt(help_md) * exp(j*rand(1,1)*2*pi) ; 
                help_DgT(help_D_i)  = help_Dg(help_D_i)/sqrt(udata.nu_step) ; %TEST
        end ;
        udata.Dg( : , i )  = help_Dg ;
        udata.Dr( : , i )  = help_Dr ;
        udata.Dg_trans(:,i)= help_DgT ; %TEST
    end ;   
    % t_step, t_lim, dt_lim, Rr-rtr, Rg-rtg, 
    udata.t_step = 1/(2*udata.nu_lim+udata.nu_step) ;            %udata.t_step  = 1/(2*udata.nu_lim) ;    
    udata.t_lim  = 2*udata.t_step/udata.nu_step*udata.nu_lim ;   %udata.t_lim   = 1/udata.nu_step ;  % t  = (     0:t_step:t_lim)
    udata.dt_lim = udata.t_lim/2 ;                                                                   % dt = (-t_lim:t_step:t_lim)
    udata.rtg    = (-udata.t_step              : udata.t_step : udata.t_lim ) ;  
    udata.rtr    = (-udata.t_step-udata.dt_lim : udata.t_step : udata.dt_lim) ;  
    help_length  = length(udata.dfr) ;
    
%     udata.Rr     = fftshift(  ifft(  fftshift(udata.Dr,1)/udata.os_nu       ,[],1)*help_length  ,1) ;    %?????????
%     udata.Rg     =            ifft(  fftshift(udata.Dg,1)/sqrt(udata.os_nu) ,[],1)*help_length      ;
	udata.Rr      = fftshift( ifft(  fftshift(udata.Dr,1)      ,[],1)*help_length  ,1)  * (udata.nu_step)  ;  %Test
	udata.Rg      =           ifft(  fftshift(udata.Dg_trans,1),[],1)*help_length       * (udata.nu_step)  ;  %TEST         

    udata.matrix_g0        = zeros( length(udata.dfg) , length(udata.ctg) , 4 ) ;
    udata.matrix_gscale_x  = zeros( 4 , length(udata.ctg) ) ; udata.matrix_gscale_y  = zeros( 4 , length(udata.rtg) ) ;
    udata.matrix_g0(:,:,1) = udata.Rg * udata.Cg ; % h_g
    udata.matrix_g0(:,:,2) = udata.Rg * udata.Hg ; % H_g
    udata.matrix_g0(:,:,3) = udata.Dg * udata.Cg ; % S_g
    udata.matrix_g0(:,:,4) = udata.Dg * udata.Hg ; % T_g
    udata.matrix_glabel_x(1,:) = '\tau [s]'    ; udata.matrix_glabel_y(1,:) = ' t [s]  ' ; 
    udata.matrix_glabel_x(2,:) = ' f [Hz] '    ; udata.matrix_glabel_y(2,:) = ' t [s]  ' ; 
    udata.matrix_glabel_x(3,:) = '\tau [s]'    ; udata.matrix_glabel_y(3,:) = '\nu [Hz]' ;     
    udata.matrix_glabel_x(4,:) = ' f [Hz] '    ; udata.matrix_glabel_y(4,:) = '\nu [Hz]' ; 
    udata.matrix_gscale_x(1,:) = udata.ctg ; udata.matrix_gscale_y(1,:) = udata.rtg ; 
    udata.matrix_gscale_x(2,:) = udata.hfg ; udata.matrix_gscale_y(2,:) = udata.rtg ; 
    udata.matrix_gscale_x(3,:) = udata.ctg ; udata.matrix_gscale_y(3,:) = udata.dfg ; 
    udata.matrix_gscale_x(4,:) = udata.hfg ; udata.matrix_gscale_y(4,:) = udata.dfg ; 
    
    
    % normierung der integration
    norm_t                   = udata.t_step   / (max(udata.rtg)-min(udata.rtg)+udata.t_step) ;  
    norm_dt                  = udata.t_step   / (max(udata.rtr)-min(udata.rtr)+udata.t_step) ;     
    norm_nu                  = udata.nu_step       ;%/ (max(udata.dfg)-min(udata.dfg)) ;    
    norm_tau                 = udata.tau_step      ;%/ udata.Tc ; % (max(udata.ctg)-min(udata.ctg)) ; 
    norm_f                   = udata.f_step   / (max(udata.hfg)-min(udata.hfg)+udata.f_step) ;    
       
    help1                    = ones( 1 , length(udata.ctg) , 4 ) ;
    help1r                   = ones( 1 , length(udata.ctg) , 4 ) ;    
    help2                    = ones( 1 , 4 , length(udata.dfg) ) ;
    help1(1,:,:)             = ones(length(udata.ctg),1) * [ norm_t   norm_t  norm_nu  norm_nu ]   ;
    help1r(1,:,:)            = ones(length(udata.ctg),1) * [ norm_dt  norm_dt norm_nu  norm_nu ]   ;    
    help2(1,:,:)             = [ norm_tau norm_f norm_tau norm_f  ].' * ones(1,length(udata.dfg))  ;
    help2                    = shiftdim(help2,2) ;
    udata.matrix_g1          = sum( abs(udata.matrix_g0).^2 , 1 ) .* help1 ; % t   t nu  nu 
    udata.matrix_g2          = sum( abs(udata.matrix_g0).^2 , 2 ) .* help2 ; % tau f tau t
    
    udata.matrix_r0        = zeros( length(udata.dfr) , length(udata.ctr) , 4 ) ;
    udata.matrix_rscale_x  = zeros( 4 , length(udata.ctr) ) ; 
    udata.matrix_rscale_y  = zeros( 4 , length(udata.rtr) ) ;    
    udata.matrix_r0(:,:,1) = udata.Rr * udata.Cr ; 
    udata.matrix_r0(:,:,2) = udata.Rr * udata.Hr ;
    udata.matrix_r0(:,:,3) = udata.Dr * udata.Cr ;
    udata.matrix_r0(:,:,4) = udata.Dr * udata.Hr ;        
    udata.matrix_rlabel_x(1,:) = '  \tau [s]  '    ; udata.matrix_rlabel_y(1,:) = '\Deltat [s]' ; 
    udata.matrix_rlabel_x(2,:) = '\Deltaf [Hz]'    ; udata.matrix_rlabel_y(2,:) = '\Deltat [s]' ; 
    udata.matrix_rlabel_x(3,:) = '  \tau [s]  '    ; udata.matrix_rlabel_y(3,:) = ' \nu [Hz]  ' ;     
    udata.matrix_rlabel_x(4,:) = '\Deltaf [Hz]'    ; udata.matrix_rlabel_y(4,:) = ' \nu [Hz]  ' ; 
    udata.matrix_rscale_x(1,:) = udata.ctr ; udata.matrix_rscale_y(1,:) = udata.rtr ; 
    udata.matrix_rscale_x(2,:) = udata.hfr ; udata.matrix_rscale_y(2,:) = udata.rtr ; 
    udata.matrix_rscale_x(3,:) = udata.ctr ; udata.matrix_rscale_y(3,:) = udata.dfr ; 
    udata.matrix_rscale_x(4,:) = udata.hfr ; udata.matrix_rscale_y(4,:) = udata.dfr ;   
    udata.matrix_r1            = sum( (udata.matrix_r0) , 1 )  .* help1r  ;
    udata.matrix_r2            = sum( (udata.matrix_r0) , 2 )  .* help2   ;    

	switch udata.function_state
        case 0 
            udata.int1  = strcat(['(T=' num2str(max(udata.rtg)-min(udata.rtg),'%3.3fs)')]) ;  
            udata.int2   = '' ;
        case 1
            udata.int1  = strcat(['(T=' num2str(max(udata.rtg)-min(udata.rtg),'%3.3fs)')]) ;
            udata.int2  = strcat(['(F=' num2str((max(udata.hfg)-min(udata.hfg))/10^6,'%3.3fMHz)')]) ;        
        case 2  
            udata.int1  = '' ;
            udata.int2  = '' ;        
        case 3 
            udata.int1  = '' ;
            udata.int2  = strcat(['(F=' num2str((max(udata.hfg)-min(udata.hfg))/10^6,'%3.3fMHz)')]) ;          
	end ;    
    %===================================================================================       
    [temp,paray]    = min(  abs( udata.matrix_rscale_y(1,:) )  ) ; %rho_h(tau,0)
    help1           = udata.matrix_r0(paray,:,1) ; % rho
    help2           = udata.matrix_rscale_x(1,:) ; % tau
    udata.h_P       = sum(help1(:))*udata.tau_step ;
    udata.mu_tau    = sum( help1(:).*help2(:) ) * udata.tau_step/udata.h_P ;
    udata.sigma_tau = sqrt(  sum((help2(:)-udata.mu_tau).^2.*help1(:))*udata.tau_step/udata.h_P  ) ;
    %
    [temp,parax]    = min(  abs(udata.matrix_rscale_x(2,:) )  ) ;%rho_H(0,t)
    help1           = udata.matrix_r0(:,parax,2) ; % rho
    help2           = udata.matrix_rscale_y(2,:) ; % t
    help4           = abs(help1(:)) ;    
    help6           = abs(help2(:)) ;     
    [temp,help3]    = min(  help6  ) ; % t=0 Pos.
    help5           = help4( help3 ) ; %rho(t=0)
    delta_pos       = min( find( help4(help3:end)<0.5*help5 ) ) ;
    if isempty(delta_pos)
        udata.T_K   = NaN ;
    elseif delta_pos<2
        udata.B_K   = NaN ;        
    else
        udata.T_K   = P_interpol( 0.5*help5, help4(help3+delta_pos-2), help4(help3+delta_pos-1), ...
                                             help6(help3+delta_pos-2), help6(help3+delta_pos-1)      ) ;        
    end ;
    %
    [temp,paray]    = min(  abs( udata.matrix_rscale_y(2,:) )  ) ; %rho_H(f,0)
    help1           = udata.matrix_r0(paray,:,2) ; % rho
    help2           = udata.matrix_rscale_x(2,:) ; % f
    help4           = abs(help1(:)) ;        
    help6           = abs(help2(:)) ;  
    [temp,help3]    = min(  help6  ) ; % f=0 Pos.
    help5           = help4( help3 ) ; %rho(f=0)
    delta_pos       = min( find( help4(help3:end)<0.5*help5 ) ) ;
    if isempty(delta_pos)
        udata.B_K   = NaN ;
    elseif delta_pos<2
        udata.B_K   = NaN ;
    else
        udata.B_K   = P_interpol( 0.5*help5, help4(help3+delta_pos-2), help4(help3+delta_pos-1), ...
                                             help6(help3+delta_pos-2), help6(help3+delta_pos-1)      ) ;
    end ;    
    %===================================================================================        
    setappdata(handles.figure1,'udata',udata) ;
	P_update_plot_axis1(hObject, eventdata, handles) ;
	P_update_plot_axis2(hObject, eventdata, handles)   ;
    P_update_zoomrot_state(hObject, eventdata, handles) ;
    P_update_axes8(hObject, eventdata, handles) ;
end ;

function y = P_interpol(x,x1,x2,y1,y2)
y = y1 + (x-x1)/(x2-x1) * (y2-y1) ;

function P_update_plot_axis1(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes1) ;
[plotx,ploty,dezix,deziy] = P_plotlimits_g_function(hObject, eventdata, handles) ;
xxx = '' ;
switch (udata.subfunction_state)
    case 0
        if (udata.sampleon==1)&( (udata.function_state==0)|(udata.function_state==2) ) % für h und S
            switch udata.filter_state 
                case 0 %no filter
                    T_help = udata.Tk 
                case 1 %GSM
                    T_help = udata.Ts ; 
                case 2 %UMTS
                    T_help = udata.Tc ;
                case 3 %LTE
                    T_help = udata.TL ;
            end ;
            help      = udata.matrix_gscale_x(udata.function_state+1,plotx) ;
            help_step = round(T_help/(help(2)-help(1)) ) ;
            if help_step<1 help_step = 1 ; end ; % work-around !!! UMTS, sampled, EQ
            [temp, help_pos1] = min(abs(help)) ;

            help_pos1 = help_pos1 - floor((help_pos1-1)/help_step)*help_step ;
            help_pos  = help_pos1 : help_step : length(plotx)-help_step ;
            y0 = min(ploty) ;
            y1 = max(ploty) ;
            
            helpZ = udata.matrix_g0(y0:y1,plotx(help_pos),udata.function_state+1) ;
            [X,Y] = meshgrid( udata.matrix_gscale_x(udata.function_state+1,plotx(help_pos)) , ...
                              udata.matrix_gscale_y(udata.function_state+1,y0:y1)       ) ; 
            handle1 = waterfall(  X.'  ,  Y.'  ,  ...
                                  P_plot_function( helpZ , udata.axes1_state , udata.logstate1,udata.subfunction_state ).'  ) ;
            set(handle1(1),'LineWidth',2,'EdgeColor','k') ; % ,'FaceAlpha',0.2 
%             handle1 = stem3(  X  , Y, ...
%                                   P_plot_function( helpZ , udata.axes1_state , udata.logstate1,udata.subfunction_state )  ) ;
% 			set(handle1(2),'LineWidth',1,'Color','k','Marker','none') ;
% 			set(handle1(1),'LineWidth',1,'Color','k','Marker','none','MarkerFaceColor','k','Markersize',1) ;
       else
            help  = zeros(size(udata.matrix_g0(ploty,plotx,udata.function_state+1))) ;
            for i1 = 1:dezix
                for i2 = 1:deziy %[i1 dezix i2 deziy]
                    help = help + udata.matrix_g0(ploty+i2-1,plotx+i1-1,udata.function_state+1) ;
                end ;
            end ;     
            switch udata.filter_state 
                case 0 % kein Filter
                    help = help/(dezix*deziy) ;                
                case {1,2,3} % GSM, UMTS, LTE
                    help = help/(dezix*deziy) ;
            end ;
            [X,Y] = meshgrid( udata.matrix_gscale_x(udata.function_state+1,plotx) , ...
                              udata.matrix_gscale_y(udata.function_state+1,ploty)       ) ; 
            surf(  X  ,  Y  ,  P_plot_function( help , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
                  'FaceColor','interp','EdgeColor','none'  )
        end ;
        if (udata.logstate1 == 1)&((udata.axes1_state==2)|(udata.axes1_state==3))
            zlabel('[dB]') ;  P_set_limydB(handles.axes1) ;
        else
            P_set_limy(handles.axes1) ;             
        end ;
        xlabel(udata.matrix_glabel_x(udata.function_state+1,:)) ;
        ylabel(udata.matrix_glabel_y(udata.function_state+1,:)) ;
        xlim([min(udata.matrix_gscale_x(udata.function_state+1,plotx)) max(udata.matrix_gscale_x(udata.function_state+1,plotx))]) ;
        ylim([min(udata.matrix_gscale_y(udata.function_state+1,ploty)) max(udata.matrix_gscale_y(udata.function_state+1,ploty))]) ;        
        grid on ;
    case 1   
        xxx = udata.int1 ;
        if (udata.sampleon==1)&( (udata.function_state==0)|(udata.function_state==2) ) % für h und S
            plot(  udata.matrix_gscale_x(udata.function_state+1,plotx) , ...
                   P_plot_function( udata.matrix_g1(1,plotx,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
                   'LineWidth',2,'Color','k'    ) ;  
            hold_state = ishold   ;            hold on;            
            switch udata.filter_state 
                case 0 %no filter
                    T_help = udata.Tk 
                case 1 %GSM
                    T_help = udata.Ts ; 
                case 2 %UMTS
                    T_help = udata.Tc ;
                case 3 %LTE
                    T_help = udata.TL ;
            end ;
            help      = udata.matrix_gscale_x(udata.function_state+1,plotx) ;
            help_step = round(T_help/(help(2)-help(1)) ) ;
            [temp, help_pos1] = min(abs(help)) ;
            help_pos1 = help_pos1 - floor((help_pos1-1)/help_step)*help_step ;
            help_pos  = help_pos1 : help_step : length(plotx) ;
            handle1 = stem(  udata.matrix_gscale_x(udata.function_state+1,plotx(help_pos)) , ...
                             P_plot_function( udata.matrix_g1(1,plotx(help_pos),udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state )  ,     'o','fill' ) ;   
% 			set(handle1(2),'LineWidth',2,'Color','r') ;
% 			set(handle1(1),'LineWidth',2,'Color','r','Marker','o','MarkerFaceColor','r','Markersize',6) ;  
            set(handle1(1),'LineWidth',2,'Color','r','Marker','o','MarkerFaceColor','r','Markersize',6) ;  
            if hold_state==0 hold off ; end ;
        else        
            plot(  udata.matrix_gscale_x(udata.function_state+1,plotx) , ...
                   P_plot_function( udata.matrix_g1(1,plotx,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
                   'LineWidth',2,'Color','k'    ) ;
        end ;
        if (udata.logstate1 == 1)&((udata.axes1_state==2)|(udata.axes1_state==3))
            ylabel('[dB]') ;  P_set_limydB(handles.axes1) ;
        else
            P_set_limy(handles.axes1) ;              
        end ;   
        xlabel(udata.matrix_glabel_x(udata.function_state+1,:)) ;
        xlim([min(udata.matrix_gscale_x(udata.function_state+1,plotx)) max(udata.matrix_gscale_x(udata.function_state+1,plotx))]) ;        
        grid on ;
    case 2 
        xxx = udata.int2 ;
        plot(  udata.matrix_gscale_y(udata.function_state+1,ploty) , ...
               P_plot_function( udata.matrix_g2(ploty,1,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate1 == 1)&((udata.axes1_state==2)|(udata.axes1_state==3))
            ylabel('[dB]') ;  P_set_limydB(handles.axes1) ;
        else
            P_set_limy(handles.axes1) ;             
        end ;   
        xlabel(udata.matrix_glabel_y(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_gscale_y(udata.function_state+1,ploty)) max(udata.matrix_gscale_y(udata.function_state+1,ploty))]) ;                
        grid on ;
    case 3
        [temp,paray] = min(  abs(udata.matrix_gscale_y(udata.function_state+1,:) - udata.xvalue1*udata.var4factor)  ) ;
		value = udata.matrix_gscale_y(udata.function_state+1,paray) ;
		%udata.xvalue1 = value/udata.var4factor ;
		%set(handles.edit11,'string',num2str(value/udata.var4factor,'%3.6f')) ;     
        xxx = strcat([ ' (' udata.var4a '='  num2str(value/udata.var4factor,'%3.3f') udata.var4unit ')']) ; 
        if (udata.sampleon==1)&( (udata.function_state==0)|(udata.function_state==2) ) % für h und S
            plot(  udata.matrix_gscale_x(udata.function_state+1,plotx) , ...
                   P_plot_function( udata.matrix_g0(paray,plotx,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
                   'LineWidth',2,'Color','k'    ) ;   
            hold_state = ishold   ;            hold on;            
            switch udata.filter_state 
                case 0 %no filter
                    T_help = udata.Tk 
                case 1 %GSM
                    T_help = udata.Ts ; 
                case 2 %UMTS
                    T_help = udata.Tc ;
                case 3 %LTE
                    T_help = udata.TL ;
            end ;
            help      = udata.matrix_gscale_x(udata.function_state+1,plotx) ;
            help_step = round(T_help/(help(2)-help(1)) ) ;
            [temp, help_pos1] = min(abs(help)) ;
            help_pos1 = help_pos1 - floor((help_pos1-1)/help_step)*help_step ;
            help_pos  = help_pos1 : help_step : length(plotx) ;
            handle1 = stem(  udata.matrix_gscale_x(udata.function_state+1,plotx(help_pos)) , ...
                             P_plot_function( udata.matrix_g0(paray,plotx(help_pos),udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state )  ,     'o','fill' ) ;   
% 			set(handle1(2),'LineWidth',2,'Color','r') ;
% 			set(handle1(1),'LineWidth',2,'Color','r','Marker','o','MarkerFaceColor','r','Markersize',6) ;  
            set(handle1(1),'LineWidth',2,'Color','r','Marker','o','MarkerFaceColor','r','Markersize',6) ;  
            if hold_state==0 hold off ; end ;
       else
            plot(  udata.matrix_gscale_x(udata.function_state+1,plotx) , ...
                   P_plot_function( udata.matrix_g0(paray,plotx,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
                   'LineWidth',2,'Color','k'    ) ;              
       end ;
        if (udata.logstate1 == 1)&((udata.axes1_state==2)|(udata.axes1_state==3))
            ylabel('[dB]') ;  P_set_limydB(handles.axes1) ;
        else
            P_set_limy(handles.axes1) ;             
        end ;   
        xlabel(udata.matrix_glabel_x(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_gscale_x(udata.function_state+1,plotx)) max(udata.matrix_gscale_x(udata.function_state+1,plotx))]) ;
        grid on ;
    case 4   
        [temp,parax] = min(  abs(udata.matrix_gscale_x(udata.function_state+1,:) - udata.xvalue2*udata.var3factor)  ) ;
        value = udata.matrix_gscale_x(udata.function_state+1,parax) ;
        %udata.xvalue2 = value/udata.var3factor ;
        %set(handles.edit12,'string',num2str(value/udata.var3factor,'%3.6f')) ;   
        xxx = strcat([ ' ('  udata.var3a '='  num2str(value/udata.var3factor,'%3.3f') udata.var3unit ')']) ;
        plot(  udata.matrix_gscale_y(udata.function_state+1,ploty) , ...
               P_plot_function( udata.matrix_g0(ploty,parax,udata.function_state+1) , udata.axes1_state , udata.logstate1,udata.subfunction_state ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate1 == 1)&((udata.axes1_state==2)|(udata.axes1_state==3))
            ylabel('[dB]') ;  P_set_limydB(handles.axes1) ;
        else
            P_set_limy(handles.axes1) ;             
        end ;   
        xlabel(udata.matrix_glabel_y(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_gscale_y(udata.function_state+1,ploty)) max(udata.matrix_gscale_y(udata.function_state+1,ploty))]) ;
        grid on ;
end ;
[ fctname1, fctname2 ] = P_plot_function1_name( udata.axes1_state , udata.logstate1 , udata.subfunction_state ) ;
title(strcat([fctname1 deblank(udata.titel4_list(udata.subfunction_state+1,:)) fctname2 ' ' xxx ])) ;
setappdata(handles.figure1,'udata',udata) ;
set(handles.axes1,'GridLineStyle',udata.gridstyle) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;

function [lim_x,lim_y,dezix,deziy] = P_plotlimits_g_function(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
t   = [0 udata.t_lim] ;
nu  = [-1 1]*2*udata.nu_max ;
switch udata.filter_state 
    case 0 % kein Filter
        %tau = [-udata.Tk max(udata.ctg )] ;  
        tau = [-udata.Tk udata.Tk+max(udata.time_user)*10^-6] ; 
        f   = [-1 1] *3/udata.Tk ;
    case 1 % GSM
        tau = [-3*udata.Ts 3*udata.Ts+max(udata.time_user)*10^-6]  ;  
        f   = [-1 1] *1/udata.Ts ;
    case 2 % UMTS
        tau = [-3*udata.Tc 3*udata.Tc+max(udata.time_user) * 10^-6]  ;  
        f   = [-1 1] *1/udata.Tc ;
    case 3 % LTE
        tau = [-3*udata.TL 3*udata.TL+max(udata.time_user) * 10^-6]  ;  
        f   = [-1 1] *1/udata.TL ;
end ;
switch (udata.function_state)
    case 0   
        x_range = tau ;   y_range = t  ;   x_scale = udata.ctg ;  y_scale = udata.rtg ; 
    case 1   
        x_range = f   ;   y_range = t  ;   x_scale = udata.hfg ;  y_scale = udata.rtg ; 
    case 2   
        x_range = tau ;   y_range = nu ;   x_scale = udata.ctg ;  y_scale = udata.dfg ;
    case 3   
        x_range = f   ;   y_range = nu ;   x_scale = udata.hfg ;  y_scale = udata.dfg ;
end ;
posx = find((x_scale>=x_range(1))&(x_scale<=x_range(2))) ;
posy = find((y_scale>=y_range(1))&(y_scale<=y_range(2))) ;
dezix = 1 ;
deziy = 1 ;
if (udata.subfunction_state==0)
	while length(posx)>udata.surf_number
        posx  = posx(1:2:end-1) ;
        dezix = dezix *2 ;
	end ;
	while length(posy)>udata.surf_number
        posy = posy(1:2:end-1) ;
        deziy = deziy *2 ;        
	end ;
end ;
lim_x = posx ;
lim_y = posy ;  

function axes_result = P_plot_function( axes_input , axes_state , log_state , subfunction_state )
switch (axes_state)
    case 0 % real
        axes_result = real(axes_input) ;
    case 1 % imag
        axes_result = imag(axes_input) ;
    case 2 % abs
        if log_state == 0
            axes_result = abs(axes_input) ;
        else
            switch subfunction_state
                case {0,3,4}
                    help  = abs(axes_input).^2  ;
                case {1,2}
                    help  = abs(axes_input)     ;
            end ;
            pos1  = find(help==0) ;
            pos2  = find(help>0) ;
            help2 = help(pos2) ;
            help(pos1)  = max([max(help2(:))*10^-12  min(help(:))]) ;
            axes_result = 10*log10(help) ;
        end ;
        % axes_result = abs(axes_input) ;
    case 3 % abs2
        if log_state == 0
            axes_result = abs(axes_input).^2 ;
        else
            switch subfunction_state
                case {0,3,4}
                    help  = abs(axes_input).^2  ;
                case {1,2}
                    help  = abs(axes_input)     ;
            end ;            
            % help  = abs(axes_input).^2  ;
            pos1  = find(help==0) ;
            pos2  = find(help>0) ;
            help2 = help(pos2) ;
            help(pos1)  = max([max(help2(:))*10^-12  min(help(:))]) ;
            axes_result = 10*log10(help) ;
        end ;
end ;

function [ fctname1, fctname2 ] = P_plot_function1_name( axes_state , log_state , subfunction_state )
switch (axes_state)
    case 0 % real
        fctname1 = 'Re\{ ' ; fctname2 = ' \}' ;
    case 1 % imag
        fctname1 = 'Im\{ ' ; fctname2 = ' \}' ;
    case 2 % abs
        if log_state == 0
            fctname1 = '|' ; fctname2 = '|' ;
        else
            switch subfunction_state
                case {0,3,4}
                    fctname1 = '10log_{10}\{ |' ; fctname2 = '|^2 \}' ;
                    %help  = abs(axes_input).^2  ;
                case {1,2}
                    fctname1 = '10log_{10}\{ ' ; fctname2 = ' \}' ;
                    %help  = abs(axes_input)     ;
            end ;            
        end ;
    case 3 % abs2
        if log_state == 0
            fctname1 = '|' ; fctname2 = '|^2' ;
        else
            switch subfunction_state
                case {0,3,4}
                    fctname1 = '10log_{10}\{ |' ; fctname2 = '|^2 \}' ;
                    %help  = abs(axes_input).^2  ;
                case {1,2}
                    fctname1 = '10log_{10}\{ ' ; fctname2 = ' \}' ;
                    %help  = abs(axes_input)     ;
            end ;    
        end ;        
end ;

function P_update_plot_axis2(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes2) ;
[plotx,ploty,dezix,deziy] = P_plotlimits_r_function(hObject, eventdata, handles) ;
xxx = '' ;
switch (udata.subfunction_state)
    case 0
        help  = zeros(size(udata.matrix_r0(ploty,plotx,udata.function_state+1))) ;
        for i1 = 1:dezix
            for i2 = 1:deziy %[i1 dezix i2 deziy]
                help = help + udata.matrix_r0(ploty+i2-1,plotx+i1-1,udata.function_state+1) ;
            end ;
        end ;     
        switch udata.filter_state 
            case 0 % kein Filter 
                help = help/(dezix*deziy) ;
            case {1,2,3} % GSM, UMTS, LTE
                help = help/(dezix*deziy) ;
        end ;
        [X,Y] = meshgrid( udata.matrix_rscale_x(udata.function_state+1,plotx) , udata.matrix_rscale_y(udata.function_state+1,ploty) ) ;        
        surf(  X  ,  Y  ,  P_plot_function2( help , udata.axes2_state , udata.logstate2 ) , ...
              'FaceColor','interp','EdgeColor','none'  )
        if (udata.logstate2 == 1)&(udata.axes2_state==2)
            zlabel('[dB]') ;   P_set_limydB(handles.axes2) ;
        else
            P_set_limy(handles.axes2) ;              
        end ;
        xlabel(udata.matrix_rlabel_x(udata.function_state+1,:)) ;
        ylabel(udata.matrix_rlabel_y(udata.function_state+1,:)) ;
        xlim([min(udata.matrix_rscale_x(udata.function_state+1,plotx)) max(udata.matrix_rscale_x(udata.function_state+1,plotx))]) ;
        ylim([min(udata.matrix_rscale_y(udata.function_state+1,ploty)) max(udata.matrix_rscale_y(udata.function_state+1,ploty))]) ;        
        grid on ;
    case 1   
        xxx = udata.int1 ;
        plot(  udata.matrix_rscale_x(udata.function_state+1,plotx) , ...
               P_plot_function2( udata.matrix_r1(1,plotx,udata.function_state+1) , udata.axes2_state , udata.logstate2 ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate2 == 1)&(udata.axes2_state==2) 
            ylabel('[dB]') ;   P_set_limydB(handles.axes2) ;
        else
            P_set_limy(handles.axes2) ;              
        end ;   
        xlabel(udata.matrix_rlabel_x(udata.function_state+1,:)) ;
        xlim([min(udata.matrix_rscale_x(udata.function_state+1,plotx)) max(udata.matrix_rscale_x(udata.function_state+1,plotx))]) ;        
        grid on ;
    case 2 
        xxx = udata.int2 ;
        plot(  udata.matrix_rscale_y(udata.function_state+1,ploty) , ...
               P_plot_function2( udata.matrix_r2(ploty,1,udata.function_state+1) , udata.axes2_state , udata.logstate2 ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate2 == 1)&(udata.axes2_state==2) 
            ylabel('[dB]') ;   P_set_limydB(handles.axes2) ;
        else
            P_set_limy(handles.axes2) ;                          
        end ;   
        xlabel(udata.matrix_rlabel_y(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_rscale_y(udata.function_state+1,ploty)) max(udata.matrix_rscale_y(udata.function_state+1,ploty))]) ;                
        grid on ;
    case 3
        [temp,paray] = min(  abs(udata.matrix_rscale_y(udata.function_state+1,:) - udata.xvalue1*udata.var4factor)  ) ;
		value = udata.matrix_rscale_y(udata.function_state+1,paray) ;
		%udata.xvalue1 = value/udata.var4factor ;
		%set(handles.edit11,'string',num2str(value/udata.var4factor,'%3.6f')) ; 
        xxx = strcat([ ' ('  udata.var2a '=' num2str(value/udata.var4factor,'%3.3f') udata.var4unit ')']) ;
        plot(  udata.matrix_rscale_x(udata.function_state+1,plotx) , ...
               P_plot_function2( udata.matrix_r0(paray,plotx,udata.function_state+1) , udata.axes2_state , udata.logstate2 ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate2 == 1)&(udata.axes2_state==2) 
            ylabel('[dB]') ;   P_set_limydB(handles.axes2) ;
        else
            P_set_limy(handles.axes2) ;              
        end ;   
        xlabel(udata.matrix_rlabel_x(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_rscale_x(udata.function_state+1,plotx)) max(udata.matrix_rscale_x(udata.function_state+1,plotx))]) ;
        grid on ;
    case 4        
        [temp,parax] = min(  abs(udata.matrix_rscale_x(udata.function_state+1,:) - udata.xvalue2*udata.var3factor)  ) ;
        value = udata.matrix_rscale_x(udata.function_state+1,parax) ;
        %udata.xvalue2 = value/udata.var3factor ;
        %set(handles.edit12,'string',num2str(value/udata.var3factor,'%3.6f')) ;    
        xxx = strcat([ ' (' udata.var1a '=' num2str(value/udata.var3factor,'%3.3f') udata.var3unit ')']) ;
        plot(  udata.matrix_rscale_y(udata.function_state+1,ploty) , ...
               P_plot_function2( udata.matrix_r0(ploty,parax,udata.function_state+1) , udata.axes2_state , udata.logstate2 ) , ...
               'LineWidth',2,'Color','k'    ) ;
        if (udata.logstate2 == 1)&(udata.axes2_state==2) 
            ylabel('[dB]') ;   P_set_limydB(handles.axes2) ;
        else
            P_set_limy(handles.axes2) ;    
        end ;   
        xlabel(udata.matrix_rlabel_y(udata.function_state+1,:)) ;        
        xlim([min(udata.matrix_rscale_y(udata.function_state+1,ploty)) max(udata.matrix_rscale_y(udata.function_state+1,ploty))]) ;
        grid on ;
end ;
[ fctname1, fctname2 ] = P_plot_function2_name(  udata.axes2_state , udata.logstate2  ) ;
title(strcat([fctname1 deblank(udata.titel3_list(udata.subfunction_state+1,:)) fctname2 ' ' xxx ])) ;
setappdata(handles.figure1,'udata',udata) ;
set(handles.axes2,'GridLineStyle',udata.gridstyle) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;

function  P_set_limydB(axes_handle) 
axis tight ;
a = axis ;
if length(a)==6
    b = get(axes_handle,'ZLim') ;
else
    b = get(axes_handle,'YLim') ;
end ;
if isnan(b(1))
    b(1) = b(2)-120 ;
elseif b(1) < (b(2)-120)
    b(1) = b(2)-120 ;
end ;
y1 = (b(2)-b(1))*.05 + b(2)  ;
y0 = b(1) ;
if length(a)==6
    zlim([y0 y1]) ;
else
    ylim([y0 y1]) ;
end ;

function P_set_limy(axes_handle) ;    
order = 3 ;
axes(axes_handle) ;
axis tight ;
a = axis ;
%isempty(get(axes_handle,'ZTickLabel'))
if length(a)==6
    b = get(axes_handle,'ZLim') ;
else
    b = get(axes_handle,'YLim') ;
end ;
if max(abs(b))<10^-12 % Null begrenzen
    b(1) = 10^-12 ;
    b(2) = 10^-12 ;
end ;
if abs(b(1))<(abs(b(2))*10^-6)
    b(1)=0 ;
end ;
if b(1)>=0
    y0 = 0 ;
    y1 = b(2)*1.1 ;
else
    c  = max(abs(b)) ;
    y0 = -c*1.1 ;    
    y1 =  c*1.1 ;    
end ;
if length(a)==6
    zlim([y0 y1]) ;
else
    ylim([y0 y1]) ;
end ;


function [lim_x,lim_y,dezix,deziy] = P_plotlimits_r_function(hObject, eventdata, handles) 
udata = getappdata(handles.figure1,'udata') ;
t   = [-udata.t_lim udata.t_lim] ;
nu  = [-1 1]*2*udata.nu_max ;
switch udata.filter_state 
    case 0 % kein Filter
        %tau = [-udata.Tk max(udata.ctg )] ;  
        tau = [-udata.Tk udata.Tk+max(udata.time_user)*10^-6] ;  
        f   = [-1 1] *3/udata.Tk ;
    case 1 % GSM
        tau = [-3*udata.Ts 3*udata.Ts+max(udata.time_user)*10^-6]  ;  
        f   = [-1 1] *2/udata.Ts ;
    case 2 % UMTS
        tau = [-3*udata.Tc 3*udata.Tc+max(udata.time_user) * 10^-6]  ;  
        f   = [-1 1] *2/udata.Tc ;
    case 3 % LTE
        tau = [-3*udata.TL 3*udata.TL+max(udata.time_user) * 10^-6]  ;  
        f   = [-1 1] *2/udata.TL ;
end ;
switch (udata.function_state)
    case 0   
        x_range = tau ;   y_range = t  ;   x_scale = udata.ctr ;  y_scale = udata.rtr ; 
    case 1   
        x_range = f   ;   y_range = t  ;   x_scale = udata.hfr ;  y_scale = udata.rtr ; 
    case 2   
        x_range = tau ;   y_range = nu ;   x_scale = udata.ctr ;  y_scale = udata.dfr ;
    case 3   
        x_range = f   ;   y_range = nu ;   x_scale = udata.hfr ;  y_scale = udata.dfr ;
end ;
posx  = find((x_scale>=x_range(1))&(x_scale<=x_range(2))) ;
posy  = find((y_scale>=y_range(1))&(y_scale<=y_range(2))) ;
dezix = 1 ;
deziy = 1 ;
if (udata.subfunction_state==0)
	while length(posx)>udata.surf_number
        posx  = posx(1:2:end-1) ;
        dezix = dezix *2 ;
	end ;
	while length(posy)>udata.surf_number
        posy = posy(1:2:end-1) ;
        deziy = deziy *2 ;        
	end ;
end ;
lim_x = posx ;
lim_y = posy ; 

function [ axes_result ] = P_plot_function2( axes_input , axes_state , log_state )
switch (axes_state)
    case 0 % real
        axes_result = real(axes_input) ;
    case 1 % imag
        axes_result = imag(axes_input) ;
    case 2 % abs
        if log_state == 0
            axes_result = abs(axes_input) ;
        else
            help  = abs(axes_input)  ;
            pos1  = find(help==0) ;
            pos2  = find(help>0) ;
            help2 = help(pos2) ;
            help(pos1)  = max([max(help2(:))*10^-12  min(help(:))]) ;
            axes_result = 10*log10(help) ;
        end ;
end ;

function [ fctname1, fctname2 ] = P_plot_function2_name( axes_state , log_state )
switch (axes_state)
    case 0 % real
        fctname1 = 'Re\{ ' ; fctname2 = ' \}' ;
    case 1 % imag
        fctname1 = 'Im\{ ' ; fctname2 = ' \}' ;
    case 2 % abs
        if log_state == 0
            fctname1 = '|' ; fctname2 = '|' ;
        else
            fctname1 = '10log_{10}\{ |' ; fctname2 = '| \}' ;
        end ;
end ;

function pushbutton13_Callback(hObject, eventdata, handles) %save
udata = getappdata(handles.figure1,'udata') ;
datenum = strcat([num2str(round(clock)') ['-' ; '-' ;'-'; '-'; '-'; ' ']])' ;
datenum = strcat(datenum(:))' ;
fig1 = figure; % create a new figure for saving and printing
	newax = copyobj(handles.axes2,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_wssus_' datenum  '_acf.eps']),'psc2') ; clf ;
	newax = copyobj(handles.axes1,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_wssus_' datenum  '_pattern.eps']),'psc2') ; clf ;
close(fig1) ; % clean up by closing it


function P_update_axes7(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.axes7,'HandleVisibility','on') ;
axes(handles.axes7) ; reset(cla) ;
switch udata.function_state
    case 0 
        var0 = 'h' ;
        var1 = '\tau' ;    var1a = '\tau_x' ;
        var2 = '\Deltat';  var2a = '\Deltat_x';
        var3 = '\tau' ;    var3a = '\tau_x' ;
        var4 = 't' ;       var4a = 't_x' ;
        var5 = 'us' ;       
        var6 = 's'  ;
        udata.var3unit = 'us'  ;    udata.var3factor = 10^-6 ;          
        udata.var4unit = 's'   ;    udata.var4factor = 1    ; 
        int11 = strcat(['1/T \int_0^{ T}']) ; 
        int12 = strcat(['dt']) ; 
        int21 = strcat(['\int_{-\infty}^\infty']) ; 
        int22 = strcat(['d\tau']) ;         
        int11a = strcat(['1/T \int_{-T/2}^{ T/2}']) ;
        int12a = strcat(['d\Deltat']) ; 
        int21a = strcat(['\int_{-\infty}^\infty']) ; 
        int22a = strcat(['d\tau']) ; 
        udata.norm1  = ' \cdots' ;
        udata.norm2  = ' \cdots' ;
    case 1
        var0 = 'H' ;
        var1 = '\Deltaf' ; var1a = '\Deltaf_x' ;
        var2 = '\Deltat';  var2a = '\Deltat_x'; 
        var3 = 'f' ;       var3a = 'f_x' ;
        var4 = 't' ;       var4a = 't_x' ;    
        udata.var3unit = 'MHz' ;    udata.var3factor = 10^6 ;          
        udata.var4unit = 's'   ;    udata.var4factor = 1    ;     
        int11 = strcat(['1/T \int_0^{ T}']) ; 
        int12 = strcat(['dt']) ; 
        int21 = strcat(['1/F \int_{-F/2}^{ F/2}']) ; 
        int22 = strcat(['df']) ;     
        int11a = strcat(['1/T \int_{-T/2}^{ T/2}']) ;
        int12a = strcat(['d\Deltat']) ; 
        int21a = strcat(['1/F \int_{-F/2}^{ F/2}']) ; 
        int22a = strcat(['d\Deltaf']) ;
        udata.norm1  = '' ;
        udata.norm2  = '' ;        
    case 2
        var0 = 'S' ;
        var1 = '\tau' ;    var1a = '\tau_x' ;
        var2 = '\nu';      var2a = '\nu_x';   
        var3 = '\tau' ;    var3a = '\tau_x' ;      
        var4 = '\nu';      var4a = '\nu_x';  
        udata.var3unit = 'us'  ;    udata.var3factor = 10^-6 ;          
        udata.var4unit = 'Hz'  ;    udata.var4factor = 1    ;  
        int11 = strcat(['\int_{-\infty}^\infty']) ; 
        int12 = strcat(['d\nu']) ; 
        int21 = strcat(['\int_{-\infty}^\infty']) ; 
        int22 = strcat(['d\tau']) ;       
        int11a = strcat(['\int_{-\infty}^\infty']) ; 
        int12a = strcat(['d\nu']) ;         
        int21a = strcat(['\int_{-\infty}^\infty']) ; 
        int22a = strcat(['d\tau']) ; 
        udata.norm1  = '' ;
        udata.norm2  = '' ;        
    case 3
        var0 = 'T' ;
        var1 = '\Deltaf' ; var1a = '\Deltaf_x' ;
        var2 = '\nu';      var2a = '\nu_x';
        var3 = 'f' ;       var3a = 'f_x' ; 
        var4 = '\nu';      var4a = '\nu_x';   
        udata.var3unit = 'MHz' ;    udata.var3factor = 10^6 ;          
        udata.var4unit = 'Hz'  ;    udata.var4factor = 1    ;    
        int11 = strcat(['\int_{-\infty}^\infty']) ; 
        int12 = strcat(['d\nu']) ; 
        int21 = strcat(['1/F \int_{-F/2}^{ F/2}']) ; 
        int22 = strcat(['df']) ; 
        int11a = strcat(['\int_{-\infty}^\infty']) ; 
        int12a = strcat(['d\nu']) ;         
        int21a = strcat(['1/F \int_{-F/2}^{ F/2}']) ; 
        int22a = strcat(['d\Deltaf']) ;    
        udata.norm1  = ' \cdot1/s' ;
        udata.norm2  = ' \cdot1/s' ;        
end ;

if udata.normoff==1
    udata.norm1  = '' ;
    udata.norm2  = '' ;   
end ;
    
udata.titel1_list = char(  strcat(['\rho_' var0 '(' var1 ',' var2 ')']) , ...
                           strcat([int11a ' \rho_' var0 '(' var1 ',' var2 ') ' int12a ]) , ...
                           strcat([int21a ' \rho_' var0 '(' var1 ',' var2 ') ' int22a ]) , ...
                           strcat(['\rho_' var0 '(' var1 ',' var2a ')'  ]) , ...
                           strcat(['\rho_' var0 '(' var1a ',' var2 ')'  ]) ) ;
udata.titel2_list = char(  strcat([var0 '(' var3 ',' var4 ')']) , ...
                           strcat([int11 ' |' var0 '(' var3 ',' var4 ')|^2 ' int12]) , ...
                           strcat([int21 ' |' var0 '(' var3 ',' var4 ')|^2 ' int22]) , ...
                           strcat([var0 '(' var3 ',' var4a ') '  ]) , ...
                           strcat([var0 '(' var3a ',' var4 ') '  ]) ) ;

udata.titel3_list = char(  strcat(['\rho_' var0 '(' var1 ',' var2 ')' udata.norm2]) , ...
                           strcat([int11a ' \rho_' var0 '(' var1 ',' var2 ')' udata.norm2 ' ' int12a ]) , ...
                           strcat([int21a ' \rho_' var0 '(' var1 ',' var2 ')' udata.norm2 ' ' int22a ]) , ...
                           strcat(['\rho_' var0 '(' var1 ',' var2a ')' udata.norm2 ]) , ...
                           strcat(['\rho_' var0 '(' var1a ',' var2 ')' udata.norm2 ]) ) ;
udata.titel4_list = char(  strcat([var0 '(' var3 ',' var4 ')' udata.norm1]) , ...
                           strcat([int11 ' |' var0 '(' var3 ',' var4 ')' udata.norm1 '|^2 ' int12]) , ...
                           strcat([int21 ' |' var0 '(' var3 ',' var4 ')' udata.norm1 '|^2 ' int22]) , ...
                           strcat([var0 '(' var3 ',' var4a ')' udata.norm1 ]) , ...
                           strcat([var0 '(' var3a ',' var4 ')' udata.norm1 ]) ) ;                       
                       
udata.var1a = var1a ;
udata.var2a = var2a ;                       
udata.var3a = var3a ;
udata.var4a = var4a ; 

text(0,1.00, strcat([ deblank( udata.titel2_list(1,:) ) ',' ])) ; 
text(0,0.75, strcat([ deblank( udata.titel2_list(2,:) ) ',' ])) ;        
text(0,0.50, strcat([ deblank( udata.titel2_list(3,:) ) ',' ])) ;  
text(0,0.25, strcat([ deblank( udata.titel2_list(4,:) ) ',' ])) ;      
text(0,0.00, strcat([ deblank( udata.titel2_list(5,:) ) ',' ])) ;  
text(0.45,1.00, strcat([ deblank( udata.titel1_list(1,:) ) ])) ; 
text(0.45,0.75, strcat([ deblank( udata.titel1_list(2,:) ) ])) ;        
text(0.45,0.50, strcat([ deblank( udata.titel1_list(3,:) ) ])) ;  
text(0.45,0.25, strcat([ deblank( udata.titel1_list(4,:) ) ','])) ;      
text(0.45,0.00, strcat([ deblank( udata.titel1_list(5,:) ) ','])) ; 
set(handles.text12,'String',udata.var3unit) ;
set(handles.text11,'String',udata.var4unit) ;
if strcmp(var2a,var4a)
    text(0.750,0.25,strcat([ var4a ' = ' ])) ; 
else
    text(0.750,0.25,strcat([ var4a ' = ' var2a ' = ' ])) ; 
end ;
if strcmp(var1a,var3a)
    text(0.750,0.00,strcat([ var3a ' = ' ])) ; 
else
    text(0.750,0.00,strcat([ var3a ' = ' var1a ' = ' ])) ; 
end ;
%set(handles.axes7,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off') ;
set(handles.axes7,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
setappdata(handles.figure1,'udata',udata) ;	

function P_update_axes8(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.axes8,'HandleVisibility','on') ;
axes(handles.axes8) ; reset(cla) ;
text(0.0,1.0, strcat([ 'h_P = '         num2str( udata.h_P ,           '%1.3f' ) ])) ;        
text(0.0,0.5, strcat([ '\mu_\tau = '    num2str( udata.mu_tau*10^6   , '%2.3f' ) '\mus' ])) ;        
text(0.5,0.5, strcat([ '\sigma_\tau = ' num2str( udata.sigma_tau*10^6, '%2.3f' ) '\mus' ])) ;
if isnan(udata.B_K)
    text(0.0,0.0, strcat([ 'B_K =     ---' ])) ;
elseif (udata.B_K<10^4)
    text(0.0,0.0, strcat([ 'B_K \approx ' num2str( udata.B_K/10^3, '%2.3f' ) 'kHz' ])) ;
else
    text(0.0,0.0, strcat([ 'B_K \approx ' num2str( udata.B_K/10^6, '%2.3f' ) 'MHz' ])) ;
end ;
if isnan(udata.T_K)
    text(0.5,0.0, strcat([ 'T_K =     ---' ])) ;
elseif (udata.T_K<10^-2)
    text(0.5,0.0, strcat([ 'T_K \approx ' num2str( udata.T_K*10^3, '%2.3f' ) 'ms' ])) ;
else
    text(0.5,0.0, strcat([ 'T_K \approx ' num2str( udata.T_K, '%2.3f' ) 's' ])) ;
end ;
% text(0.0,0.5, strcat([ 'h_P = '         num2str( udata.h_P ,           '%1.3f' ) ])) ;        
% text(0.32,0.5, strcat([ '\mu_\tau = '    num2str( udata.mu_tau*10^6   , '%2.3f' ) '\mus' ])) ;        
% text(0.7,0.5, strcat([ '\sigma_\tau = ' num2str( udata.sigma_tau*10^6, '%2.3f' ) '\mus' ])) ;  
set(handles.axes8,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
setappdata(handles.figure1,'udata',udata) ;	



function radiobutton1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 1);
set(handles.radiobutton2, 'Value', 0);
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton14, 'Value', 0);
udata.filter_state      = 0 ;
set(handles.checkbox5,    'Enable', 'off');
udata.sampleon = 0 ;  
set(handles.checkbox5, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function radiobutton2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 0);
set(handles.radiobutton2, 'Value', 1);
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton14, 'Value', 0);
udata.filter_state      = 1 ;
set(handles.checkbox5,    'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function radiobutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 0);
set(handles.radiobutton2, 'Value', 0);
set(handles.radiobutton3, 'Value', 1);
set(handles.radiobutton14, 'Value', 0);
udata.filter_state      = 2 ;
set(handles.checkbox5,    'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function edit5_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata        = getappdata(handles.figure1,'udata') ;
    udata.os_tau = user_entry ;
    setappdata(handles.figure1,'udata',udata) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;

function edit6_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata        = getappdata(handles.figure1,'udata') ;
    udata.nu_max = user_entry ;
    setappdata(handles.figure1,'udata',udata) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;

function radiobutton4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton4, 'Value', 1);
set(handles.radiobutton5, 'Value', 0);
set(handles.radiobutton6, 'Value', 0);
set(handles.radiobutton7, 'Value', 0);
udata.function_state      = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_axes7(hObject, eventdata, handles) ;
P_update_fading(hObject, eventdata, handles) ;

function radiobutton5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 1);
set(handles.radiobutton6, 'Value', 0);
set(handles.radiobutton7, 'Value', 0);
udata.function_state      = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_axes7(hObject, eventdata, handles) ;
P_update_fading(hObject, eventdata, handles) ;

function radiobutton6_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 0);
set(handles.radiobutton6, 'Value', 1);
set(handles.radiobutton7, 'Value', 0);
udata.function_state      = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_axes7(hObject, eventdata, handles) ;
P_update_fading(hObject, eventdata, handles) ;

function radiobutton7_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 0);
set(handles.radiobutton6, 'Value', 0);
set(handles.radiobutton7, 'Value', 1);
udata.function_state      = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_axes7(hObject, eventdata, handles) ;
P_update_fading(hObject, eventdata, handles) ;

function radiobutton8_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton8,  'Value', 1);
set(handles.radiobutton9,  'Value', 0);
set(handles.radiobutton10, 'Value', 0);
set(handles.radiobutton11, 'Value', 0);
set(handles.radiobutton13, 'Value', 0);
set(handles.edit11,        'Enable', 'off');  
set(handles.edit12,        'Enable', 'off');  
udata.subfunction_state      = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_plot_axis2(hObject, eventdata, handles) ;

function radiobutton9_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton8,  'Value', 0);
set(handles.radiobutton9,  'Value', 1);
set(handles.radiobutton10, 'Value', 0);
set(handles.radiobutton11, 'Value', 0);
set(handles.radiobutton13, 'Value', 0);
set(handles.edit11,        'Enable', 'off');  
set(handles.edit12,        'Enable', 'off');  
udata.subfunction_state      = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_plot_axis2(hObject, eventdata, handles) ;

function radiobutton10_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton8,  'Value', 0);
set(handles.radiobutton9,  'Value', 0);
set(handles.radiobutton10, 'Value', 1);
set(handles.radiobutton11, 'Value', 0);
set(handles.radiobutton13, 'Value', 0);
set(handles.edit11,        'Enable', 'off');  
set(handles.edit12,        'Enable', 'off');  
udata.subfunction_state      = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_plot_axis2(hObject, eventdata, handles) ;

function radiobutton11_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton8,  'Value', 0);
set(handles.radiobutton9,  'Value', 0);
set(handles.radiobutton10, 'Value', 0);
set(handles.radiobutton11, 'Value', 1);
set(handles.radiobutton13, 'Value', 0);
set(handles.edit11,        'Enable', 'on');  
set(handles.edit12,        'Enable', 'off');  
udata.subfunction_state      = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_plot_axis2(hObject, eventdata, handles) ;

function radiobutton13_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton8,  'Value', 0);
set(handles.radiobutton9,  'Value', 0);
set(handles.radiobutton10, 'Value', 0);
set(handles.radiobutton11, 'Value', 0);
set(handles.radiobutton13, 'Value', 1);
set(handles.edit11,        'Enable', 'off');  
set(handles.edit12,        'Enable', 'on');  
udata.subfunction_state      = 4 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_plot_axis1(hObject, eventdata, handles) ;
P_update_plot_axis2(hObject, eventdata, handles) ;

function checkbox5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.sampleon==1)
    udata.sampleon = 0 ;
	set(handles.checkbox5, 'Value', 0);
else
    udata.sampleon = 1 ;
	set(handles.checkbox5, 'Value', 1);
end ;
setappdata(handles.figure1,'udata',udata) ;
if udata.isred  
    P_update_fading(hObject, eventdata, handles) ; 
    toogle_red_green(hObject, eventdata, handles, 0) ; 
end ;
P_update_plot_axis1(hObject, eventdata, handles) ;

function pushbutton14_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes1_state = 0 ;
set(handles.checkbox7, 'Enable', 'off');
setappdata(handles.figure1,'udata',udata) ;
P_update_button2(hObject, eventdata, handles) 

function pushbutton15_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes1_state = 1 ;
set(handles.checkbox7, 'Enable', 'off');
setappdata(handles.figure1,'udata',udata) ;
P_update_button2(hObject, eventdata, handles) 

function pushbutton17_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes1_state = 2 ;
set(handles.checkbox7, 'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
P_update_button2(hObject, eventdata, handles) 

function pushbutton16_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes1_state = 3 ;
set(handles.checkbox7, 'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
P_update_button2(hObject, eventdata, handles) 

function pushbutton18_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes2_state = 0 ;
set(handles.checkbox6, 'Enable', 'off');
setappdata(handles.figure1,'udata',udata) ;
P_update_button3(hObject, eventdata, handles) 

function pushbutton19_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes2_state = 1 ;
set(handles.checkbox6, 'Enable', 'off');
setappdata(handles.figure1,'udata',udata) ;
P_update_button3(hObject, eventdata, handles) 

function pushbutton20_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.axes2_state = 2 ;
set(handles.checkbox6, 'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
P_update_button3(hObject, eventdata, handles) 

function edit11_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata         = getappdata(handles.figure1,'udata') ;
    udata.xvalue1 = user_entry ;
    setappdata(handles.figure1,'udata',udata) ;
    P_update_plot_axis1(hObject, eventdata, handles) ;
    P_update_plot_axis2(hObject, eventdata, handles) ;
end ;

function edit12_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata         = getappdata(handles.figure1,'udata') ;
    udata.xvalue2 = user_entry ;
    setappdata(handles.figure1,'udata',udata) ;
    P_update_plot_axis1(hObject, eventdata, handles) ;
    P_update_plot_axis2(hObject, eventdata, handles) ;
end ;


function checkbox7_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.logstate1==1)
    udata.logstate1 = 0 ;
	set(handles.checkbox7, 'Value', 0);
else
    udata.logstate1 = 1 ;
	set(handles.checkbox7, 'Value', 1);
end ;
setappdata(handles.figure1,'udata',udata) ;
if (udata.axes1_state == 2)|(udata.axes1_state == 3)
    P_update_button2(hObject, eventdata, handles)  ;
end ;


function checkbox6_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.logstate2==1)
    udata.logstate2 = 0 ;
	set(handles.checkbox6, 'Value', 0);
else
    udata.logstate2 = 1 ;
	set(handles.checkbox6, 'Value', 1);
end ;
setappdata(handles.figure1,'udata',udata) ;
if (udata.axes2_state == 2)
    P_update_button3(hObject, eventdata, handles)  ;
end ;


function edit13_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end



function edit13_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata          = getappdata(handles.figure1,'udata') ;
    udata.t_cycles = ceil(user_entry) ;
    setappdata(handles.figure1,'udata',udata) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;


function P_update_zoomrot_state(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.zoom==1)    
    zoom on     ;  
	set(handles.checkbox2, 'Value', 1);    
else 
    zoom off     ;     
    set(handles.checkbox2, 'Value', 0); 
end ;
if (udata.rotate==1)  
    rotate3d on ;
    set(handles.checkbox3, 'Value', 1); 
else  
    rotate3d off ;  
    set(handles.checkbox3, 'Value', 0); 
end ;

function toogle_red_green(hObject, eventdata, handles, red) 
udata          = getappdata(handles.figure1,'udata') ;
if (red==1)
    udata.isred = 1 ;
    set(handles.pushbutton12    ,'BackgroundColor',[255 155 155]/256); %  [185 233 177]/256 grün  [255 155 155]/256 rot    
else
    udata.isred = 0 ;
    set(handles.pushbutton12    ,'BackgroundColor',[185 233 177]/256); %  [185 233 177]/256 grün  [255 155 155]/256 rot
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit14_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end


function edit14_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata          = getappdata(handles.figure1,'udata') ;
    udata.os_f     = ceil(user_entry) ;
    setappdata(handles.figure1,'udata',udata) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;


function pushbutton22_Callback(hObject, eventdata, handles)
udata           = getappdata(handles.figure1,'udata') ;
udata.os_t      = 8 ;
udata.os_tau    = 4 ;
udata.t_cycles  = 10 ;
udata.os_f      = 8 ;
set(handles.edit5,      'String', '4');
set(handles.edit13,     'String', '10');
set(handles.edit14,     'String', '8');
set(handles.edit15,     'String', '10');
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1) ;


function edit15_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end


function edit15_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<=0)
    errordlg('You must enter a positive value greater than zero','Bad Input','modal')
else
    udata          = getappdata(handles.figure1,'udata') ;
    udata.os_t = ceil(user_entry) ;
    setappdata(handles.figure1,'udata',udata) ;
    toogle_red_green(hObject, eventdata, handles, 1) ;
end ;


%========================================================================================
%========================================================================================
%========================================================================================
function [t,g] = GUI2_GSM_wurzcos(oversampling)
% function g=wurzcos(x,alpha);
% Funktion zur Berechnung eines Wurzel-cos-Impulses.
% Eingabeparameter:  x     Vektor der auf T normierten Zeitwerte
%                    alpha roll-off-Faktor  0<=alpha<=1
% Ausgabeparameter:  g   Vektor der Funktionswerte
%
% W. Gerstacker, 17.07.95
Ts    = 1/(1625/6*1000) ;
x     = (-10:(1/oversampling):10) + 1e-7 ;
alpha = 0.3 ;
t = (-10:(1/oversampling):10) * Ts ;
g = (4*alpha*x.*cos(pi*(1+alpha)*x)+sin(pi*(1-alpha)*x))./...
    (pi*x.*(1-(4*alpha*x).^2));
%========================================================================================
%========================================================================================
%========================================================================================
function [t,g] = GUI2_UMTS_wurzcos(oversampling)
% function g=wurzcos(x,alpha);
% Funktion zur Berechnung eines Wurzel-cos-Impulses.
% Eingabeparameter:  x     Vektor der auf T normierten Zeitwerte
%                    alpha roll-off-Faktor  0<=alpha<=1
% Ausgabeparameter:  g   Vektor der Funktionswerte
%
% W. Gerstacker, 17.07.95
Tc    = 1/(38400/.01) ;
x     = (-10:(1/oversampling):10) + 1e-7 ;
alpha = 0.22 ;
t = (-10:(1/oversampling):10) * Tc ;
g = (4*alpha*x.*cos(pi*(1+alpha)*x)+sin(pi*(1-alpha)*x))./...
    (pi*x.*(1-(4*alpha*x).^2));
%========================================================================================
%========================================================================================
%========================================================================================
function [t,g] = GUI2_GSM_pulse(oversampling)

Ts = 1/(1625/6*1000) ;

L = 5;
% Normalised bandwidth of Gaussian filter.
BT = 0.3;               


n_sample=ceil(oversampling);            % Set the number of samples to 37
n_s = ceil(1024/2/n_sample);
n_s = 2*n_s*n_sample;   % No. of samples per symbol period T.
t_step = 1/n_s;         % Internal step size.

% n_s = ceil(1024/2/(delta_t/Ts))
% n_sample = 1/n_s*(1024/2) ;
% n_s = ceil(2*n_s*n_sample);   % No. of samples per symbol period T.
% t_step = 1/n_s;         % Internal step size.

t = 0:t_step:L-1;       % Define time interval t/T = [0, L-1].
% Length of frequency impulse in no. of samples.
l_resp = length(t);    

% Normalised bandwidth of Gaussian filter.
BT = 0.3;     

% Calculate frequency impulse response g(t)

alpha = BT*pi*sqrt(2/log(2));    % Scaling factor for argument.
g = (erf(alpha*(t-L/2+1)) - erf(alpha*(t-L/2)))/4;

% Integration of g(t) with Kepplers rule ==> 
% phase impulse response

ph(1) = 0;
ph(2:ceil(l_resp/2)) = g(1:2:l_resp-2) + 4*g(2:2:l_resp-1) + g(3:2:l_resp);
l_resp = length(ph) ;
ph = t_step * cumsum(ph) / 3;
i_step = n_s/n_sample/2;

% Reduce time resolution according to desired 
% oversampling ratio

ph = ph(1:i_step:l_resp);
l_resp = length(ph);
n_s = n_sample;

fac = 0.5/ph(l_resp);
ph = ph*fac;

% Calculate base impulse

s = sin(pi*ph);
s(l_resp+1:2*l_resp-1) = sin(pi/2 - pi*ph(2:l_resp));

% Calculate linearised GMSK impulse

resp = s(1:l_resp+n_s) .* s(n_s+1:l_resp+2*n_s) .* s(2*n_s+1:l_resp+3*n_s) .* s(3*n_s+1:l_resp+4*n_s);
resp = resp';
%t = (0:1/n_sample*(3.7):L*3.7)';
t = ((-L/2:1/n_sample:L/2)*Ts)';

% plot(t,resp,':bo');
% title('linearised GMSK-impulse');
% xlabel('time in (t)');
% ylabel('amplitude');

%  Assign the output resp to g
g = resp;


% --- Executes on key press with focus on pushbutton5 and none of its controls.
function pushbutton5_KeyPressFcn(hObject, eventdata, handles)
% hObject    handle to pushbutton5 (see GCBO)
% eventdata  structure with the following fields (see MATLAB.UI.CONTROL.UICONTROL)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)




% --- Executes during object creation, after setting all properties.
function radiobutton3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to radiobutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called


% --- Executes on button press in radiobutton14.
function radiobutton14_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 0);
set(handles.radiobutton2, 'Value', 0);
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton14, 'Value', 1);
udata.filter_state      = 3 ;
set(handles.checkbox5,    'Enable', 'on');
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1) ;

function [t,g] = GUI2_LTE_wurzcos(oversampling)
% 25.12.2018 
TL    = 1/(15000*2048) ;
x     = (-10:(1/oversampling):10) + 1e-7 ;
alpha = 0.3 ;
t = (-10:(1/oversampling):10) * TL ;
g = (4*alpha*x.*cos(pi*(1+alpha)*x)+sin(pi*(1-alpha)*x))./...
    (pi*x.*(1-(4*alpha*x).^2));

function [t,Tx_OFDM_cp] = GUI2_LTE(oversampling)
% 25.12.2018 
TL    = 1/(15000) ;
x     = (-10:(1/oversampling):10) + 1e-7 ;
alpha = 0.3 ;
t = (-10:(1/oversampling):10) * TL ;
g = (4*alpha*x.*cos(pi*(1+alpha)*x)+sin(pi*(1-alpha)*x))./...
    (pi*x.*(1-(4*alpha*x).^2));
 %%Parameter OFDM
  n_subcarrier=1200;       % Number of subcarrier          
  n_simbol=100;            % Number of symbol
  n_fft=2048;              % Size FFT/IFFT
  M=16;                    % Constellation Order
  Tipe=2;                  % Modulate type, 1=PSK, 2=QAM
  Phase_Offset=0;          
  N=4 ;                    % percentage of cyclic prefix n_fft/N
%%Transmitter
if Tipe == 1
    Tx = modem.pskmod('M',M,'PhaseOffset',Phase_Offset,'SymbolOrder','gray','InputType','bit');
    Rx = modem.pskdemod('M',M,'PhaseOffset',Phase_Offset,'SymbolOrder','gray','OutputType','bit');
else
    Norm_mod=sqrt(3/2/(M-1));
    Tx = modem.qammod('M',M,'PhaseOffset',Phase_Offset,'SymbolOrder','gray','InputType','bit');
    Rx = modem.qamdemod('M',M,'PhaseOffset',Phase_Offset,'SymbolOrder','gray','OutputType','bit');
end
Tx_data=double(rand(n_subcarrier*log2(M),n_simbol)<.5);% Generate bitsream
Tx_modulated=Norm_mod*modulate(Tx,Tx_data);            % Modulating
Tx_Zpad = [Tx_modulated(n_subcarrier/2+1:end,:);...    % Add Zero Padding at the center
           zeros(n_fft-n_subcarrier,n_simbol);...
           Tx_modulated(1:n_subcarrier/2,:)];
   Tx_z= Tx_Zpad*g;
Tx_OFDM=ifft(Tx_Z,n_fft);                              % IFFT 
Tx_p2s=Tx_OFDM.';                                      % Parallel to serial
CP_part=Tx_p2s(:,end-(n_fft/N)+1:end);                 % Part Of CP
Tx_OFDM_cp=[CP_part Tx_p2s];                           % Add CP to OFDM 
%========================================================================================
%========================================================================================
%========================================================================================
