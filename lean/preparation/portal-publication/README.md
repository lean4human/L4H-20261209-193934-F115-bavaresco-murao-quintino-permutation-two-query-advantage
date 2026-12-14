# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can sequential queries improve classical permutation channel discrimination?

## Original statement

    Can a randomized sequential strategy achieve a strictly higher average probability of identifying the label of an unknown classical permutation channel than the best randomized parallel strategy, for some finite alphabet, finite ensemble with a prior, and common positive finite query budget?

## Source or original work

    Jessica Bavaresco, Mio Murao, and Marco Túlio Quintino posed the question in Unitary channel discrimination beyond group structures, arXiv 2105.13369 version three. In the conclusion on printed and PDF page ten, left column, in the sentence beginning “Assuming the analog of a unitary channel”.

## Definitions and assumptions

    Let $X$ be a finite alphabet and $I$ a finite label set. Each label $i\in I$ specifies a permutation $\pi_i:X\to X$. Write $\Delta(A)$ for the probability distributions on a finite set $A$, and let $p\in\Delta(I)$ be the prior. In each trial a single label is drawn from $p$. On input $x$, every query to that unknown channel returns $\pi_i(x)$. Fix a common budget of $k\ge 1$ queries. Repeated inputs are allowed.
    
    A parallel strategy uses a joint distribution $q\in\Delta(X^k)$ to sample an ordered input tuple $x\in X^k$ before receiving any output. For label $i$ write $y^{(i)}=(\pi_i(x_1),\ldots,\pi_i(x_k))$ for the output tuple. The decoder $d:X^k\times X^k\to\Delta(I)$ reads both tuples. Its average success is
    $$
    S_{\mathrm{par}}(q,d)
    =\sum_{i\in I}p_i\sum_{x\in X^k}q(x)\,d(x,y^{(i)})_i.
    $$
    
    A sequential strategy chooses each input using a rule $K_t:X^{t-1}\times X^{t-1}\to\Delta(X)$ for $1\le t\le k$. At round $t$ it samples the next input from the rule evaluated at the previous inputs $x_{<t}$ and outputs $y^{(i)}_{<t}$. The first rule has the empty history. The decoder $\delta:X^k\times X^k\to\Delta(I)$ reads the full transcript. The average success is
    $$
    S_{\mathrm{seq}}(K,\delta)
    =\sum_{i\in I}p_i\sum_{x\in X^k}
    \left(\prod_{t=1}^{k} K_t(x_{<t},y^{(i)}_{<t})(x_t)\right)\delta(x,y^{(i)})_i.
    $$
    
    The alphabet, ensemble, prior and budget are shared by the two strategy classes. For the chosen sequential strategy require a real number $c\in\mathbb{R}$ with $S_{\mathrm{par}}(q,d)\le c$ for every parallel strategy and $c<S_{\mathrm{seq}}(K,\delta)$.

## Source attribution

Authors: Jessica Bavaresco, Mio Murao, Marco Túlio Quintino

Location: arXiv 2105.13369 version three. In the conclusion on printed and PDF page ten, left column, in the sentence beginning “Assuming the analog of a unitary channel”.

Trureturing provides the two-query witness. For a uniform prior on four permutations of six symbols, its sequential strategy succeeds with probability one, and every parallel strategy succeeds with probability at most three quarters. The linked result supplies a witness for the common budget in the existence claim.

Previous manuscript commit: `51fe9aa242ee5ebd40b4d488a538c78a9ec9e383`

## 中文题名

序贯查询能否提高经典置换信道的判别成功率？

## 中文题面

是否存在有限字母表、带先验分布的有限信道族和一个共同的有限正整数查询预算，使得某个随机化序贯策略正确识别未知经典置换信道的标签的平均概率，严格高于最优随机化并行策略？

## 中文假设

设 $X$ 为有限字母表，$I$ 为有限标签集。每个标签 $i\in I$ 指定一个置换 $\pi_i:X\to X$。用 $\Delta(A)$ 表示有限集 $A$ 上的概率分布，设 $p\in\Delta(I)$ 为标签先验分布。每次试验从 $p$ 抽取一个标签。对同一个未知信道，每次输入 $x$ 都得到输出 $\pi_i(x)$。两类策略使用相同的 $k\ge 1$ 次查询。允许重复输入。

并行策略在收到任何输出前，按联合分布 $q\in\Delta(X^k)$ 抽取有序输入元组 $x\in X^k$。对标签 $i$，用 $y^{(i)}=(\pi_i(x_1),\ldots,\pi_i(x_k))$ 表示输出元组。判别规则 $d:X^k\times X^k\to\Delta(I)$ 读取两个元组。平均成功率为
$$
S_{\mathrm{par}}(q,d)
=\sum_{i\in I}p_i\sum_{x\in X^k}q(x)\,d(x,y^{(i)})_i.
$$

序贯策略用规则 $K_t:X^{t-1}\times X^{t-1}\to\Delta(X)$ 选择每次查询的输入，其中 $1\le t\le k$。第 $t$ 轮根据此前的输入 $x_{<t}$ 和输出 $y^{(i)}_{<t}$ 确定下一次输入的分布，再从该分布抽取输入。首轮使用空历史。判别规则 $\delta:X^k\times X^k\to\Delta(I)$ 读取完整的查询记录。平均成功率为
$$
S_{\mathrm{seq}}(K,\delta)
=\sum_{i\in I}p_i\sum_{x\in X^k}
\left(\prod_{t=1}^{k} K_t(x_{<t},y^{(i)}_{<t})(x_t)\right)\delta(x,y^{(i)})_i.
$$

两类策略共用字母表、信道族、先验分布和查询预算。对所选序贯策略，要求存在实数 $c\in\mathbb{R}$，使得每个并行策略均满足 $S_{\mathrm{par}}(q,d)\le c$，且 $c<S_{\mathrm{seq}}(K,\delta)$。

## 中文来源说明

Jessica Bavaresco、Mio Murao 与 Marco Túlio Quintino 在 Unitary channel discrimination beyond group structures 的 arXiv 2105.13369 第三版中提出原问。见印刷页和 PDF 的第十页左栏，结论中以“Assuming the analog of a unitary channel”开头的句子。

## Mathematical value

A positive answer establishes a benefit of adapting later queries to earlier outputs in minimum-error discrimination of reversible deterministic classical channels.

## 中文价值说明

肯定答案表明，在可逆的确定性经典信道的最小错误判别中，根据较早的输出调整后续查询可以提高平均判别成功率。
