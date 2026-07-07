function img = sigToimg(s)          
COEFS = (cwt(s,2880));
          D= 20*log10(abs(COEFS.*COEFS));
          imagesc((flip(D)))
          colormap('viridis')
          iptsetpref('ImshowBorder','tight');
          set(gca,'XTick',[]) % Remove the ticks in the x axis!
          set(gca,'YTick',[]) % Remove the ticks in the y axis
          set(gca,'Position',[0 0 1 1]) % Make the axes occupy the hole figure    
          F = getframe(gcf);
          [img, Map] = frame2im(F);
        img = (imresize(img, [224 224]));
        end 