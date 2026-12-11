#const target=all.    wanted(X) :- defined(X), target=all.
wanted(target) :- defined(target), target!=all.
:- target!=all, not defined(target).
need(X,f) :- wanted(X), val(X,f).
expl(X,V,X) :- wanted(X), val(X,V).
jnode(X,Y) :- expl(X,_,Y).     jnode(X,Z) :- jedge(X,_,Z).
jedge(X,Y,Z) :- jnode(X,Y), expl(X,_,R), edge(low,R,Y,Z).
jrule(X,Y,R) :- jnode(X,Y), expl(X,_,Q), low_use(Q,Y,R).
#show expl/3. #show jedge/3. #show jrule/3.
#project jedge(X,Y,Z) : jedge(X,Y,Z), target!=all.
