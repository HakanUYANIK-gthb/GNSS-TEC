clc
clear
close all
load kale_depremOncesi_10112024.mat
DepOnc_1_1 = [];
DepOnc_2_1 = [];
DepOnc_3_1 = [];
DepOnc_4_1 = [];
DepOnc_5_1 = [];
feature_DepOnc1 = [];
    thr = 50;
for i = 0:3
    i
%     tensor_data = [];
    gecF = [];
        
          s1 = data_TEC (5*i+1,:);
          kad1 = isnan(s1);
           s2 = data_TEC (5*i+2,:);
          kad2 = isnan(s2);
           s3 = data_TEC (5*i+3,:);
          kad3 = isnan(s3);
           s4 = data_TEC (5*i+4,:);
          kad4 = isnan(s4);
           s5 = data_TEC (5*i+5,:);
          kad5 = isnan(s5);

          if ((sum(kad1)<thr) & (sum(kad2)<thr) & (sum(kad3)<thr) & (sum(kad4)<thr) & (sum(kad5)<thr)) 
%              okunan_dosya (a)= i; 
           %%
          sAf1 = data_ATM (5*i+1,:);
          sAf2 = data_ATM (5*i+2,:);
          sAf3 = data_ATM (5*i+3,:);
          sAf4 = data_ATM (5*i+4,:);
          sAf5 = data_ATM (5*i+5,:);
          gecF = [gecF sAf1 sAf2 sAf3 sAf4 sAf5];
          %%
          for j = 1:5
           s = data_TEC (5*i+j,:);
           s = fillmissing(s,'spline',2,'EndValues','nearest');
%             figure, plot(s1, 'r')
%             hold on
%             plot (s, 'blue')

%           img = sigToimg(s);
           if j ==1 
               DepOnc_1_1 =[DepOnc_1_1;s];
         elseif j ==2
             DepOnc_2_1 =[DepOnc_2_1;s]  ;
         elseif j ==3
              DepOnc_3_1 =[DepOnc_3_1;s]  ;
         elseif j ==4
             DepOnc_4_1 =[DepOnc_4_1;s]  ;
         else
              DepOnc_5_1 =[DepOnc_5_1;s]  ;
          end
%   
         end
%        
   end
  if length(gecF) == 600
      feature_DepOnc1 = [feature_DepOnc1;gecF];
   end
end
 save kaledeprem_Onc_1D_10112024.mat DepOnc_1_1 DepOnc_2_1 DepOnc_3_1 DepOnc_4_1 DepOnc_5_1 feature_DepOnc1
  
 clear
load kale_depremSonrasi_10112024.mat
DepSon_1_1 = [];
DepSon_2_1 = [];
DepSon_3_1 = [];
DepSon_4_1 = [];
DepSon_5_1 = [];
feature_DepSon_1 = [];
  
    thr = 20;
for i = 0:3
    
%     tensor_data = [];
    gecF = [];
        
          s1 = data_TEC (5*i+1,:);
          kad1 = isnan(s1);
           s2 = data_TEC (5*i+2,:);
          kad2 = isnan(s2);
           s3 = data_TEC (5*i+3,:);
          kad3 = isnan(s3);
           s4 = data_TEC (5*i+4,:);
          kad4 = isnan(s4);
           s5 = data_TEC (5*i+5,:);
          kad5 = isnan(s5);

          if ((sum(kad1)<thr) & (sum(kad2)<thr) & (sum(kad3)<thr) & (sum(kad4)<thr) & (sum(kad5)<thr)) 
%              okunan_dosya (a)= i; 
           %%
          sAf1 = data_ATM (5*i+1,:);
          sAf2 = data_ATM (5*i+2,:);
          sAf3 = data_ATM (5*i+3,:);
          sAf4 = data_ATM (5*i+4,:);
          sAf5 = data_ATM (5*i+5,:);
          gecF = [gecF sAf1 sAf2 sAf3 sAf4 sAf5];
          %%
          for j = 1:5
           s = data_TEC (5*i+j,:);
           s = fillmissing(s,'spline',2,'EndValues','nearest');
%             figure, plot(s1, 'r')
%             hold on
%             plot (s, 'blue')

%           img = sigToimg(s);
           if j ==1 
               DepSon_1_1 =[DepSon_1_1;s];
         elseif j ==2
             DepSon_2_1 =[DepSon_2_1;s]  ;
         elseif j ==3
              DepSon_3_1 =[DepSon_3_1;s]  ;
         elseif j ==4
             DepSon_4_1 =[DepSon_4_1;s]  ;
         else
              DepSon_5_1 =[DepSon_5_1;s]  ;
          end
%   
         end
%        
   end
  if length(gecF) == 600
      feature_DepSon_1 = [feature_DepSon_1;gecF];
   end
end
 save kaledeprem_Son_1D_10112024.mat DepSon_1_1 DepSon_2_1 DepSon_3_1 DepSon_4_1 DepSon_5_1 feature_DepSon_1