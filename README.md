# justASP

ASP encodings for *From Branch Evaluations to Graph Evaluations in Justification Theory* by Simon Birkenheuer, Martin Diller and Hannes Strass (accepted at AAAI'27).

## Example 1

Run the commands from the `justASP` directory. If you installed clingo via Python, use `python -m clingo` instead of `clingo`.

**Enumerate supported models**

```sh
clingo 0 --project instance-example.lp model.lp product.lp supported.lp
```

The three models assign `(p,q)` the values `(t,f)`, `(f,t)` and `(u,u)`. The first two are exact. Each `val(X,V)` gives the truth value of `X` as true (`t`), false (`f`) or unknown (`u`).

**Enumerate value-consistent justifications for `p`**

```sh
clingo 0 --project instance-example.lp model.lp product.lp supported.lp value-justifications.lp -c target=p
```

Omit `-c target=p` to select all defined facts. For each root `X`, `expl(X,V,X)` gives its value, `jedge(X,Y,Z)` an edge from `Y` to `Z`, and `jrule(X,Y,R)` the rule chosen at `Y`.

## Other semantics and inputs

Replace `supported.lp` with `kripke-kleene.lp`, `well-founded.lp` or `stable.lp`. Load one automata file per run.

Use `instance-example.lp` as a template for your own justification frame.

- `complement(P,N)` pairs a positive fact with its negative counterpart.
- `rule(R,H)` gives a rule's unique ID and head.
- `body(R,B)` lists one member of the rule's nonempty body.

Include rules for both signs of each defined fact.
