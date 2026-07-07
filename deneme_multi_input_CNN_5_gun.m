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

 %%
 layers1 = [

    imageInputLayer([224 224  3],"Name","image2dinput_1")
    convolution2dLayer(3,11,"Name","conv2d_1")
    batchNormalizationLayer("Name","batchnorm_1")
    reluLayer("Name","relu1")
    flattenLayer('Name','flatten1')
    concatenationLayer(1,6,Name="cat")
    fullyConnectedLayer(2,"Name","fc1")
    softmaxLayer("Name","softmax")
    classificationLayer("Name","classoutput")];

layers2 = [

    imageInputLayer([224 224  3],"Name","image2dinput_2")
 convolution2dLayer(3,11,"Name","conv2d_2")
 batchNormalizationLayer("Name","batchnorm_2")
 reluLayer("Name","relu2")
    flattenLayer('Name','flatten2')];

layers3 = [

    imageInputLayer([224 224  3],"Name","image2dinput_3")
   convolution2dLayer(3,11,"Name","conv2d_3")
   batchNormalizationLayer("Name","batchnorm_3")
    reluLayer("Name","relu3")
    flattenLayer('Name','flatten3')];

layers4 = [

    imageInputLayer([224 224  3],"Name","image2dinput_4")
 convolution2dLayer(3,11,"Name","conv2d_4")
batchNormalizationLayer("Name","batchnorm_4")
    reluLayer("Name","relu4")
    flattenLayer('Name','flatten4')];
   
layers5 = [

    imageInputLayer([224 224  3],"Name","image2dinput_5")
   convolution2dLayer(3,11,"Name","conv2d_5")
   batchNormalizationLayer("Name","batchnorm_5")
    reluLayer("Name","relu5")
    flattenLayer('Name','flatten5')];

layers6 = [
    
    featureInputLayer(600,'Name','input6')
    reluLayer("Name","relu6")
    flattenLayer('Name','flatten6')];

   lgraph = layerGraph(layers1);
   lgraph = addLayers(lgraph,layers2);
   lgraph = addLayers(lgraph,layers3);
   lgraph = addLayers(lgraph,layers4);
   lgraph = addLayers(lgraph,layers5);
   lgraph = addLayers(lgraph,layers6);


   lgraph = connectLayers(lgraph,'flatten2','cat/in2');
      lgraph = connectLayers(lgraph,'flatten3','cat/in3');
         lgraph = connectLayers(lgraph,'flatten4','cat/in4');
            lgraph = connectLayers(lgraph,'flatten5','cat/in5');
               lgraph = connectLayers(lgraph,'flatten6','cat/in6');
 %%
 options = trainingOptions('adam', ...
    'InitialLearnRate',0.0001, ...
    'MiniBatchSize',80,...
    'MaxEpochs',50, ...
    'Shuffle','every-epoch', ...
     'ValidationData',dsTest, ...
    'ValidationFrequency',20, ...
    'Verbose',false, ...
    'Plots','training-progress');

[net,info] = trainNetwork(dsTrain,lgraph,options);
testPred2 = classify(net,dsTest);
figure,confusionchart(testPred2,imdsTest1.Labels);
 cm = confusionmat(imdsTest1.Labels,testPred2);
stats = confusionmatStats(imdsTest1.Labels,testPred2)
perfMetrics = binaryPerfMetricsFromConfusion(cm)

