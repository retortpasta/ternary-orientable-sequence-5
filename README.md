# The maximum period of a ternary orientable sequence of order five

**A ring labelled with three symbols can have at most 93 positions if five consecutive symbols must identify both the starting position and the reading direction. A ring with 93 positions attains the bound.**

[日本語の解説](README.ja.md) · [Paper (PDF)](paper/main.pdf) · [Full proof](PROOF.md) · [Claim-by-claim verification](STATEMENTS.md)

[![Verify the certificates](https://github.com/retortpasta/ternary-orientable-sequence-5/actions/workflows/verify.yml/badge.svg)](https://github.com/retortpasta/ternary-orientable-sequence-5/actions/workflows/verify.yml)

**Author** — [Yusuke Saito](https://github.com/retortpasta)  
**First published** — 29 November 2026  
**Status** — Research note, awaiting peer review.

## Result and prior work

Write $s$ for a cyclic word of length $L$ over $\{0,1,2\}$. At each position $i$, take five consecutive symbols in direction $d$, where $d$ is $+1$ or $-1$ and all indices wrap around the ring. We require all $2L$ readings to be distinct.

Mitchell and Wild had already constructed a word of period 93. In Table 4 of their August 2026 preprint, the entry for three symbols and order five gives 93 as the largest known period and 99 as the upper bound. The contribution of this note is the matching upper bound of 93 for that entry. [Published construction](https://doi.org/10.1007/s00236-026-00528-z) · [Bounds, Table 4](https://arxiv.org/pdf/2603.18646v2#page=30)

| Result | Evidence |
|---|---|
| A period of 93 is attainable. | [One cyclic word](witness.txt) gives 186 different directed readings. |
| Every period is at most 93. | [Counting proof](PROOF.md#upper-bound-by-disjoint-sets-of-forced-omissions). Every valid cycle omits at least 15 of the 108 eligible reversal classes. |
| A second upper-bound calculation also gives 93. | [Integer weights](PROOF.md#independent-check-by-integer-weights). The 108 classes have total weight 54, a valid cycle uses at most 24, and each omitted class contributes at most 2. |

## Why 15 classes must be missing

Group each five-letter word with its reversal. Palindromes identify two opposite readings, so only $(3^5-3^3)/2=108$ classes can be used. Fix the prefix `0001`. There are three possible extensions on the right. On the left, `10001` is a palindrome, leaving only two possible extensions. Across both tours of the ring every arrival at `0001` has a matching departure. Thus at least one of the classes represented by `00010`, `00011` and `00012` must be missing.

The proof chooses nine prefixes with this balance constraint and six more with a parity constraint. Their 15 groups of extensions are disjoint, so the omissions add, giving $L\le108-15=93$. [Proof of disjointness](PROOF.md#upper-bound-by-disjoint-sets-of-forced-omissions)

## Reproduce the result

From the repository root, run the following command with Python 3. It uses only the standard library.

```sh
python3 verify.py
```

The verifier reads the witness in both directions with wraparound, enumerates all 45 extensions of the 15 prefixes, and checks a second certificate by integer arithmetic. Its last two lines are:

```text
Witness: period 93, distinct position-direction readings 186
Exact maximum period: 93
```

The [verification record](STATEMENTS.md) identifies the finite computations and the mathematical steps that apply to every possible cycle. The [Lean project](lean/) checks that the witness has 186 distinct readings, counts the 108 eligible classes and verifies the 45 distinct extensions of the selected prefixes. Its upper-bound lemma takes the per-prefix capacities as hypotheses. The [written proof](PROOF.md) derives those capacities for every cycle using balance and parity.

## Paper and citation

The [paper](paper/main.pdf) gives the proof in a printable form. The [LaTeX source](paper/main.tex) is included. Use GitHub’s **Cite this repository** button or [CITATION.cff](CITATION.cff) to cite the note. The proof, witness and supporting code were developed with OpenAI Codex.

## Licenses and attribution

Copyright © 2026 Yusuke Saito.

| Material | License |
|---|---|
| Python and Lean source, Lake build and toolchain files, and GitHub Actions configuration | [MIT License](LICENSE) |
| The research note (LaTeX and PDF), Markdown documentation, witness file and citation metadata | [Creative Commons Attribution 4.0 International](LICENSE-docs) |

Suggested attribution for the research note: Yusuke Saito, *The maximum period of a ternary orientable sequence of order five* (2026), [source](https://github.com/retortpasta/ternary-orientable-sequence-5), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
