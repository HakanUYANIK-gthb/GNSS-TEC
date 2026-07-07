clc
clear
close all
data_TEC = [];
data_ATM = [];
%path = '.\testveri\';
path = 'D:\ionolabtecv1.38\erman_hoca_gonderdi_yeni_data_22122023\depremoncesi\';

liste = dir(path);
liste = liste(3:end);
otuz_aylar = [4 6 9 11];
lst = 1;
for j = 1:10:30%7630%7120%length (liste)
    fname = liste(j).name
    fnameliste(lst,:) =liste(j).name;
    lst = lst+1;
    Year =fname(end-11:end-8);
    Month = fname(end-7:end-6);
    day = fname(end-5:end-4);
    StationName =fname(1:end-12);
    %%
    if (str2double(Month) == 2) & (mod(str2double(Year),4)~=0)
        for i = str2double(day):str2double(day)+4
            if i<10
            [path,StationName,Year,Month,'0',num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,'0',num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,'0',num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            elseif (i>=10) & (i<29)
            [path,StationName,Year,Month,num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            else
            Month = num2str(str2double(Month)+1); 
            [path,StationName,Year,'0',(Month),'0',num2str(i-28),'.txt']
            data=importdata([path,StationName,Year,'0',(Month),'0',num2str(i-28),'.txt']);
            data_atm = importdata([path,StationName,Year,'0',(Month),'0',num2str(i-28),'_atmosp_indices.txt']);   
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];            
            Month = num2str(str2double(Month)-1);   
            end
        end
    elseif (str2double(Month) == 2) & (mod(str2double(Year),4)==0)
        for i = str2double(day):str2double(day)+4
            if i<10
            [path,StationName,Year,Month,'0',num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,'0',num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,'0',num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            elseif (i>=10) & (i<30)
            [path,StationName,Year,Month,num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            else
            [path,StationName,Year,'0',(Month),'0',num2str(i-29),'.txt']
            data=importdata([path,StationName,Year,'0',(Month),'0',num2str(i-29),'.txt']);
            data_atm = importdata([path,StationName,Year,'0',(Month),'0',num2str(i-29),'_atmosp_indices.txt']); 
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            Month = num2str(str2double(Month)-1);   
            end
        end  
    elseif sum(str2double(Month)==otuz_aylar)
         for i = str2double(day):str2double(day)+4
            if i<10
            [path,StationName,Year,Month,'0',num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,'0',num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,'0',num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            elseif (i>=10) & (i<31)
            [path,StationName,Year,Month,num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            else
            if (str2double(Month)<10) 
                 Month = num2str(str2double(Month)+1);
                 if str2double(Month)>=10 %% bu lazım aşağıya
                 [path,StationName,Year,(Month),'0',num2str(i-30),'.txt']
                 data=importdata([path,StationName,Year,(Month),'0',num2str(i-30),'.txt']);
                 data_atm = importdata([path,StationName,Year,(Month),'0',num2str(i-30),'_atmosp_indices.txt']);
                  [VTEC, ATEC] = TECread (data,data_atm );
                  data_TEC = [data_TEC;VTEC];
                  data_ATM = [data_ATM;ATEC];
                 else
                 [path,StationName,Year,'0',(Month),'0',num2str(i-30),'.txt']
                 data=importdata([path,StationName,Year,'0',(Month),'0',num2str(i-30),'.txt']);
                 data_atm = importdata([path,StationName,Year,'0',(Month),'0',num2str(i-30),'_atmosp_indices.txt']);
                 [VTEC, ATEC] = TECread (data,data_atm );
                 data_TEC = [data_TEC;VTEC];
                 data_ATM = [data_ATM;ATEC];
                 end
                 Month = num2str(str2double(Month)-1); 
                else
                Month = num2str(str2double(Month)+1);
                [path,StationName,Year,(Month),'0',num2str(i-30),'.txt']
                data=importdata([path,StationName,Year,(Month),'0',num2str(i-30),'.txt']);
                data_atm = importdata([path,StationName,Year,(Month),'0',num2str(i-30),'_atmosp_indices.txt']); 
                [VTEC, ATEC] = TECread (data,data_atm );
                data_TEC = [data_TEC;VTEC];
                data_ATM = [data_ATM;ATEC];
                Month = num2str(str2double(Month)-1); 
            end
        end
        end 
    else
        for i = str2double(day):str2double(day)+4
            if i<10
            [path,StationName,Year,Month,'0',num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,'0',num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,'0',num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            elseif (i>=10) & (i<32)
            [path,StationName,Year,Month,num2str(i),'.txt']
            data=importdata([path,StationName,Year,Month,num2str(i),'.txt']);
            data_atm = importdata([path,StationName,Year,Month,num2str(i),'_atmosp_indices.txt']);
            [VTEC, ATEC] = TECread (data,data_atm );
            data_TEC = [data_TEC;VTEC];
            data_ATM = [data_ATM;ATEC];
            else
            if  (str2double(Month)<10) 
                 Month = num2str(str2double(Month)+1);
                 if str2double(Month)>=10 %% bu lazım aşağıya
                 [path,StationName,Year,(Month),'0',num2str(i-31),'.txt']
                 data=importdata([path,StationName,Year,(Month),'0',num2str(i-31),'.txt']);
                 data_atm = importdata([path,StationName,Year,(Month),'0',num2str(i-31),'_atmosp_indices.txt']);
                 [VTEC, ATEC] = TECread (data,data_atm );
                 data_TEC = [data_TEC;VTEC];
                 data_ATM = [data_ATM;ATEC];
                 else
                 [path,StationName,Year,'0',(Month),'0',num2str(i-31),'.txt']
                 data=importdata([path,StationName,Year,'0',(Month),'0',num2str(i-31),'.txt']);
                 data_atm = importdata([path,StationName,Year,'0',(Month),'0',num2str(i-31),'_atmosp_indices.txt']);
                 [VTEC, ATEC] = TECread (data,data_atm );
                 data_TEC = [data_TEC;VTEC];
                 data_ATM = [data_ATM;ATEC];
                 end
                 Month = num2str(str2double(Month)-1); 
            elseif (str2double(Month) == 12)
                Month = '1';
                Year = num2str(str2double(Year)+1);
                [path,StationName,Year,'0',(Month),'0',num2str(i-31),'.txt']
                data=importdata([path,StationName,Year,'0',(Month),'0',num2str(i-31),'.txt']);
                data_atm = importdata([path,StationName,Year,'0',(Month),'0',num2str(i-31),'_atmosp_indices.txt']);   
                [VTEC, ATEC] = TECread (data,data_atm );
                data_TEC = [data_TEC;VTEC];
                data_ATM = [data_ATM;ATEC];
                Month = '12';
                Year = num2str(str2double(Year)-1);
            else
                Month = num2str(str2double(Month)+1);
                [path,StationName,Year,(Month),'0',num2str(i-31),'.txt']
                data=importdata([path,StationName,Year,(Month),'0',num2str(i-31),'.txt']);
                data_atm = importdata([path,StationName,Year,(Month),'0',num2str(i-31),'_atmosp_indices.txt']);   
                 [VTEC, ATEC] = TECread (data,data_atm );
                data_TEC = [data_TEC;VTEC];
                data_ATM = [data_ATM;ATEC];
                Month = num2str(str2double(Month)-1); 
            end
        end
        end 
    end
end
save depremOncesi_26122023.mat data_ATM data_TEC
   

