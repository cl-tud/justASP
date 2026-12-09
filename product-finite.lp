justification(low;cex).
fprod(C,X,Y,X,Q1) :-
    justification(C), fa_init(Y,Q0), fa_trans(Y,Q0,X,Q1).
fprod(C,X,Y,Z,Q2) :-
    fprod(C,X,Y,W,Q1), edge(C,X,W,Z), fa_trans(Y,Q1,Z,Q2).
gmember(C,X,Y) :-
    fprod(C,X,Y,Z,Q), open(Z), fa_final(Y,Q).
