clc
clear
close all
ay_TEC = [];
path = '.\Kale_Depremi\depremoncesi\';
liste = dir(path);
liste = liste(3:end);
for i = 31%:10: length (liste)
    fname = liste(i).name;
    YearMonth = fname(end-11:end-6)
    for day = str2double(fname(end-5:end-4)):str2double(fname(end-5:end-4))+4
    StationName =fname(1:end-12);
    if day<10
    data=importdata([path,StationName,YearMonth,'0',num2str(day),'.Std']);
    data_atm = importdata([path,StationName,YearMonth,'0',num2str(day),'_atmosp_indices.txt']);
    else
        [path,StationName,YearMonth,num2str(day),'.Std']
    data=importdata([path,StationName,YearMonth,num2str(day),'.Std']);
    data_atm = importdata([path,StationName,YearMonth,num2str(day),'_atmosp_indices.txt']);

    end
   % 
    textdata = data(:,2);
    plot(textdata), hold on
    atm_data = data_atm.data(2:end,2:end);
    atm_vek = atm_data(:)';

    
end

end


% COEFS = (cwt(VTEC,2880));
%     S = abs(COEFS.*COEFS);
%     imagesc(20*log10(flip(S)))
%     colormap(viridis)
