\\ Unconditional checker: does not call bnfinit, bnfunits, bnfisprincipal
\\ or bnfcertify. The compact certificate is input data, not trusted facts.
read("pari/common.gp");
read("pari/compact-data.gp");
default(factor_proven,1);

\\ Check equality of fractional ideals by exact prime ideal valuations.
\\ To avoid expanding huge powers, sum exponents in the factorization.
icheck(N,F,H,power)={my(L=List(),V,C,s=0);for(i=1,matsize(F)[1],V=idealfactor(N,F[i,1]);for(j=1,matsize(V)[1],listput(L,[Str(idealhnf(N,V[j,1])),F[i,2]*V[j,2]])));V=idealfactor(N,H);for(j=1,matsize(V)[1],listput(L,[Str(idealhnf(N,V[j,1])),-power*V[j,2]]));C=vecsort(Vec(L),1);for(i=1,#C,s+=C[i][2];if(i==#C||C[i][1]!=C[i+1][1],if(s!=0,return(0));s=0));return(1)};

\\ Degree-one primes at the three witness rational primes are unique.
linearprime(N,p)={my(V=idealprimedec(N,p),W=select(z->z.f==1,V));must(#W==1,"degree-one prime not unique");return(W[1])};
\\ Drop multiples of ell from exponents; check all remaining elements
\\ have nonzero residue before computing the ell-th power symbol.
pres(N,F,m,p,l)={my(z=1,c,e);for(i=1,matsize(F)[1],e=lift(Mod(F[i,2],l));if(e,c=nfmodpr(N,F[i,1],m);must(c!=0,"zero residue");z*=c^e));return(z^((p-1)/l))};

verify()={
  my(N=nfinit(Q),U=unpack(Udata),J,H,F,p,q,l,u,v,a,b,mp,mq,r,s,t);
  must(N.disc==-657115901532037413851,"field discriminant");
  must(N.sign==[1,1],"signature");
  must(th^3+586122*th^2+65466628100*th+4912290473250000==0,"old generator");
  J=idealhnf(N,A,th);
  must(idealnorm(N,J)==A^2,"base ideal norm");
  for(j=1,#PP,
    p=PP[j][1];r=PP[j][2];s=PP[j][3];
    must(isprime(p)&&gcd(A,p)==1,"prime");
    must(Mod(A*s,p)==Mod(r,p),"theta residue");
    must(sum(t=0,p-1,(-143425*t^3-586122*t^2-456452*t-238800)%p==0 && (-46506*t^2-86556*t-54046)%p==0)==1,"unique slope");
    must((-143425*s^3-586122*s^2-456452*s-238800)%p==0 && (-46506*s^2-86556*s-54046)%p==0,"common slope");
    must(idealnorm(N,idealhnf(N,p,th-r))==p,"prime ideal norm")
  );
  must(#Fdata==#D,"missing data");
  must(icheck(N,U,1,1),"unit ideal identity");
  print("UNIT_OK");
  for(i=1,#D,
    H=ideald(N,D[i]);F=unpack(Fdata[i]);
    must(issquarefree(D[i])&&idealnorm(N,H)==A^2*D[i],"candidate norm");
    must(icheck(N,F,H,42),"principal power identity");
    print("IDEAL_OK ",D[i]);
    l=if(i==7,3,7);p=1009;q=if(l==3,1021,1051);
    must(isprime(p)&&isprime(q)&&(p-1)%l==0&&(q-1)%l==0,"witness primes");
    mp=nfmodprinit(N,linearprime(N,p));mq=nfmodprinit(N,linearprime(N,q));
    u=pres(N,U,mp,p,l);v=pres(N,U,mq,q,l);
    a=pres(N,F,mp,p,l);b=pres(N,F,mq,q,l);
    must(u!=1&&v!=1&&u^l==1&&v^l==1&&a^l==1&&b^l==1,"residue orders");
    must(sum(k=0,l-1,(a==u^k)&&(b==v^k))==0,"no contradictory residue witness");
    print("ROW ",D[i]," ",l," ",p," ",q," ",u," ",v," ",a," ",b)
  );
  print("BSD114_VERIFY_ALL_OK");
};
verify();
quit();
