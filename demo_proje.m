clc
clear
close all
ay_TEC = [];
path = '.\depremoncesi\';
liste = dir(path);
liste = liste(3:end);
for i = 1%:10: length (liste)
    fname = liste(i).name;
    YearMonth = fname(end-11:end-6)
    for day = str2double(fname(end-5:end-4)):str2double(fname(end-5:end-4))+4
    StationName =fname(1:end-12)
    if day<10
    data=importdata([path,StationName,YearMonth,'0',num2str(day),'.txt']);
    data_atm = importdata([path,StationName,YearMonth,'0',num2str(day),'_atmosp_indices.txt']);
    else
    data=importdata([path,StationName,YearMonth,num2str(day),'.txt']);
    data_atm = importdata([path,StationName,YearMonth,num2str(day),'_atmosp_indices.txt']);

    end
   % 
    textdata = data.textdata;
    atm_data = data_atm.data(2:end,2:end);
    atm_vek = atm_data(:)';

    for i = 15:length(textdata)
        VTEC (i-14) = str2double(textdata(i,2));
    end
    VTEC (find(VTEC == 999.99))=NaN;
    figure, plot(VTEC)
end

end


% COEFS = (cwt(VTEC,2880));
%     S = abs(COEFS.*COEFS);
%     imagesc(20*log10(flip(S)))
%     colormap(viridis)
