clc
clear
load net2.mat
load Test_Atm_feat.mat
features_ATM = [];
features_ATM = [features_ATM;feature_DepOnc];

imds1 = imageDatastore('.\classesTest\birinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds2 = imageDatastore('.\classesTest\ikinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds3 = imageDatastore('.\classesTest\ucuncu_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds4 = imageDatastore('.\classesTest\dorduncu_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds5 = imageDatastore('.\classesTest\besinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");

dort_D_img1 = dataduzelt_test (imds1);
dort_D_img2 = dataduzelt_test (imds2);
dort_D_img3 = dataduzelt_test (imds3);
dort_D_img4 = dataduzelt_test (imds4);
dort_D_img5 = dataduzelt_test (imds5);

   dsX11 = arrayDatastore(dort_D_img1,IterationDimension=4);
   dsX12 = arrayDatastore(dort_D_img2,IterationDimension=4);
   dsX13 = arrayDatastore(dort_D_img3,IterationDimension=4);
   dsX14 = arrayDatastore(dort_D_img4,IterationDimension=4);
   dsX15 = arrayDatastore(dort_D_img5,IterationDimension=4);

   dsX2F = arrayDatastore((features_ATM)',IterationDimension=2);
    dsTest = combine(dsX11,dsX12,dsX13,dsX14,dsX15,dsX2F);
    testPred2 = classify(net,dsTest)
    acc = 100*length(find(testPred2=="DepOnc"))/length (testPred2)