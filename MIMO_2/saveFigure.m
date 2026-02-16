function saveFigure(~,~)
   [fileName, pathName] = uiputfile('*.fig', 'Save Figure');
   
   if isequal(fileName, 0) || isequal(pathName, 0)
       return;
   end
   filePath = fullfile(pathName, fileName);
   
   % Save the current figure as a .fig file 
   savefig(gcf, filePath);
   disp(['Figure saved as: ' filePath]);
end