function varargout = GUI4(varargin)
% GUI4 M-file for GUI4.fig
%      GUI4, by itself, creates a new GUI4 or raises the existing
%      singleton*.
%
%      H = GUI4 returns the handle to a new GUI4 or the handle to
%      the existing singleton*.
%
%      GUI4('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI4.M with the given input arguments.
%
%      GUI4('Property','Value',...) creates a new GUI4 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI4_OpeningFunction gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI4_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI4

% Last Modified by GUIDE v2.5 17-Dec-2004 14:06:35

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI4_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI4_OutputFcn, ...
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


% --- Executes just before GUI4 is made visible.
function GUI4_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI4 (see VARARGIN)

% Choose default command line output for GUI4
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ;

axes(handles.axes5) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;

set(handles.text1,       'String', 'outage probability for ');
set(handles.text22,    'FontName', 'Symbol',     'String', 'L <','HorizontalAlignment','right');
set(handles.text4,     'FontName', 'Symbol',     'String', 'm','HorizontalAlignment','center');
set(handles.text5,     'FontName', 'Symbol',     'String', 's','HorizontalAlignment','center');
set(handles.text6,     'FontName', 'Symbol',     'String', 'm','HorizontalAlignment','center');
set(handles.text7,     'FontName', 'Symbol',     'String', 's','HorizontalAlignment','center');
set(handles.text18,     'FontName', 'Symbol',     'String', 'm','HorizontalAlignment','center');
set(handles.text19,     'FontName', 'Symbol',     'String', 's','HorizontalAlignment','center');
set(handles.text11,      'String', 'dB');
set(handles.text12,      'String', 'dB');
set(handles.text13,      'String', 'dB');
set(handles.text14,      'String', 'dB');
set(handles.text17,      'String', 'dB');
set(handles.text20,      'String', 'dB');
set(handles.text21,      'String', 'dB');
set(handles.text16,      'String', 'representation');
set(handles.edit2,       'String', '0.00');
set(handles.edit3,       'String', '6.00');
set(handles.edit4,       'String', '0.00');
set(handles.edit5,       'String', '6.00');
set(handles.edit6,       'String', '0.00');
set(handles.edit7,       'String', '6.00');
set(handles.edit1,       'String', '0.00'); %L
set(handles.radiobutton3,'String', 'logarithmic scale [dB]') ;
set(handles.radiobutton4,'String', 'linear scale') ;

udata.sigma1 = 6 ;
udata.sigma2 = 6 ;
udata.mu1    = 0 ;
udata.mu2    = 0 ;
udata.L      = 0 ;
udata.pout   = 0 ;
udata.linlog_state = 0 ;
udata.steps  = 1000 ;
udata.gridstyle = '-' ;

setappdata(handles.figure1,'udata',udata) ;
radiobutton3_Callback(hObject, eventdata, handles) ;
slider1_Callback(hObject, eventdata, handles) ;
P_set_axes4(hObject, eventdata, handles) ;
P_calculate(hObject, eventdata, handles) ;
% UIWAIT makes GUI4 wait for user response (see UIRESUME)
% uiwait(handles.figure1);
% --- Outputs from this function are returned to the command line.
function varargout = GUI4_OutputFcn(hObject, eventdata, handles)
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
if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));endfunction edit5_CreateFcn(hObject, eventdata, handles)if ispc    set(hObject,'BackgroundColor','white');else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));endfunction slider1_CreateFcn(hObject, eventdata, handles)
usewhitebg = 1;if usewhitebg    set(hObject,'BackgroundColor',[.9 .9 .9]);else    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));end

function radiobutton3_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.linlog_state   = 0 ;
set(handles.radiobutton3, 'Value', 1);
set(handles.radiobutton4, 'Value', 0);
setappdata(handles.figure1,'udata',udata) ;
P_calculate(hObject, eventdata, handles) ;

function radiobutton4_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.linlog_state   = 1 ;
set(handles.radiobutton3, 'Value', 0);
set(handles.radiobutton4, 'Value', 1);
setappdata(handles.figure1,'udata',udata) ;
P_calculate(hObject, eventdata, handles) ;

function edit1_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata      = getappdata(handles.figure1,'udata') ;
    udata.L    = user_entry ;
    set(hObject,'string',num2str(udata.L,'%2.2f')) ;    
    setappdata(handles.figure1,'udata',udata) ;
    P_calc_pout(hObject, eventdata, handles) ;
end ;

function edit2_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata     = getappdata(handles.figure1,'udata') ;
    udata.mu1 = user_entry ;
    set(hObject,'string',num2str(udata.mu1,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
    P_calculate(hObject, eventdata, handles) ;
end ;

function edit3_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry==0
    errordlg('You must enter a value unequal zero','Bad Input','modal')
elseif (user_entry>12)|(user_entry<.1)
    errordlg('You must enter a value within [ 0.1 12 ] in order to obtain good results','Bad Input','modal')    
else
    udata        = getappdata(handles.figure1,'udata') ;
    udata.sigma1 = abs(user_entry) ;
    set(hObject,'string',num2str(udata.sigma1,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
    P_calculate(hObject, eventdata, handles) ;
end ;

function edit4_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
else
    udata     = getappdata(handles.figure1,'udata') ;
    udata.mu2 = user_entry ;
    set(hObject,'string',num2str(udata.mu2,'%2.2f'))
    setappdata(handles.figure1,'udata',udata) ;
    P_calculate(hObject, eventdata, handles) ;
end ;

function edit5_Callback(hObject, eventdata, handles)
user_entry = str2double(get(hObject,'string'));
if isnan(user_entry)
    errordlg('You must enter a numeric value','Bad Input','modal')
elseif user_entry==0
    errordlg('You must enter a value unequal zero','Bad Input','modal')    
elseif (user_entry>12)|(user_entry<.1)
    errordlg('You must enter a value within [ 0.1 12 ] in order to obtain good results','Bad Input','modal') 
else
    udata        = getappdata(handles.figure1,'udata') ;
    udata.sigma2 = abs(user_entry) ;
    set(hObject,'string',num2str(udata.sigma2,'%2.2f')) ;
    setappdata(handles.figure1,'udata',udata) ;
    P_calculate(hObject, eventdata, handles) ;
end ;


function slider1_Callback(hObject, eventdata, handles)

function P_set_axes4(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
set(handles.axes4,'HandleVisibility','on') ;
axes(handles.axes4) ; reset(cla) ;
%text(0,1.00, strcat([ deblank( udata.titel2_list(1,:) ) ',' ])) ;        
plot(([0 1 1 0 0]-.5)*1+.5,([0 0 1 1 0]-.5)*.75+.5,'k')
text(0.3,0.45, strcat([ 'p_{out} = ' num2str(udata.pout*100,'%2.2f') '%'])) ;   
%text(0,0.00, strcat([ deblank( udata.titel2_list(5,:) ) ',' ])) ;  
%set(handles.axes7,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off') ;
set(handles.axes4,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
setappdata(handles.figure1,'udata',udata) ;	


function P_calculate(hObject, eventdata, handles) ;
steps = 2^18 ;
udata = getappdata(handles.figure1,'udata') ;
P_plot_lognormal(handles,handles.axes1,udata.mu1,udata.sigma1,udata.steps,1,udata.linlog_state) ;
P_plot_lognormal(handles,handles.axes2,udata.mu2,udata.sigma2,udata.steps,2,udata.linlog_state) ;

axes(handles.axes3) ; reset(cla) ;
dB_lim1   = min(udata.mu1-udata.sigma1*2.5,udata.mu2-udata.sigma2*2.5) ;
dB_lim2   = max(udata.mu1+udata.sigma1*2.5,udata.mu2+udata.sigma2*2.5)+3 ;
dB_range  = [ dB_lim1 dB_lim2 ] ;
lin_range = [10.^(dB_range/10)] ;

lin_step  = (lin_range(2)-lin_range(1))/(steps-1) ;
lin       = (lin_range(1) : lin_step : lin_range(2) ) ;

dB        = 10*log10(lin) ;
dens_dB1  = 1/(sqrt(2*pi)*udata.sigma1) * exp(-(dB-udata.mu1).^2/(2*udata.sigma1^2)) ;
dens_dB2  = 1/(sqrt(2*pi)*udata.sigma2) * exp(-(dB-udata.mu2).^2/(2*udata.sigma2^2)) ;

dB_step   = dB(1:end)-[dB(1)-(dB(2)-dB(1))*2 dB(1:end-1)] ;
dens_lin1 = ( dens_dB1 .* dB_step ) / lin_step ;
dens_lin2 = ( dens_dB2 .* dB_step ) / lin_step ;

fft_denslin1 = fft(dens_lin1) ;
fft_denslin2 = fft(dens_lin2) ;
dens_lin     = real(ifft(fft_denslin1.*fft_denslin2)*lin_step) ; %schnelle Faltung
%dens_linx    = conv(dens_lin1,dens_lin2)*lin_step ;

dens_lin  = dens_lin(1:steps) ;
mu_lin    = sum((dens_lin*lin_step).*lin)  ;
sigma_lin = sqrt(sum((dens_lin*lin_step).*(lin-mu_lin).^2)) ; 

dens_dB = (dens_lin*lin_step) ./ dB_step  ;
mu      = sum((dens_dB.*dB_step).*dB)  ;
sigma   = sqrt(sum((dens_dB.*dB_step).*(dB-mu).^2)) ; 

if udata.linlog_state == 0 %dB
    dens   = dens_dB ;
    xscale = dB ;
    range  = dB_range ;
    handle1 = plot(xscale,dens) ; hold on ;
    plot([1 1]*(sigma+mu),[0 max(dens)*.7],'b:'); plot([1 1]*(-sigma+mu),[0 max(dens)*.7],'b:') ;
    plot([1 1]*(mu),[0 max(dens)*1.05],'r:') ;
    ylabel('f_\Lambda(\Lambda)') ; xlabel('\Lambda [dB]') ; 
    handle2 = text(-sigma+mu, max(dens)*.05 ,'\mu_\Lambda-\sigma_\Lambda','FontSize',8) ;
    handle3 = text(+sigma+mu, max(dens)*.05 ,'\mu_\Lambda+\sigma_\Lambda','FontSize',8) ;
    handle4 = text(mu, max(dens)*.05 ,'\mu_\Lambda','FontSize',8) ;
    set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ; set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
    set(handle4,'BackgroundColor',[1 0 0]) ;   
	set(handles.edit7,'string',num2str(sigma,'%2.2f')) ;
	set(handles.edit6,'string',num2str(mu,'%2.2f')) ;    
	set(handles.text20,      'String', 'dB');
	set(handles.text21,      'String', 'dB');    
else
    dens   = dens_lin ;
    xscale = lin ;
    range  = [0 lin_range(2)] ;   
    handle1 = plot(xscale,dens) ; hold on ;
    plot([1 1]*(sigma_lin+mu_lin),[0 max(dens)*.8],'b:'); plot([1 1]*(-sigma_lin+mu_lin),[0 max(dens)*.8],'b:') ;
    plot([1 1]*(mu_lin),[0 max(dens)*1.05],'r:') ;
    ylabel('f_\Psi(\Psi)') ; xlabel('\Psi') ; 
    %handle2 = text(-sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi-\sigma_\Psi','FontSize',8) ;
    handle3 = text(+sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi+\sigma_\Psi','FontSize',8) ;
    handle4 = text(mu_lin, max(dens)*.05 ,'\mu_\Psi','FontSize',8) ;
    %set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ; 
    set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
    set(handle4,'BackgroundColor',[1 0 0]) ;
	set(handles.edit7,'string',num2str(sigma_lin,'%2.2f')) ;
	set(handles.edit6,'string',num2str(mu_lin,'%2.2f')) ;
	set(handles.text20,      'String', '');
	set(handles.text21,      'String', '');       
end ;
set(handle1,'LineWidth',2,'Color','k') ;
ylim([0 max(dens)]*1.1) ; xlim(range) ;
title(strcat(['probability density function of superimposed uncorrelated links 1 and 2'])) ;
grid on ;
set(handles.axes3,'GridLineStyle',udata.gridstyle) ;
zoom on ;

udata.sigma = sigma ;
udata.mu    = mu ;
udata.dens_lin = dens_lin ;
udata.lin_step = lin_step ;
udata.dB       = dB ;
setappdata(handles.figure1,'udata',udata) ;
P_calc_pout(hObject, eventdata, handles) ;


	

function P_calc_pout(hObject, eventdata, handles) ;
udata = getappdata(handles.figure1,'udata') ;
help = find(udata.dB<=udata.L) ;
if isempty(help)
    udata.pout = 0 ;
else
    udata.pout = sum(udata.dens_lin(help)*udata.lin_step) / (sum(udata.dens_lin(:)*udata.lin_step)); %normiert auf 100%
end ;
setappdata(handles.figure1,'udata',udata) ;	
P_set_axes4(hObject, eventdata, handles) ;


function P_plot_lognormal(handles,plot_axes,mu,sigma,steps,number,loglin) ;
udata = getappdata(handles.figure1,'udata') ;
axes(plot_axes) ; reset(cla) ;
dB_lim   = max([3 2.5*sigma]) ;
dB_range = [-dB_lim dB_lim] + mu ;
dB_step  = 2*dB_lim/(steps-1) ;
dB       = ( dB_range(1) : dB_step : dB_range(2) ) ;
dens_dB  = 1/(sqrt(2*pi)*sigma) * exp(-(dB-mu).^2/(2*sigma^2)) ;

lin_range = [0 10^((dB_lim+mu)/10)] ;
%lin       = 10.^(dB/10) ;
%%
lin_step     = (lin_range(2)-lin_range(1))/(steps-1) ;
lin          = (lin_range(1)+lin_step : lin_step : lin_range(2)+lin_step ) ;
dB_help      = 10*log10(lin) ;
dens_dB_help = 1/(sqrt(2*pi)*sigma) * exp(-(dB_help-mu).^2/(2*sigma^2)) ;
dB_step_help = dB_help(1:end)-[dB_help(1)-(dB_help(2)-dB_help(1))*2 dB_help(1:end-1)] ;
dens_lin     = ( dens_dB_help .* dB_step_help ) / lin_step ;
%%
delta_lin = lin(1:end)-[0 lin(1:end-1)] ;
%lin       = [ 0 lin(1:end-1) ];
%dens_lin  = ( dens_dB * dB_step ) ./ delta_lin ;
%sum(dens_lin.*delta_lin)

mu_lin    = sum((dens_lin.*delta_lin).*lin)  ;
sigma_lin = sqrt(sum((dens_lin.*delta_lin).*(lin-mu_lin).^2)) ; 
 
if loglin == 0 %dB
    dens   = dens_dB ;
    xscale = dB ;
    range  = dB_range ;
    handle1 = plot(xscale,dens) ; hold on ;
    plot([1 1]*(sigma+mu),[0 max(dens)*.7],'b:'); plot([1 1]*(-sigma+mu),[0 max(dens)*.7],'b:') ;
    plot([1 1]*(mu),[0 max(dens)*1.05],'r:') ;
    ylabel('f_\Lambda(\Lambda)') ; xlabel('\Lambda [dB]') ; 
    handle2 = text(-sigma+mu, max(dens)*.05 ,'\mu_\Lambda-\sigma_\Lambda','FontSize',8) ;
    handle3 = text(+sigma+mu, max(dens)*.05 ,'\mu_\Lambda+\sigma_\Lambda','FontSize',8) ;
    handle4 = text(mu, max(dens)*.05 ,'\mu_\Lambda','FontSize',8) ;
    set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ; set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
    set(handle4,'BackgroundColor',[1 0 0]) ;     
else
    dens   = dens_lin ;
    xscale = lin ;
    range  = lin_range ;   
    handle1 = plot(xscale,dens) ; hold on ;
    plot([1 1]*(sigma_lin+mu_lin),[0 max(dens)*.8],'b:'); 
    plot([1 1]*(-sigma_lin+mu_lin),[0 max(dens)*.8],'b:') ;
    plot([1 1]*(mu_lin),[0 max(dens)*1.05],'r:') ;
    ylabel('f_\Psi(\Psi)') ; xlabel('\Psi') ;     
    %handle2 = text(-sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi-\sigma_\Psi','FontSize',8) ;set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ;
    handle3 = text(+sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi+\sigma_\Psi','FontSize',8) ;set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
    handle4 = text(mu_lin, max(dens)*.05 ,'\mu_\Psi','FontSize',8) ;                          set(handle4,'BackgroundColor',[1 0 0]) ;   
end ;
set(handle1,'LineWidth',2,'Color','k') ;
ylim([0 max(dens)]*1.1) ; xlim(range) ;
title(strcat(['probability density function of link ' num2str(number,'%2i')])) ;
grid on ;
set(plot_axes,'GridLineStyle',udata.gridstyle) ;
zoom on ;



% --- Executes during object creation, after setting all properties.
function edit6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end



function edit6_Callback(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit6 as text
%        str2double(get(hObject,'String')) returns contents of edit6 as a double


% --- Executes during object creation, after setting all properties.
function edit7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc
    set(hObject,'BackgroundColor','white');
else
    set(hObject,'BackgroundColor',get(0,'defaultUicontrolBackgroundColor'));
end



function edit7_Callback(hObject, eventdata, handles)
% hObject    handle to edit7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit7 as text
%        str2double(get(hObject,'String')) returns contents of edit7 as a double




% function P_calculate_old(hObject, eventdata, handles) ;
% steps = 10000 ;
% udata = getappdata(handles.figure1,'udata') ;
% P_plot_lognormal(handles,handles.axes1,udata.mu1,udata.sigma1,udata.steps,1,udata.linlog_state) ;
% P_plot_lognormal(handles,handles.axes2,udata.mu2,udata.sigma2,udata.steps,2,udata.linlog_state) ;
% 
% axes(handles.axes3) ; reset(cla) ;
% dB_lim1   = min(udata.mu1-udata.sigma1*2.5,udata.mu2-udata.sigma2*2.5) ;
% dB_lim2   = max(udata.mu1+udata.sigma1*2.5,udata.mu2+udata.sigma2*2.5)+3 ;
% dB_range  = [ dB_lim1 dB_lim2 ] ;
% lin_range = [10.^(dB_range/10)] ;
% 
% lin_step  = (lin_range(2)-lin_range(1))/(steps-1) ;
% lin       = (lin_range(1) : lin_step : lin_range(2) ) ;
% 
% dB        = 10*log10(lin) ;
% dens_dB1  = 1/(sqrt(2*pi)*udata.sigma1) * exp(-(dB-udata.mu1).^2/(2*udata.sigma1^2)) ;
% dens_dB2  = 1/(sqrt(2*pi)*udata.sigma2) * exp(-(dB-udata.mu2).^2/(2*udata.sigma2^2)) ;
% 
% dB_step   = dB(1:end)-[dB(1)-(dB(2)-dB(1))*2 dB(1:end-1)] ;
% dens_lin1 = ( dens_dB1 .* dB_step ) / lin_step ;
% dens_lin2 = ( dens_dB2 .* dB_step ) / lin_step ;
% 
% dens_lin  = conv(dens_lin1,dens_lin2)*lin_step ;
% dens_lin  = dens_lin(1:steps) ;
% mu_lin    = sum((dens_lin*lin_step).*lin)  ;
% sigma_lin = sqrt(sum((dens_lin*lin_step).*(lin-mu_lin).^2)) ; 
% 
% dens_dB = (dens_lin*lin_step) ./ dB_step  ;
% mu      = sum((dens_dB.*dB_step).*dB)  ;
% sigma   = sqrt(sum((dens_dB.*dB_step).*(dB-mu).^2)) ; 
% 
% if udata.linlog_state == 0 %dB
%     dens   = dens_dB ;
%     xscale = dB ;
%     range  = dB_range ;
%     handle1 = plot(xscale,dens) ; hold on ;
%     plot([1 1]*(sigma+mu),[0 max(dens)*.7],'b:'); plot([1 1]*(-sigma+mu),[0 max(dens)*.7],'b:') ;
%     plot([1 1]*(mu),[0 max(dens)*1.05],'r:') ;
%     ylabel('f_\Lambda(L)') ; xlabel('L [dB]') ; 
%     handle2 = text(-sigma+mu, max(dens)*.05 ,'\mu_\Lambda-\sigma_\Lambda','FontSize',8) ;
%     handle3 = text(+sigma+mu, max(dens)*.05 ,'\mu_\Lambda+\sigma_\Lambda','FontSize',8) ;
%     handle4 = text(mu, max(dens)*.05 ,'\mu_\Lambda','FontSize',8) ;
%     set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ; set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
%     set(handle4,'BackgroundColor',[1 0 0]) ;    
% else
%     dens   = dens_lin ;
%     xscale = lin ;
%     range  = [0 lin_range(2)] ;   
%     handle1 = plot(xscale,dens) ; hold on ;
%     plot([1 1]*(sigma_lin+mu_lin),[0 max(dens)*.8],'b:'); plot([1 1]*(-sigma_lin+mu_lin),[0 max(dens)*.8],'b:') ;
%     plot([1 1]*(mu_lin),[0 max(dens)*1.05],'r:') ;
%     ylabel('f_\Psi(L)') ; xlabel('L') ; 
%     %handle2 = text(-sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi-\sigma_\Psi','FontSize',8) ;
%     handle3 = text(+sigma_lin+mu_lin, max(dens)*.05 ,'\mu_\Psi+\sigma_\Psi','FontSize',8) ;
%     handle4 = text(mu_lin, max(dens)*.05 ,'\mu_\Psi','FontSize',8) ;
%     %set(handle2,'BackgroundColor',[0 0 1]*.5+.5) ; 
%     set(handle3,'BackgroundColor',[0 0 1]*.5+.5) ;
%     set(handle4,'BackgroundColor',[1 0 0]) ;
% end ;
% set(handle1,'LineWidth',2,'Color','k') ;
% ylim([0 max(dens)]*1.1) ; xlim(range) ;
% title(strcat(['probability density function of superimposed uncorrelated links 1 and 2'])) ;
% grid on ;
% set(handles.axes3,'GridLineStyle',udata.gridstyle) ;
% zoom on ;
% 
% set(handles.edit7,'string',num2str(sigma,'%2.2f')) ;
% set(handles.edit6,'string',num2str(mu,'%2.2f')) ;
% udata.sigma = sigma ;
% udata.mu    = mu ;
% udata.dens_lin = dens_lin ;
% udata.lin_step = lin_step ;
% udata.dB       = dB ;
% setappdata(handles.figure1,'udata',udata) ;
% P_calc_pout(hObject, eventdata, handles) ;
