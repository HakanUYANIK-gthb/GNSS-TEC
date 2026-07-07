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
        lgraph1 = connectLayers(lgraph1,"conv2d_1_1","skipConnection1_3/in2");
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
        lgraph1 = connectLayers(lgraph1,"conv2d_2_1","skipConnection2_3/in2");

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
        lgraph1 = connectLayers(lgraph1,"conv2d_3_1","skipConnection3_3/in2");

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
        lgraph1 = connectLayers(lgraph1,"conv2d_4_1","skipConnection4_3/in2");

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
        lgraph1 = connectLayers(lgraph1,"conv2d_5_1","skipConnection5_3/in2");

lgraph1 = connectLayers(lgraph1,'flatten5','cat/in5');

layers6 = [
    
    featureInputLayer(600,'Name','input6')
    batchNormalizationLayer("Name", "batchnorm_6_1")
    reluLayer("Name","relu6")
    flattenLayer('Name','flatten6')];
lgraph1 = addLayers(lgraph1,layers6); 
 lgraph1 = connectLayers(lgraph1,'flatten6','cat/in6');

 analyzeNetwork (lgraph1)