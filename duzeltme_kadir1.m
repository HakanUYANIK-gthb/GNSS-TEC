function [imdsTrn, imdsTst,Train_liste,Test_liste] = duzeltme_kadir1(xTrn,xTst,imds)
% xTrn = imdsTrain1.Files;
% xTst = imdsTest1.Files;
% imds = imds2;

imdsTrn = [];%zeros(224,224,3,length(imdsTrain1));
Train_liste = [];
Test_liste = [];
imdsTst = [];%zeros(224,224,3,length(imdsTest1));
           dass =imds.Files{1};
           dass_ind = find(dass == '\');
           for n = 1 : length(xTrn)
                ss = xTrn{n};
                ind1 = find(ss == '\');
                fldrNm = ss(ind1(end-1):ind1(end));
                fldrNm = fldrNm(2:end);
                featind = str2num(ss(ind1(end)+1:end-4));
                path = [dass(1:dass_ind(end-1)),fldrNm,num2str(featind),'.png'];
                Train_liste{n,1} = path;
                img = imread(path);
                imdsTrn(:,:,:,n) = (img);
            end

             for n1 = 1 : length(xTst)
                ss = xTst{n1};
                ind1 = find(ss == '\');
                fldrNm = ss(ind1(end-1):ind1(end));
                fldrNm = fldrNm(2:end);
                featind = str2num(ss(ind1(end)+1:end-4));
                path = [dass(1:dass_ind(end-1)),fldrNm,num2str(featind),'.png'];
                Test_liste{n1,1} = path;
                img = imread(path);
                imdsTst(:,:,:,n1) = (img);
            end
end