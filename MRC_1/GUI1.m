function varargout = GUI1(varargin)
% GUI1 M-file for GUI1.fig
%      GUI1, by itself, creates a new GUI1 or raises the existing
%      singleton*.
%
%      H = GUI1 returns the handle to a new GUI1 or the handle to
%      the existing singleton*.
%
%      GUI1('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI1.M with the given input arguments.
%
%      GUI1('Property','Value',...) creates a new GUI1 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI1_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI1_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to pushbutton_update (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI1

% Last Modified by GUIDE v2.5 30-Nov-2004 11:50:29

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI1_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI1_OutputFcn, ...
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


% --- Executes just before GUI1 is made visible.
function GUI1_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI1 (see VARARGIN)

% Choose default command line output for GUI1
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on') ;

axes(handles.axes6) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes6,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.rayleigh,   'Value', 1);
set(handles.rice,       'Value', 0);
set(handles.analytic,   'Value', 1);
set(handles.simulative, 'Value', 0);
set(handles.checkbox_random, 'Value', 1);
set(handles.checkbox_random, 'Enable' , 'off');  

set(handles.value_alpha, 'Enable', 'off');
set(handles.value_md,    'Enable', 'off');
set(handles.value_K,     'Enable', 'off');

set(handles.value_mp, 'String'    , '1','HorizontalAlignment','left');
set(handles.value_md, 'String'    , '0','HorizontalAlignment','left');
set(handles.value_alpha, 'String' , '0','HorizontalAlignment','left');
set(handles.value_K, 'String'     , '0','HorizontalAlignment','left');
set(handles.value_nu_max, 'String', '1','HorizontalAlignment','left');
set(handles.value_fc, 'String'    , '0','HorizontalAlignment','left');
set(handles.value_v, 'String'     , '0','HorizontalAlignment','left');
set(handles.value_phase, 'String'           , '0','HorizontalAlignment','left');
set(handles.value_phase, 'Enable'           , 'off');
set(handles.value_realisations, 'String'    , '1000','HorizontalAlignment','left');
set(handles.value_realisations, 'Enable'    , 'off');
set(handles.value_oversampling, 'String'    , '10','HorizontalAlignment','left');
set(handles.value_oversampling, 'Enable'    , 'off');

set(handles.pushbutton_muster_complex, 'String'  ,'complex');
set(handles.pushbutton_muster_real   , 'String'  ,strcat(['Re { ' char(183) ' }']));
set(handles.pushbutton_muster_imag   , 'String'  ,strcat(['Im { ' char(183) ' }']));
set(handles.pushbutton_muster_abs    , 'String'  ,strcat(['| ' char(183) ' |']));
set(handles.pushbutton_muster_abs2   , 'String'  ,strcat(['| ' char(183) ' |²']));
set(handles.pushbutton_muster_ang    , 'String'  ,strcat(['ang { ' char(183) '} ']));
set(handles.pushbutton_muster_ang2   , 'String'  ,strcat(['d/dt ang { ' char(183) '} ']));
set(handles.pushbutton_acf_complex   , 'String'  ,'complex');
set(handles.pushbutton_acf_real      , 'String'  ,strcat(['Re { ' char(183) ' }']));
set(handles.pushbutton_acf_imag      , 'String'  ,strcat(['Im { ' char(183) ' }']));
set(handles.pushbutton_acf_abs       , 'String'  ,strcat(['| ' char(183) ' |']));
set(handles.pushbutton_acf_ang       , 'String'  ,strcat(['ang { ' char(183) ' }']));

toogle_red_green(hObject, eventdata, handles, 0)  ;

udata.nu_max  = 1 ;
udata.mp      = 1 ;
udata.md      = 0 ;
udata.alpha   = 0 ;
udata.K       = 0 ;
udata.anasim  = 1 ;
udata.realisations = 1000 ;
udata.oversampling =  10 ;
udata.rayrice = 1 ;
udata.statebutton1 = 0 ;
udata.statebutton2 = 1 ;
udata.statebutton3 = 1 ;
udata.zoom   = 0 ;
udata.rotate = 0 ;
udata.logstate3 = 0 ;
udata.gridstyle = '-' ;
udata.holdon = 0 ;
udata.animate = 0 ;
udata.animatesave = 0 ;
udata.ad_phase = 0 ;
udata.random_phase_on = 1 ;


% Plot Parameters
udata.x_steps     = 1000 ;
udata.x_steps3D   = 25 ;
udata.x_stepshist = 40 ;  

udata.acf_cycles  = 25 ;
udata.ds_cycles   = 2 ;
udata.dens_range  = 10 ; 

setappdata(handles.figure1,'udata',udata) ;
P_update_fading(hObject, eventdata, handles) ;
P_update_button1(hObject, eventdata, handles) ;
P_update_button2(hObject, eventdata, handles) ;
P_update_button3(hObject, eventdata, handles) ;

% UIWAIT makes GUI1 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI1_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in analytic.
function analytic_Callback(hObject, eventdata, handles)
% hObject    handle to analytic (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of analytic
set(handles.analytic,   'Value', 1);
set(handles.simulative, 'Value', 0);
set(handles.value_realisations, 'Enable'    , 'off');
set(handles.value_oversampling, 'Enable'    , 'off');
udata = getappdata(handles.figure1,'udata') ;
udata.anasim = 1 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes on button press in simulative.
function simulative_Callback(hObject, eventdata, handles)
% hObject    handle to simulative (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of simulative
set(handles.analytic,   'Value', 0);
set(handles.simulative, 'Value', 1);
set(handles.value_realisations, 'Enable', 'on');
set(handles.value_oversampling, 'Enable', 'on');
udata = getappdata(handles.figure1,'udata') ;
udata.anasim = 0 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;


% --- Executes on button press in pushbutton_save.
function pushbutton_save_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_save (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
datenum = strcat([num2str(round(clock)') ['-' ; '-' ;'-'; '-'; '-'; ' ']])' ;
datenum = strcat(datenum(:))' ;

fig1 = figure; % create a new figure for saving and printing
	newax = copyobj(handles.axes1,fig1); % copy axes into the new figure
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_' datenum  '_density.eps']),'psc2') ; clf ;
	newax = copyobj(handles.axes2,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_' datenum  '_acf.eps']),'psc2') ; clf ;
	newax = copyobj(handles.axes4,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_' datenum  '_spectrum.eps']),'psc2') ; clf ;
	newax = copyobj(handles.axes3,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_' datenum  '_pattern.eps']),'psc2') ; clf ;
	newax = copyobj(handles.axes5,fig1);
	set(newax, 'units', 'normalized', 'position', [0.13 0.11 0.775 0.815]);
saveas(fig1,strcat(['results_' datenum  '_animate.eps']),'psc2') ;
close(fig1) ; % clean up by closing it



function value_phase_Callback(hObject, eventdata, handles)
% hObject    handle to value_phase (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_phase as text
%        str2double(get(hObject,'String')) returns contents of value_phase as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal');
elseif ((user_entry<0)|(user_entry>360))
    errordlg('You must enter a value within [0°..360°]','Bad Input','modal');
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.ad_phase = user_entry ;
    set(hObject,'string',num2str(udata.ad_phase)) ;
    setappdata(handles.figure1,'udata',udata) ;  
end
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;


% --- Executes on button press in checkbox_random.
function checkbox_random_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox_random (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of checkbox_random
udata = getappdata(handles.figure1,'udata') ;
if (udata.random_phase_on == 1 )
    set(handles.value_phase, 'Enable' , 'on');
    udata.random_phase_on = 0 ;
    set(handles.checkbox_random, 'Value', 0);
else
    set(handles.value_phase, 'Enable' , 'off');
    udata.random_phase_on = 1 ; 
    set(handles.checkbox_random, 'Value', 1);
end ;
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;


function value_oversampling_Callback(hObject, eventdata, handles)
% hObject    handle to value_oversampling (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of value_oversampling as text
%        str2double(get(hObject,'String')) returns contents of value_oversampling as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<1)
    errordlg('You must enter a value greater than zero','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.oversampling = round(user_entry) ;
    set(hObject,'string',num2str(udata.oversampling)) ;
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;


function value_realisations_Callback(hObject, eventdata, handles)
% hObject    handle to value_realisations (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_realisations as text
%        str2double(get(hObject,'String')) returns contents of value_realisations as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<1)
    errordlg('You must enter a value greater than zero','Bad Input','modal')  
else
    if ( (user_entry-2*round(user_entry/2)) ~= 0 )
        user_entry = 2*round(user_entry/2) ;
    end ;
    udata = getappdata(handles.figure1,'udata') ;
    udata.realisations = round(user_entry) ;
    set(hObject,'string',num2str(udata.realisations)) ;
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes on button press in rayleigh.
function rayleigh_Callback(hObject, eventdata, handles)
% hObject    handle to rayleigh (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of rayleigh
set(handles.rayleigh, 'Value', 1);
set(handles.rice, 'Value', 0);
set(handles.value_alpha, 'Enable', 'off');
set(handles.value_md, 'Enable'   , 'off');
set(handles.value_K, 'Enable'    , 'off');
set(handles.value_phase,'Enable' , 'off');
set(handles.checkbox_random,'Enable' , 'off');  
udata = getappdata(handles.figure1,'udata') ;
udata.rayrice = 1 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes on button press in rice.
function rice_Callback(hObject, eventdata, handles)
% hObject    handle to rice (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of rice
set(handles.rayleigh, 'Value', 0);
set(handles.rice, 'Value', 1);
set(handles.value_alpha, 'Enable', 'on');
set(handles.value_md, 'Enable', 'on');
set(handles.value_K, 'Enable', 'on');
set(handles.checkbox_random,'Enable' , 'on');
udata = getappdata(handles.figure1,'udata') ;
if (udata.random_phase_on == 1 )
    set(handles.value_phase, 'Enable' , 'off');
    set(handles.checkbox_random, 'Value', 1);    
else
    set(handles.value_phase, 'Enable' , 'on');
    set(handles.checkbox_random, 'Value', 0);
end ;
udata.rayrice = 0 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_mp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_mp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end


function value_mp_Callback(hObject, eventdata, handles)
% hObject    handle to value_mp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_mp as text
%        str2double(get(hObject,'String')) returns contents of value_mp as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.mp = user_entry ;
    udata.K = udata.md/udata.mp ;
    set(handles.value_K,'string',num2str( udata.K ) ) ; 
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_alpha_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_alpha (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end

function value_alpha_Callback(hObject, eventdata, handles)
% hObject    handle to value_alpha (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_alpha as text
%        str2double(get(hObject,'String')) returns contents of value_alpha as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.alpha = user_entry ;
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_nu_max_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_nu_max (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end


function value_nu_max_Callback(hObject, eventdata, handles)
% hObject    handle to value_nu_max (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_nu_max as text
%        str2double(get(hObject,'String')) returns contents of value_nu_max as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.nu_max = user_entry ;
    if isfield(udata,'fc')
        udata.v = udata.nu_max*300/udata.fc ;
        set(handles.value_v,'string',num2str( udata.v ) ) ; 
    end ;
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_fc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_fc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end

function value_fc_Callback(hObject, eventdata, handles)
% hObject    handle to value_fc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_fc as text
%        str2double(get(hObject,'String')) returns contents of value_fc as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else %Eingabe OK
    udata = getappdata(handles.figure1,'udata') ;
    udata.fc = user_entry ;
    if isfield(udata,'v')
        udata.nu_max = udata.fc/300*udata.v ;
        set(handles.value_nu_max,'string',num2str( udata.nu_max ) ) ; 
    end ;
    setappdata(handles.figure1,'udata',udata) ;
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_v_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_v (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end

function value_v_Callback(hObject, eventdata, handles)
% hObject    handle to value_v (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_v as text
%        str2double(get(hObject,'String')) returns contents of value_v as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.v = user_entry ;
    if isfield(udata,'fc')
        udata.nu_max = udata.v/300*udata.fc ;
        set(handles.value_nu_max,'string',num2str( udata.nu_max ) ) ; 
    end ;
    setappdata(handles.figure1,'udata',udata) ;
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_md_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_md (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end

function value_md_Callback(hObject, eventdata, handles)
% hObject    handle to value_md (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_md as text
%        str2double(get(hObject,'String')) returns contents of value_md as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.md = user_entry ;
    udata.K = udata.md/udata.mp ;
    set(handles.value_K,'string',num2str( udata.K ) ) ; 
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes during object creation, after setting all properties.
function value_K_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_K (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end

function value_K_Callback(hObject, eventdata, handles)
% hObject    handle to value_K (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hints: get(hObject,'String') returns contents of value_K as text
%        str2double(get(hObject,'String')) returns contents of value_K as a double
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif (user_entry<0)
    errordlg('You must enter a positive value','Bad Input','modal')
else
    udata = getappdata(handles.figure1,'udata') ;
    udata.K  = user_entry ;
    udata.md = udata.mp*udata.K ;
    set(handles.value_md,'string',num2str( udata.md ) ) ; 
    setappdata(handles.figure1,'udata',udata) ;  
end
toogle_red_green(hObject, eventdata, handles, 1)  ;

% --- Executes on button press in pushbutton_X.
function pushbutton_X_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_X (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 0 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_Y.
function pushbutton_Y_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_Y (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 1 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_absZ.
function pushbutton_absZ_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_absZ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 2 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_Z2.
function pushbutton_Z2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_Z2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 3 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_angZ.
function pushbutton_angZ_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_angZ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 4 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_Z.
function pushbutton_Z_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_Z (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton1 = 5 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button1(hObject, eventdata, handles)


% --- Executes on button press in pushbutton_acf_complex.
function pushbutton_acf_complex_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_acf_complex (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton2 = 0 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button2(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_acf_real.
function pushbutton_acf_real_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_acf_real (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton2 = 1 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button2(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_acf_imag.
function pushbutton_acf_imag_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_acf_imag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton2 = 2 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button2(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_acf_abs.
function pushbutton_acf_abs_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_acf_abs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton2 = 3 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button2(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_acf_ang.
function pushbutton_acf_ang_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_acf_ang (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton2 = 4 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button2(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_update.
function pushbutton_update_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_update (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
P_update_fading(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_muster_complex.
function pushbutton_muster_complex_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_complex (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 0 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) 


% --- Executes on button press in pushbutton_muster_real.
function pushbutton_muster_real_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_real (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 1 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) 


% --- Executes on button press in pushbutton_muster_imag.
function pushbutton_muster_imag_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_imag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 2 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) 


% --- Executes on button press in pushbutton_muster_abs.
function pushbutton_muster_abs_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_abs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 3 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_muster_abs2.
function pushbutton_muster_abs2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_abs2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 5 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_muster_ang.
function pushbutton_muster_ang_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_ang (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 4 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) ;


% --- Executes on button press in pushbutton_muster_ang2.
function pushbutton_muster_ang2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_muster_ang2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
udata.statebutton3 = 6 ;
setappdata(handles.figure1,'udata',udata) ;
toogle_hold_state(hObject, eventdata, handles, 0) ;
P_update_button3(hObject, eventdata, handles) ;


% --- Executes on button press in checkbox_log.
function checkbox_log_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox_log (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of checkbox_log
udata = getappdata(handles.figure1,'udata') ;
%axes(handles.axes1) ;
if (udata.logstate3==1)
    udata.logstate3 = 0 ;
	set(handles.checkbox_log, 'Value', 0);
else
    udata.logstate3 = 1 ;
	set(handles.checkbox_log, 'Value', 1);
end ;
setappdata(handles.figure1,'udata',udata) ;
if (udata.statebutton3 == 5)
    P_update_button3(hObject, eventdata, handles) ;
end ;


function P_update_plot_animate(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes5) ;
hold_length = 100 ;
switch udata.anasim     
case 0 % simulative
	hold_vektor = ones(hold_length,1)*udata.muster_sim_Z3d(1) ;
	limits      = max(abs(udata.muster_sim_Z3d)) ;
	deltat      = udata.muster_sim_X(2) - udata.muster_sim_X(1) ;                  
case 1 % analytic  
	hold_vektor = ones(hold_length,1)*udata.muster_Z3d(1) ;
	limits      = max(abs(udata.muster_Z3d)) ;
	deltat      = udata.muster_X(2) - udata.muster_X(1) ;
end ;
hold off ;
plot(real(hold_vektor(2:end)),imag(hold_vektor(2:end)),'.','Color',[1 1 1]*0.8 ) ;  hold on ;
plot(real(hold_vektor(1)),imag(hold_vektor(1)),'.','Color',[.7 0 0]*1,'MarkerSize',18 ) ;
grid on ;
xlim([-1 1]*limits) ; ylim([-1 1]*limits) ; xlabel('Re') ; title(strcat(['h(t), \Deltat = ' num2str(deltat) 's'])) ; ylabel('Im') ;



% --- Executes on button press in pushbutton_animate.
function pushbutton_animate_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_animate (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
udata = getappdata(handles.figure1,'udata') ;
if (udata.animate == 1) 
    udata.animate = 0 ;
    set(handles.pushbutton_animate,'string','animate') ;
    setappdata(handles.figure1,'udata',udata) ;
else
    udata.animate = 1 ;
    set(handles.pushbutton_animate,'string','stop') ;
    setappdata(handles.figure1,'udata',udata) ;

	axes(handles.axes5) ;
	hold_length = 40 ;

	switch udata.anasim     
	case 0 % simulative     
        if (udata.animatesave == 0)	
            hold_vektor = ones(hold_length,1)*udata.muster_sim_Z3d(1) ;
            i = 1 ;
        else
            hold_vektor = udata.animatehold_vektor ;
            i           = udata.animate_i ;
        end ;
		limits      = max(abs(udata.muster_sim_Z3d)) ;
		deltat      = udata.muster_sim_X(2) - udata.muster_sim_X(1) ;                  
	case 1 % analytic  
        if (udata.animatesave == 0)	
            hold_vektor = ones(hold_length,1)*udata.muster_Z3d(1) ;
            i = 1 ;
        else
            hold_vektor = udata.animatehold_vektor ;
            i           = udata.animate_i ;
        end ;
		limits      = max(abs(udata.muster_Z3d)) ;
        deltat      = udata.muster_X(2) - udata.muster_X(1) ;    
	end ;    

	while 1 
        
        if gca~=handles.axes5  axes(handles.axes5) ; end ;
		switch udata.anasim     
		case 0 % simulative     
            hold_vektor =  [udata.muster_sim_Z3d(i) ; hold_vektor(1:end-1)] ;
		case 1 % analytic  
            hold_vektor =  [udata.muster_Z3d(i) ; hold_vektor(1:end-1)] ;
		end ;  
        hold off ;
        plot(real(hold_vektor(2:end)),imag(hold_vektor(2:end)),'.','Color',[1 1 1]*0.8 ) ;  hold on ;
        plot(real(hold_vektor(1)),imag(hold_vektor(1)),'.','Color',[.7 0 0]*1,'MarkerSize',18 ) ;
        grid on ;
        xlim([-1 1]*limits) ; ylim([-1 1]*limits) ; xlabel('Re') ; title(strcat(['h(t), \Deltat = ' num2str(deltat) 's'])) ; ylabel('Im') ;
        drawnow ;
        udata = getappdata(handles.figure1,'udata') ;
        if (udata.animate == 0) 
            udata.animatehold_vektor = hold_vektor ;
            udata.animate_i = i  ;
            udata.animatesave = 1 ;
            break ;
        end ;
        i = i+1 ;   if i>length(udata.muster_X) i = 1 ; end ;
	end ;    
    
end ;
setappdata(handles.figure1,'udata',udata) ;
set(handles.pushbutton_animate,'string','animate') ;



function text1_CreateFcn(hObject, eventdata, handles)
function edit8_CreateFcn(hObject, eventdata, handles)


function P_update_button1(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton_X   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_Y   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_absZ, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_Z2  , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_angZ, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_Z   , 'BackgroundColor',backgrcolor2);
switch (udata.statebutton1)
    case 0
        set(handles.pushbutton_X   , 'BackgroundColor',backgrcolor1);
    case 1
        set(handles.pushbutton_Y   , 'BackgroundColor',backgrcolor1);
    case 2
        set(handles.pushbutton_absZ, 'BackgroundColor',backgrcolor1);
    case 3
        set(handles.pushbutton_Z2  , 'BackgroundColor',backgrcolor1);
    case 4
        set(handles.pushbutton_angZ, 'BackgroundColor',backgrcolor1);  
    case 5
        set(handles.pushbutton_Z   , 'BackgroundColor',backgrcolor1);         
end ;
P_update_plot_dens(hObject, eventdata, handles) ;   
P_update_hold_state(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;


function P_update_button2(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton_acf_complex, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_acf_real   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_acf_imag   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_acf_abs    , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_acf_ang    , 'BackgroundColor',backgrcolor2);
switch (udata.statebutton2)
    case 0
        set(handles.pushbutton_acf_complex, 'BackgroundColor',backgrcolor1);
    case 1
        set(handles.pushbutton_acf_real   , 'BackgroundColor',backgrcolor1);
    case 2
        set(handles.pushbutton_acf_imag   , 'BackgroundColor',backgrcolor1);
    case 3
        set(handles.pushbutton_acf_abs    , 'BackgroundColor',backgrcolor1);
    case 4
        set(handles.pushbutton_acf_ang    , 'BackgroundColor',backgrcolor1);         
end ;
P_update_plot_acf(hObject, eventdata, handles) ;
P_update_hold_state(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;


function P_update_button3(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
backgrcolor1 = [.7 .7 .7] ;
backgrcolor2 = get(handles.figure1,'Color') ;
set(handles.pushbutton_muster_complex, 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_real   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_imag   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_abs    , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_abs2   , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_ang    , 'BackgroundColor',backgrcolor2);
set(handles.pushbutton_muster_ang2   , 'BackgroundColor',backgrcolor2);
switch (udata.statebutton3)
    case 0
        set(handles.pushbutton_muster_complex, 'BackgroundColor',backgrcolor1);
    case 1
        set(handles.pushbutton_muster_real   , 'BackgroundColor',backgrcolor1);
    case 2
        set(handles.pushbutton_muster_imag   , 'BackgroundColor',backgrcolor1);
    case 3
        set(handles.pushbutton_muster_abs    , 'BackgroundColor',backgrcolor1);
    case 5
        set(handles.pushbutton_muster_abs2   , 'BackgroundColor',backgrcolor1);        
    case 4
        set(handles.pushbutton_muster_ang    , 'BackgroundColor',backgrcolor1);         
    case 6
        set(handles.pushbutton_muster_ang2   , 'BackgroundColor',backgrcolor1);    
end ;
P_update_plot_muster(hObject, eventdata, handles) ;
P_update_hold_state(hObject, eventdata, handles) ;
P_update_zoomrot_state(hObject, eventdata, handles) ;


function P_update_zoomrot_state(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if (udata.zoom==1)    zoom on     ;  else  zoom off     ;  end ;
if (udata.rotate==1)  rotate3d on ;  else  rotate3d off ;  end ;

function P_update_hold_state(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
if (udata.holdon==1)    hold on     ;  else  hold off     ;  end ;

function P_update_fading(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
if isfield(udata,'nu_max')
    
	x_steps     = udata.x_steps ;
	x_steps3D   = udata.x_steps3D ;
    x_stepshist = udata.x_stepshist ;

	x_range_acf      = 1/udata.nu_max * udata.acf_cycles ;
    x_range_ds       = udata.nu_max   * udata.ds_cycles  ;
    x_range_dens2    = udata.mp/2     * udata.dens_range ;    

    x_range_dens     = sqrt(x_range_dens2)  ;%x_range_dens    = sqrt(udata.mp/2) * 4 ;
    x_range_dens3D   = sqrt(x_range_dens2)  ;%x_range_dens3D  = sqrt(udata.mp/2) * 2.75 ;
    x_range_densphi  = pi ;
    
    if (udata.random_phase_on == 1)
        udata.ad_complex = sqrt(udata.md) * exp(j*rand(1,1)*2*pi) ;
    else
        udata.ad_complex = sqrt(udata.md) * exp(j*udata.ad_phase/180*pi) ;
    end ;
        
	if (udata.rayrice==0)
        x_range_dens2   = udata.mp/2  * 10 +  udata.md * 2   ;
        x_range_dens    = sqrt(x_range_dens2 )  ;
        x_range_dens3D  = sqrt(x_range_dens2 -  udata.md * .4)  ;
    end ;
    
	switch (udata.anasim)
	case 0 % simulative
        
        
%===========================================================================================
        udata.ds_sim_X       = (-1:2/udata.realisations:1) * udata.nu_max * udata.oversampling ; 
        udata.muster_sim_X   = (0:1/udata.realisations:1)  * udata.realisations /( 2*udata.nu_max * udata.oversampling ) ; 
        
        %DopplerSpectrum (Rayleighanteil)
        help_ds_i                   = find(abs(udata.ds_sim_X)<udata.nu_max*(1- 1/udata.realisations  * udata.oversampling )) ;
        udata.ds_sim_Z3D            = zeros(size(udata.ds_sim_X)) ;
        udata.ds_sim_Z3D(help_ds_i) = udata.mp./(  pi*udata.nu_max*sqrt(  1-(udata.ds_sim_X(help_ds_i)/udata.nu_max).^2  )  ) ;                       
        help_length       = length(udata.ds_sim_X) ;
        %help_muster_s     = (1/sqrt(2))*(randn(1,help_length)+j*randn(1,help_length)) .* sqrt(udata.ds_sim_Z3D); %/  sqrt(2*x_range_acf)  
        help_muster_s     = (1/sqrt(2))*(randn(1,help_length)+j*randn(1,help_length)) .* sqrt(udata.ds_sim_Z3D) ...
                                       * sqrt(2/udata.realisations * udata.nu_max * udata.oversampling) ;
        if (udata.rayrice==0)
            [temp_value ,pos ]  = min((udata.ds_sim_X - udata.nu_max*cos(udata.alpha/180*pi) ).^2) ;
            rice_comp           = udata.ad_complex ;% *sqrt( (2/udata.realisations * udata.nu_max * udata.oversampling )  ) ;
            help_muster_s(pos)  = help_muster_s(pos) + rice_comp ;
        end ;
        udata.muster_sim_Z3d    = ifft(fftshift(help_muster_s))*help_length ;%/sqrt(2*(udata.nu_max * udata.oversampling)) ;
        udata.muster_sim_Yx     = real(udata.muster_sim_Z3d) ;
        udata.muster_sim_Yy     = imag(udata.muster_sim_Z3d) ;
        udata.muster_sim_Yabs   = abs(udata.muster_sim_Z3d) ;
        udata.muster_sim_Yabs2  = abs(udata.muster_sim_Z3d).^2 ;        
        udata.muster_sim_Yang   = angle(udata.muster_sim_Z3d) ;       
        help_dx                 = 1 /( 2*udata.nu_max * udata.oversampling ) ;
        help_muster             = unwrap(angle(udata.muster_sim_Z3d))/(udata.nu_max*2*pi) ;
        udata.muster_sim_Yang2  = (help_muster(2:end)-help_muster(1:end-1))/help_dx ;
        udata.muster_sim_Xang2  = (udata.muster_sim_X(2:end)+udata.muster_sim_X(1:end-1))/2 ;
        %acf
        udata.acf_sim_X         = (-1:1/udata.realisations:1)  * udata.realisations /( 2*udata.nu_max * udata.oversampling ) ; 
        udata.acf_sim_Z3d       = xcorr(udata.muster_sim_Z3d)./([ (1:udata.realisations) udata.realisations+1 (udata.realisations:-1:1)  ]) ;
        udata.acf_sim_X         = udata.acf_sim_X  ((1:udata.realisations)+udata.realisations/2) ;
        udata.acf_sim_Z3d       = udata.acf_sim_Z3d((1:udata.realisations)+udata.realisations/2) ;
        udata.acf_sim_Yx        = real(udata.acf_sim_Z3d) ;
        udata.acf_sim_Yy        = imag(udata.acf_sim_Z3d) ;
        udata.acf_sim_Yabs      = abs(udata.acf_sim_Z3d) ;
        udata.acf_sim_Yang      = angle(udata.acf_sim_Z3d) ;  
        %ds
        udata.ds_sim_Z3D        = abs(help_muster_s).^2 / ( 2/udata.realisations * udata.nu_max * udata.oversampling) ;   
        %density
        limits_dens_sim         = max(abs(udata.muster_sim_Z3d)) ;
        udata.dens_sim_Xlin     = (-1:2/x_stepshist:1) * limits_dens_sim ;
        udata.dens_sim_Xabs     = (0:1/x_stepshist:1) * limits_dens_sim ;
        udata.dens_sim_Xlin2    = (0:1/x_stepshist:1) * limits_dens_sim^2 ;
        udata.dens_sim_Xang     = ((-1:2/x_stepshist:1)+1/x_stepshist)  *pi ;
        udata.dens_sim_X        = hist( real(udata.muster_sim_Z3d) , udata.dens_sim_Xlin) / ...
                                    ( length(udata.muster_sim_Z3d) * 2/x_stepshist * limits_dens_sim ) ;
        udata.dens_sim_Y        = hist( imag(udata.muster_sim_Z3d) , udata.dens_sim_Xlin) / ...
                                    ( length(udata.muster_sim_Z3d) * 2/x_stepshist * limits_dens_sim ) ;
        udata.dens_sim_abs      = hist( abs(udata.muster_sim_Z3d) , udata.dens_sim_Xabs) / ...
                                    ( length(udata.muster_sim_Z3d) * 1/x_stepshist * limits_dens_sim ) ;
        udata.dens_sim_abs2     = hist( abs(udata.muster_sim_Z3d).^2 , udata.dens_sim_Xlin2) / ...
                                    ( length(udata.muster_sim_Z3d) * 1/x_stepshist * limits_dens_sim^2 ) ;
        udata.dens_sim_ang      = hist( angle(udata.muster_sim_Z3d) , udata.dens_sim_Xang) / ...
                                    ( length(udata.muster_sim_Z3d) * 2/x_stepshist * pi) ;                                
        %animate
        udata.animatesave = 0 ;
%===========================================================================================



	case 1 % analytic
        udata.muster_X   =  (0:1/x_steps:2) * x_range_acf ;   
        udata.acf_X      = (-1:1/x_steps:1) * x_range_acf ;                
        udata.ds_X       = (-1:1/x_steps:1) * x_range_ds ;         
        udata.dens_Xlin  = (-1:1/x_steps:1) * x_range_dens ; 
        udata.dens_Xabs  =  (0:1/x_steps:1) * x_range_dens ; 
        udata.dens_Xabs2 =  (0:1/x_steps:1) * x_range_dens2 ;                 
        udata.dens_Xang  = (-1:1/x_steps:1) * x_range_densphi ; 
        udata.dens_Xlin3 = (-1:1/x_steps3D:1)* x_range_dens3D ;
        udata.dens_r3    = (0:1/x_steps3D:1)'  *ones(1,x_steps3D+1) * x_range_dens3D ;
        udata.dens_phi3  = ones(x_steps3D+1,1) *(0:1/x_steps3D:1)   * 2*pi ;
        udata.dens_X3D   = cos(udata.dens_phi3).*udata.dens_r3 ; 
        udata.dens_Y3D   = sin(udata.dens_phi3).*udata.dens_r3 ;        
        udata.dens_X3Dl  = (-1:1/x_steps3D:1)'  *ones(1,2*x_steps3D+1) * x_range_dens3D ;
        udata.dens_Y3Dl  = ones(2*x_steps3D+1,1) *(-1:1/x_steps3D:1)   * x_range_dens3D ;   
        sigma2           = udata.mp/2 ; 
        sigma            = sqrt(udata.mp/2) ;	
        %density function
        if (udata.mp >0)
            switch (udata.rayrice)
                case 0 %Rice
% Rice componente mit fester phase ===========================================================================                     
                    help_ad_real     = real(udata.ad_complex) ;
                    help_ad_imag     = imag(udata.ad_complex) ;
                    a_rice           =  abs(udata.ad_complex) ; 
                    udata.dens_Yx    = 1/sqrt((2*pi)*sigma2)*exp(-(udata.dens_Xlin-help_ad_real).^2/(2*sigma2)) ;
                    udata.dens_Yy    = 1/sqrt((2*pi)*sigma2)*exp(-(udata.dens_Xlin-help_ad_imag).^2/(2*sigma2)) ;
                    udata.dens_Yabs  = 2*udata.dens_Xabs/(2*sigma2).*exp(-(udata.dens_Xabs.^2+a_rice^2)/(2*sigma2)).*...
                                       besseli(0,2*(a_rice*udata.dens_Xabs/(2*sigma2))) ;
                    udata.dens_Yabs2 = 1/(2*sigma2).*exp(-(udata.dens_Xabs2+a_rice^2)/(2*sigma2)).*...
                                       besseli(0,2*(a_rice*sqrt(udata.dens_Xabs2)/(2*sigma2))) ;
                    udata.dens_Z3D   = (1/sqrt((2*pi)*sigma2)*exp(-((udata.dens_X3Dl-help_ad_real).^2)/(2*sigma2))).*...
                                       (1/sqrt((2*pi)*sigma2)*exp(-((udata.dens_Y3Dl-help_ad_imag).^2)/(2*sigma2))) ;     

                    help_r3          = (0:1/x_steps3D:1) * x_range_dens3D ;
                    help_phi3        = (-1:1/x_steps:1)   * pi ;
                    help_densX3D     = help_r3'*cos(help_phi3) ;
                    help_densY3D     = help_r3'*sin(help_phi3) ;
                    help_densZ3D     = (1/sqrt((2*pi)*sigma2)*exp(-((help_densX3D-help_ad_real).^2)/(2*sigma2))).*...
                                       (1/sqrt((2*pi)*sigma2)*exp(-((help_densY3D-help_ad_imag).^2)/(2*sigma2))) ;                    
                    
                    udata.dens_Yang  =  help_r3 * help_densZ3D  * (x_range_dens3D/x_steps3D) ;
                    normal_factor    = sum(udata.dens_Yang) * 2*pi /(2*x_steps) ;
                    udata.dens_Yang  = udata.dens_Yang/ normal_factor ;

% Rice componente mit zufälliger phase ===========================================================================                                   
%                     a_rice = sqrt(udata.md) ; 
%                     help_densr3D     = sqrt((udata.dens_Xlin3.^2)'*ones(size(udata.dens_Xlin))...
%                                             +ones(size(udata.dens_Xlin3))'*(udata.dens_Xlin.^2))  ; 
%                     help_densZ3D     = 1/(2*sigma2*pi).*exp(-(help_densr3D.^2+a_rice^2)/(2*sigma2)).*...
%                                        besseli(0,2*(a_rice*help_densr3D/(2*sigma2))) ;   
%                     udata.dens_Yx    = sum(help_densZ3D)* 1/x_steps3D * x_range_dens3D ;
%                     udata.dens_Yy    = udata.dens_Yx ;
%                     udata.dens_Yabs  = 2*udata.dens_Xabs/(2*sigma2).*exp(-(udata.dens_Xabs.^2+a_rice^2)/(2*sigma2)).*...
%                                        besseli(0,2*(a_rice*udata.dens_Xabs/(2*sigma2))) ;
%                     udata.dens_Yabs2 = 1/(2*sigma2).*exp(-(udata.dens_Xabs2+a_rice^2)/(2*sigma2)).*...
%                                        besseli(0,2*(a_rice*sqrt(udata.dens_Xabs2)/(2*sigma2))) ;
%                     udata.dens_Yang  = 1/(2*pi)*ones(size((-1:1/x_steps:1) * x_range_densphi)) ;
%                     udata.dens_Z3D   = 1/(2*sigma2*pi).*exp(-(udata.dens_r3.^2+a_rice^2)/(2*sigma2)).*...
%                                        besseli(0,2*(a_rice*udata.dens_r3/(2*sigma2))) ;                           
                case 1 %Rayleigh
                    udata.dens_Yx    = 1/sqrt((2*pi)*sigma2)*exp(-udata.dens_Xlin.^2/(2*sigma2)) ;
                    udata.dens_Yy    = 1/sqrt((2*pi)*sigma2)*exp(-udata.dens_Xlin.^2/(2*sigma2)) ;
                    udata.dens_Yabs  = 2*udata.dens_Xabs/(2*sigma2).*exp(-udata.dens_Xabs.^2/(2*sigma2)) ;
                    udata.dens_Yabs2 = 1/(2*sigma2).*exp(-udata.dens_Xabs2/(2*sigma2)) ;
                    udata.dens_Yang  = 1/(2*pi)*ones(size((-1:1/x_steps:1) * x_range_densphi)) ;
                    udata.dens_Z3D   = (1/sqrt((2*pi)*sigma2)*exp(-(udata.dens_X3D.^2)/(2*sigma2))).*...
                                       (1/sqrt((2*pi)*sigma2)*exp(-(udata.dens_Y3D.^2)/(2*sigma2))) ;           
            end ;
        end ;
        %DopplerSpectrum (Rayleighanteil)
        help_ds_i               = find(abs(udata.ds_X)<udata.nu_max) ;
        udata.ds_Z3D            = zeros(size(udata.ds_X)) ;
        udata.ds_Z3D(help_ds_i) = udata.mp./(  pi*udata.nu_max*sqrt(  1-(udata.ds_X(help_ds_i)/udata.nu_max).^2  )  ) ;                       
        %acf
        help_range_nu = x_steps/(2*x_range_acf) ; % muss größer als nu_max sein
        help_acf_NU   = (-1:1/x_steps:1)*help_range_nu ;
        help_acf_NU1  = (0:1/x_steps:1) *help_range_nu ;
        help_i        = find(abs(help_acf_NU1)<(udata.nu_max-help_range_nu/x_steps/2)) ;
        % find(abs(udata.ds_sim_X)<udata.nu_max*(1- 1/udata.realisations  * udata.oversampling )) ;
        help_ds       = udata.mp./(  pi*udata.nu_max*sqrt(  1-(help_acf_NU1(help_i)/udata.nu_max).^2  )  ) ;   

        help_length   = length(help_acf_NU) ;
        help_ds_shift = zeros(1,help_length) ;
        help_ds_shift(help_i) = help_ds ;
        help_i(1)     = [] ;
        help_ds_shift(help_length-help_i+2) = help_ds(2:end) ;  
        if (udata.mp == 0)
            help_correctionfactor = 1 ;
        else
            help_correctionfactor = udata.mp/(sum(help_ds_shift)/(2*x_range_acf)) ;
        end ;
        help_ds_shift = help_ds_shift * help_correctionfactor ; % immer nur Rayleigh-Anteil ;
        
        ds_shift_rayrice = help_ds_shift ;                      % Spectrum mit Rice- und Rayleigh-Anteil ;
        if (udata.rayrice==0)
            pos = round(udata.nu_max*cos(udata.alpha/180*pi) * (2*x_range_acf)) +1 ;
            delta_size = udata.md * (2*x_range_acf) ;
            if (pos<1) pos = help_length+pos ; end ;
            ds_shift_rayrice(pos) = ds_shift_rayrice(pos) + delta_size ;
        end ;
        udata.acf_Z3d  = fftshift(ifft(ds_shift_rayrice)*help_length) /(2*x_range_acf)  ;
        udata.acf_Yx   = real(udata.acf_Z3d) ;
        udata.acf_Yy   = imag(udata.acf_Z3d) ;
        udata.acf_Yabs = abs(udata.acf_Z3d) ;
        udata.acf_Yang = angle(udata.acf_Z3d) ;   
        %muster
        help_muster_s     = (1/sqrt(2))*(randn(1,help_length)+j*randn(1,help_length)) .* sqrt(help_ds_shift); %/  sqrt(2*x_range_acf)  
        if (udata.rayrice==0)
            pos = round(udata.nu_max*cos(udata.alpha/180*pi) * (2*x_range_acf)) +1 ;
            if (pos<1) pos = help_length+pos ; end ;
            rice_comp = udata.ad_complex *sqrt( (2*x_range_acf)  ) ;
            help_muster_s(pos) = help_muster_s(pos) + rice_comp ;
        end ;
        udata.muster_Z3d  = (ifft(help_muster_s)*help_length) /sqrt(2*x_range_acf) ;         %mean(abs(udata.muster_Z3d).^2) 
        udata.muster_Yx   = real(udata.muster_Z3d) ;
        udata.muster_Yy   = imag(udata.muster_Z3d) ;
        udata.muster_Yabs = abs(udata.muster_Z3d) ;
        udata.muster_Yabs2= abs(udata.muster_Z3d).^2 ;        
        udata.muster_Yang = angle(udata.muster_Z3d) ;     
        help_dx             = 1/x_steps * x_range_acf ;
        help_muster         = unwrap(angle(udata.muster_Z3d))/(udata.nu_max*2*pi) ;
        udata.muster_Yang2  = (help_muster(2:end)-help_muster(1:end-1))/help_dx ;
        udata.muster_Xang2  = (udata.muster_X(2:end)+udata.muster_X(1:end-1))/2 ;        
        %animate
        udata.animatesave = 0 ;
end ;
    
end ;
setappdata(handles.figure1,'udata',udata) ;
if ((udata.mp ==0)&(udata.md ==0))|((udata.mp ==0)&(udata.rayrice==1))
    errordlg('You must at least one positive power value','Bad Input','modal') ;
    toogle_red_green(hObject, eventdata, handles, 1)  ;   
else 
	P_update_plot_dens(hObject, eventdata, handles) ;
	P_update_plot_ds(hObject, eventdata, handles)   ;
	P_update_plot_acf(hObject, eventdata, handles) ;
	P_update_plot_muster(hObject, eventdata, handles) ;
    P_update_plot_animate(hObject, eventdata, handles) ;
	toogle_red_green(hObject, eventdata, handles, 0)  ;
    P_update_zoomrot_state(hObject, eventdata, handles) ;
    toogle_hold_state(hObject, eventdata, handles, 0) ;
end ;

function P_update_plot_dens(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes1) ;
switch (udata.anasim)
case 0 % simulative
        limits_dens_sim         = max(abs(udata.dens_sim_Xlin)) ;
		switch (udata.statebutton1)
            case 0
                %plot(udata.dens_sim_Xlin, udata.dens_sim_X ,'LineWidth',2,'Color','k') ;
                handle1 = bar(udata.dens_sim_Xlin, udata.dens_sim_X,1) ;
                set(handle1,'FaceColor',[1 1 1]*0) ;                
                ylim([0 max(udata.dens_sim_X)*1.2]) ;
                xlim([-1 1]*max(udata.dens_sim_Xlin)) ;
                grid on ;
                xlabel('h_I') ; title('f_{h_I}(h_I)') ;
            case 1
                %plot(udata.dens_sim_Xlin, udata.dens_sim_Y ,'LineWidth',2,'Color','k') ;
                handle1 = bar(udata.dens_sim_Xlin, udata.dens_sim_Y,1) ;
                set(handle1,'FaceColor',[1 1 1]*0) ;                
                ylim([0 max(udata.dens_sim_Y)*1.2]) ;
                xlim([-1 1]*max(udata.dens_sim_Xlin)) ;
                grid on ;
                xlabel('h_Q') ; title('f_{h_Q}(h_Q)') ;
            case 2
                %plot(udata.dens_sim_Xabs, udata.dens_sim_abs ,'LineWidth',2,'Color','k') ;
                handle1 = bar(udata.dens_sim_Xabs, udata.dens_sim_abs,1) ;
                set(handle1,'FaceColor',[1 1 1]*0) ;               
                ylim([0 max(udata.dens_sim_abs)*1.2]) ;
                xlim([0 1]*max(udata.dens_sim_Xabs)) ;
                grid on ;
                xlabel('a') ; title('f_{a}(a)') ;
            case 3
                %plot(udata.dens_sim_Xlin2, udata.dens_sim_abs2 ,'LineWidth',2,'Color','k') ;
                handle1 = bar(udata.dens_sim_Xlin2, udata.dens_sim_abs2,1) ;
                set(handle1,'FaceColor',[1 1 1]*0) ;                
                ylim([0 max(udata.dens_sim_abs2)*1.2]) ;
                xlim([0 1]*max(udata.dens_sim_Xlin2)) ;
                grid on ;
                xlabel('p') ; title('f_{p}(p)') ;
            case 4
                %plot(udata.dens_sim_Xang, udata.dens_sim_ang ,'LineWidth',2,'Color','k') ;
                handle1 = bar(udata.dens_sim_Xang, udata.dens_sim_ang,1) ;
                set(handle1,'FaceColor',[1 1 1]*0) ;                
                grid on ;
                xlabel('\phi') ; title('f_{\phi}(\phi)') ;    
            case 5 
                plot([0 1;0 1]',[0 1;1 0]','k') ; xlim([0 1]) ; ylim([0 1]) ; xlabel('') ; title('') ; 
                
        end ;
       
case 1 % analytic 
		if (udata.mp >0)
			switch (udata.statebutton1)
                case 0
                    plot(udata.dens_Xlin, udata.dens_Yx ,'LineWidth',2,'Color','k') ;
                    ylim([0 max(udata.dens_Yx)*1.2]) ;
                    xlim([-1 1]*max(udata.dens_Xlin)) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('h_I') ; title('f_{h_I}(h_I)') ;
                case 1
                    plot(udata.dens_Xlin, udata.dens_Yy ,'LineWidth',2,'Color','k') ;
                    ylim([0 max(udata.dens_Yy)*1.2]) ;  
                    xlim([-1 1]*max(udata.dens_Xlin)) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('h_Q') ; title('f_{h_Q}(h_Q)') ;
                case 2
                    plot(udata.dens_Xabs, udata.dens_Yabs ,'LineWidth',2,'Color','k') ;
                    ylim([0 max(udata.dens_Yabs)*1.2]) ; 
                    xlim([0 1]*max(udata.dens_Xabs)) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('a') ; title('f_{a}(a)') ;
                case 3
                    plot(udata.dens_Xabs2, udata.dens_Yabs2 ,'LineWidth',2,'Color','k') ;
                    ylim([0 max(udata.dens_Yabs2)*1.2]) ;  
                    xlim([0 1]*max(udata.dens_Xabs2)) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('p') ; title('f_{p}(p)') ;
                case 4
                    plot(udata.dens_Xang, udata.dens_Yang ,'LineWidth',2,'Color','k') ;
                    ylim([0 max(udata.dens_Yang)*1.2]) ;
                    xlim([-1 1]*max(udata.dens_Xang)*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('\phi') ; title('f_{\phi}(\phi)') ;
                case 5
                    if (udata.rayrice == 1)
                        surf(udata.dens_X3D, udata.dens_Y3D, udata.dens_Z3D,...
                            'FaceColor','interp','EdgeColor','none') ;      
                    else
                        surf(udata.dens_X3Dl, udata.dens_Y3Dl, udata.dens_Z3D,...
                            'FaceColor','interp','EdgeColor','none') ;                   
                    end ;
                    %rotate3d on ; 
                    xlabel('h_I') ; ylabel('h_Q') ; title('f_{z}(z), z=h_I+j\cdoth_Q') ;
                    zlim([0 max(udata.dens_Z3D(:))*1.2]) ;  
                    xlim([-1 1]*max(udata.dens_X3D(:))) ; ylim([-1 1]*max(udata.dens_Y3D(:))) ;   
			end ;
		elseif (udata.rayrice == 0)
		%%% Rice componente mit zufälliger phase ===========================================================================   
		% 	switch (udata.statebutton1)
		%         case 0
		% 			handle1 = stem(-sqrt(udata.md),.5,'^','fill') ; washold = ishold ; hold on ;
		% 			handle2 = stem(sqrt(udata.md),.5,'^','fill') ;  if ~washold hold off ; end ;
		% 			set(handle1(2),'LineWidth',2,'Color','k') ;
		% 			set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		% 			set(handle2(2),'LineWidth',2,'Color','k') ;
		% 			set(handle2(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		%             ylim([0 .5*1.2]) ; xlim([-1 1]*sqrt(udata.md)*1.2) ;
		%             %zoom on ; 
		%             grid on ;
		%             xlabel('h_I') ; title('f_{h_I}(h_I)') ;
		%         case 1
		% 			handle1 = stem(-sqrt(udata.md),.5,'^','fill') ; washold = ishold ; hold on ;
		% 			handle2 = stem(sqrt(udata.md),.5,'^','fill') ;  if ~washold hold off ; end ;
		% 			set(handle1(2),'LineWidth',2,'Color','k') ;
		% 			set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		% 			set(handle2(2),'LineWidth',2,'Color','k') ;
		% 			set(handle2(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		%             ylim([0 .5*1.2]) ; xlim([-1 1]*sqrt(udata.md)*1.2) ;
		%             %zoom on ; 
		%             grid on ;
		%             xlabel('h_Q') ; title('f_{h_Q}(h_Q)') ;
		%         case 2
		% 			handle1 = stem(sqrt(udata.md),1,'^','fill') ; 
		% 			set(handle1(2),'LineWidth',2,'Color','k') ;
		% 			set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		%             ylim([0 1*1.2]) ; xlim([0 1]*sqrt(udata.md)*1.2) ;
		%             %zoom on ; 
		%             grid on ;
		%             xlabel('a') ; title('f_{a}(a)') ;
		%         case 3
		% 			handle1 = stem(udata.md,1,'^','fill') ; 
		% 			set(handle1(2),'LineWidth',2,'Color','k') ;
		% 			set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
		%             ylim([0 1*1.2]) ; xlim([0 1]*udata.md*1.2) ;
		%             %zoom on ; 
		%             grid on ;
		%             xlabel('p') ; title('f_{p}(p)') ;
		%         case 4
		%             plot(udata.dens_Xang, udata.dens_Yang ,'LineWidth',2,'Color','k') ;
		%             ylim([0 max(udata.dens_Yang)*1.2]) ; 
		%             %zoom on ; 
		%             grid on ;
		%             xlabel('\phi') ; title('f_{\phi}(\phi)') ;
		%         case 5                                            
		% 			phi    = udata.dens_Xang(1:10:end) ;
		% 			X      = (1+.0001*(-1:1)')*sqrt(udata.md)*cos(phi) ;
		% 			Y      = (1+.0001*(-1:1)')*sqrt(udata.md)*sin(phi) ;
		% 			Z      = (1+.0001*(-1:1)')*ones(size(phi))*1/(2*pi*sqrt(udata.md)) ; Z(1,:) = 0 ; Z(3,:) = 0 ;
		% 			handlex9 = surf(Y,X,Z) ;      
		%             %rotate3d on ; 
		%             xlabel('h_I') ; ylabel('h_Q') ; title('f_{z}(z), z=h_I+j\cdoth_Q') ;
		%             zlim([0 max(Z(:))*1.2]) ;  
		%             xlim([-1 1]*sqrt(udata.md)*1.2) ; ylim([-1 1]*sqrt(udata.md)*1.2) ;   
		% 	end ;    
			switch (udata.statebutton1)
                case 0
					handle1 = stem(real(udata.ad_complex),1,'^','fill') ; 
% 					set(handle1(2),'LineWidth',2,'Color','k') ;
% 					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
                    set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
                    ylim([0 1.2]) ; xlim([-1 1]*sqrt(udata.md)*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('h_I') ; title('f_{h_I}(h_I)') ;
                case 1
					handle1 = stem(imag(udata.ad_complex),1,'^','fill') ; 
% 					set(handle1(2),'LineWidth',2,'Color','k') ;
% 					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;  
                    set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;  
                    ylim([0 1.2]) ; xlim([-1 1]*sqrt(udata.md)*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('h_Q') ; title('f_{h_Q}(h_Q)') ;
                case 2
					handle1 = stem(abs(udata.ad_complex),1,'^','fill') ; 
%					set(handle1(2),'LineWidth',2,'Color','k') ;
%					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;                     
                    ylim([0 1.2]) ; xlim([0 1]*sqrt(udata.md)*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('a') ; title('f_{a}(a)') ;
                case 3
					handle1 = stem(udata.md,1,'^','fill') ; 
%					set(handle1(2),'LineWidth',2,'Color','k') ;
%					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ; 
                    ylim([0 1.2]) ; xlim([0 1]*udata.md*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('p') ; title('f_{p}(p)') ;
                case 4
					handle1 = stem(angle(udata.ad_complex),1,'^','fill') ; 
%					set(handle1(2),'LineWidth',2,'Color','k') ;
%					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;
					set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;                    
                    ylim([0 1.2]) ; xlim([-1 1]*max(udata.dens_Xang)*1.2) ;
                    %zoom on ; 
                    grid on ;
                    xlabel('\phi') ; title('f_{\phi}(\phi)') ;
                case 5           
					handle1 = stem3(real(udata.ad_complex),imag(udata.ad_complex),1,'fill' ) ;
                    zlim([0 1.2]) ; xlim([-1 1]*sqrt(udata.md)*1.2) ; ylim([-1 1]*sqrt(udata.md)*1.2)
%					set(handle1(1),'LineWidth',2,'Color','k') ;
%					set(handle1(2),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;                   
                    set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;                          
                    %rotate3d on ; 
                    xlabel('h_I') ; ylabel('h_Q') ; title('f_{z}(z), z=h_I+j\cdoth_Q') ;
			end ;      
		else
                    plot([0 1;0 1]',[0 1;1 0]','k') ; xlim([0 1]) ; ylim([0 1]) ; xlabel('') ; title('') ;
		end ;
end ;
set(handles.axes1,'GridLineStyle',udata.gridstyle) ;


function P_update_plot_ds(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes4) ;
switch (udata.anasim)
case 0 % simulative
	plot(udata.ds_sim_X,udata.ds_sim_Z3D,'LineWidth',2,'Color','k') ; 
	max_sim_ds_Z3D = max(udata.ds_sim_Z3D) ; 
    ylim([0 max_sim_ds_Z3D*1.2]) ;  
	xlim([-1 1]*max(abs(udata.ds_sim_X))) ;
case 1 % analytic
	plot(udata.ds_X,udata.ds_Z3D,'LineWidth',2,'Color','k') ; washold = ishold ; hold on ;
	max_ds_Z3D = max(udata.ds_Z3D) ; 
	if (udata.rayrice==0)
        if udata.md == 0
            norm_konst = 1 ;
        else
            norm_konst = 10^ceil(log10(udata.md/max_ds_Z3D)) ;
        end ;
        if (max_ds_Z3D==0)
            norm_konst = 1 ;
            max_ds_Z3D = udata.md ;
        end ;
		handle1 = stem( udata.nu_max*cos(udata.alpha/180*pi),udata.md/norm_konst,'^','fill') ; 
%		set(handle1(2),'LineWidth',2,'Color','k') ; 
%		set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;     
		set(handle1(1),'LineWidth',2,'Color','k','Marker','^','MarkerFaceColor','k','Markersize',8) ;        
		handle2    = text(udata.nu_max*cos(udata.alpha/180*pi),udata.md/norm_konst+max_ds_Z3D*.05,strcat(['x' num2str(norm_konst)])) ;            
		if ~washold hold off ; end ;
        set(handle2,'HorizontalAlignment','left','VerticalAlignment','bottom','FontSize',10) ;    
	end ;
	ylim([0 max_ds_Z3D*1.2]) ;  
	xlim([-1 1]*max(abs(udata.ds_X))) ;
end ;	
%zoom on ; 
grid on ;
xlabel('\nu [Hz]') ; title('\rho_S(\nu)') ;
set(handles.axes4,'GridLineStyle',udata.gridstyle) ;


function P_update_plot_acf(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes2) ;
switch (udata.anasim)
case 0 % simulative
	abslimit = max(abs(udata.acf_sim_Z3d)) ;
	switch (udata.statebutton2)
        case 0
            plot3(udata.acf_sim_X,  imag(udata.acf_sim_Z3d) ,real(udata.acf_sim_Z3d),'LineWidth',2,'Color','k') ;
            xlim([-1 1]* max(udata.acf_sim_X)) ; ylim([-1 1]*abslimit*1.2) ; zlim([-1 1]*abslimit*1.2) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('\rho_h(\Deltat)') ; ylabel('Im') ; zlabel('Re') ;
        case 1
            plot(udata.acf_sim_X, udata.acf_sim_Yx ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_sim_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('Re\{\rho_h(\Deltat)\}') ;
        case 2
            plot(udata.acf_sim_X, udata.acf_sim_Yy ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_sim_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('Im\{\rho_h(\Deltat)\}') ;
        case 3
            plot(udata.acf_sim_X, udata.acf_sim_Yabs ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[0 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_sim_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('|\rho_h(\Deltat)|') ;
        case 4
            plot(udata.acf_sim_X, (udata.acf_sim_Yang) ,'LineWidth',2,'Color','k') ;
            %ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_sim_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('ang\{\rho_h(\Deltat)\}') ;
	end ;  
case 1 % analytic
	abslimit = max(abs(udata.acf_Z3d)) ;
	switch (udata.statebutton2)
        case 0
            plot3(udata.acf_X,  imag(udata.acf_Z3d) ,real(udata.acf_Z3d),'LineWidth',2,'Color','k') ;
            xlim([-1 1]* max(udata.acf_X)) ; ylim([-1 1]*abslimit*1.2) ; zlim([-1 1]*abslimit*1.2) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('\rho_h(\Deltat)') ; ylabel('Im') ; zlabel('Re') ;
        case 1
            plot(udata.acf_X, udata.acf_Yx ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('Re\{\rho_h(\Deltat)\}') ;
        case 2
            plot(udata.acf_X, udata.acf_Yy ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('Im\{\rho_h(\Deltat)\}') ;
        case 3
            plot(udata.acf_X, udata.acf_Yabs ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[0 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('|\rho_h(\Deltat)|') ;
        case 4
            plot(udata.acf_X, (udata.acf_Yang) ,'LineWidth',2,'Color','k') ;
            %ylim(abslimit*[-1 1]*1.2) ;  
            xlim([-1 1]*max(udata.acf_X)) ;
            grid on ;
            xlabel('\Deltat [s]') ; title('ang\{\rho_h(\Deltat)\}') ;
	end ;  
end ;
set(handles.axes2,'GridLineStyle',udata.gridstyle) ;    





function P_update_plot_muster(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
axes(handles.axes3) ;
switch (udata.anasim)
case 0 % simulative
	abslimit = max(abs(udata.muster_sim_Z3d)) ;
	switch (udata.statebutton3)
        case 0
            plot3(udata.muster_sim_X,  imag(udata.muster_sim_Z3d) ,real(udata.muster_sim_Z3d),'LineWidth',2,'Color','k') ;
            xlim([0 1]* max(udata.muster_sim_X)) ; ylim([-1 1]*abslimit*1.2) ; zlim([-1 1]*abslimit*1.2) ;
            grid on ;
            xlabel('t [s]') ; title('h(t)') ; ylabel('Im') ; zlabel('Re') ;     
        case 1
            plot(udata.muster_sim_X, udata.muster_sim_Yx ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ; title('Re\{h(t)\}') ;
        case 2
            plot(udata.muster_sim_X, udata.muster_sim_Yy ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ; title('Im\{h(t)\}') ;
        case 3
            plot(udata.muster_sim_X, udata.muster_sim_Yabs ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[0 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ; title('|h(t)|') ;
        case 5
            if (udata.logstate3 == 0)
                plot(udata.muster_sim_X, udata.muster_sim_Yabs2 ,'LineWidth',2,'Color','k') ;
                ylim(abslimit.^2*[0 1]*1.2) ;
            else
                semilogy(udata.muster_sim_X, udata.muster_sim_Yabs2 ,'LineWidth',2,'Color','k') ;
                ylim([min(udata.muster_sim_Yabs2(udata.muster_sim_Yabs2>0)) max(udata.muster_sim_Yabs2(udata.muster_sim_Yabs2>0))]) ; 
            end ;
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ;   title('|h(t)|^2') ;          
        case 4
            plot(udata.muster_sim_X, unwrap(udata.muster_sim_Yang) ,'LineWidth',2,'Color','k') ;
            %ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ; title('ang\{h(t)\} [rad]') ;    
        case 6
            plot(udata.muster_sim_Xang2, udata.muster_sim_Yang2 ,'LineWidth',2,'Color','k') ;
            ylim([-1 1]*5) ;  
            xlim([0 1]*max(udata.muster_sim_X)) ;
            grid on ;
            xlabel('t [s]') ; %title('d/dt ang\{h(t)\} [rad/s]') ;                 
            title('d/dt(ang\{h(t)\}) /\nu_{max}') ;        
    end ;
case 1 % analytic
	abslimit = max(abs(udata.muster_Z3d)) ;
	switch (udata.statebutton3)
        case 0
            plot3(udata.muster_X,  imag(udata.muster_Z3d) ,real(udata.muster_Z3d),'LineWidth',2,'Color','k') ;
            xlim([0 1]* max(udata.muster_X)) ; ylim([-1 1]*abslimit*1.2) ; zlim([-1 1]*abslimit*1.2) ;
            grid on ;
            xlabel('t [s]') ; title('h(t)') ; ylabel('Im') ; zlabel('Re') ;
        case 1
            plot(udata.muster_X, udata.muster_Yx ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ; title('Re\{h(t)\}') ;
        case 2
            plot(udata.muster_X, udata.muster_Yy ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ; title('Im\{h(t)\}') ;
        case 3
            plot(udata.muster_X, udata.muster_Yabs ,'LineWidth',2,'Color','k') ;
            ylim(abslimit*[0 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ; title('|h(t)|') ;
        case 5
            if (udata.logstate3 == 0)
                plot(udata.muster_X, udata.muster_Yabs2 ,'LineWidth',2,'Color','k') ;
                ylim(abslimit.^2*[0 1]*1.2) ;
            else
                semilogy(udata.muster_X, udata.muster_Yabs2 ,'LineWidth',2,'Color','k') ;
                ylim([min(udata.muster_Yabs2(udata.muster_Yabs2>0)) max(udata.muster_Yabs2(udata.muster_Yabs2>0))]) ; 
            end ;
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ;   title('|h(t)|^2') ;          
        case 4
            plot(udata.muster_X, unwrap(udata.muster_Yang) ,'LineWidth',2,'Color','k') ;
            %ylim(abslimit*[-1 1]*1.2) ;  
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ; title('ang\{h(t)\} [rad]') ;
        case 6
            plot(udata.muster_Xang2, udata.muster_Yang2 ,'LineWidth',2,'Color','k') ;
            ylim([-1 1]*5) ; 
            xlim([0 1]*max(udata.muster_X)) ;
            grid on ;
            xlabel('t [s]') ; %title('d/dt ang\{h(t)\} [rad/s]') ;                 
            title('d/dt(ang\{h(t)\}) /\nu_{max}') ;                 
	end ;    
    %plot([0 1;0 1]',[0 1;1 0]','k') ; xlim([0 1]) ; ylim([0 1]) ; xlabel('') ; title('') ;  
end ;
set(handles.axes3,'GridLineStyle',udata.gridstyle) ;


% --- Executes on button press in checkbox_zoom.
function checkbox_zoom_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox_zoom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of checkbox_zoom
udata = getappdata(handles.figure1,'udata') ;
%axes(handles.axes1) ;
if (udata.zoom==1)
    udata.zoom = 0 ;
    zoom off ;
	set(handles.checkbox_zoom, 'Value', 0);
else
    udata.zoom   = 1 ;
    udata.rotate = 0 ;
    rotate3d off ;
    zoom on ;
	set(handles.checkbox_zoom, 'Value'  , 1);
	set(handles.checkbox_rotate, 'Value', 0);    
end ;
setappdata(handles.figure1,'udata',udata) ;


% --- Executes on button press in checkbox_rotate.
function checkbox_rotate_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox_rotate (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of checkbox_rotate
udata = getappdata(handles.figure1,'udata') ;
%axes(handles.axes1) ;
if (udata.rotate==1)
    udata.rotate = 0 ;
    rotate3d off ;
	set(handles.checkbox_rotate, 'Value', 0);
else
    udata.zoom   = 0 ;
    udata.rotate = 1 ;
    zoom off ;    
    rotate3d on ;
	set(handles.checkbox_zoom, 'Value'  , 0);
	set(handles.checkbox_rotate, 'Value', 1);    
end ;
setappdata(handles.figure1,'udata',udata) ;

% --- Executes on button press in checkbox_hold.
function checkbox_hold_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox_hold (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Hint: get(hObject,'Value') returns toggle state of checkbox_hold
udata = getappdata(handles.figure1,'udata') ;
if (udata.holdon==0)
    toogle_hold_state(hObject, eventdata, handles, 1) ;
else
    toogle_hold_state(hObject, eventdata, handles, 0) ;
end ;

function toogle_hold_state(hObject, eventdata, handles, on) 
udata = getappdata(handles.figure1,'udata') ;
if (on==0)
    udata.holdon = 0 ;
    set(handles.checkbox_hold, 'Value', 0);
    set(handles.axes1, 'NextPlot', 'replace') ; 
    set(handles.axes2, 'NextPlot', 'replace') ; 
    set(handles.axes3, 'NextPlot', 'replace') ; 
    set(handles.axes4, 'NextPlot', 'replace') ;
else
    udata.holdon = 1 ;
    set(handles.checkbox_hold, 'Value', 1);
    set(handles.axes1, 'NextPlot', 'add') ;    P_set_lines_gray(handles.axes1) ;
    set(handles.axes2, 'NextPlot', 'add') ;    P_set_lines_gray(handles.axes2) ;
    set(handles.axes3, 'NextPlot', 'add') ;    P_set_lines_gray(handles.axes3) ;
    set(handles.axes4, 'NextPlot', 'add') ;    P_set_lines_gray(handles.axes4) ;
end ;
setappdata(handles.figure1,'udata',udata) ;


function P_set_lines_gray(axes_x)
help_child = get(axes_x,'Children') ;
if (length(help_child)>0)
    for i = 1:length(help_child)
        help_x = help_child(i) ;
        if isprop(help_x,'Color')            set(help_x,'Color',[1 1 1]*.7) ; end ;
        if isprop(help_x,'MarkerFaceColor')  set(help_x,'MarkerFaceColor',[1 1 1]*.7) ;       end ;
        if isprop(help_x,'FaceColor' )       set(help_x,'FaceColor',[1 1 1]*.7) ;   end ; 
        if (isprop(help_x,'EdgeColor' ) & (~strcmp(get(help_x,'Type'),'text')))      set(help_x,'EdgeColor',[1 1 1]*.7) ;   end ;
    end ;
end ;


function toogle_red_green(hObject, eventdata, handles, red) 
if (red==1)
    set(handles.pushbutton_update    ,'BackgroundColor',[255 155 155]/256); %  [185 233 177]/256 grün  [255 155 155]/256 rot    
else    
    set(handles.pushbutton_update    ,'BackgroundColor',[185 233 177]/256); %  [185 233 177]/256 grün  [255 155 155]/256 rot
end ;


% --- Executes during object creation, after setting all properties.
function value_oversampling_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_oversampling (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end


% --- Executes during object creation, after setting all properties.
function value_phase_CreateFcn(hObject, eventdata, handles)
% hObject    handle to value_phase (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end


% % --- Executes on button press in pushbutton24.
% function pushbutton24_Callback(hObject, eventdata, handles)
% % hObject    handle to pushbutton24 (see GCBO)
% % eventdata  reserved - to be defined in a future version of MATLAB
% % handles    structure with handles and user data (see GUIDATA)
% 



