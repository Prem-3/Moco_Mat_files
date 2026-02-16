function varargout = GUI_miso(varargin)
% GUI_MISO MATLAB code for GUI_miso.fig
%      GUI_MISO, by itself, creates a new GUI_MISO or raises the existing
%      singleton*.
%
%      H = GUI_MISO returns the handle to a new GUI_MISO or the handle to
%      the existing singleton*.
%
%      GUI_MISO('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_MISO.M with the given input arguments.
%
%      GUI_MISO('Property','Value',...) creates a new GUI_MISO or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_miso_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_miso_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_miso

% Last Modified by GUIDE v2.5 25-Jun-2021 17:55:27

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_miso_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_miso_OutputFcn, ...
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


% --- Executes just before GUI_miso is made visible.
function GUI_miso_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_miso (see VARARGIN)

%create handles for buttons and pupupmenus
handles.choice_Nt = 1;
handles.choice_Scheme = 'MRT';
handles.hold = 1;
handles.legend_str = {};
handles.correlated = 1;
% Choose default command line output for GUI_miso
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_miso wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = GUI_miso_OutputFcn(hObject, eventdata, handles) 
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
      case 'MRT' % choose MRT scheme
          handles.choice_Scheme = 'MRT';
      case 'EGT' % choose EGT scheme
          handles.choice_Scheme = 'EGT';
      case 'TAS' % choose TAS scheme
          handles.choice_Scheme = 'TAS';
      case 'ALL' % choose ALL scheme
          handles.choice_Scheme = 'ALL';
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
      case '1' 
          handles.choice_Nt = 1;
      case '2' 
          handles.choice_Nt = 2;
      case '4' 
          handles.choice_Nt = 4;
      case '6' 
          handles.choice_Nt = 6;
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

choice_Nt = handles.choice_Nt;
choice_Scheme = handles.choice_Scheme;
addpath('mat_files')
    
if(get(handles.radiobutton2,'Value') == 1)
    color_cor_1 = [0 0.4470 0.7410];
%     color_cor_2 = [0.8500 0.3250 0.0980];
%     color_cor_4 = [0.4660 0.6740 0.1880];
    
    if (choice_Nt == 1)
        load('miso_cor_1.mat');
        semilogy(SNR,BER_MRT,'LineWidth',1.5,'Marker','none','Color',color_cor_1,'DisplayName',sprintf('MRT, EGT, TAS - SISO'));
        legend('Location','southwest');
        hold on
        
    else
        file_name =  sprintf('miso_cor_%d.mat',choice_Nt);
        load(file_name)
        if choice_Nt == 2
            color_name = [0.8500 0.3250 0.0980];
        else
            color_name = [0.4660 0.6740 0.1880];
        end
   
        if(choice_Scheme == 'MRT')
            semilogy(SNR,BER_MRT,'Linestyle','none','Marker','o','MarkerSize',6,'Color',color_name,'DisplayName',sprintf('Correlated Channel, MRT(Simulation), Nt = %d',choice_Nt));
            hold on
            %semilogy(SNR,(MRT_Analytical(SNR,1,2,1)/N_t),'DisplayName',sprintf('Correlated Channel, MRT(Analytical), Nt = %d',choice_Nt));
            legend('Location','southwest');
        elseif(choice_Scheme == 'EGT') 
            semilogy(SNR,BER_EGT,'Linestyle','none','Marker','*','MarkerSize',6,'Color',color_name, 'DisplayName',sprintf('Correlated Channel, EGT(Simulation), Nt = %d',choice_Nt));
            hold on
            %semilogy(SNR,(EGT_Analytical(SNR,1,2,1)/N_t),'DisplayName',sprintf('Correlated Channel, EGT(Analytical), Nt = %d',choice_Nt));        
            legend('Location','southwest');
        elseif(choice_Scheme == 'TAS')
            semilogy(SNR,BER_TAS,'Linestyle','none','Marker','s','MarkerSize',6,'Color',color_name, 'DisplayName',sprintf('Correlated Channel, TAS(Simulation), Nt = %d',choice_Nt));
            hold on
            %semilogy(SNR,(TAS_Analytical(SNR,1,2,1)),'DisplayName',sprintf('Correlated Channel, TAS(Analytical), Nt = %d',choice_Nt));
            legend('Location','southwest');
        else
            %cla reset
            semilogy(SNR,BER_MRT,'Linestyle','none','Marker','o','MarkerSize',6,'Color',color_name,'DisplayName',sprintf('Correlated Channel, MRT(Simulation), Nt = %d',choice_Nt));
            hold on
            %semilogy(SNR,(MRT_Analytical(SNR,1,2,1)/N_t),'DisplayName',sprintf('Correlated Channel, MRT(Analytical), Nt = %d',choice_Nt));
            semilogy(SNR,BER_EGT,'Linestyle','none','Marker','*','MarkerSize',6,'Color',color_name, 'DisplayName',sprintf('Correlated Channel, EGT(Simulation), Nt = %d',choice_Nt));
            %semilogy(SNR,(EGT_Analytical(SNR,1,2,1)/N_t),'DisplayName',sprintf('Correlated Channel, EGT(Analytical), Nt = %d',choice_Nt));                
            semilogy(SNR,BER_TAS,'Linestyle','none','Marker','s','MarkerSize',6,'Color',color_name, 'DisplayName',sprintf('Correlated Channel, TAS(Simulation), Nt = %d',choice_Nt));
            %semilogy(SNR,(TAS_Analytical(SNR,1,2,1)),'DisplayName',sprintf('Correlated Channel, TAS(Analytical), Nt = %d',choice_Nt));
            legend('Location','southwest'); 
        end
    end
else
    if (choice_Nt == 1)
        load('miso_Nt_1.mat');
%         color_MRT = [0.3 0.8 1];
%         color_EGT = [1 0 0.3];
%         color_TAS = [0.1 1 0.6];
        color_cor_1 = [0 0.4470 0.7410];
        semilogy(SNR,BER_MRT,'LineWidth',1.5,'Marker','none','Color',color_cor_1,'DisplayName',sprintf('MRT, EGT, TAS - SISO'));
        legend('Location','southwest');
        hold on
    else
        if (choice_Nt == 2)
        load('miso_Nt_2.mat');
        color_MRT = [0 0 1];
        color_EGT = [1 0 0];
        color_TAS = [0 1 0];
        elseif(choice_Nt == 4)
        load('miso_Nt_4.mat');
        color_MRT = [1 0 1];
        color_EGT = [0.5 0.6 0.1];
        color_TAS = [0.8 0.3 0];
%     elseif(choice_Nt == 6)
%         load('miso_Nt_6.mat');
%         color_MRT = [0 0 0];
%         color_EGT = [0.3 0.7 0.9];
%         color_TAS = [0.5 0.2 0.5];
        end
    
    if(choice_Scheme == 'MRT')
        semilogy(SNR,BER_MRT,'Color',color_MRT,'Linestyle','none','Marker','o','MarkerSize',5,'DisplayName',sprintf('MRT(Simulation), Nt = %d',choice_Nt));
        hold on
        semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_MRT,'DisplayName',sprintf('MRT(Analytical), Nt = %d',choice_Nt));
        legend('Location','southwest');
        ylim([1e-8 1])

    elseif(choice_Scheme == 'EGT') 
        semilogy(SNR,BER_EGT,'Color',color_EGT,'Linestyle','none','Marker','*','MarkerSize',5, 'DisplayName',sprintf('EGT(Simulation), Nt = %d',choice_Nt));
        hold on
        semilogy(SNR,EGT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_EGT,'DisplayName',sprintf('EGT(Analytical), Nt = %d',choice_Nt));
        legend('Location','southwest');
        ylim([1e-8 1])
    elseif(choice_Scheme == 'TAS')
        semilogy(SNR,BER_TAS,'Color',color_TAS,'Linestyle','none','Marker','s','MarkerSize',5, 'DisplayName',sprintf('TAS(Simulation), Nt = %d',choice_Nt));
        hold on
        semilogy(SNR,TAS_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_TAS, 'DisplayName',sprintf('TAS(Analytical), Nt = %d',choice_Nt)); 
        legend('Location','southwest');
        ylim([1e-8 1])
    else
        %cla reset
        semilogy(SNR,BER_MRT,'Color',color_MRT,'Linestyle','none','Marker','o','MarkerSize',5,'DisplayName',sprintf('MRT(Simulation), Nt = %d',choice_Nt));
        hold on
        semilogy(SNR,MRT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_MRT,'DisplayName',sprintf('MRT(Analytical), Nt = %d',choice_Nt));
        semilogy(SNR,BER_EGT,'Color',color_EGT,'Linestyle','none','Marker','*','MarkerSize',5, 'DisplayName',sprintf('EGT(Simulation), Nt = %d',choice_Nt));
        semilogy(SNR,EGT_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_EGT,'DisplayName',sprintf('EGT(Analytical), Nt = %d',choice_Nt));
        semilogy(SNR,BER_TAS,'Color',color_TAS,'Linestyle','none','Marker','s','MarkerSize',5, 'DisplayName',sprintf('TAS(Simulation), Nt = %d',choice_Nt));
        semilogy(SNR,TAS_Analytical(SNR,1,2,N_t),'LineWidth',1.2,'Color',color_TAS, 'DisplayName',sprintf('TAS(Analytical), Nt = %d',choice_Nt)); 
        legend('Location','southwest'); 
        xlabel('Average SNR in dB');
        ylabel('Bit error rate');
        ylim([1e-8 1])
    end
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
title(sprintf('MISO system'))

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
cla reset


% --- Executes on button press in radiobutton2.
function radiobutton2_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton2
handles.correlated = get(hObject,'Value');
guidata(hObject, handles);
