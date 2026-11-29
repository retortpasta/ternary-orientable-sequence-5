# The maximum period of a ternary orientable sequence of order five is 93

Let $A=\{0,1,2\}$. A cyclic word $s$ of length $L$ is orientable of order five if the $2L$ words $s_i s_{i+d}\cdots s_{i+4d}$, for $i$ modulo $L$ and $d\in\{1,-1\}$, are pairwise distinct. This definition also ensures that $L$ is the least period.

**Theorem.** The maximum possible $L$ is 93.

## Lower bound

The word in [witness.txt](witness.txt) gives 186 distinct readings. The verification script builds each reading from the indicated starting point and direction and checks for collisions. Period 93 was already attained by Mitchell and Wild. Their August 2026 bounds table lists 93 and 99 for alphabet size three and order five. [Construction](https://doi.org/10.1007/s00236-026-00528-z) · [Bounds, Table 4](https://arxiv.org/pdf/2603.18646v2#page=30)

## Upper bound by disjoint sets of forced omissions

Write $w^R$ for the reversal of $w$ and $[w]=\{w,w^R\}$. A palindromic five-letter window would produce the same reading from its other end in the opposite direction. There are $3^3=27$ palindromes, so there are exactly $(243-27)/2=108$ eligible reversal classes. An orientable cycle uses exactly $L$ of them, once each on its forward tour.

For a four-letter word $u$ consider $B(u)=\{[u0],[u1],[u2]\}$. We exhibit 15 disjoint sets $B(u)$, each containing at least one unused class.

1. Take the six words $aaab$ with $a\ne b$, and the three words `0102`, `1210`, `2021`. The first three letters of each $u$ are palindromic. Of the three words $xu$, the one with $x$ equal to the last letter of $u$ is therefore a palindrome. At most two of the three can be read. In the union of the forward and backward tours, the number of readings with suffix $u$ equals the number with prefix $u$: moving the start one step along the same directed tour gives the correspondence. Each directed five-letter word occurs at most once. Hence at most two words $ux$ are read. On the two tours a class $[ux]$ is used exactly when $ux$ is read. Thus $B(u)$ loses at least one class.
2. Take the six words $u=abba$ with $a\ne b$. The number of readings beginning with $u$ is even. Indeed each occurrence of $u$ on a directed tour pairs with the occurrence starting three steps later in the opposite direction, on the same four sites. This is a fixed-point-free involution because it changes the direction. At most three readings can start with $u$, one for each possible next symbol. The even count is at most two, so each of these $B(u)$ also loses at least one class.

To prove disjointness, list the possible last three letters of the 15 prefixes:
```text
001  002  110  112  220  221     102  210  021
```
None of these triples has its reversal in the list. It follows first that no extension $ux$ is a palindrome, since its middle three letters would be palindromic. It also follows that no two listed extensions can be reversals of each other: their middle triples would have to be reversals. Extensions that agree in the same direction have identical prefixes and final letters. Consequently the 45 extensions give 45 different eligible classes, and the 15 forced omissions are distinct.

At most $108-15=93$ classes can be used. The lower bound gives equality.

## Independent check by integer weights

The second calculation in [verify.py](verify.py) checks the upper bound without using the 15 selected prefixes. Give each four-letter word a weight $g$ as follows.

| Pattern | Condition | Weight |
|---|---|---:|
| $abba$ | $a\ne b$ | 2 |
| $aaab$ | $a\ne b$ | 2 |
| $abbb$ | $a\ne b$ | −2 |
| $abac$ | $a,b,c$ all distinct | 1 |
| $abcb$ | $a,b,c$ all distinct | −1 |
| All others | | 0 |

For a five-letter word with prefix $p$ and suffix $t$ of length four, define $q(w)=g(p)+g(t^R)$. Reversing $w$ interchanges the summands. A full enumeration of the 108 eligible classes gives:

| $q$ | −4 | −2 | −1 | 0 | 1 | 2 |
|---|---:|---:|---:|---:|---:|---:|
| Number of classes | 3 | 6 | 12 | 36 | 12 | 39 |

The total weight is 54 and the largest weight is 2. On the forward tour each four-letter window $v$ appears once as a prefix and once as a suffix per occurrence, so the total used weight equals the sum of $g(v)+g(v^R)$ over its occurrences. This sum contributes four at each nonconstant palindrome $abba$ and zero elsewhere. Each of the six such words occurs at most once on the forward tour: two occurrences would give four occurrences on the two tours, while there are only three possible extensions. Thus the used weight is at most 24. At least $(54-24)/2=15$ classes are omitted, giving the same upper bound.
