% clc; clear all;
clc;

try
    close all force;
    fprintf('[OK] All figures closed.\n');
catch ME
    fprintf('[WARNING] Failed to close figures: %s\n', ME.message);
end

cacheFolder = pwd; 
%Remove caches files
if isfolder(cacheFolder)
    SimuCacheFiles = dir(fullfile(cacheFolder, '*.slxc')); % Look for Simulink cache files
    TxtCacheFiles = dir(fullfile(cacheFolder,'*.txt')); 
    %combine all caches files
    files = [SimuCacheFiles;TxtCacheFiles];
    for j = 1:length(files)
        delete(fullfile(files(j).folder, files(j).name)); % Delete each file
        fprintf("Delete %s in %s \n",files(j).name,files(j).folder);
    end
    fprintf('--> Clean %s folder successfully .\n',cacheFolder);
else
    fprintf('"Can not delete caches files. Skipping remove caches files.\n');
end



scopes = find_system(bdroot, 'BlockType','Scope');
close_system(scopes);
fprintf("Close all scope successfully \n");