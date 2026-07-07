clear
% lgraph1 = layerGraph;
%  layers1 = [
%     imageInputLayer([224 224 3],"Name","image2dinput_1")
%     convolution2dLayer(3, 11, "Name", "conv2d_1")
%     batchNormalizationLayer("Name", "batchnorm_1")
%     reluLayer("Name", "relu1")
%     convolution2dLayer(3, 11, "Name", "conv2d_1_2","Padding","same")
%     batchNormalizationLayer("Name", "batchnorm_1_2")
%     reluLayer("Name", "relu1_2")];
%     lgraph1 = addLayers(lgraph1,layers1);
%     
%     templayers = additionLayer(2, "Name", "skipConnection1");
%     lgraph1 = addLayers(lgraph1, templayers);
%     
%     templayers = [  flattenLayer('Name', 'flatten1')
%     concatenationLayer(1, 6, Name="cat")
%     fullyConnectedLayer(2, "Name", "fc1")
%     softmaxLayer("Name", "softmax")
%     classificationLayer("Name", "classoutput")];
%     lgraph1 = addLayers(lgraph1, templayers);
%      lgraph1 = connectLayers(lgraph1,"relu1_2","skipConnection1/in1");
%     lgraph1 = connectLayers(lgraph1,"conv2d_1","skipConnection1/in2");
%         lgraph1 = connectLayers(lgraph1,"skipConnection1","flatten1");
% 
% 

lgraph1 = layerGraph;
 layers1 = [
    imageInputLayer([224 224 3],"Name","image2dinput_1")
    convolution2dLayer(3, 11, "Name", "conv2d_1")
    batchNormalizationLayer("Name", "batchnorm_1")
    reluLayer("Name", "relu1")];
 lgraph1 = addLayers(lgraph1,layers1);
    templayers = additionLayer(2, "Name", "skipConnection1");
    lgraph1 = addLayers(lgraph1, templayers);
    templayers = [convolution2dLayer(3, 11, "Name", "conv2d_1_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_1_2")
    reluLayer("Name", "relu1_2")];
 lgraph1 = addLayers(lgraph1, templayers);
   
    templayers = additionLayer(2, "Name", "skipConnection2");
    lgraph1 = addLayers(lgraph1, templayers);

     templayers = additionLayer(2, "Name", "skipConnection3");
lgraph1 = addLayers(lgraph1, templayers);
    
    templayers = [  flattenLayer('Name', 'flatten1')
    concatenationLayer(1, 6, Name="cat")
    fullyConnectedLayer(2, "Name", "fc1")
    softmaxLayer("Name", "softmax")
    classificationLayer("Name", "classoutput")];
lgraph1 = addLayers(lgraph1, templayers);
        lgraph1 = connectLayers(lgraph1,"conv2d_1","skipConnection1/in1");
          lgraph1 = connectLayers(lgraph1,"relu1","skipConnection1/in2");

     lgraph1 = connectLayers(lgraph1,"conv2d_1_2","skipConnection2/in1");
          lgraph1 = connectLayers(lgraph1,"relu1_2","skipConnection2/in2");

        lgraph1 = connectLayers(lgraph1,"skipConnection3","flatten1");
              lgraph1 = connectLayers(lgraph1,"skipConnection1","conv2d_1_2");

        lgraph1 = connectLayers(lgraph1,"skipConnection2","skipConnection3/in1");
        lgraph1 = connectLayers(lgraph1,"conv2d_1","skipConnection3/in2");
%%
layers2 = [

    imageInputLayer([224 224  3],"Name","image2dinput_2")
 convolution2dLayer(3,11,"Name","conv2d_2_1")
 batchNormalizationLayer("Name","batchnorm_2_1")
 reluLayer("Name","relu2_1")];
templayers = additionLayer(2, "Name", "skipConnection4");
layers2 = [layers2;templayers];
templayers = [convolution2dLayer(3,5,"Name","conv2d_2_2","Padding","same")
 batchNormalizationLayer("Name","batchnorm_2_2")
 reluLayer("Name","relu2_2")];
layers2 = [layers2;templayers;flattenLayer('Name','flatten2')];
lgraph1 = addLayers(lgraph1,layers2); 
lgraph1 = connectLayers(lgraph1,'flatten2','cat/in2');
   lgraph1 = connectLayers(lgraph1,"conv2d_2_1","skipConnection4/in2");
%%
layers3 = [

    imageInputLayer([224 224  3],"Name","image2dinput_3")
   convolution2dLayer(3,11,"Name","conv2d_3")
   batchNormalizationLayer("Name","batchnorm_3")
    reluLayer("Name","relu3")];
    templayers = additionLayer(2, "Name", "skipConnection5");
layers3 = [layers3;templayers;flattenLayer('Name','flatten3')];
lgraph1 = addLayers(lgraph1,layers3); 
lgraph1 = connectLayers(lgraph1,'flatten3','cat/in3');
   lgraph1 = connectLayers(lgraph1,"conv2d_3","skipConnection5/in2");

    %%
layers4 = [

    imageInputLayer([224 224  3],"Name","image2dinput_4")
 convolution2dLayer(3,11,"Name","conv2d_4")
batchNormalizationLayer("Name","batchnorm_4")
    reluLayer("Name","relu4")
    convolution2dLayer(3, 11, "Name", "conv2d_4_2","Padding","same")
    batchNormalizationLayer("Name", "batchnorm_4_2")
    reluLayer("Name", "relu4_2")];
templayers = additionLayer(2, "Name", "skipConnection6");
layers4 = [layers4;templayers;flattenLayer('Name','flatten4')];
lgraph1 = addLayers(lgraph1,layers4); 
lgraph1 = connectLayers(lgraph1,'flatten4','cat/in4');
   lgraph1 = connectLayers(lgraph1,"conv2d_4","skipConnection6/in2");
%%
   
layers5 = [

    imageInputLayer([224 224  3],"Name","image2dinput_5")
   convolution2dLayer(3,11,"Name","conv2d_5")
   batchNormalizationLayer("Name","batchnorm_5")
    reluLayer("Name","relu5")];
templayers = additionLayer(2, "Name", "skipConnection7");
layers5 = [layers5;templayers;flattenLayer('Name','flatten5')];
lgraph1 = addLayers(lgraph1,layers5); 
lgraph1 = connectLayers(lgraph1,'flatten5','cat/in5');
   lgraph1 = connectLayers(lgraph1,"conv2d_5","skipConnection7/in2");

layers6 = [
    
    featureInputLayer(600,'Name','input6')
    reluLayer("Name","relu6")
    flattenLayer('Name','flatten6')];
lgraph1 = addLayers(lgraph1,layers6); 
 lgraph1 = connectLayers(lgraph1,'flatten6','cat/in6');
  analyzeNetwork(lgraph1)