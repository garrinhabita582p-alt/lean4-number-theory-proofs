# lean4-number-theory-proofs

Standalone `Lean 4.36.0` + `Mathlib` package containing machine-checked proofs in additive combinatorics and elementary number theory, developed via AI-assisted formal verification workflows and verified against the standard Lean kernel axioms (`propext`, `Quot.sound`, `Classical.choice`).

## Verified Theorems

| Module | Statement | Proof Method | Verification |
| :--- | :--- | :--- | :--- |
| [`Proofs/SumfreeMax15.lean`](Proofs/SumfreeMax15.lean) | $\mu(\mathbb{Z}/15\mathbb{Z}) = 6$, attained by $\{x \in \mathbb{Z}/15\mathbb{Z} \mid x \bmod 5 \in \{2,3\}\}$ | Explicit CRT fiber decomposition $\mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/5\mathbb{Z} \xrightarrow{\sim} \mathbb{Z}/15\mathbb{Z}$ (`g(r,u) = 10r + 6u`), avoiding $2^{15}$ subset enumeration | Merged upstream in [`CGandGameEngineLearner/goldbach-proofs@fe3bdf19af`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fe3bdf19af09eab755cc40038ca9000154584b04) (`Leck` kernel replay) |
| [`Proofs/SidonEquivalence.lean`](Proofs/SidonEquivalence.lean) | Equivalence of multiset-sum and distinct-difference definitions of finite Sidon ($B_2$) sets | Constructive bijection between $a + b = c + d$ and $a - c = d - b$ | `lake build` (`Lean 4.36.0`) |
| [`Proofs/SchnirelmannSquareBound.lean`](Proofs/SchnirelmannSquareBound.lean) | $\sigma(\{k^2\}) \le \frac{\lfloor\sqrt{n}\rfloor + 1}{n}$ for all $n \ge 1$ | `schnirelmannDensity_le_div` composed with injection into `image (r ↦ r²) (range (⌊√n⌋ + 1))` | `lake build` (`Lean 4.36.0`) |
| [`Proofs/ModTwoPowerUnitPrimeCover.lean`](Proofs/ModTwoPowerUnitPrimeCover.lean) | $Q_{2^k} + Q_{2^k} = \mathbb{Z}/2^k\mathbb{Z}$ for $Q_n = (\mathbb{Z}/n\mathbb{Z})^\times \cup \{p \bmod n : p \mid n\}$ | Parity split on canonical representatives in `ZMod (2^k)` via `ZMod.isUnit_natCast_iff_not_dvd_pow` | `lake build` (`Lean 4.36.0`) |

## Build & Reproduce

```bash
lake exe cache get
lake build
```

## License

Apache-2.0
