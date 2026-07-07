close
clear all
clc
volReader = @(x) matRead(x);
imds = imageDatastore('.\classes_3d\','IncludeSubfolders',true,'Labelsource','foldernames',...
    'FileExtensions','.mat','ReadFcn',volReader);

[imdsTrain,imdsValidation] =splitEachLabel(imds,0.9);
% XTrain=readall(imdsTrain);
% trainlabel=imdsTrain.Labels;
% 
% XTest=readall(imdsValidation);
% testlabel=imdsValidation.Labels;
   

%% cnn
layers = [
    image3dInputLayer([150 150 5 1],"Name","image3dinput")
    convolution3dLayer([9 9 4],16,"Name","conv3d","BiasLearnRateFactor",2,"Padding",[1 1 1;1 1 1],"Stride",[1 1 1])
    batchNormalizationLayer("Name","batchnorm_1")
    reluLayer("Name","relu1")
     maxPooling3dLayer([5 5 2],"Name","maxpool3d","Stride",[1 1 1])
%  %    dropoutLayer(0.4,'Name','drop1');
%     convolution3dLayer([3 3 2],16,"Name","conv3d2","BiasLearnRateFactor",2,"Padding",[1 1 1;1 1 1],"Stride",[1 1 1])
%    batchNormalizationLayer("Name","batchnorm_2")
% %      sigmoidLayer("sigmoid1_1")
% %      ElementWiseMultiplication(2, "elemMux_1");
%     reluLayer("Name","relu2")
%     maxPooling3dLayer([3 3 2],"Name","maxpool3d2","Stride",[1 1 1])
     dropoutLayer(0.5,'Name','drop2');
%     convolution3dLayer([3 3 2],64,"Name","conv3d3","BiasLearnRateFactor",2,"Padding",[1 1 1;1 1 1],"Stride",[1 1 1])
%    batchNormalizationLayer("Name","batchnorm_3")
%     reluLayer("Name","relu3")
%     maxPooling3dLayer([3 3 2],"Name","maxpool3d3","Stride",[1 1 1])
 %   fullyConnectedLayer(20)     
    fullyConnectedLayer(2,"Name","fc1")
    softmaxLayer("Name","softmax")
    classificationLayer("Name","classoutput")];
    lgraph = layerGraph(layers);

%
options = trainingOptions('sgdm', ...
    'MiniBatchSize', 16,...
    'InitialLearnRate',0.0001, ...
    'MaxEpochs',20, ...
    'Shuffle','every-epoch', ...
     'ValidationData',imdsValidation, ...
    'ValidationFrequency',20, ...
    'Verbose',false, ...
    'Plots','training-progress');

[net,info] = trainNetwork(imdsTrain,lgraph,options);
testPred2 = classify(net,imdsValidation);
accuracy = sum(testPred2 == imdsValidation.Labels)/numel(imdsValidation.Labels)
confusionchart(testPred2,imdsValidation.Labels);