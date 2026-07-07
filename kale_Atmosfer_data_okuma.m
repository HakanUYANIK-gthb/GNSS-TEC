clc; clear;
folder = 'depremoncesi';
files = dir(fullfile(fullfile(pwd,folder), '*_atmosp_indices.txt'));
activity = 'retrieve';
for i = 1% : length(files)
    filename = files(i).name;
    outputdir = fullfile(pwd,folder);
    fid = fopen(fullfile(outputdir,filename),'rt');
        tmp = textscan(fid,'%s','Delimiter','\n');
        fclose(fid);
        tmp = tmp{1};
        idx = cellfun(@length, tmp);
        idxf = find(idx == 40);
        tmp = tmp(idxf(2:end));
        result2 = regexp(tmp,' +','split');
        result2 = cat(1,result2{:});
        vsw = str2double(result2(:,4)); %SW Plasma Speed, km/s
        kp = str2double(result2(:,5)); kp = kp/10; %Kp index
        ssn = str2double(result2(:,6)); %R (Sunspot No.)
        dst = str2double(result2(:,7)); %Dst-index, nT
        ap = str2double(result2(:,8)); %ap_index, nT
        f107 = str2double(result2(:,9)); %f10.7_index
end