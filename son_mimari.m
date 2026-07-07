close
clear all
clc

layers1 = [

    imageInputLayer([560 420 3],"Name","image2dinput_1")
    convolution2dLayer(5,8,"Name","conv2d_1")
    batchNormalizationLayer("Name","batchnorm_1")
    reluLayer("Name","relu1")
    flattenLayer('Name','flatten1')
    concatenationLayer(1,6,Name="cat")
    fullyConnectedLayer(2,"Name","fc1")
    softmaxLayer("Name","softmax")
    classificationLayer("Name","classoutput")];

layers2 = [

    imageInputLayer([560 420 3],"Name","image2dinput_2")
 convolution2dLayer(5,8,"Name","conv2d_2")
 reluLayer("Name","relu2")
    flattenLayer('Name','flatten2')];

layers3 = [

    imageInputLayer([560 420 3],"Name","image2dinput_3")
   convolution2dLayer(5,8,"Name","conv2d_3")
   batchNormalizationLayer("Name","batchnorm_3")
    reluLayer("Name","relu3")
    flattenLayer('Name','flatten3')];

layers4 = [

    imageInputLayer([560 420 3],"Name","image2dinput_4")
 convolution2dLayer(5,8,"Name","conv2d_4")
batchNormalizationLayer("Name","batchnorm_4")
    reluLayer("Name","relu4")
    flattenLayer('Name','flatten4')];
   
layers5 = [

    imageInputLayer([560 420 3],"Name","image2dinput_5")
   convolution2dLayer(5,8,"Name","conv2d_5")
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

              figure
                plot(lgraph)