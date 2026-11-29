# Theorem and verification record

**Theorem.** The maximum period of a ternary orientable sequence of order five is **93**.

Let $s$ be a cyclic word of positive length $L$ over $A=\{0,1,2\}$. For a starting position $i$ modulo $L$ and direction $d\in\{-1,+1\}$, its reading is $s_i s_{i+d}s_{i+2d}s_{i+3d}s_{i+4d}$. The hypothesis is that all $2L$ readings are distinct. This also guarantees that $L$ is the least period.

## Claims and evidence

| Claim | Mathematical argument | What the Python verifier checks |
|---|---|---|
| **1. Attainment.** The supplied word has period 93 and meets the reading condition. | Its 186 directed readings give a finite certificate. [Lower bound](PROOF.md#lower-bound) | `verify_witness` reads [the word](witness.txt), checks the alphabet, constructs each reading with modular indices and detects any duplicate. It checks the length against the computed upper bound. |
| **2. Eligible classes.** There are 108 nonpalindromic length-five reversal classes. Any qualifying word uses exactly $L$ of them. | A palindrome would produce identical readings in the two directions. Each remaining word pairs with its reversal. Forward windows can use each pair at most once. [Class count](PROOF.md#upper-bound-by-disjoint-sets-of-forced-omissions) | `certificate` enumerates the $3^5$ words and keeps the lexicographically smaller word from each nonpalindromic pair. |
| **3. Forced omissions.** There are 15 disjoint groups of three eligible classes, each with at least one unused class. | At nine four-letter prefixes, equality of arrivals and departures permits at most two continuations. At six nonconstant palindromic prefixes, the two directions pair occurrences, so the count is even and at most two. The selected middle triples exclude reversed collisions, and the four-letter prefixes distinguish direct extensions. [Omission proof](PROOF.md#upper-bound-by-disjoint-sets-of-forced-omissions) | `forced_omission_bound` checks the nine incoming caps, the six palindromes and all 45 extensions for eligibility and distinctness up to reversal. The argument about **every** cycle uses balance and parity proved in the text. |
| **4. Independent weighted bound.** At least 15 of the 108 classes are omitted. | The class weights sum to 54, each is at most 2, and a cycle uses weight at most 24. Thus the omitted classes carry weight at least 30. [Weight proof](PROOF.md#independent-check-by-integer-weights) | `certificate` checks the endpoint identity on all 81 four-letter words, the degree at each of the six capped prefixes, and the score distribution across all 108 classes. |
| **5. Exact maximum.** Every qualifying word has $L\le 108-15=93$, and equality is attainable. | Claim 1 supplies equality. Either Claim 3 or Claim 4, together with Claim 2, proves the upper bound. [Full proof](PROOF.md) | [verify.py](verify.py) requires both upper bounds to agree and the supplied witness to attain that common bound. |

## Prior result and review status

Mitchell and Wild had already attained period 93. Their bounds table of August 2026 lists 93 as the largest known period and 99 as the upper bound for this parameter pair. The contribution documented here is an upper bound of 93. [Published construction](https://doi.org/10.1007/s00236-026-00528-z) · [Bounds, Table 4](https://arxiv.org/pdf/2603.18646v2#page=30)

The arguments and verification code were developed with OpenAI Codex. The two upper-bound calculations use different counting arguments and share the same definition of an eligible reversal class. This repository is a research note awaiting peer review.
