# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two-query sequential advantage for classical permutation channels (Bavaresco–Murao–Quintino)

## Original statement

    Does there exist a finite alphabet, an indexed family of permutations of that alphabet, and a prior on the labels for which the average success probability of a two-query sequential strategy strictly exceeds a common upper bound on the average success probabilities of all two-query parallel strategies? Success means identifying the label. In each trial, one label is drawn from the prior and the same unknown permutation is queried twice.

## Source or original work

    Bavaresco, Murao, and Quintino ask this question in the Conclusion of arXiv:2105.13369v3. This entry fixes the two-query case of their question.

## Definitions and assumptions

    Let $X$ be the finite alphabet, $I$ the finite label set, and $\pi_i:X\to X$ the bijection for label $i$. Write $\Delta(S)$ for the nonnegative real weights on a finite set $S$ that sum to $1$. The prior $p\in\Delta(I)$ assigns weight $p_i$ to label $i$.
    
    A parallel strategy draws an ordered pair $x=(x_1,x_2)\in X^2$ from $q\in\Delta(X^2)$ before observing any output. Repeated inputs are allowed. Its decoder $d:X^2\times X^2\to\Delta(I)$ sees the input pair and the output pair. Its average success is
    $$
    S_{\mathrm{par}}(q,d)
    =\sum_{i\in I}p_i\sum_{x\in X^2}q(x)\,
    d\bigl(x,(\pi_i(x_1),\pi_i(x_2))\bigr)_i.
    $$
    
    A sequential strategy uses a rule $q_2:X\times X\to\Delta(X)$. It draws $x_1$ from $q_1\in\Delta(X)$ and then draws $x_2$ from $q_2(x_1,\pi_i(x_1))$. Its decoder $\delta:X^4\to\Delta(I)$ sees both queries and their outputs in order. Its average success is
    $$
    S_{\mathrm{seq}}(q_1,q_2,\delta)
    =\sum_{i\in I}p_i\sum_{x_1\in X}q_1(x_1)
    \sum_{x_2\in X}q_2(x_1,\pi_i(x_1))(x_2)\,
    \delta(x_1,\pi_i(x_1),x_2,\pi_i(x_2))_i.
    $$
    
    The bound $c\in\mathbb{R}$ must satisfy $S_{\mathrm{par}}(q,d)\le c$ for every $q,d$ and $c<S_{\mathrm{seq}}(q_1,q_2,\delta)$ for the chosen sequential strategy.
