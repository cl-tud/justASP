1 { val(X,f); val(X,u); val(X,t) } 1 :- fact(X).
val(X,X) :- logical(X).   
:- complement(X,Y), val(X,V), val(Y,W), not dual(V,W).
