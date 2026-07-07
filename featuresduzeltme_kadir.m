function [FeatTrain, FeatTest] = featuresduzeltme_kadir (feats,xTrn,xTst)
FeatTrain = [];
FeatTest = [];
           for n = 1 : length(xTrn)
                ss = xTrn{n};
                ind1 = find(ss == '\');
                featind = str2num(ss(ind1(end)+1:end-4));
                FeatTrain = [FeatTrain;feats(featind,:)];
            end

             for n1 = 1 : length(xTst)
                ss1 = xTst{n1};
                ind11 = find(ss1 == '\');
                featind1 = str2num(ss1(ind11(end)+1:end-4));
                FeatTest = [FeatTest;feats(featind1,:)];
            end
