function perfMetrics = binaryPerfMetricsFromConfusion(confMat)
% This fucntion calculates the performance metrics of a binary classifier
% based on the confusion matrix:
% it calculates some common performance measures: Accuracy, Sensitivity (recall or TPR), 
% false positive rate (FPR), precision, F1-score, 
% 
% Inputs 
% confMat : confusion matrix  

% Output
% perfMetrics:  struct with all the performance measures

tp = confMat(1,1);
fn = confMat(1,2);
tn = confMat(2,2);
fp = confMat(2,1);

ACC = (tp+tn)/(tp+tn+fp+fn);
TPR = tp/(tp+fn);            % TPR, aka Sensitivity or Recall
FPR = fp/(tn+fp);            % 
F1S = 2*tp/(2*tp+fp+fn);
FDR = fp/(tp+fp);            % FDR  (False Discovery Rate)
PRE = 1-FDR;                 % Precision
SPE = tn/(tn+fp);

perfMetrics.accuracy     = ACC;
perfMetrics.sensitivity  = TPR;
perfMetrics.falseposrate = FPR;
perfMetrics.precision    = PRE;
perfMetrics.f1score      = F1S;
perfMetrics.specificity  = SPE;