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
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI1

% Last Modified by GUIDE v2.5 15-Mar-2005 13:55:21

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
handles.output = hObject;
guidata(hObject, handles);
%==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN==PN
%warning off MATLAB:divideByZero ;
set(handles.figure1,'DoubleBuffer','on','Renderer','OpenGL','RendererMode','auto') ;

axes(handles.axes1) ;
image(imread('lmk.bmp','bmp')) ;
set(handles.axes1,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off','HandleVisibility','off') ;
%set(handles.axes5,'Box','off','Color',get(0,'defaultUicontrolBackgroundColor'),'HitTest','off','SelectionHighlight','off','Visible','off') ;


udata.DataChPos = [-26:-22 -20:-8 -6:-1 1:6 8:20 22:26] ;
set(handles.edit2,'String','[-26:-22 -20:-8 -6:-1 1:6 8:20 22:26]') ;
udata.PilotChPos = [-21 -7  7 21] ;
set(handles.edit3,'String','[-21 -7  7 21]') ; 
udata.PilotSign = [  1  1  1 -1] ;
set(handles.edit4,'String','[  1  1  1 -1]') ; 
udata.modulationscheme = 1 ;
set(handles.popupmenu1,'String',{'BPSK','QPSK','16QAM','64QAM'}) ; 
udata.PilotSeq = [   1     1     1     1    -1    -1    -1     1    -1    -1    -1    -1     1     1    -1     1    -1    -1     1     1    -1     1     1 ...
                    -1     1     1     1     1     1     1    -1     1     1     1    -1     1     1    -1    -1     1     1     1    -1     1    -1    -1 ...
                    -1     1    -1     1    -1    -1     1    -1    -1     1     1     1     1     1    -1    -1     1     1    -1    -1     1    -1     1 ...
                    -1     1     1    -1    -1    -1     1     1    -1    -1    -1    -1     1    -1    -1     1    -1     1     1     1     1    -1     1 ...
                    -1     1    -1     1    -1    -1    -1    -1    -1     1    -1     1     1    -1     1    -1     1     1     1    -1    -1     1    -1 ...
                    -1    -1     1     1     1    -1    -1    -1    -1    -1    -1    -1 ] ;

udata.FFTscheme = 1 ;
set(handles.popupmenu2,'String',{'64','128','256','512'}) ; 
udata.FFT_size    = 64 ;
udata.AnzOFDMSymb = 400 ;
set(handles.edit5,'String',num2str(udata.AnzOFDMSymb)) ; 
udata.windowon    = false ;            
udata.Guard_size  = udata.FFT_size/4 ;     
set(handles.edit6,'String',num2str(udata.Guard_size)) ; 
set(handles.text1,'String','Modulation') ;             
set(handles.text2,'String','FFT size') ;    
set(handles.text3,'String','Symbols') ;    
set(handles.text4,'String','Guard length') ;    
set(handles.checkbox1,'String','time domain windowing') ;  
set(handles.text7,'String','Data subcarrier') ; 
set(handles.text6,'String','Pilot subcarrier') ; 
set(handles.text5,'String','Pilot sequence sign') ; 

setappdata(handles.figure1,'udata',udata) ;

plotchannels(handles)
pushbutton2_Callback(hObject, eventdata, handles)

% --- Outputs from this function are returned to the command line.
function varargout = GUI1_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes during object creation, after setting all properties.
function axes1_CreateFcn(hObject, eventdata, handles)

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
PilotIdx     = udata.PilotChPos + -.5*(sign(udata.PilotChPos+.5)-1)*FFT_size +1 ;
DataIdx      = udata.DataChPos + -.5*(sign(udata.DataChPos+.5)-1)*FFT_size   +1 ;

SymbNr       = round( rand(length(udata.DataChPos),udata.AnzOFDMSymb)*Alpha +.5 ) ;

SymbTr             = zeros(FFT_size, udata.AnzOFDMSymb) ;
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
    win1 = kron(sin(pi/2*(1:FFT_size/64*2-1).'/(FFT_size/64*2)).^2,ones(1,udata.AnzOFDMSymb+1)) ;%auf
    win2 = win1(end:-1:1,:) ;%ab
    winlength = size(win1,1) ;
    TrSigGuard(1:winlength,:) = win1.*TrSigGuard((1:winlength),:) + win2.*[zeros(winlength,1) TrSigGuard((1:winlength)+Guard_size,1:end-1)] ;
end ;

TrSig      = TrSigGuard(:) ;

% xx = TrSig(end-2*FFT_size/64*80+1:end) ;
% figure;plot(abs(xx))
% hold on;plot(abs(xx(FFT_size+1:end)),'g')

[B,f,t]    = specgram(TrSig,512,20e6*FFT_size/64,blackman(512),220) ; % kaiser(256*2,8)
f          = f-max(f)/(length(f)-1)*length(f)/2 ;
B          = fftshift(B,1) ;

axes(handles.axes3) ; cla
imagesc(t,f,20*log10(abs(B)+eps));axis xy; colormap(jet);
xlabel('time [sec]') ;
ylabel('frequency [Hz]') ;
title('Time frequency analysis') ;
axes(handles.axes4) ; cla
mean_B     = 10*log10(mean(abs(B).^2,2)) ;
norm_power = mean(mean_B(find(mean_B>(max(mean_B)-2)))) ;
powermask = [-35 -30 -20 -11 -9 9 11 20 30 35 ; -40 -40 -28 -20 0 0 -20 -28 -40 -40] ;
plot(f,mean_B-norm_power) ; 
hold on ;
plot(powermask(1,:)*1e6,powermask(2,:),'r')
xlim([min(powermask(1,:)*1e6) max(powermask(1,:)*1e6)]) ;
ylim([min(powermask(2,:))-10 max(powermask(2,:))+5]) ;
xlabel('frequency [Hz]') ;
ylabel('10 log_{10}(S/{S}_{mean})') ;
title('Mean power spectral density and Transmit spectrum mask') ;
zoom on ;
setappdata(handles.figure1,'udata',udata) ;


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



function edit2_Callback(hObject, eventdata, handles)
udata = getappdata(handles.figure1,'udata') ;
udata.DataChPos = eval(get(hObject,'String')) ;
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


function pushbutton1_Callback(hObject, eventdata, handles)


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
ylim([0 1.3]) ;
xlim([-33 33]) ;
set(handles.axes5,'YTickLabel',[],'YTick',[0 1]) ;
xlabel('carriers number') ;
title('Used carriers') ;

