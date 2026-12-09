bprod(C,X,Y,X,Q1) :-
    justification(C), ba_init(Y,Q0), ba_trans(Y,Q0,X,Q1).
bprod(C,X,Y,Z,Q2) :-
    bprod(C,X,Y,W,Q1), edge(C,X,W,Z), ba_trans(Y,Q1,Z,Q2).
bstep(C,X,Y,W,Q1,Z,Q2) :-
    bprod(C,X,Y,W,Q1), edge(C,X,W,Z), ba_trans(Y,Q1,Z,Q2).
bpath(C,X,Y,W,Q1,Z,Q2) :- bstep(C,X,Y,W,Q1,Z,Q2).
bpath(C,X,Y,W,Q1,Z,Q2) :-
    bpath(C,X,Y,W,Q1,U,QU), bstep(C,X,Y,U,QU,Z,Q2).
gmember(C,X,Y) :-
    bprod(C,X,Y,Z,Q), ba_final(Y,Q), bpath(C,X,Y,Z,Q,Z,Q).
