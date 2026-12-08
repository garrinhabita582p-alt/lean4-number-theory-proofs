# lean4-number-theory-proofs

Self-contained formalizations in additive combinatorics and elementary number theory, checked against `leanprover/lean4:v4.36.0` and `Mathlib` using only the standard kernel axioms (`propext`, `Quot.sound`, `Classical.choice`).

## Verified Theorems

| File | Statement | Key Idea | Upstream Verification |
| :--- | :--- | :--- | :--- |
| [`Proofs/SumfreeMax15.lean`](Proofs/SumfreeMax15.lean) | $\mu(\mathbb{Z}/15\mathbb{Z}) = 6$, attained by $\{x \in \mathbb{Z}/15\mathbb{Z} \mid x \bmod 5 \in \{2,3\}\}$ | Explicit CRT fiber decomposition $\mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/5\mathbb{Z} \xrightarrow{\sim} \mathbb{Z}/15\mathbb{Z}$ (`g(r,u) = 10r + 6u`), avoiding $2^{15}$ subset enumeration | Merged in [`CGandGameEngineLearner/goldbach-proofs@fe3bdf19af`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fe3bdf19af09eab755cc40038ca9000154584b04) (`Leck` kernel replay) |
| [`Proofs/SidonEquivalence.lean`](Proofs/SidonEquivalence.lean) | Equivalence of multiset-sum and distinct-difference definitions of finite Sidon ($B_2$) sets | Direct constructive bijection between $a + b = c + d$ and $a - c = d - b$ | Local `Lean 4.36.0` kernel check |
| [`Proofs/SchnirelmannSquareBound.lean`](Proofs/SchnirelmannSquareBound.lean) | $\sigma(\{k^2\}) \le \frac{\lfloor\sqrt{n}\rfloor + 1}{n}$ for all $n \ge 1$ | `schnirelmannDensity_le_div` composed with injection into `image (r ↦ r²) (range (⌊√n⌋ + 1))` | Local `Lean 4.36.0` kernel check |
| [`Proofs/ModTwoPowerUnitPrimeCover.lean`](Proofs/ModTwoPowerUnitPrimeCover.lean) | $Q_{2^k} + Q_{2^k} = \mathbb{Z}/2^k\mathbb{Z}$ for $Q_n = (\mathbb{Z}/n\mathbb{Z})^\times \cup \{p \bmod n : p \mid n\}$ | Parity split on canonical representatives in `ZMod (2^k)` via `ZMod.isUnit_natCast_iff_not_dvd_pow` | Local `Lean 4.36.0` kernel check |

## Toolchain

- **Compiler**: `leanprover/lean4:v4.36.0`
- **Library**: `Mathlib` (pinned `v4.36.0` snapshot)
- **License**: Apache-2.0
