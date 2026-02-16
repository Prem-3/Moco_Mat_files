function varargout = GUI_uplink(varargin)
% GUI_UPLINK MATLAB code for GUI_uplink.fig
%      GUI_UPLINK, by itself, creates a new GUI_UPLINK or raises the existing
%      singleton*.
%
%      H = GUI_UPLINK returns the handle to a new GUI_UPLINK or the handle to
%      the existing singleton*.
%
%      GUI_UPLINK('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_UPLINK.M with the given input arguments.
%
%      GUI_UPLINK('Property','Value',...) creates a new GUI_UPLINK or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_uplink_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_uplink_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_uplink

% Last Modified by GUIDE v2.5 04-Jul-2021 02:40:55

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_uplink_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_uplink_OutputFcn, ...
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


% --- Executes just before GUI_uplink is made visible.
function GUI_uplink_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_uplink (see VARARGIN)

handles.choice_Nr = 50;
handles.choice_Scheme = 'MF';
handles.L_ref = 64;
handles.hold = 1;
handles.estimation = 0;
handles.contamination = 0;
% Choose default command line output for GUI_uplink
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_uplink wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI_uplink_OutputFcn(hObject, eventdata, handles) 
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
      case 'MF' 
          handles.choice_Scheme = 'MF';
      case 'ZF' 
          handles.choice_Scheme = 'ZF';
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
      case '50' 
          handles.choice_Nr = 50;
      case '100' 
          handles.choice_Nr = 100;
      case '200' 
          handles.choice_Nr = 200;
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
if(get(handles.radiobutton1,'Value') == 0)
    cla reset;
    handles.legend_str = {};
end
addpath('mat_files')

choice_Nr = handles.choice_Nr;
choice_Scheme = handles.choice_Scheme;

    if(choice_Scheme == 'MF')
        if(handles.estimation == 1)
            if(handles.contamination ==0)               
                load(sprintf('uplink_Estimation_MF%d_%d.mat',choice_Nr,handles.L_ref));
            else
                load(sprintf('uplink_Contamination_MF%d_%d.mat',choice_Nr,handles.L_ref));
            end
        semilogy(SNR,BER_MF,'Linewidth',1,'Marker','*','MarkerSize',4,'DisplayName',sprintf('MF receiver, uplink Massive MIMO, Nr = %d',choice_Nr),'Color','red');
        grid minor
        hold on
        semilogy(SNR,BER_MF_est_ML,'Linewidth',1,'Marker','o','MarkerSize',4,'DisplayName',sprintf('MF receiver, uplink Massive MIMO, Nr = %d, Estimated Channel,Contamination=%d, Lref = %d',choice_Nr,handles.contamination,handles.L_ref));
        xlabel('Signal to noise ratio in [dB]');
        ylabel('Bit error rate');
        title('MF receiver, uplink Massive MIMO');
        legend('Location','northeast');
        else 
            load(sprintf('mf_ref_%d.mat',choice_Nr));
            semilogy(SNR,BER_MF_ref,'Linewidth',1,'Marker','*','MarkerSize',4,'DisplayName',sprintf('MF, N_R = %d',choice_Nr));
            legend('Location','northeast');
        hold on
        end
    else
        load(sprintf('zf_ref_%d.mat',choice_Nr));
        semilogy(SNR,BER_ZF_ref,'Linewidth',1,'Marker','o','MarkerSize',4,'DisplayName',sprintf('ZF, N_R = %d',choice_Nr));
        hold on
    end

ax = gca;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');
title('Uplink Massive MIMO');
legend('Location','southwest');
ylim([5e-7 1]);


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
cla reset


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
      str = get(hObject, 'String');
      val = get(hObject,'Value');
      switch str{val};
      case '64' 
          handles.L_ref = 64;
      case '100' 
          handles.L_ref = 128;
      case '500' 
          handles.L_ref = 256;
      end
      guidata(hObject, handles);
      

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


% --- Executes on button press in radiobutton2.
function radiobutton2_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton2
handles.estimation = get(hObject,'Value');
guidata(hObject, handles);


% --- Executes on button press in checkbox1.
function checkbox1_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox1
handles.contamination = get(hObject,'Value');
guidata(hObject, handles);
