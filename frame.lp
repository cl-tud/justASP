logical(f;u;t). fact(f;u;t). 
dual(t,f).   dual(f,t).   dual(u,u).
fact(X) :- rule(_,X). fact(Y) :- body(_,Y).
fact(X) :- complement(X,_).   fact(Y) :- complement(_,Y).
defined(X) :- rule(_,X). 
open(X) :- fact(X), not defined(X).
positive(X) :- complement(X,_). 
negative(Y) :- complement(_,Y).
