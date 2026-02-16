function varargout = GUI_mimo(varargin)
% GUI_MIMO MATLAB code for GUI_mimo.fig
%      GUI_MIMO, by itself, creates a new GUI_MIMO or raises the existing
%      singleton*.
%
%      H = GUI_MIMO returns the handle to a new GUI_MIMO or the handle to
%      the existing singleton*.
%
%      GUI_MIMO('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_MIMO.M with the given input arguments.
%
%      GUI_MIMO('Property','Value',...) creates a new GUI_MIMO or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_mimo_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_mimo_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_mimo

% Last Modified by GUIDE v2.5 21-Jun-2022 17:29:11

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_mimo_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_mimo_OutputFcn, ...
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


% --- Executes just before GUI_mimo is made visible.
function GUI_mimo_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_mimo (see VARARGIN)

%create handles for buttons and pupupmenus
handles.choice_Nt = 2;
handles.choice_Scheme = 'ML  ';
handles.hold = 1;
handles.legend_str = {};
handles.correlated = 1;
% Choose default command line output for GUI_mimo
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_mimo wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI_mimo_OutputFcn(hObject, eventdata, handles) 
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
      case 'ML' % choose ML scheme
          handles.choice_Scheme = 'ML  ';
      case 'ZF' % choose ZF scheme
          handles.choice_Scheme = 'ZF  ';
      case 'MMSE' % choose MMSE scheme
          handles.choice_Scheme = 'MMSE';
      case 'MF' % choose MMSE scheme
          handles.choice_Scheme = 'MF  ';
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
      case '2' 
          handles.choice_Nt = 2;
      case '5' 
          handles.choice_Nt = 5;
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

if(get(handles.radiobutton3,'Value') == 1)
    cla reset;
    handles.legend_str = {};
    load('mmse.mat')
    SNR = -10:5:60;
    semilogy(SNR,BER_MF,'LineWidth',1.3,'Marker','o','MarkerSize',5,'DisplayName',sprintf('MF(Simulation), Nr = %d',2));
        hold on
        %semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_MRT,'DisplayName',sprintf('MRT(Analytical), Nt = %d',choice_Nt));
        semilogy(SNR,BER_ZF,'LineWidth',1.3,'Marker','*','MarkerSize',5, 'DisplayName',sprintf('ZF(Simulation), Nr = %d',2));
        %semilogy(SNR,EGT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_EGT,'DisplayName',sprintf('EGT(Analytical), Nt = %d',choice_Nt));
        semilogy(SNR,BER_MMSE,'LineWidth',1.3,'Marker','s','MarkerSize',5, 'DisplayName',sprintf('MMSE(Simulation), Nr = %d',2));
        %semilogy(SNR,TAS_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_TAS, 'DisplayName',sprintf('TAS(Analytical), Nt = %d',choice_Nt)); 
        legend('Location','southwest'); 
        xlabel('Average SNR in dB');
        ylabel('Bit error rate');
        ylim([5e-6 1])
        
else

choice_Nt = handles.choice_Nt;
choice_Scheme = handles.choice_Scheme;
    
    SNR = 0:20;

    if (choice_Nt == 2)
        load('mimo_2.mat');
        color = [0 0.4470 0.7410];
        
    elseif(choice_Nt == 5)
        load('mimo_5.mat');
        color = [0.8500 0.3250 0.0980];
        
    end
    
    if(choice_Scheme == 'ML  ')
        semilogy(SNR,BER_ML,'Color',color,'LineWidth',1.3,'Marker','o','MarkerSize',5,'DisplayName',sprintf('ML(Simulation), Nr = %d',choice_Nt));
        hold on
        %semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_MRT,'DisplayName',sprintf('MRT(Analytical), Nt = %d',choice_Nt));
        legend('Location','southwest');
        ylim([5e-6 1])

    elseif(choice_Scheme == 'ZF  ') 
        semilogy(SNR,BER_ZF,'Color',color,'Linewidth',1.3,'Marker','*','MarkerSize',5, 'DisplayName',sprintf('ZF(Simulation), Nr = %d',choice_Nt));
        hold on
        %semilogy(SNR,EGT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_EGT,'DisplayName',sprintf('EGT(Analytical), Nt = %d',choice_Nt));
        legend('Location','southwest');
        ylim([5e-6 1])
    elseif(choice_Scheme == 'MMSE')
        semilogy(SNR,BER_MMSE,'Color',color,'LineWidth',1.3,'Marker','s','MarkerSize',5, 'DisplayName',sprintf('MMSE(Simulation), Nr = %d',choice_Nt));
        hold on
        %semilogy(SNR,TAS_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_TAS, 'DisplayName',sprintf('TAS(Analytical), Nt = %d',choice_Nt)); 
        legend('Location','southwest');
        ylim([5e-6 1])
    end
%load the mat file and set the color according to Nt
end
ax = gca;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
%grid minor
xlabel('Average SNR in [dB]');
ylabel('Bit error rate');
%axtoolbar({'zoomin','zoomout','restoreview'});
title(sprintf('MIMO Reception'))

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
cla reset


% --- Executes on button press in radiobutton3.
function radiobutton3_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton3
handles.e_26 = get(hObject,'Value');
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
