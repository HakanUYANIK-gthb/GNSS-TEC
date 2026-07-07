clc
clear
load depremoncesi.mat
feature_DepOnc = [];

for i = 0:276
    i
    gecF = [];
  for j = 1:5
          s = data_ATM (5*i+j,:);
         
          gecF = [gecF s];
          
 end
feature_DepOnc = [feature_DepOnc;gecF];

        end   