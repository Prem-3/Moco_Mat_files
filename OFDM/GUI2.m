function varargout = GUI2(varargin)
% erstellt von Patrick Nickel
% Verwendung und Weitergabe nur mit ausdrücklicher Genehmigung des Autors

% Last Modified by GUIDE v2.5 18-Mar-2005 14:53:52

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
handles.output = hObject;
guidata(hObject, handles);
%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ;

axes(handles.axes1) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes1,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
%set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off') ;


set(handles.popupmenu1,'String',{'BPSK','QPSK','16QAM','64QAM'}) ; 
udata.PilotSeq = [   1     1     1     1    -1    -1    -1     1    -1    -1    -1    -1     1     1    -1     1    -1    -1     1     1    -1     1     1 ...
                    -1     1     1     1     1     1     1    -1     1     1     1    -1     1     1    -1    -1     1     1     1    -1     1    -1    -1 ...
                    -1     1    -1     1    -1    -1     1    -1    -1     1     1     1     1     1    -1    -1     1     1    -1    -1     1    -1     1 ...
                    -1     1     1    -1    -1    -1     1     1    -1    -1    -1    -1     1    -1    -1     1    -1     1     1     1     1    -1     1 ...
                    -1     1    -1     1    -1    -1    -1    -1    -1     1    -1     1     1    -1     1    -1     1     1     1    -1    -1     1    -1 ...
                    -1    -1     1     1     1    -1    -1    -1    -1    -1    -1    -1 ] ;

udata.T_C       = 0.05 ; %us      
set(handles.popupmenu2,'String',{'64','128','256','512'}) ; 

udata.windowon    = false ;        

set(handles.text1,'String','Modulation') ;             
set(handles.text2,'String','FFT size') ;    
set(handles.text3,'String','Symbols') ;    
set(handles.text4,'String','Guard length') ;    
set(handles.checkbox1,'String','time domain windowing') ;  
set(handles.text7,'String','Data subcarrier') ; 
set(handles.text6,'String','Pilot subcarrier') ; 
set(handles.text5,'String','Pilot sequence sign') ; 

set(handles.text10,      'String', 'constant path','ForegroundColor','green');
set(handles.text11,      'String', 'Rayleigh path','ForegroundColor','black');
set(handles.text12,      'String', 'Rice path','ForegroundColor','red');
set(handles.pushbutton3,'String','ST') ;
set(handles.pushbutton4,'String','TU') ;
set(handles.pushbutton7,'String','RA') ;
set(handles.pushbutton6,'String','EQ') ;
set(handles.pushbutton10,'String','HT') ;
set(handles.pushbutton5,'String','custom') ;
set(handles.pushbutton8,'String','add') ;
set(handles.pushbutton9,'String','delete') ;
set(handles.pushbutton11,'String','customize') ;
set(handles.listbox1   ,'String','{empty}') ;
set(handles.edit7,      'String', '0');
set(handles.edit8,      'String', '0');
udata.time_user_custom = [] ;
udata.power_custom     = [] ;  
udata.type_custom      = [] ;
udata.angle_custom     = [] ;
udata.state_profile    = 0 ;

udata.equalizeron = false ; 
udata.channelshorteningon = false ;
udata.amplifieron = false ;
udata.outputstate = 0 ;
udata.amplification = .1; 
set(handles.edit23,'Enable','off') ;
set(handles.checkbox4,'Enable','off') ;

set(handles.checkbox2,  'String', 'linear equalizer');
set(handles.edit23,     'String', '-10');
set(handles.checkbox3,  'String', 'nonlinear ampl.,    A =');
set(handles.checkbox4,  'String', 'channel shortening');

set(handles.radiobutton1,  'String', 'Time frequency analysis');
set(handles.radiobutton2,  'String', 'Average power spectral density');
set(handles.radiobutton3,  'String', 'Channel transfer function');
set(handles.radiobutton4,  'String', 'Constellation diagram');
set(handles.radiobutton5,  'String', 'Detection error');

setappdata(handles.figure1,'udata',udata) ;
P_init(hObject, eventdata, handles) ;

% --- Outputs from this function are returned to the command line.
function varargout = GUI2_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

function P_init(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;

udata.modulationscheme = 1 ;
udata.FFTscheme = 1 ;
udata.FFT_size    = 64 ;
set(handles.popupmenu2,'Value',1) ; 
set(handles.popupmenu1,'Value',1) ; 
udata.AnzOFDMSymb = 400 ;
set(handles.edit5,'String',num2str(udata.AnzOFDMSymb)) ; 
udata.Guard_size  = udata.FFT_size/4 ;    
set(handles.edit6,'String',num2str(udata.Guard_size)) ; 

udata.DataChPos = [-26:-22 -20:-8 -6:-1 1:6 8:20 22:26] ;
set(handles.edit2,'String','[-26:-22 -20:-8 -6:-1 1:6 8:20 22:26]') ;
udata.PilotChPos = [-21 -7  7 21] ;
set(handles.edit3,'String','[-21 -7  7 21]') ; 
udata.PilotSign = [  1  1  1 -1] ;
set(handles.edit4,'String','[  1  1  1 -1]') ; 

set(handles.text41,'String','View subcarriers') ; 
udata.ViewChPos = [-26:-22 -21 -20:-8 -7 -6:-1 0 1:6 7 8:20 21 22:26] ;
set(handles.edit21,'String','[ -26:-22 -21 -20:-8 -7 -6:-1 0 1:6 7 8:20 21 22:26 ]') ;
set(handles.text42,'String','View symbols') ; 
udata.DetectOFDMSymb = (1:udata.AnzOFDMSymb) ; 
set(handles.edit22,'String',['[ 1:', num2str(udata.AnzOFDMSymb) ,' ]']) ;

set(handles.text16,     'String', 'Eb/No');
set(handles.text20,     'String', 'dB');
set(handles.edit10,     'String', '10');

udata.ebn0 = 10 ;
udata.df   = 0 ;
udata.dphi = 0 ;
udata.dT   = 0 ;
udata.CTdf   = 0 ;
udata.CTdphi = 0 ;
udata.CTdT   = 0 ;
udata.CFdf   = 0 ;
udata.CFdphi = 0 ;
udata.CFdT   = 0 ;

set(handles.text17,     'String', ['D' char(402)]);
set(handles.text17,     'FontName', 'Symbol');
set(handles.text21,     'String', 'kHz');
set(handles.edit11,     'String', '0');
set(handles.text18,     'String', 'Dj');
set(handles.text18,     'FontName', 'Symbol');
set(handles.text22,     'String', 'rad');
set(handles.edit12,     'String', '0');
set(handles.text19,     'String', 'DT');
set(handles.text19,     'FontName', 'Symbol');
set(handles.text23,     'String', 'ns');
set(handles.edit13,     'String', '0');

set(handles.text25,     'String', ['D' char(402)]);
set(handles.text25,     'FontName', 'Symbol');
set(handles.text29,     'String', 'kHz');
set(handles.edit15,     'String', '0');
set(handles.text26,     'String', 'Dj');
set(handles.text26,     'FontName', 'Symbol');
set(handles.text30,     'String', 'rad');
set(handles.edit16,     'String', '0');
set(handles.text27,     'String', 'DT');
set(handles.text27,     'FontName', 'Symbol');
set(handles.text31,     'String', 'ns');
set(handles.edit17,     'String', '0');

set(handles.text32,     'String', ['D' char(402)]);
set(handles.text32,     'FontName', 'Symbol');
set(handles.text35,     'String', 'kHz');
set(handles.edit18,     'String', '0');
set(handles.text33,     'String', 'Dj');
set(handles.text33,     'FontName', 'Symbol');
set(handles.text36,     'String', 'rad');
set(handles.edit19,     'String', '0');
set(handles.text34,     'String', 'DT');
set(handles.text34,     'FontName', 'Symbol');
set(handles.text37,     'String', 'ns');
set(handles.edit20,     'String', '0');

setappdata(handles.figure1,'udata',udata) ;

P_update_button1(hObject, eventdata, handles) ;
plotchannels(handles)
pushbutton2_Callback(hObject, eventdata, handles)
P_update_listbox(hObject, eventdata, handles) ;
P_update_radiobutton(hObject, eventdata, handles) ;


% --- Executes during object creation, after setting all properties.
function axes1_CreateFcn(hObject, eventdata, handles)

function edit2_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit3_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit4_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function popupmenu1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function popupmenu2_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit5_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit6_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit21_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function edit2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.DataChPos = sort(eval(get(hObject,'String'))) ;
setappdata(handles.figure1,'udata',udata) ;
plotchannels(handles)

function edit3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.PilotChPos = eval(get(hObject,'String')) ;
setappdata(handles.figure1,'udata',udata) ;
plotchannels(handles)

function edit4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.PilotSign = eval(get(hObject,'String')) ;
setappdata(handles.figure1,'udata',udata) ;
plotchannels(handles)

function edit21_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.ViewChPos = sort(eval(get(hObject,'String'))) ;
setappdata(handles.figure1,'udata',udata) ;
plotchannels(handles) ;

function edit22_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.DetectOFDMSymb = eval(get(hObject,'String')) ;
setappdata(handles.figure1,'udata',udata) ;
plotchannels(handles) ;

function popupmenu1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.modulationscheme = get(hObject,'Value') ;
setappdata(handles.figure1,'udata',udata) ;

function popupmenu2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.FFTscheme = get(hObject,'Value') ;
help = [64 128 256 512] ;
udata.FFT_size  = help(udata.FFTscheme) ;
udata.Guard_size  = udata.FFT_size/4 ;     
set(handles.edit6,'String',num2str(udata.Guard_size)) ; 
setappdata(handles.figure1,'udata',udata) ;

function edit5_Callback(hObject, eventdata, handles)
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<1)|(user_entry>1e6)
    errordlg('You must enter a value within [1..10^6]','Bad Input','modal')
else
    udata.AnzOFDMSymb = user_entry ;
    if any(udata.DetectOFDMSymb>udata.AnzOFDMSymb)
        set(handles.edit22,'String',['[ 1:', num2str(udata.AnzOFDMSymb) ,' ]']) ;    
        udata.DetectOFDMSymb = (1:udata.AnzOFDMSymb) ;
    end ;    
end ;
setappdata(handles.figure1,'udata',udata) ;


function edit23_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata.amplification = 10^(user_entry/10) ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function checkbox1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if udata.windowon
    set(hObject,'Value',0) ;
    udata.windowon = false ;
else
    set(hObject,'Value',1) ;
    udata.windowon = true ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit6_Callback(hObject, eventdata, handles)
udata      = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)|(user_entry>udata.FFT_size)
    errordlg('You must enter a value within [0..FFT_length]','Bad Input','modal')
else
    udata.Guard_size = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function plotchannels(handles)
udata      = getappdata(handles.figure1,'udata') ;
axes(handles.axes5) ; cla ; hold off ;
if ~isempty(udata.DataChPos)
    handle1 = stem(udata.DataChPos,ones(size(udata.DataChPos)),'r.') ; hold on ;
% 	set(handle1(2),'linewidth',4) ;
% 	set(handle1(1),'marker','none') ;    
	set(handle1(1),'linewidth',4,'marker','none') ;
end ;
if ~isempty(udata.PilotChPos)
    handle2 = stem(udata.PilotChPos,ones(size(udata.PilotChPos)),'b.') ;
%     set(handle2(2),'linewidth',4) ;
%     set(handle2(1),'marker','none') ;
	set(handle2(1),'linewidth',4,'marker','none') ;
end ;
if ~isempty(udata.ViewChPos)
    handle3 = plot(udata.ViewChPos,ones(size(udata.ViewChPos))*.05,'ks') ;
    set(handle3,'MarkerFaceColor','k') ;
end ;
ylim([0 1.3]) ;
xlim([-33 33]) ;
set(handles.axes5,'YTickLabel',[],'YTick',[0 1]) ;
xlabel('carrier number') ;
title('Used carriers') ;


function pushbutton1_Callback(hObject, eventdata, handles)
function listbox1_Callback(hObject, eventdata, handles)
function listbox1_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit7_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit8_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function RESET_Callback(hObject, eventdata, handles)
P_init(hObject, eventdata, handles) ;

function pushbutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 0 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 1 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton7_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 2 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton6_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 3 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton10_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 5 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 4 ;
setappdata(handles.figure1,'udata',udata) ;
P_update_button1(hObject, eventdata, handles) ;

function pushbutton11_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.state_profile = 4 ;
udata.time_user_custom = udata.time_user ;
udata.power_custom     = udata.power ;  
udata.type_custom      = udata.type ; 
udata.angle_custom     = udata.angle ;   
setappdata(handles.figure1,'udata',udata) ;
P_update_listbox(hObject, eventdata, handles) ;
P_update_button1(hObject, eventdata, handles) ;

function edit7_Callback(hObject, eventdata, handles)
user_entry2 = str2double(get(handles.edit7,'string'));
if isnan(user_entry2)
    errordlg('You must enter a numeric values','Bad Input','modal')
elseif  mod(user_entry2,.05)>0
    errordlg('Time values need to be multiple of 50ns','Bad Input','modal') ;
    user_entry2 = round(user_entry2/.05)*.05 ;
    set(handles.edit7,'string',num2str(user_entry2));
end ;

function edit8_Callback(hObject, eventdata, handles)
user_entry = str2double(get(handles.edit8,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
end ;

function pushbutton8_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry1 = str2double(get(handles.edit7,'string'));
user_entry2 = str2double(get(handles.edit8,'string'));
user_entry3 = 1 ; 
user_entry4 = 0 ;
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
end ;

function pushbutton9_Callback(hObject, eventdata, handles)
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

function P_update_button1(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton3, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton4, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton7, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton6, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton10,'BackgroundColor',backgrcolor2);
set(handles.pushbutton5, 'BackgroundColor',backgrcolor2);
switch (udata.state_profile)
    case 0 % static
        set(handles.pushbutton3 , 'BackgroundColor',backgrcolor1);
        udata.time_user = 0.0;
        udata.power     = 0.0;
        udata.type      = 0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = 0 ;
    case 1 % TU
        set(handles.pushbutton4 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [0 ,0.1,0.3, 0.5,0.8,1.1,1.3,1.7, 2.3, 3.1,3.2,5.0];
        udata.power     = [-4, -3,  0,-2.6, -3, -5, -7, -5,-6.5,-8.6,-11,-10];   
        udata.type      = ones(1,12)*0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,12) ;
    case 2 % RA
        set(handles.pushbutton7 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [ 0, 0,0.1,0.2,0.3,0.4,0.5];
        udata.power     = [-3,-3, -4, -8,-12,-16,-20];    
        udata.type      = [ 2, 1,  1,  1,  1,  1,  1]*0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = [45.6 zeros(1,6)] ;
    case 3 % EQ
        set(handles.pushbutton6 , 'BackgroundColor',backgrcolor1);
        udata.time_user = [0.0,3.2,6.4,9.6,12.8,16.0];
        udata.power     = [0.0,0.0,0.0,0.0,0.0,0.0];   
        udata.type      = ones(1,6)*0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,6) ;        
    case 4 % custom
        set(handles.pushbutton5 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = udata.time_user_custom ;
        udata.power     = udata.power_custom ;  
        udata.type      = udata.type_custom ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = udata.angle_custom ;        
    case 5 % HT
        set(handles.pushbutton10 , 'BackgroundColor',backgrcolor1); 
        udata.time_user = [0,0.1,0.3,0.5,0.7,1.0,1.3,15.0,15.2,15.7,17.2,20.0];
        udata.power     = [-10,-8,-6,-4,0,0,-4,-8,-9,-10,-12,-14];
        udata.type      = ones(1,12)*0 ; % 0-static, 1-Rayleigh, 2-Rice
        udata.angle     = zeros(1,12) ;        
end ;
if (udata.state_profile==4)
	set(handles.text8,       'Enable', 'on');
	set(handles.text9,       'Enable', 'on');
    set(handles.edit7,       'Enable', 'on');
	set(handles.edit8,       'Enable', 'on');
	set(handles.listbox1,    'Enable', 'on');
    set(handles.pushbutton8, 'Enable', 'on');
    set(handles.pushbutton9, 'Enable', 'on');    
    set(handles.pushbutton11,'Enable', 'off');
else
	set(handles.text8,       'Enable', 'off');
	set(handles.text9,       'Enable', 'off');    
	set(handles.edit7,       'Enable', 'off');
	set(handles.edit8,       'Enable', 'off');
	set(handles.listbox1,    'Enable', 'off');
    set(handles.pushbutton8, 'Enable', 'off');
    set(handles.pushbutton9, 'Enable', 'off');   
    set(handles.pushbutton11,'Enable', 'on');
end ;
setappdata(handles.figure1,'udata',udata) ;
P_update_powerdelayprofile(hObject, eventdata, handles) ;

function P_update_powerdelayprofile(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes6) ;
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


function edit10_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit11_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit12_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit13_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit15_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit16_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit17_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit18_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit19_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit20_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit22_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end
function edit23_CreateFcn(hObject, eventdata, handles)
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function edit10_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit10,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.ebn0 = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit11_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit11,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.df = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit12_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit12,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.dphi = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit13_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit13,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    os       = udata.FFT_size/64 ;
    delta_n  = round( user_entry/(1000*udata.T_C/os) ) ;
    udata.dT = delta_n * (1000*udata.T_C/os) ;
    set(handles.edit13,'string',num2str(udata.dT)) ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit15_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit15,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.CTdf = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit16_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit16,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.CTdphi = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit17_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit17,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    os         = udata.FFT_size/64 ;
    delta_n    = round( user_entry/(1000*udata.T_C/os) ) ;
    udata.CTdT = delta_n * (1000*udata.T_C/os) ;
    set(handles.edit17,'string',num2str(udata.CTdT)) ;    
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit18_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit18,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.CFdf = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit19_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit19,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    udata.CFdphi = user_entry ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function edit20_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
user_entry = str2double(get(handles.edit20,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric values','Bad Input','modal')
else
    %os         = udata.FFT_size/64 ;
    %delta_n    = round( user_entry/(1000*udata.T_C/os) ) ;
    %udata.CFdT = delta_n * (1000*udata.T_C/os) ;
    udata.CFdT = user_entry ;
    set(handles.edit20,'string',num2str(udata.CFdT)) ;    
end ;
setappdata(handles.figure1,'udata',udata) ;

function checkbox2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if udata.equalizeron
    set(hObject,'Value',0) ;
    udata.equalizeron = false ;
    set(handles.checkbox4,'Enable','off') ;
else
    set(hObject,'Value',1) ;
    udata.equalizeron = true ;
    set(handles.checkbox4,'Enable','on') ;    
end ;
setappdata(handles.figure1,'udata',udata) ;

function checkbox3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if udata.amplifieron
    set(hObject,'Value',0) ;
    udata.amplifieron = false ;
    set(handles.edit23,'Enable','off') ;
else
    set(hObject,'Value',1) ;
    udata.amplifieron = true ;
    set(handles.edit23,'Enable','on') ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function checkbox4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if udata.channelshorteningon
    set(hObject,'Value',0) ;
    udata.channelshorteningon = false ;
else
    set(hObject,'Value',1) ;
    udata.channelshorteningon = true ;
end ;
setappdata(handles.figure1,'udata',udata) ;

function radiobutton1_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.outputstate = 0 ; 
setappdata(handles.figure1,'udata',udata) ;
P_update_radiobutton(hObject, eventdata, handles) ;

function radiobutton2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.outputstate = 1 ; 
setappdata(handles.figure1,'udata',udata) ;
P_update_radiobutton(hObject, eventdata, handles) ;

function radiobutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.outputstate = 2 ; 
setappdata(handles.figure1,'udata',udata) ;
P_update_radiobutton(hObject, eventdata, handles) ;

function radiobutton4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.outputstate = 3 ; 
setappdata(handles.figure1,'udata',udata) ;
P_update_radiobutton(hObject, eventdata, handles) ;

function radiobutton5_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.outputstate = 4 ; 
setappdata(handles.figure1,'udata',udata) ;
P_update_radiobutton(hObject, eventdata, handles) ;

function P_update_radiobutton(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
set(handles.radiobutton1, 'Value', 0);
set(handles.radiobutton2, 'Value', 0);
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton4, 'Value', 0);
set(handles.radiobutton5, 'Value', 0);
set(handles.text41, 'Enable', 'off');    
set(handles.edit21, 'Enable', 'off');
set(handles.text42, 'Enable', 'off');    
set(handles.edit22, 'Enable', 'off');
set(handles.frame11, 'Enable', 'off');
switch udata.outputstate
    case 0
        set(handles.radiobutton1, 'Value', 1);
    case 1
        set(handles.radiobutton2, 'Value', 1);        
    case 2
        set(handles.radiobutton3, 'Value', 1);
    case 3
        set(handles.radiobutton4, 'Value', 1);
		set(handles.text41, 'Enable', 'on');    
		set(handles.edit21, 'Enable', 'on');  
		set(handles.text42, 'Enable', 'on');    
		set(handles.edit22, 'Enable', 'on');  
        set(handles.frame11, 'Enable','on');        
    case 4
        set(handles.radiobutton5, 'Value', 1);
		set(handles.text41, 'Enable', 'on');    
		set(handles.edit21, 'Enable', 'on');  
		set(handles.text42, 'Enable', 'on');    
		set(handles.edit22, 'Enable', 'on');          
        set(handles.frame11, 'Enable','on');            
end ;
       
function pushbutton2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
switch udata.modulationscheme
    case 1
		Alpha    = 2 ;
    case 2
		Alpha    = 4 ;
    case 3
		Alpha    = 16 ;
    case 4
		Alpha    = 64 ;        
end ;
switch udata.modulationscheme
    case 1
		PSK_Alpha    = Alpha ;
		mapping      = exp(2*pi*j*(0:PSK_Alpha-1)/PSK_Alpha) ;
    case {2,3,4}
		QAM_Alpha    = Alpha ;
		help1        = sqrt(QAM_Alpha) ;
		help2        = 0:QAM_Alpha-1 ;
		help3        = [mod(help2,help1); floor(help2/help1)] ;
		mapping_QAM  = help3(1,:)-(help1-1)/2 + j*(help3(2,:)-(help1-1)/2 );
		mapping      = mapping_QAM / sqrt(mean(abs(mapping_QAM(:)).^2)) ;     
end ;
FFT_size     = udata.FFT_size ;
Guard_size   = udata.Guard_size ;
AllChannels  = -32:31 ;  
PilotIdx     = udata.PilotChPos + -.5*(sign(udata.PilotChPos+.5)-1)*FFT_size +1 ;
DataIdx      = udata.DataChPos + -.5*(sign(udata.DataChPos+.5)-1)*FFT_size   +1 ;
ViewIdx      = udata.ViewChPos + -.5*(sign(udata.ViewChPos+.5)-1)*FFT_size   +1 ;
AllIdx       = AllChannels + -.5*(sign(AllChannels+.5)-1)*FFT_size   +1 ; 
os           = FFT_size/64 ;

SymbNr       = round( rand(length(udata.DataChPos),udata.AnzOFDMSymb)*Alpha +.5 ) ;

SymbTr       = zeros(FFT_size, udata.AnzOFDMSymb) ;
if ~isempty(DataIdx)
    SymbTr(DataIdx,:)  = mapping(SymbNr) ;
end ;
if ~isempty(PilotIdx)
    SymbTr(PilotIdx,:) = udata.PilotSign'*udata.PilotSeq(mod((1:udata.AnzOFDMSymb)-1,length(udata.PilotSeq))+1) ;
end ;

SymbTrFFT  = ifft(SymbTr,[],1) ;
TrSigGuard = [ SymbTrFFT(end-Guard_size+1:end,:) ; SymbTrFFT ] ;
if udata.windowon %window
    TrSigGuard = [ TrSigGuard zeros(size(TrSigGuard,1),1) ] ;
    win1 = kron(sin(pi/2*(1:os*2-1).'/(os*2)).^2,ones(1,udata.AnzOFDMSymb+1)) ;%auf
    win2 = win1(end:-1:1,:) ;%ab
    winlength = size(win1,1) ;
    TrSigGuard(1:winlength,:) = win1.*TrSigGuard((1:winlength),:) + win2.*[zeros(winlength,1) TrSigGuard((1:winlength)+Guard_size,1:end-1)] ;
end ;

 % Sendesignal ==================
TrSig      = TrSigGuard(:); %*sqrt(FFT_size) ;

% Verstärker
if udata.amplifieron
    c =.505675 ; % Korrekturfaktor für 1dB Kompressionspkt
    meanpower = sqrt( mean( abs( TrSig.^2 ) ) ) ;
    TrSig = tanh(TrSig*sqrt(udata.amplification) /meanpower *c )/(sqrt(udata.amplification) /meanpower*c) ;
end ;

% Kanal =========================
h_n        = zeros( 1 , ceil(max(udata.time_user)/(udata.T_C)) * os +1 ) ;
h_pos      = round(udata.time_user/udata.T_C * os +1 ) ;
h_n(h_pos) = 10.^(udata.power/20) ;
h_n        = h_n / sqrt(sum(abs(h_n).^2)) ;
ChSig      = conv(TrSig,h_n) ;

% Rauschen ======================
Noisefaktor = 10^(-udata.ebn0/20)/sqrt(log2(Alpha)) ;
Noise       = 1/sqrt(FFT_size) * Noisefaktor  *  ( randn(size(ChSig))+j*randn(size(ChSig)) )/sqrt(2) ;

% Empfänger =====================
ReSig      = ChSig + Noise ;

% Zeitbereichsstörung und Korrektur
t          = ((1:length(ReSig))'-(Guard_size+1)) * udata.T_C/os ;
ReSig_Off  = ReSig .* exp(j*( 2*pi*(udata.df+udata.CTdf) * t/10^3 + (udata.dphi+udata.CTdphi) )) ; % kHz*us
delta_n    = round( udata.dT/(1000*udata.T_C/os) ) + round( udata.CTdT/(1000*udata.T_C/os) ) ; % ns/us

% Zeitbereichsentzerrung vorverkürzung
FFT_size2            = max([ 2^ceil(log2(length(h_n)))  2^13 ]) ; %Begrenzung der max. FFT Länge
help                 = min([Guard_size length(h_n)]) ; %??? FFT_site?

h_n_trunc2           = zeros(FFT_size2,1) ;
h_n_trunc2(1:help)   = h_n(1:help) ;
h_n2                 = zeros(FFT_size2,1) ;
h_n2(1:length(h_n))  = h_n ;

H_trunc2             = fft( h_n_trunc2 ,[],1) ;
H_n2                 = fft( h_n2       ,[],1) ;
H_x2                 = H_trunc2 ./ (H_n2+eps) ;
h_x2                 = fftshift(ifft( H_x2      ,[],1)) ;

if udata.channelshorteningon&udata.equalizeron
    ReSig_Off2       = conv( ReSig_Off , h_x2 ) ;
    ReSig_Off2       = ReSig_Off2(1+FFT_size2/2:end-FFT_size2/2+1) ;
    h_n2             = conv( h_n2 , h_x2 ) ;
    h_n2             = h_n2(1+FFT_size2/2:end-FFT_size2/2+1) ;
else
    ReSig_Off2       = ReSig_Off ;
end ;
% h_test             = conv( h_n2 , h_x2 ) ;
% h_test             = h_test(1+FFT_size2/2:end-FFT_size2/2+1) ;
% figure(33)
% plot(abs(h_x2)) ; hold on
% plot(abs(h_n),'g') ;
% plot(abs(h_n_trunc2),'r') ;
% plot(abs(h_test),'k:')
% zoom on

% Empfangssymbole
ReSigBlock_pos       = delta_n + Guard_size + kron((1:64*os)',ones(1,length(udata.DetectOFDMSymb))) + kron(ones(64*os,1),udata.DetectOFDMSymb-1)*(FFT_size+Guard_size) ;
if delta_n>0
    help             = [ ReSig_Off2 ; zeros(delta_n,1) ] ;% verlängern um delta_n
    ReSigBlock       = help(ReSigBlock_pos) ;
else
    help             = [ zeros(-delta_n,1) ; ReSig_Off2 ] ;% verlängern um delta_n
    ReSigBlock       = help(ReSigBlock_pos-delta_n) ;
end ;
SymbRe               = fft(ReSigBlock,[],1) ;

% Freq.bereichskorrektur
%T                    = ((1:size(ReSigBlock,2))-1) * udata.T_C/os * (FFT_size+Guard_size) + FFT_size/2*udata.T_C/os ; %us
T                    = (udata.DetectOFDMSymb-1) * udata.T_C/os * (FFT_size+Guard_size) + FFT_size/2*udata.T_C/os ; %us
F                    = (  (1:FFT_size)  -.5*(sign((1:FFT_size)-FFT_size/2-.5)+1)*FFT_size -1  ) / (udata.T_C*FFT_size/os) ; %MHz
phasenkorrektur      = kron( ones(FFT_size,1) , 2*pi*udata.CFdf*T*10^-3 )  +  ...                  %kHz*us
                       udata.CFdphi  +  kron( 2*pi*F'*udata.CFdT*10^-3 , ones(1,size(ReSigBlock,2)) ) ;  %MHz*ns
SymbRe               = SymbRe .* exp( j*phasenkorrektur )   ;                
                   
% Kanaltaps
h_n_trunc            = zeros(FFT_size,1) ; 
if udata.channelshorteningon
    help             = min([Guard_size length(h_n)]) ; %FFF_size?
else 
    help             = min([FFT_size length(h_n)]) ;   %FFF_size?
end ;
h_n_trunc(1:help)    = h_n(1:help) ;
ChannelRe            = fft(h_n_trunc,[],1) ;

% Entzerrung
if udata.equalizeron
    SymbRe_equal     = SymbRe ./ (kron(ChannelRe,ones(1,size(SymbRe,2)))+eps) ;
else
    SymbRe_equal     = SymbRe  ;
end ;

axes(handles.axes4) ; cla reset ;
switch udata.outputstate
    case 0
		[B,f,t]    = specgram(ReSig_Off,512,20e6*os,blackman(512),220) ; % kaiser(256*2,8)
		f          = f-max(f)/(length(f)-1)*length(f)/2 ;
		B          = fftshift(B,1) ;        
		imagesc(t,f,20*log10(abs(B)+eps));axis xy; colormap(jet);
		xlabel('time [sec]') ;
		ylabel('frequency [Hz]') ;
		title('Time frequency analysis') ;
        zoom on ;        
    case 1
		[B,f,t]    = specgram(ReSig_Off,512,20e6*os,blackman(512),220) ; % kaiser(256*2,8)
		f          = f-max(f)/(length(f)-1)*length(f)/2 ;
		B          = fftshift(B,1) ;
		mean_B     = 10*log10(mean(abs(B).^2,2)) ;
		norm_power = mean(mean_B(find(mean_B>(max(mean_B)-5)))) ;
		powermask = [-35 -30 -20 -11 -9 9 11 20 30 35 ; -40 -40 -28 -20 0 0 -20 -28 -40 -40] ;
		plot(f,mean_B-norm_power,'LineWidth',2) ; 
		hold on ;
		plot(powermask(1,:)*1e6,powermask(2,:),'r','LineWidth',2)
		xlim([min(powermask(1,:)*1e6) max(powermask(1,:)*1e6)]) ;
		ylim([min(powermask(2,:))-10 max(powermask(2,:))+5]) ;
		xlabel('frequency [Hz]') ;
		ylabel('10 log_{10}(S/{S}_{mean})') ;
		title('Average power spectral density and Transmit spectrum mask') ;
        zoom on ;        
    case 2 % Channel      
        Channelplot    = fft(h_n2,[],1) ;
        XX             = ( -FFT_size2/2:FFT_size2/2-1 ) /FFT_size2*FFT_size ;
        %[AX,H1,H2] = plotyy(AllChannels,abs(ChannelRe(AllIdx)),AllChannels,angle(ChannelRe(AllIdx)),'plot');
        [AX,H1,H2] = plotyy(XX,abs(Channelplot),XX,angle(Channelplot),'plot');
		set(get(AX(1),'Ylabel'),'String','|H(f_n)|') ;
		set(get(AX(2),'Ylabel'),'String','\angle H(f_n)') ;
        set(AX(1),'XLim',[-32 32]) ;
        set(AX(2),'XLim',[-32 32]) ;        
        set(H1,'LineStyle','-','LineWidth',2) ;
        set(H2,'LineStyle',':','LineWidth',2) ;
        grid on ;
		xlabel('carrier number (n)') ;
		title('Overall Channel transfer funktion') ;        
    case 3 % Constellation
        view_vek1 = zeros(size(SymbRe_equal,1),1) ;
        view_vek2 = view_vek1 ;
        view_vek3 = view_vek1 ;        
        view_vek1(ViewIdx)  = 1 ;
        view_vek2(PilotIdx) = 1 ;
        view_vek3(DataIdx)  = 1 ;        
    
        if any(find(view_vek1&~view_vek2&~view_vek3))
            plot(SymbRe_equal(find(view_vek1&~view_vek2&~view_vek3),:),'og','MarkerSize',3) ; hold on ;
        end ;
        if any(find(view_vek1&view_vek2))
            plot(SymbRe_equal(find(view_vek1&view_vek2),:),'ob','MarkerSize',3) ;  hold on ;
        end ;
        if any(find(view_vek1&view_vek3))
            plot(SymbRe_equal(find(view_vek1&view_vek3),:),'or','MarkerSize',3) ;  hold on ;
        end ;    
        limvalue = (1+2*Noisefaktor)*1.5 ;
        xlim([-limvalue limvalue]) ;
        ylim([-limvalue limvalue]) ;    
        plot(mapping,'+k','MarkerSize',4) ;
        plot([-1 0 1],[0 0 0],'+k','MarkerSize',4) ;
        zoom on ;        
    case 4 % Error      
        y = 10*log10(mean(abs(SymbRe_equal(ViewIdx,:)-SymbTr(ViewIdx,udata.DetectOFDMSymb)).^2,2)) ;     
        %plot(ViewIdx)
		if ~isempty(udata.ViewChPos)
            handle1 = plot(udata.ViewChPos,y,'b') ; hold on ;
 			set(handle1,'linewidth',2) ; 
            ylimits = get(gca,'YLim') ;  
            if abs(ylimits(1)-ylimits(2))<6
                ylim([-3 +3]+mean(ylimits)) ;  
            end ;
		end ;
		%ylim([0 1.3]) ;
		xlim([-33 33]) ;
		xlabel('carrier number (n)') ;
		ylabel('10 log_{10}(|e_n|^2)') ;
        title('Detection Error') ;        
        %mean(mean(abs(SymbRe_equal(ViewIdx,:)-SymbTr(ViewIdx,udata.DetectOFDMSymb)).^2 ,2) )
        grid on ;
        zoom on ;
end ;

% Detektionsfehler

help1 = SymbRe_equal(DataIdx,:) ;
help2 = help1(:) ;
help3 = mapping(:) ;
help4 = kron(help3,ones(1,length(help2))) - kron(ones(length(help3),1),help2.') ;
[val,pos] = min(abs(help4).^2) ;

help5 = reshape(pos,size(help1,1),[]) ;
help6 = SymbNr(:,udata.DetectOFDMSymb) ;

detectionerrors = sum(length(find(help5(:)-help6(:)))) ;
set(handles.text44,'String',['SER = ' num2str(detectionerrors/numel(help6),'%2.4f') ]) ;

setappdata(handles.figure1,'udata',udata) ;
