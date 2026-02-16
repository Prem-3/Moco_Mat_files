function varargout = GUI_downlink(varargin)
% GUI_DOWNLINK MATLAB code for GUI_downlink.fig
%      GUI_DOWNLINK, by itself, creates a new GUI_DOWNLINK or raises the existing
%      singleton*.
%
%      H = GUI_DOWNLINK returns the handle to a new GUI_DOWNLINK or the handle to
%      the existing singleton*.
%
%      GUI_DOWNLINK('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_DOWNLINK.M with the given input arguments.
%
%      GUI_DOWNLINK('Property','Value',...) creates a new GUI_DOWNLINK or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_downlink_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_downlink_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_downlink

% Last Modified by GUIDE v2.5 04-Jul-2021 03:22:11

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_downlink_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_downlink_OutputFcn, ...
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


% --- Executes just before GUI_downlink is made visible.
function GUI_downlink_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_downlink (see VARARGIN)

handles.choice_F = 0.1;
handles.choice_Scheme = 'CB ';
handles.hold = 1;
% Choose default command line output for GUI_downlink
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_downlink wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI_downlink_OutputFcn(hObject, eventdata, handles) 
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


% --- Executes on selection change in popupmenu1.
function popupmenu1_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu1
      str = get(hObject, 'String');
      val = get(hObject,'Value');
      switch str{val};
      case 'CB ' 
          handles.choice_Scheme = 'CB ';
      case 'RZF' 
          handles.choice_Scheme = 'RZF';
      otherwise 
          error(['Unknown Choice: ' str{val}]);
      end
      guidata(hObject, handles);

% --- Executes during object creation, after setting all properties.
function popupmenu1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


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
      case '0.1' 
          handles.choice_F = 0.1;
      case '0.8' 
          handles.choice_F = 0.8;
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

choice_F = handles.choice_F;
choice_Scheme = handles.choice_Scheme;
%load the mat file and set the color according to Nr
if (choice_F == 0.1)
    load('dl_CB_F01.mat');
    load('dl_RZF_F01.mat')
else
    load('dl_CB_F08.mat');
    load('dl_RZF_F08.mat')
end


if(choice_Scheme == 'CB ')
    semilogy(SNR,BER_CB_ref(1,:),'Linewidth',1,'Marker','*','MarkerSize',4,'DisplayName',sprintf('CB, F = %.1f',choice_F));
    legend('Location','northeast');
    hold on
else
    semilogy(SNR,BER_RZF_ref(1,:),'Linewidth',1,'Marker','o','MarkerSize',4,'DisplayName',sprintf('RZF, F = %.1f',choice_F));
    legend('Location','northeast');
    hold on
end

ax = gca;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');
title('Downlink Massive MIMO');
legend('Location','southwest');


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
cla reset
