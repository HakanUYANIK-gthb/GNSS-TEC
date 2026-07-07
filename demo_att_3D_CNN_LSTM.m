close
clear all
clc
volReader = @(x) matRead(x);
imds = imageDatastore('.\classes\','IncludeSubfolders',true,'Labelsource','foldernames',...
    'FileExtensions','.mat','ReadFcn',volReader);

[imdsTrain,imdsValidation] =splitEachLabel(imds,0.9);
XTrain=readall(imdsTrain);
trainlabel=imdsTrain.Labels;

XTest=readall(imdsValidation);
testlabel=imdsValidation.Labels;
load net

options = trainingOptions('adam', ...
    'MiniBatchSize',12, ...
    'MaxEpochs',30, ...
    'InitialLearnRate',1e-4, ...
    'Shuffle','every-epoch', ...
    'ValidationData',{XTest, categorical(grp2idx(testlabel))}, ...
    'Verbose',false, ...
    'Plots','training-progress');
etiketler=grp2idx(trainlabel);
 etiketler2=categorical(etiketler);

trainedNet = trainNetwork(XTrain,etiketler2,lgraph,options);
testPred2 = classify(trainedNet,XTest);
accuracy = sum(testPred2 == testlabel)/numel(testlabel)