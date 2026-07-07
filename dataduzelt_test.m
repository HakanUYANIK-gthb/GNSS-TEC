function dort_D_img = dataduzelt_test (imds)
for i = 1: length(imds.Files)
dort_D_img (:,:,:,i) = readimage(imds,i);
end