function R = kadir_stats (A)
	R(1)=	nanmin(A);
	R(2)=	nanmax(A);
	R(3)=	nanmean(A);
	R(4)=	nanstd(A);
	[f,n]= hist(A,30);
	gec = find(f==max(f));
    R(5)=  n(gec(1));
	R(6)=	prctile(A,2.5);
	R(7)=		prctile(A,5);
	R(8)=	prctile(A,25);
	R(9)=	prctile(A,50);
	R(10)=	prctile(A,75);
	R(11)=	prctile(A,95);
	R(12)=	prctile(A,97.5);
	R(13)=	kurtosis(A);
	R(14)=	skewness(A);
    R(15)=	entropy(A);

end