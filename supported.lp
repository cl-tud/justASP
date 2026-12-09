fa_init(Y,q0) :- fact(Y).   fa_final(Y,q2) :- fact(Y).
fa_trans(Y,q0,A,q1) :- fact(Y), fact(A).
fa_trans(Y,q1,Y,q2) :- fact(Y).
fa_trans(Y,q2,A,q2) :- fact(Y), fact(A).
ba_init(Y,q0) :- fact(Y).   ba_final(Y,q2) :- fact(Y).
ba_trans(Y,q0,A,q1) :- fact(Y), fact(A).
ba_trans(Y,q1,Y,q2) :- fact(Y).
ba_trans(Y,q2,A,q2) :- fact(Y), fact(A).
