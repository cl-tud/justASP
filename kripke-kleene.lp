fa_init(Y,q0) :- open(Y).  fa_final(Y,q1) :- open(Y).
fa_trans(Y,q0,A,q0) :- open(Y), fact(A).
fa_trans(Y,q0,Y,q1) :- open(Y).
ba_init(u,q0). ba_final(u,q0).
ba_trans(u,q0,A,q0) :- fact(A).