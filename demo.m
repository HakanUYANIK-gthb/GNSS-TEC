clc
clear
close all
ay_TEC = [];
for k = 5
    k
%data = fscanf('ISTA00TUR_20230206.txt');
if k<10
    data=importdata(['MERS00TUR_2023020',num2str(k),'.txt']);
else
    data=importdata(['MERS00TUR_202302',num2str(k),'.txt']);
end
textdata = data.textdata;
for i = 15:length(textdata)
    VTEC (i-14) = str2double(textdata(i,2));
end
VTEC (find(VTEC == 999.99))=NaN;
% ay_TEC = [ay_TEC VTEC];
%sVTEC = [VTEC(1:500) VTEC(2500:end)];
%figure, plot((VTEC))
end
 figure, plot(VTEC)
  COEFS = (cwt(VTEC,2880));
    S = abs(COEFS.*COEFS);
    imagesc(20*log10(flip(S)))
   colormap(viridis)
