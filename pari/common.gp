\\ Shared exact definitions. All polynomials use x as base variable.
Q=x^3+x^2+4407278594*x+94884494877500;
A=143425;
th=Mod((-x^2+38037*x-5854130000)/14925,Q);
D=[1349,1161323,5138999,82453933,192575161,364868929,13672836431,18416877859];
\\ [rational prime, th residue, unique common slope]
PP=[[19,4,12],[47,30,38],[71,55,11],[131,17,45],[4909,4009,1494],[39229,18186,37230],[24709,13723,14360]];
must(c,msg)={if(!c,error(msg));};
ideald(N,d)={my(H=idealhnf(N,A,th));for(j=1,#PP,if(d%PP[j][1]==0,H=idealmul(N,H,idealhnf(N,PP[j][1],th-PP[j][2]))));return(H)};
\\ Store algebraic factors by rational coefficients in 1,x,x^2.
pack(N,F)={vector(matsize(F)[1],i,my(g=lift(nfbasistoalg(N,F[i,1])));[polcoef(g,0),polcoef(g,1),polcoef(g,2),F[i,2]])};
unpack(C)={matrix(#C,2,i,j,if(j==1,Mod(C[i][1]+C[i][2]*x+C[i][3]*x^2,Q),C[i][4]))};
