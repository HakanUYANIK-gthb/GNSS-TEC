clc
clear
load deprem_Son_1D_hepsi.mat
load deprem_Onc_1D_hepsi.mat
load deprem_Son_1D_hepsi1.mat
load deprem_Onc_1D_hepsi1.mat

rng('shuffle')

[trainOnc,~,testOnc] = dividerand(190,0.75,0.0,0.25);
[trainOnc1,~,testOnc1] = dividerand(178,0.75,0.0,0.25);
[trainSon,~,testSon] = dividerand(166,0.75,0.0,0.25);
[trainSon1,~,testSon1] = dividerand(142,0.75,0.0,0.25);

birincigun_Trn = [DepOnc_1(trainOnc',:);DepOnc_1_1(trainOnc1',:);DepSon_1(trainSon',:);DepSon_1_1(trainSon1',:)];
ikincigun_Trn = [DepOnc_2(trainOnc',:);DepOnc_2_1(trainOnc1',:);DepSon_2(trainSon',:);DepSon_2_1(trainSon1',:)];
ucuncugun_Trn = [DepOnc_3(trainOnc',:);DepOnc_3_1(trainOnc1',:);DepSon_3(trainSon',:);DepSon_3_1(trainSon1',:)];
dorduncugun_Trn = [DepOnc_4(trainOnc',:);DepOnc_4_1(trainOnc1',:);DepSon_4(trainSon',:);DepSon_4_1(trainSon1',:)];
besincigun_Trn = [DepOnc_5(trainOnc',:);DepOnc_5_1(trainOnc1',:);DepSon_5(trainSon',:);DepSon_5_1(trainSon1',:)];
atm_Trn = [feature_DepOnc(trainOnc',:);feature_DepOnc1(trainOnc1',:);feature_DepSon(trainSon',:);feature_DepSon_1(trainSon1',:)];
Labels_Trn = categorical([zeros(size(trainOnc,2),1);zeros(size(trainOnc1,2),1);ones(size(trainSon,2),1);ones(size(trainSon1,2),1)]);

dsX1Train1 = arrayDatastore((birincigun_Trn)',IterationDimension=2);
dsX1Train2 = arrayDatastore((ikincigun_Trn)',IterationDimension=2);
dsX1Train3 = arrayDatastore((ucuncugun_Trn)',IterationDimension=2);
dsX1Train4 = arrayDatastore((dorduncugun_Trn)',IterationDimension=2);
dsX1Train5 = arrayDatastore((besincigun_Trn)',IterationDimension=2);
 dsX2Train = arrayDatastore((atm_Trn)',IterationDimension=2);
 dsTTrain = arrayDatastore(Labels_Trn);
 dsTrain = combine(dsX1Train1,dsX1Train2,dsX1Train3,dsX1Train4,dsX1Train5,dsX2Train,dsTTrain);
 %%
 birincigun_Tst = [DepOnc_1(testOnc',:);DepOnc_1_1(testOnc1',:);DepSon_1(testSon',:);DepSon_1_1(testSon1',:)];
ikincigun_Tst = [DepOnc_2(testOnc',:);DepOnc_2_1(testOnc1',:);DepSon_2(testSon',:);DepSon_2_1(testSon1',:)];
ucuncugun_Tst = [DepOnc_3(testOnc',:);DepOnc_3_1(testOnc1',:);DepSon_3(testSon',:);DepSon_3_1(testSon1',:)];
dorduncugun_Tst = [DepOnc_4(testOnc',:);DepOnc_4_1(testOnc1',:);DepSon_4(testSon',:);DepSon_4_1(testSon1',:)];
besincigun_Tst = [DepOnc_5(testOnc',:);DepOnc_5_1(testOnc1',:);DepSon_5(testSon',:);DepSon_5_1(testSon1',:)];
atm_Tst = [feature_DepOnc(testOnc',:);feature_DepOnc1(testOnc1',:);feature_DepSon(testSon',:);feature_DepSon_1(testSon1',:)];
Labels_Tst = categorical([zeros(size(testOnc,2),1);zeros(size(testOnc1,2),1);ones(size(testSon,2),1);ones(size(testSon1,2),1)]);

dsX1Test1 = arrayDatastore((birincigun_Tst)',IterationDimension=2);
dsX1Test2 = arrayDatastore((ikincigun_Tst)',IterationDimension=2);
dsX1Test3 = arrayDatastore((ucuncugun_Tst)',IterationDimension=2);
dsX1Test4 = arrayDatastore((dorduncugun_Tst)',IterationDimension=2);
dsX1Test5 = arrayDatastore((besincigun_Tst)',IterationDimension=2);
 dsX2Test = arrayDatastore((atm_Tst)',IterationDimension=2);
 dsTTest = arrayDatastore(Labels_Tst);
 dsTest = combine(dsX1Test1,dsX1Test2,dsX1Test3,dsX1Test4,dsX1Test5,dsX2Test,dsTTest);


 %%

 %%
 layers1 = [
    imageInputLayer([2880 1  1],"Name","image2dinput_1")
    convolution2dLayer(3,11,"Name","conv2d_1","Padding","same")
    batchNormalizationLayer("Name","batchnorm_1")
    reluLayer("Name","relu1")
    flattenLayer('Name','flatten1')
    concatenationLayer(1,6,Name="cat")
    fullyConnectedLayer(2,"Name","fc1")
    softmaxLayer("Name","softmax")
    classificationLayer("Name","classoutput")];

layers2 = [

    imageInputLayer([2880 1  1],"Name","image2dinput_2")
 convolution2dLayer(3,11,"Name","conv2d_2","Padding","same")
 batchNormalizationLayer("Name","batchnorm_2")
 reluLayer("Name","relu2")
    flattenLayer('Name','flatten2')];

layers3 = [

    imageInputLayer([2880 1  1],"Name","image2dinput_3")
   convolution2dLayer(3,11,"Name","conv2d_3","Padding","same")
   batchNormalizationLayer("Name","batchnorm_3")
    reluLayer("Name","relu3")
    flattenLayer('Name','flatten3')];

layers4 = [

    imageInputLayer([2880 1  1],"Name","image2dinput_4")
 convolution2dLayer(3,11,"Name","conv2d_4","Padding","same")
batchNormalizationLayer("Name","batchnorm_4")
    reluLayer("Name","relu4")
    flattenLayer('Name','flatten4')];
   
layers5 = [

    imageInputLayer([2880 1  1],"Name","image2dinput_5")
   convolution2dLayer(3,11,"Name","conv2d_5","Padding","same")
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
    'MaxEpochs',100, ...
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