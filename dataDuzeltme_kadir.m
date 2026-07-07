function Data = dataDuzeltme_kadir (x)
Data = [];
for n = 1 : length(x)
    ss = imread(x{n});
    Data(:,:,:,n) = ss;
end
