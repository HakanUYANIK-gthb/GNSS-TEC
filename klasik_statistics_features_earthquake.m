clc
clear
load deprem_Onc_1D_hepsi.mat
featsDepOnc = [];
featsDepSon = [];
for i = 1:190
    allfeats = [kadir_stats(DepOnc_1(i,:)') kadir_stats(DepOnc_2(i,:)') kadir_stats(DepOnc_3(i,:)') kadir_stats(DepOnc_4(i,:)')...
        kadir_stats(DepOnc_5(i,:)) kadir_stats(feature_DepOnc(i,:)')];
    featsDepOnc = [featsDepOnc;allfeats];
end

load deprem_Son_1D_hepsi.mat

for i = 1:166
    allfeats = [kadir_stats(DepSon_1(i,:)') kadir_stats(DepSon_2(i,:)') kadir_stats(DepSon_3(i,:)') kadir_stats(DepSon_4(i,:)')...
        kadir_stats(DepSon_5(i,:)) kadir_stats(feature_DepSon(i,:)')];
    featsDepSon = [featsDepSon;allfeats];
end

data = [featsDepOnc;featsDepSon];
labels = [zeros(190,1);ones(166,1)];
sondata = [data labels];