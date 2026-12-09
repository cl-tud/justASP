fa_init(Y,q0) :- open(Y). fa_final(Y,q1) :- open(Y).
fa_trans(Y,q0,A,q0) :- open(Y), fact(A).
fa_trans(Y,q0,Y,q1) :- open(Y).
ba_init(t,t0). ba_final(t,t1).
ba_trans(t,t0,A,t0) :- fact(A).
ba_trans(t,t0,A,t1) :- fact(A).
ba_trans(t,t1,A,t1) :- negative(A).
ba_init(f,f0). ba_final(f,f1).
ba_trans(f,f0,A,f0) :- fact(A).
ba_trans(f,f0,A,f1) :- fact(A).
ba_trans(f,f1,A,f1) :- positive(A).
ba_init(u,u0). ba_final(u,u3).
ba_trans(u,u0,A,u0) :- fact(A).
ba_trans(u,u0,A,u1) :- fact(A).
ba_trans(u,u0,A,u2) :- fact(A).
ba_trans(u,u1,A,u1) :- negative(A).
ba_trans(u,u1,A,u3) :- positive(A).
ba_trans(u,u2,A,u2) :- positive(A).
ba_trans(u,u2,A,u3) :- negative(A).
ba_trans(u,u3,A,u1) :- negative(A).
ba_trans(u,u3,A,u2) :- positive(A).