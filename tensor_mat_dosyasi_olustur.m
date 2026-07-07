clc
clear
close all
load depremoncesi.mat
feature_DepOnc = [];
    a = 1;
    b = 1;
    c = 1;
    d = 1;
    e = 1;
    thr = 30;
for i = 0:276
    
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
             okunan_dosya (a)= i; 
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
            figure, plot(s1, 'r')
            hold on
            plot (s, 'blue')
          img = sigToimg(s);
          if j ==1 
          imwrite(img,fullfile(['.\classesTest\birinci_gun','\',num2str(a),'.png']))
          a = a+1;
         elseif j ==2
             imwrite(img,fullfile(['.\classesTest\ikinci_gun','\',num2str(b),'.png']))
               b = b+1;
         elseif j ==3
             imwrite(img,fullfile(['.\classesTest\ucuncu_gun','\',num2str(c),'.png']))
               c = c+1;
         elseif j ==4
             imwrite(img,fullfile(['.\classesTest\dorduncu_gun','\',num2str(d),'.png']))
               d = d+1;
         else
             imwrite(img,fullfile(['.\classesTest\besinci_gun','\',num2str(e),'.png'])) 
               e = e+1;
          end

         end

   end
  if length(gecF) == 600
      feature_DepOnc = [feature_DepOnc;gecF];
   end
end
save Test_Atm_feat.mat feature_DepOnc
  
clear
load depremsonrasi2.mat
feature_DepSon = [];
    a = 1;
    b = 1;
    c = 1;
    d = 1;
    e = 1;
for i = 0:232
    i
   % tensor_data = [];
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
           img = sigToimg(s);
         % tensor_data (:,:,j,1) =(imG);
         if j ==1 
          imwrite(img,fullfile(['.\classes\birinci_gun\DepSon','\',num2str(a),'.png']))
              a = a+1;
         elseif j ==2
             imwrite(img,fullfile(['.\classes\ikinci_gun\DepSon','\',num2str(b),'.png']))
                 b = b+1;
         elseif j ==3
             imwrite(img,fullfile(['.\classes\ucuncu_gun\DepSon','\',num2str(c),'.png']))
                 c = c+1;
         elseif j ==4
             imwrite(img,fullfile(['.\classes\dorduncu_gun\DepSon','\',num2str(d),'.png']))
                d = d+1;
         else
             imwrite(img,fullfile(['.\classes\besinci_gun\DepSon','\',num2str(e),'.png']))
                 e = e+1;
         end


  end  
   if length(gecF) == 600
      feature_DepSon = [feature_DepSon;gecF];
  end

          end
end
save DepSon_Atm_feat2.mat feature_DepSon