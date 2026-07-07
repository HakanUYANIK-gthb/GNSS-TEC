clc
clear 


patch_size = 40;
hidden_dim = 256;
depth = 5;
kernel_size = 5;
num_classes = 2;
lgraph = layerGraph;
start1 = [
         imageInputLayer([2880 1 1],Normalization="none",Name='TEC-1')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding1", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu1_0")
         batchNormalizationLayer(Name="batchnorm1_0")
   ];


%% 1. input

lgraph = addLayers(lgraph,start1);
for i = 1:depth
    convMixer1 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv1_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu1_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm1_"+(2*i-1))
        additionLayer(2,Name="addition1_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv1_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu1_"+2*i)
        batchNormalizationLayer(Name="batchnorm1_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer1);
    lgraph = connectLayers(lgraph,"batchnorm1_"+2*(i-1),"depthwiseConv1_"+i);
    lgraph = connectLayers(lgraph,"batchnorm1_"+2*(i-1),"addition1_"+i+"/in2");
end
gapFc1 = [
    globalAveragePooling2dLayer(Name="GAP1")
    dropoutLayer
    flattenLayer('Name','flatten1')
    concatenationLayer(1,6,Name="cat")
    fullyConnectedLayer(num_classes)
    softmaxLayer('Name','softmax')
    classificationLayer('Name','classification')
    ];
lgraph = addLayers(lgraph,gapFc1);
lgraph = connectLayers(lgraph,"batchnorm1_"+2*depth,"GAP1");
%% 2. input
 start2 = [
         imageInputLayer([2880 1 1],Normalization="none",Name='TEC-2')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding2", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu2_0")
         batchNormalizationLayer(Name="batchnorm2_0")
   ];
lgraph = addLayers(lgraph,start2);
for i = 1:depth
    convMixer2 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv2_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu2_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm2_"+(2*i-1))
        additionLayer(2,Name="addition2_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv2_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu2_"+2*i)
        batchNormalizationLayer(Name="batchnorm2_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer2);
    lgraph = connectLayers(lgraph,"batchnorm2_"+2*(i-1),"depthwiseConv2_"+i);
    lgraph = connectLayers(lgraph,"batchnorm2_"+2*(i-1),"addition2_"+i+"/in2");
end
gapFc2 = [
    globalAveragePooling2dLayer(Name="GAP2")
    dropoutLayer
    flattenLayer('Name','flatten2')];
lgraph = addLayers(lgraph,gapFc2);
lgraph = connectLayers(lgraph,"batchnorm2_"+2*depth,"GAP2");
 lgraph = connectLayers(lgraph,'flatten2','cat/in2');
 %% 3. input
  start3 = [
         imageInputLayer([2880 1 1],Normalization="none",Name='TEC-3')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding3", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu3_0")
         batchNormalizationLayer(Name="batchnorm3_0")
   ];
lgraph = addLayers(lgraph,start3);
for i = 1:depth
    convMixer3 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv3_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu3_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm3_"+(2*i-1))
        additionLayer(2,Name="addition3_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv3_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu3_"+2*i)
        batchNormalizationLayer(Name="batchnorm3_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer3);
    lgraph = connectLayers(lgraph,"batchnorm3_"+2*(i-1),"depthwiseConv3_"+i);
    lgraph = connectLayers(lgraph,"batchnorm3_"+2*(i-1),"addition3_"+i+"/in2");
end
gapFc3 = [
    globalAveragePooling2dLayer(Name="GAP3")
    dropoutLayer
    flattenLayer('Name','flatten3')];
lgraph = addLayers(lgraph,gapFc3);
lgraph = connectLayers(lgraph,"batchnorm3_"+2*depth,"GAP3");
 lgraph = connectLayers(lgraph,'flatten3','cat/in3');
 %% 4. Input
  start4 = [
         imageInputLayer([2880 1 1],Normalization="none",Name='TEC-4')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding4", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu4_0")
         batchNormalizationLayer(Name="batchnorm4_0")
   ];
lgraph = addLayers(lgraph,start4);
for i = 1:depth
    convMixer4 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv4_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu4_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm4_"+(2*i-1))
        additionLayer(2,Name="addition4_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv4_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu4_"+2*i)
        batchNormalizationLayer(Name="batchnorm4_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer4);
    lgraph = connectLayers(lgraph,"batchnorm4_"+2*(i-1),"depthwiseConv4_"+i);
    lgraph = connectLayers(lgraph,"batchnorm4_"+2*(i-1),"addition4_"+i+"/in2");
end
gapFc4 = [
    globalAveragePooling2dLayer(Name="GAP4")
    dropoutLayer
    flattenLayer('Name','flatten4')];
lgraph = addLayers(lgraph,gapFc4);
lgraph = connectLayers(lgraph,"batchnorm4_"+2*depth,"GAP4");
 lgraph = connectLayers(lgraph,'flatten4','cat/in4');
  %% 5. Input
  start5 = [
         imageInputLayer([2880 1 1],Normalization="none",Name='TEC-5')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding5", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu5_0")
         batchNormalizationLayer(Name="batchnorm5_0")
   ];
lgraph = addLayers(lgraph,start5);
for i = 1:depth
    convMixer5 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv5_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu5_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm5_"+(2*i-1))
        additionLayer(2,Name="addition5_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv5_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu5_"+2*i)
        batchNormalizationLayer(Name="batchnorm5_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer5);
    lgraph = connectLayers(lgraph,"batchnorm5_"+2*(i-1),"depthwiseConv5_"+i);
    lgraph = connectLayers(lgraph,"batchnorm5_"+2*(i-1),"addition5_"+i+"/in2");
end
gapFc5 = [
    globalAveragePooling2dLayer(Name="GAP5")
    dropoutLayer
    flattenLayer('Name','flatten5')];
lgraph = addLayers(lgraph,gapFc5);
lgraph = connectLayers(lgraph,"batchnorm5_"+2*depth,"GAP5");
 lgraph = connectLayers(lgraph,'flatten5','cat/in5');
%% 6. Input
start6 = [
         imageInputLayer([600 1 1],Normalization="none", Name='Space-climate-data ')
         convolution2dLayer([patch_size 1], hidden_dim, ...
         Stride=patch_size, ...
         Name="patchEmbedding6", ...
         WeightsInitializer="glorot");
         geluLayer(Name="gelu6_0")
         batchNormalizationLayer(Name="batchnorm6_0")
   ];
lgraph = addLayers(lgraph,start6);
for i = 1:depth
    convMixer6 = [
        groupedConvolution2dLayer(kernel_size,1,"channel-wise",Name="depthwiseConv6_"+i,Padding="same",WeightsInitializer="glorot")
        reluLayer(Name="gelu6_"+(2*i-1))
        dropoutLayer
        batchNormalizationLayer(Name="batchnorm6_"+(2*i-1))
        additionLayer(2,Name="addition6_"+i)
        convolution2dLayer([1 1],hidden_dim,Name="pointwiseConv6_"+i,WeightsInitializer="glorot")
        reluLayer(Name="gelu6_"+2*i)
        batchNormalizationLayer(Name="batchnorm6_"+2*i)
               ];
    lgraph = addLayers(lgraph,convMixer6);
    lgraph = connectLayers(lgraph,"batchnorm6_"+2*(i-1),"depthwiseConv6_"+i);
    lgraph = connectLayers(lgraph,"batchnorm6_"+2*(i-1),"addition6_"+i+"/in2");
end
gapFc6 = [
    globalAveragePooling2dLayer(Name="GAP6")
    dropoutLayer
    flattenLayer('Name','flatten6')];
lgraph = addLayers(lgraph,gapFc6);
lgraph = connectLayers(lgraph,"batchnorm6_"+2*depth,"GAP6");
 lgraph = connectLayers(lgraph,'flatten6','cat/in6');
analyzeNetwork(lgraph)
load deprem_Onc_1D_26122023.mat
load deprem_Son_1D_26122023.mat


rng('shuffle')

[trainOnc,~,testOnc] = dividerand(596,0.75,0.0,0.25);
[trainSon,~,testSon] = dividerand(521,0.75,0.0,0.25);


birincigun_Trn = [DepOnc_1_1(trainOnc',:);DepSon_1_1(trainSon',:)];
ikincigun_Trn = [DepOnc_2_1(trainOnc',:);DepSon_2_1(trainSon',:)];
ucuncugun_Trn = [DepOnc_3_1(trainOnc',:);DepSon_3_1(trainSon',:)];
dorduncugun_Trn = [DepOnc_4_1(trainOnc',:);DepSon_4_1(trainSon',:)];
besincigun_Trn = [DepOnc_5_1(trainOnc',:);DepSon_5_1(trainSon',:)];
atm_Trn = [feature_DepOnc1(trainOnc',:);feature_DepSon_1(trainSon',:)];
Labels_Trn = categorical([zeros(size(trainOnc,2),1);ones(size(trainSon,2),1)]);

dsX1Train1 = arrayDatastore((birincigun_Trn)',IterationDimension=2);
dsX1Train2 = arrayDatastore((ikincigun_Trn)',IterationDimension=2);
dsX1Train3 = arrayDatastore((ucuncugun_Trn)',IterationDimension=2);
dsX1Train4 = arrayDatastore((dorduncugun_Trn)',IterationDimension=2);
dsX1Train5 = arrayDatastore((besincigun_Trn)',IterationDimension=2);
 dsX2Train = arrayDatastore((atm_Trn)',IterationDimension=2);
 dsTTrain = arrayDatastore(Labels_Trn);
 dsTrain = combine(dsX1Train1,dsX1Train2,dsX1Train3,dsX1Train4,dsX1Train5,dsX2Train,dsTTrain);
 %%
 birincigun_Tst = [DepOnc_1_1(testOnc',:);DepSon_1_1(testSon',:)];
ikincigun_Tst = [DepOnc_2_1(testOnc',:);DepSon_2_1(testSon',:)];
ucuncugun_Tst = [DepOnc_3_1(testOnc',:);DepSon_3_1(testSon',:)];
dorduncugun_Tst = [DepOnc_4_1(testOnc',:);DepSon_4_1(testSon',:)];
besincigun_Tst = [DepOnc_5_1(testOnc',:);DepSon_5_1(testSon',:)];
atm_Tst = [feature_DepOnc1(testOnc',:);feature_DepSon_1(testSon',:)];
Labels_Tst = categorical([zeros(size(testOnc,2),1);ones(size(testSon,2),1)]);

dsX1Test1 = arrayDatastore((birincigun_Tst)',IterationDimension=2);
dsX1Test2 = arrayDatastore((ikincigun_Tst)',IterationDimension=2);
dsX1Test3 = arrayDatastore((ucuncugun_Tst)',IterationDimension=2);
dsX1Test4 = arrayDatastore((dorduncugun_Tst)',IterationDimension=2);
dsX1Test5 = arrayDatastore((besincigun_Tst)',IterationDimension=2);
 dsX2Test = arrayDatastore((atm_Tst)',IterationDimension=2);
 dsTTest = arrayDatastore(Labels_Tst);
 dsTest = combine(dsX1Test1,dsX1Test2,dsX1Test3,dsX1Test4,dsX1Test5,dsX2Test,dsTTest);
 options = trainingOptions('adam', ...
    'InitialLearnRate',0.0001, ...
    'MiniBatchSize',48,...
    'MaxEpochs',50, ...
    'Shuffle','every-epoch', ...
     'ValidationData',dsTest, ...
    'ValidationFrequency',20, ...
    'Verbose',false, ...
    'Plots','training-progress');

[net,info] = trainNetwork(dsTrain,lgraph,options);
testPred2 = classify(net,dsTest);
figure,confusionchart(testPred2,Labels_Tst);
 cm = confusionmat(Labels_Tst,testPred2);
stats = confusionmatStats(Labels_Tst,testPred2)
perfMetrics = binaryPerfMetricsFromConfusion(cm)

load kaledeprem_Onc_1D_10112024.mat
load kaledeprem_Son_1D_10112024.mat


birincigun_Tst = [DepOnc_1_1;DepSon_1_1];
ikincigun_Tst = [DepOnc_2_1;DepSon_2_1];
ucuncugun_Tst = [DepOnc_3_1;DepSon_3_1];
dorduncugun_Tst = [DepOnc_4_1;DepSon_4_1];
besincigun_Tst = [DepOnc_5_1;DepSon_5_1];
atm_Tst = [feature_DepOnc1;feature_DepSon_1];
Labels_Tst = categorical([zeros(2,1);ones(2,1)]);

dsX1Test1 = arrayDatastore((birincigun_Tst)',IterationDimension=2);
dsX1Test2 = arrayDatastore((ikincigun_Tst)',IterationDimension=2);
dsX1Test3 = arrayDatastore((ucuncugun_Tst)',IterationDimension=2);
dsX1Test4 = arrayDatastore((dorduncugun_Tst)',IterationDimension=2);
dsX1Test5 = arrayDatastore((besincigun_Tst)',IterationDimension=2);
 dsX2Test = arrayDatastore((atm_Tst)',IterationDimension=2);
 dsTTest = arrayDatastore(Labels_Tst);
 dsTest = combine(dsX1Test1,dsX1Test2,dsX1Test3,dsX1Test4,dsX1Test5,dsX2Test,dsTTest);
testPred2 = classify(net,dsTest)
