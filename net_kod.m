lgraph = layerGraph();
tempLayers = [
    sequenceInputLayer([150 150 5 1],"Name","input")
    sequenceFoldingLayer("Name","fold")];
lgraph = addLayers(lgraph,tempLayers);

tempLayers = [
    convolution3dLayer([5 5 4],16,"Name","conv3d_1","BiasLearnRateFactor",2,"Padding",[1 1 1;1 1 1])
    batchNormalizationLayer("Name","batchnorm_1")
    reluLayer("Name","relu1")
    maxPooling3dLayer([3 3 2],"Name","maxpool3d_1")
    convolution3dLayer([5 5 2],8,"Name","conv3d2_1","BiasLearnRateFactor",2,"Padding",[1 1 1;1 1 1])
    batchNormalizationLayer("Name","batchnorm_2")
    reluLayer("Name","relu2")
    maxPooling3dLayer([3 3 2],"Name","maxpool3d2")
    convolution3dLayer([5 5 4],8,"Name","conv3d_2","BiasLearnRateFactor",2,"Padding","same")
    reluLayer("Name","relu_2_1_1_5")
    convolution3dLayer([5 5 2],8,"Name","conv3d_3","BiasLearnRateFactor",2,"Padding","same")];
lgraph = addLayers(lgraph,tempLayers);

tempLayers = [
    maxPooling3dLayer([3 3 2],"Name","maxpool3d_2","Padding","same")
    convolution3dLayer([5 5 2],8,"Name","conv3d2_2","BiasLearnRateFactor",2,"Padding","same")
    reluLayer("Name","relu_2_1_1_6")
    convolution3dLayer([5 5 2],8,"Name","conv3d2_3","BiasLearnRateFactor",2,"Padding","same")
    sigmoidLayer("sigmoid_1_1_1_3")];
lgraph = addLayers(lgraph,tempLayers);

tempLayers = ElementWiseMultiplication(2,"mul_1_1_1_3");
lgraph = addLayers(lgraph,tempLayers);

tempLayers = [
    sequenceUnfoldingLayer("Name","unfold")
    flattenLayer("Name","flatten")
    lstmLayer(100,"Name","lstm","OutputMode","last")
    fullyConnectedLayer(50,"Name","fc0")
    reluLayer("Name","ReLu2")
    dropoutLayer(0.4,"Name","drop1")
    fullyConnectedLayer(2,"Name","fc1")
    softmaxLayer("Name","softmax")
    classificationLayer("Name","classoutput")];
lgraph = addLayers(lgraph,tempLayers);
lgraph = connectLayers(lgraph,"fold/out","conv3d_1");
lgraph = connectLayers(lgraph,"fold/miniBatchSize","unfold/miniBatchSize");
lgraph = connectLayers(lgraph,"conv3d_3","maxpool3d_2");
lgraph = connectLayers(lgraph,"conv3d_3","mul_1_1_1_3/in1");
lgraph = connectLayers(lgraph,"sigmoid_1_1_1_3","mul_1_1_1_3/in2");
lgraph = connectLayers(lgraph,"mul_1_1_1_3","unfold/in");
clear tempLayers;
analyzeNetwork(lgraph)