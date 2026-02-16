function varargout = GUI_mimo_svd(varargin)
% GUI_MIMO_SVD MATLAB code for GUI_mimo_svd.fig
%      GUI_MIMO_SVD, by itself, creates a new GUI_MIMO_SVD or raises the existing
%      singleton*.
%
%      H = GUI_MIMO_SVD returns the handle to a new GUI_MIMO_SVD or the handle to
%      the existing singleton*.
%
%      GUI_MIMO_SVD('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_MIMO_SVD.M with the given input arguments.
%
%      GUI_MIMO_SVD('Property','Value',...) creates a new GUI_MIMO_SVD or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_mimo_svd_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_mimo_svd_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_mimo_svd

% Last Modified by GUIDE v2.5 21-Jun-2022 15:24:30

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_mimo_svd_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_mimo_svd_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before GUI_mimo_svd is made visible.
function GUI_mimo_svd_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_mimo_svd (see VARARGIN)
handles.isOverall = 1;
handles.isPerstream = 0;
handles.S = 1;
handles.hold = 1;
% Choose default command line output for GUI_mimo_svd
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_mimo_svd wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI_mimo_svd_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in radiobutton1.
function radiobutton1_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton1
handles.hold = get(hObject,'Value');
guidata(hObject, handles);

% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
addpath('mat_files')

if(get(handles.radiobutton1,'Value') == 0)
    cla reset;
    handles.legend_str = {};
end
if(get(handles.radiobutton2,'Value') == 1)
    S = handles.S;
    Simu_name = sprintf('svd_%d.mat',S);
    load(Simu_name);
    semilogy(SNR,BER_ref,'Linewidth',1,'DisplayName',sprintf('S = %d (simulation)',S)); hold on;
    legend('Location','southwest');
    title(sprintf('%dx%d MIMO',2,2));
    xlabel('Average SNR in [dB]'); ylabel('Bit Error Rate');
    ylim([1e-6 1]);
    ax = gca;
    ax.XMinorGrid = 'on';
    ax.YMinorGrid = 'on';
else
    cla reset
    S = 3;
    load('svd_3.mat');
    for n=1:S
    semilogy(SNR,BER_ref(n,:),'Linewidth',1); hold on;
    legend_entries{n} = sprintf('Subchannel %d', n) ;
    %legend_entries{2*n-1} = sprintf('Subchannel %d (reference)', n) ;
    end
    semilogy(SNR,BER_ref(S+1,:),'Linewidth',1); 
    %semilogy(SNR,BER(S+1,:),'Marker','*','MarkerSize',5,'LineStyle','none'); 
    %legend_entries{2*S+1} = sprintf('Overall BER (reference)');
    legend_entries{S+1} = sprintf('Overall BER');
    legend(legend_entries,'Location','SouthWest')
    ax = gca;
    ax.XMinorGrid = 'on';
    ax.YMinorGrid = 'on';
    xlabel('Average SNR in [dB]')
    ylabel('Bit Error Rate')
    title(sprintf('%dx%d MIMO',S,S))
    ylim([10e-8 1]);
end

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
cla reset

% --- Executes on selection change in popupmenu2.
function popupmenu2_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu2 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu2
      str = get(hObject, 'String');
      val = get(hObject,'Value');
      switch str{val};
      case '1' 
          handles.S = 1;
      case '2' 
          handles.S = 2;
      end
      guidata(hObject, handles);

% --- Executes during object creation, after setting all properties.
function popupmenu2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in radiobutton2.
function radiobutton2_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton2
handles.isOverall = get(hObject,'Value');
guidata(hObject, handles);


% --- Executes on button press in radiobutton3.
function radiobutton3_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton3
handles.isPerstream = get(hObject,'Value');
guidata(hObject, handles);


% --- Executes on selection change in popupmenu3.
function popupmenu3_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu3 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu3


% --- Executes during object creation, after setting all properties.
function popupmenu3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu4.
function popupmenu4_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu4 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu4


% --- Executes during object creation, after setting all properties.
function popupmenu4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
