candidate(X) :- defined(X), val(X,f).
candidate(X) :- defined(X), val(X,u).
has_candidate :- candidate(_).
cex_root(X) : candidate(X) :- has_candidate.
cex_use(Y,R) : rule(R,Y) :- defined(Y).
invalid :- cex_root(X1), cex_root(X2), X1 < X2.
invalid :- cex_use(Y,R1), cex_use(Y,R2), R1 < R2.
sat :- invalid.
sat :- not has_candidate.
edge(cex,X,Y,Z) :- cex_root(X), cex_use(Y,R), body(R,Z).
sat :- cex_root(X), val(X,f), gmember(cex,X,Y), val(Y,f).
sat :- cex_root(X), val(X,u), gmember(cex,X,Y), val(Y,f).
sat :- cex_root(X), val(X,u), gmember(cex,X,Y), val(Y,u).
:- not sat.
cex_root(X) :- sat, candidate(X).
cex_use(Y,R) :- sat, rule(R,Y).
#show val/2.        #project val/2.
