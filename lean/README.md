# Lean 4 certificates

The Lean project uses the standard library shipped with Lean 4.34.1. From this directory, run:

```sh
lake build
lake env lean Audit.lean
```

[Orientable.lean](Orientable.lean) states the finite checks as Lean theorems. Every ternary word is represented by its base-three value at a fixed width. The decimal value zero therefore also represents the five-letter reading `00000` when the width is five. A source guard checks the digits of the Lean witness against [witness.txt](../witness.txt).

| Theorems in the `Orientable` namespace | Content |
|---|---|
| `witness_size`, `witness_ternary`, `witness_readings_count`, `witness_readings_distinct` | All 93 coordinates are ternary, and the 186 cyclic readings taken from every starting position in both directions have pairwise distinct five-digit codes. |
| `eligible_count` | Exactly 108 of the 243 words are strictly smaller than their reversal. Each is the canonical representative of one eligible reversal class. |
| `prefix_counts`, `incoming_cap`, `parity_prefixes_palindromic` | The nine balance prefixes each admit exactly two nonpalindromic incoming words. The six parity prefixes are palindromes. |
| `reserved_count`, `reserved_distinct`, `reserved_eligible` | Extending the fifteen prefixes by all three symbols gives 45 distinct eligible classes. |
| `upper_of_block_caps` | For any occupancy list with 15 entries of at most two, using at most 63 classes outside the list gives a total of at most 93. |

The argument that every orientable cycle obeys the block capacities uses tour balance and an involution at palindromic prefixes. Its proof appears in [PROOF.md](../PROOF.md). The Lean arithmetic theorem takes these capacities and the partition into blocks as hypotheses. The second, integer-weight certificate is checked in [verify.py](../verify.py).

The finite proofs use `decide`. [Audit.lean](Audit.lean) prints the axioms on which the listed declarations depend.
