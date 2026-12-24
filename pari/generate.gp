\\ Optional discovery step. Run from repository root on a separate copy,
\\ with no existing pari/compact-data.gp. Verification does NOT run bnfinit.
read("pari/common.gp");
default(factor_proven,1);
print("GEN_START ",version());
K=bnfinit(Q,1);
print("GEN_CLASS ",K.no," ",K.cyc," ",K.reg);
U=bnfunits(K)[1][1];
write("pari/compact-data.gp","Udata=",pack(K,U),";");
allF=vector(#D);
for(i=1,#D,print("GEN_D ",D[i]);H=ideald(K,D[i]);R=bnfisprincipal(K,idealpow(K,H,42),5);must(R[1]==[0,0]~,"unexpected nonprincipal power");allF[i]=pack(K,R[2]));
write("pari/compact-data.gp","Fdata=",allF,";");
print("GEN_DONE");
quit();
