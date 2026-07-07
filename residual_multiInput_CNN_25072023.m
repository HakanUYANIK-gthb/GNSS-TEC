clc
clear
load DepOnc_Atm_feat.mat
features_ATM = [];
features_ATM = [features_ATM;feature_DepOnc];
load DepOnc_Atm_feat2.mat
features_ATM = [features_ATM;feature_DepOnc];
load DepSon_Atm_feat.mat
features_ATM = [features_ATM;feature_DepSon];
load DepSon_Atm_feat2.mat
features_ATM = [features_ATM;feature_DepSon];
imds1 = imageDatastore('.\classes\birinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds2 = imageDatastore('.\classes\ikinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds3 = imageDatastore('.\classes\ucuncu_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds4 = imageDatastore('.\classes\dorduncu_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
imds5 = imageDatastore('.\classes\besinci_gun\',"IncludeSubfolders",true,"FileExtensions",".png","LabelSource","foldernames");
[imdsTrain1,imdsTest1] =splitEachLabel(imds1,0.75,"randomized");
%  imdsTrain1 = shuffle(imdsTrain1);
%  imdsTest1 = shuffle(imdsTest1);
% 
% [imdsTrain2,imdsTest2] =splitEachLabel(imds2,0.9,"randomized","Exclude");
% [imdsTrain3,imdsTest3] =splitEachLabel(imds3,0.9,"randomized","Exclude");
% [imdsTrain4,imdsTest4] =splitEachLabel(imds4,0.9,"randomized","Exclude");
% [imdsTrain5,imdsTest5] =splitEachLabel(imds5,0.9,"randomized","Exclude");

% Train
%  imdsTrn1 = dataDuzeltme_kadir(imdsTrain1.Files);
% imdsTrn2 = dataDuzeltme_kadir(imdsTrain2.Files);
% imdsTrn3 = dataDuzeltme_kadir(imdsTrain3.Files);
% imdsTrn4 = dataDuzeltme_kadir(imdsTrain4.Files);
% imdsTrn5 = dataDuzeltme_kadir(imdsTrain5.Files);
% % Test
%   imdsTst1 = dataDuzeltme_kadir(imdsTest1.Files);
% imdsTst2 = dataDuzeltme_kadir(imdsTest2.Files);
% imdsTst3 = dataDuzeltme_kadir(imdsTest3.Files);
% imdsTst4 = dataDuzeltme_kadir(imdsTest4.Files);
% imdsTst5 = dataDuzeltme_kadir(imdsTest5.Files);
%%
[imdsTrn1, imdsTst1,trnlist1,tstlist1] = duzeltme_kadir1(imdsTrain1.Files,imdsTest1.Files,imds1);
[imdsTrn2, imdsTst2,trnlist2,tstlist2] = duzeltme_kadir1(imdsTrain1.Files,imdsTest1.Files,imds2);
[imdsTrn3, imdsTst3,trnlist3,tstlist3] = duzeltme_kadir1(imdsTrain1.Files,imdsTest1.Files,imds3);
[imdsTrn4, imdsTst4,trnlist4,tstlist4] = duzeltme_kadir1(imdsTrain1.Files,imdsTest1.Files,imds4);
[imdsTrn5, imdsTst5,trnlist5,tstlist5] = duzeltme_kadir1(imdsTrain1.Files,imdsTest1.Files,imds5);
%%

[FeatTrain, FeatTest] = featuresduzeltme_kadir (features_ATM,imdsTrain1.Files,imdsTest1.Files);

   dsX1Train1 = arrayDatastore(imdsTrn1,IterationDimension=4);
   dsX1Train2 = arrayDatastore(imdsTrn2,IterationDimension=4);
   dsX1Train3 = arrayDatastore(imdsTrn3,IterationDimension=4);
   dsX1Train4 = arrayDatastore(imdsTrn4,IterationDimension=4);
   dsX1Train5 = arrayDatastore(imdsTrn5,IterationDimension=4);

 dsX2Train = arrayDatastore((FeatTrain)',IterationDimension=2);
 dsTTrain = arrayDatastore(imdsTrain1.Labels);
 dsTrain = combine(dsX1Train1,dsX1Train2,dsX1Train3,dsX1Train4,dsX1Train5,dsX2Train,dsTTrain);
 %%
   dsX1Test1 = arrayDatastore(imdsTst1,IterationDimension=4);
   dsX1Test2 = arrayDatastore(imdsTst2,IterationDimension=4);
   dsX1Test3 = arrayDatastore(imdsTst3,IterationDimension=4);
   dsX1Test4 = arrayDatastore(imdsTst4,IterationDimension=4);
   dsX1Test5 = arrayDatastore(imdsTst5,IterationDimension=4);

 dsX2Test = arrayDatastore((FeatTest)',IterationDimension=2);
 dsTTest = arrayDatastore(imdsTest1.Labels);
 dsTest = combine(dsX1Test1,dsX1Test2,dsX1Test3,dsX1Test4,dsX1Test5,dsX2Test,dsTTest);
%%

lgraph1 = layerGraph;
 layers1 = [
    imageInputLayer([224 224 3],"Name","image2dinput_1")
    convolution2dLayer(3, 11, "Name", "conv2d_1_1")
    batchNormalizationLayer("Name", "batchnorm_1_1")
    reluLayer("Name", "relu1_1")];
 lgraph1 = addLayers(lgraph1,layers1);
    templayers = additionLayer(2, "Name", "skipConnection1_1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_1_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_1_2")
    reluLayer("Name", "relu1_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection1_2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection1_3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten1')
    concatenationLayer(1, 6, Name="cat")
    fullyConnectedLayer(2, "Name", "fc1")
    softmaxLayer("Name", "softmax")
    classificationLayer("Name", "classoutput")];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_1_1","skipConnection1_1/in1");
          lgraph1 = connectLayers(lgraph1,"relu1_1","skipConnection1_1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_1_2","skipConnection1_2/in1");
          lgraph1 = connectLayers(lgraph1,"relu1_2","skipConnection1_2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection1_3","flatten1");
              lgraph1 = connectLayers(lgraph1,"skipConnection1_1","conv2d_1_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection1_2","skipConnection1_3/in1");
%         lgraph1 = connectLayers(lgraph1,"conv2d_2_1","skipConnection1_3/in2");
%%
 layers2 = [
    imageInputLayer([224 224 3],"Name","image2dinput_2")
    convolution2dLayer(3, 11, "Name", "conv2d_2_1")
    batchNormalizationLayer("Name", "batchnorm_2_1")
    reluLayer("Name", "relu2_1")];
 lgraph1 = addLayers(lgraph1,layers2);
    templayers = additionLayer(2, "Name", "skipConnection2_1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_2_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_2_2")
    reluLayer("Name", "relu2_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection2_2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection2_3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten2')
    ];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_2_1","skipConnection2_1/in1");
          lgraph1 = connectLayers(lgraph1,"relu2_1","skipConnection2_1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_2_2","skipConnection2_2/in1");
          lgraph1 = connectLayers(lgraph1,"relu2_2","skipConnection2_2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection2_3","flatten2");
              lgraph1 = connectLayers(lgraph1,"skipConnection2_1","conv2d_2_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection2_2","skipConnection2_3/in1");
%         lgraph1 = connectLayers(lgraph1,"conv2d_3_1","skipConnection2_3/in2");

lgraph1 = connectLayers(lgraph1,'flatten2','cat/in2');

    
%%
layers3 = [

     imageInputLayer([224 224 3],"Name","image2dinput_3")
    convolution2dLayer(3, 11, "Name", "conv2d_3_1")
    batchNormalizationLayer("Name", "batchnorm_3_1")
    reluLayer("Name", "relu3_1")];
 lgraph1 = addLayers(lgraph1,layers3);
    templayers = additionLayer(2, "Name", "skipConnection3_1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_3_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_3_2")
    reluLayer("Name", "relu3_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection3_2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection3_3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten3')
    ];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_3_1","skipConnection3_1/in1");
          lgraph1 = connectLayers(lgraph1,"relu3_1","skipConnection3_1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_3_2","skipConnection3_2/in1");
          lgraph1 = connectLayers(lgraph1,"relu3_2","skipConnection3_2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection3_3","flatten3");
              lgraph1 = connectLayers(lgraph1,"skipConnection3_1","conv2d_3_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection3_2","skipConnection3_3/in1");
%         lgraph1 = connectLayers(lgraph1,"conv2d_4_1","skipConnection3_3/in2");

lgraph1 = connectLayers(lgraph1,'flatten3','cat/in3');

    %%
layers4 = [

     imageInputLayer([224 224 3],"Name","image2dinput_4")
    convolution2dLayer(3, 11, "Name", "conv2d_4_1")
    batchNormalizationLayer("Name", "batchnorm_4_1")
    reluLayer("Name", "relu4_1")];
 lgraph1 = addLayers(lgraph1,layers4);
    templayers = additionLayer(2, "Name", "skipConnection4_1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_4_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_4_2")
    reluLayer("Name", "relu4_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection4_2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection4_3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten4')
    ];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_4_1","skipConnection4_1/in1");
          lgraph1 = connectLayers(lgraph1,"relu4_1","skipConnection4_1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_4_2","skipConnection4_2/in1");
          lgraph1 = connectLayers(lgraph1,"relu4_2","skipConnection4_2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection4_3","flatten4");
              lgraph1 = connectLayers(lgraph1,"skipConnection4_1","conv2d_4_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection4_2","skipConnection4_3/in1");
%         lgraph1 = connectLayers(lgraph1,"conv2d_5_1","skipConnection4_3/in2");

lgraph1 = connectLayers(lgraph1,'flatten4','cat/in4');
%%
   
layers5 = [

 imageInputLayer([224 224 3],"Name","image2dinput_5")
    convolution2dLayer(3, 11, "Name", "conv2d_5_1")
    batchNormalizationLayer("Name", "batchnorm_5_1")
    reluLayer("Name", "relu5_1")];
 lgraph1 = addLayers(lgraph1,layers5);
    templayers = additionLayer(2, "Name", "skipConnection5_1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_5_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_5_2")
    reluLayer("Name", "relu5_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection5_2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection5_3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten5')
    ];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_5_1","skipConnection5_1/in1");
          lgraph1 = connectLayers(lgraph1,"relu5_1","skipConnection5_1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_5_2","skipConnection5_2/in1");
          lgraph1 = connectLayers(lgraph1,"relu5_2","skipConnection5_2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection5_3","flatten5");
              lgraph1 = connectLayers(lgraph1,"skipConnection5_1","conv2d_5_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection5_2","skipConnection5_3/in1");
%         lgraph1 = connectLayers(lgraph1,"conv2d_1_1","skipConnection5_3/in2");

lgraph1 = connectLayers(lgraph1,'flatten5','cat/in5');

layers6 = [
    
    featureInputLayer(600,'Name','input6')
    batchNormalizationLayer("Name", "batchnorm_6_1")
    reluLayer("Name","relu6")
    flattenLayer('Name','flatten6')];
lgraph1 = addLayers(lgraph1,layers6); 
 lgraph1 = connectLayers(lgraph1,'flatten6','cat/in6');

%%
        lgraph1 = connectLayers(lgraph1,"conv2d_2_1","skipConnection1_3/in2");
        lgraph1 = connectLayers(lgraph1,"conv2d_3_1","skipConnection2_3/in2");
        lgraph1 = connectLayers(lgraph1,"conv2d_5_1","skipConnection4_3/in2");
        lgraph1 = connectLayers(lgraph1,"conv2d_4_1","skipConnection3_3/in2");
        lgraph1 = connectLayers(lgraph1,"conv2d_1_1","skipConnection5_3/in2");


%%



  options = trainingOptions('adam', ...
    'InitialLearnRate',0.0001, ...
    'MiniBatchSize',64,...
    'MaxEpochs',80, ...
    'Shuffle','every-epoch', ...
     'ValidationData',dsTest, ...
    'ValidationFrequency',50, ...
    'Verbose',false, ...
    'Plots','training-progress');

[net,info] = trainNetwork(dsTrain,lgraph1,options);
testPred2 = classify(net,dsTest);
figure,confusionchart(testPred2,imdsTest1.Labels);
 cm = confusionmat(imdsTest1.Labels,testPred2);
stats = confusionmatStats(imdsTest1.Labels,testPred2)
perfMetrics = binaryPerfMetricsFromConfusion(cm)





              
