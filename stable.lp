ba_init(t,t0). ba_final(t,t0).
ba_trans(t,t0,A,t0) :- negative(A).
ba_init(f,f0). ba_final(f,f0).
ba_trans(f,f0,A,f0) :- positive(A).
ba_init(Y,pd0) :- defined(Y), positive(Y).
ba_final(Y,pd2) :- defined(Y), positive(Y).
ba_trans(Y,pd0,A,pd1) :- 
    defined(Y), positive(Y), negative(A).
ba_trans(Y,pd1,A,pd1) :- 
    defined(Y), positive(Y), negative(A).
ba_trans(Y,pd1,Y,pd2) :- defined(Y), positive(Y).
ba_trans(Y,pd2,A,pd2) :- 
    defined(Y), positive(Y), fact(A).
fa_init(Y,fpd0) :- defined(Y), positive(Y).
fa_final(Y,fpd2) :- defined(Y), positive(Y).
fa_trans(Y,fpd0,A,fpd1) :- 
    defined(Y), positive(Y), negative(A).
fa_trans(Y,fpd1,A,fpd1) :- 
    defined(Y), positive(Y), negative(A).
fa_trans(Y,fpd1,Y,fpd2) :- defined(Y), positive(Y).
fa_trans(Y,fpd2,A,fpd2) :- 
    defined(Y), positive(Y), fact(A).
ba_init(Y,nd0) :- defined(Y), negative(Y).
ba_final(Y,nd2) :- defined(Y), negative(Y).
ba_trans(Y,nd0,A,nd1) :- 
    defined(Y), negative(Y), positive(A).
ba_trans(Y,nd1,A,nd1) :- 
    defined(Y), negative(Y), positive(A).
ba_trans(Y,nd1,Y,nd2) :- defined(Y), negative(Y).
ba_trans(Y,nd2,A,nd2) :- 
    defined(Y), negative(Y), fact(A).
fa_init(Y,fnd0) :- defined(Y), negative(Y).
fa_final(Y,fnd2) :- defined(Y), negative(Y).
fa_trans(Y,fnd0,A,fnd1) :- 
    defined(Y), negative(Y), positive(A).
fa_trans(Y,fnd1,A,fnd1) :- 
    defined(Y), negative(Y), positive(A).
fa_trans(Y,fnd1,Y,fnd2) :- defined(Y), negative(Y).
fa_trans(Y,fnd2,A,fnd2) :- 
    defined(Y), negative(Y), fact(A).
fa_init(Y,o0) :- open(Y). fa_final(Y,of) :- open(Y).
fa_trans(Y,o0,A,op) :- open(Y), positive(A).
fa_trans(Y,op,A,op) :- open(Y), positive(A).
fa_trans(Y,op,Y,of) :- open(Y).
fa_trans(Y,o0,A,on) :- open(Y), negative(A).
fa_trans(Y,on,A,on) :- open(Y), negative(A).
fa_trans(Y,on,Y,of) :- open(Y).