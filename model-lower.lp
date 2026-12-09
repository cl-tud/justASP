need(X,u) :- defined(X), val(X,u).
need(X,t) :- defined(X), val(X,t).
1 { low_use(X,Y,R) : rule(R,Y) } 1 :-
    need(X,_), defined(Y).
edge(low,X,Y,Z) :- low_use(X,Y,R), body(R,Z).
below(f,u). below(f,t). below(u,t).
low_bad(X,V) :- gmember(low,X,Y), val(Y,W), below(W,V).
:- need(X,V), low_bad(X,V).
