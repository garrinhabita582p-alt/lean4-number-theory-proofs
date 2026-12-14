# lean4-number-theory-proofs

Reproducible `Lean 4.36.0` + `Mathlib` formalization repository archiving machine-checked theorems in analytic number theory, finite-field geometry, and additive combinatorics, developed through AI-assisted formal verification workflows and checked against the standard Lean kernel axioms (`propext`, `Quot.sound`, `Classical.choice`).

## 1. Standalone Reproducible Theorems (`Proofs/`, `lake build`)

All modules in `Proofs/` depend solely on pinned `Mathlib` (`fc4f59e577`) and compile standalone via `lake build` with `autoImplicit = false`.

| Module | Statement | Proof Method | Verification |
| :--- | :--- | :--- | :--- |
| [`Proofs/FiConicOperatorSpectralNorm.lean`](Proofs/FiConicOperatorSpectralNorm.lean) | Exact $\mathbb{F}_p^2$ circle-intersection counts across all configurations; explicit $(10 + A + B)\,p^{-1/8}$ spectral-norm bound for finite-field conic averaging operators under fourth-moment quadratic character hypotheses; arbitrary $k$-fold tensor-product operator error propagation | Stereographic parametrization + degenerate isotropic line analysis; $T T^*$ kernel expansion with zero-row isolation and Schur bound; coordinatewise tensor induction | Merged upstream in [`CGandGameEngineLearner/goldbach-proofs@6191ea0444`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6191ea04443391cd18ad3a70b34e255c20c69a07) ([PR #10576](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10576), `Leck` kernel replay) & `lake build` |
| [`Proofs/Ms04GaussianUnitCompatibilityAndModpConic.lean`](Proofs/Ms04GaussianUnitCompatibilityAndModpConic.lean) | Fourth-root-of-unity stability and geometric sum for $\zeta \cdot i^k$; exact point count $\#\{(u,v) \in \mathbb{F}_p^2 : v^2 = u(u+1)\} = p - 1$ for odd primes $p \ge 3$; existence of $\zeta \in \mathbb{F}_p$ with $\zeta^2 = -1$ and $\mathrm{IsSquare}(\zeta)$ when $p \equiv 1 \pmod 8$ | Explicit bijection $(u,v) \mapsto 2u + 1 - 2v \in \mathbb{F}_p^\times$; primitive 8th root extraction in cyclic $(\mathbb{Z}/p\mathbb{Z})^\times$ | Merged upstream in [`CGandGameEngineLearner/goldbach-proofs@cc32a180e1`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/cc32a180e1a15462c8c451db2add245708bec025) ([PR #10600](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10600), `Leck` kernel replay) & `lake build` |
| [`Proofs/SumfreeMax15.lean`](Proofs/SumfreeMax15.lean) | $\mu(\mathbb{Z}/15\mathbb{Z}) = 6$, attained by $\{x \in \mathbb{Z}/15\mathbb{Z} \mid x \bmod 5 \in \{2,3\}\}$ | Explicit CRT fiber decomposition $\mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/5\mathbb{Z} \xrightarrow{\sim} \mathbb{Z}/15\mathbb{Z}$ (`g(r,u) = 10r + 6u`), avoiding $2^{15}$ subset enumeration | Merged upstream in [`CGandGameEngineLearner/goldbach-proofs@fe3bdf19af`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fe3bdf19af09eab755cc40038ca9000154584b04) ([PR #8907](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/8907), `Leck` kernel replay) & `lake build` |
| [`Proofs/SidonEquivalence.lean`](Proofs/SidonEquivalence.lean) | Equivalence of multiset-sum and distinct-difference definitions of finite Sidon ($B_2$) sets | Constructive bijection between $a + b = c + d$ and $a - c = d - b$ | `lake build` (`Lean 4.36.0`) |
| [`Proofs/SchnirelmannSquareBound.lean`](Proofs/SchnirelmannSquareBound.lean) | $\sigma(\{k^2\}) \le \frac{\lfloor\sqrt{n}\rfloor + 1}{n}$ for all $n \ge 1$ | `schnirelmannDensity_le_div` composed with injection into `image (r ↦ r²) (range (⌊√n⌋ + 1))` | `lake build` (`Lean 4.36.0`) |
| [`Proofs/ModTwoPowerUnitPrimeCover.lean`](Proofs/ModTwoPowerUnitPrimeCover.lean) | $Q_{2^k} + Q_{2^k} = \mathbb{Z}/2^k\mathbb{Z}$ for $Q_n = (\mathbb{Z}/n\mathbb{Z})^\times \cup \{p \bmod n : p \mid n\}$ | Parity split on canonical representatives in `ZMod (2^k)` via `ZMod.isUnit_natCast_iff_not_dvd_pow` | `lake build` (`Lean 4.36.0`) |

## 2. Upstream Multi-Module Goldbach Proofs (`UpstreamGoldbach/`)

Verbatim source archives of multi-module analytic number theory proofs accepted by clean-room `Leck` kernel verification and merged into [`CGandGameEngineLearner/goldbach-proofs`](https://github.com/CGandGameEngineLearner/goldbach-proofs) (`main`). These files import upstream community exponential-sum libraries or the pinned Dirichlet GRH root module (`Main`) from `goldbach-proofs/lean`.

| Archive Path | Upstream Module & Task | Core Mathematical Content | Authoritative Merge |
| :--- | :--- | :--- | :--- |
| [`UpstreamGoldbach/Ogp12FiPrimes/`](UpstreamGoldbach/Ogp12FiPrimes/Ogp12FiPrimes.lean) (8 files, 3,049 lines) | `Conjectures.Goldbach.Ogp12FiPrimes` (`L-goldbach-ogp12-fi-primes`) | Level-of-distribution asymptotic main theorem ($\theta < 1/8$, arbitrary logarithmic saving $(\log X)^{-J}$ with divisor weights $d(q)^C$) for prime values $p = u^2 + v^2$ with prime $u$ in arithmetic progressions: Jacobi two-square representation deduplication, 2D Tonelli/Fubini main-term comparison, Type I/II bilinear assembly, and radial Abel partial summation | [`CGandGameEngineLearner/goldbach-proofs@0fc613eafe`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0fc613eafec7b9e2e3ea6c816b21283373710a93) ([PR #10851](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10851)) |
| [`UpstreamGoldbach/Ms06ShortScaleGramDualityAndPerronFordKernel.lean`](UpstreamGoldbach/Ms06ShortScaleGramDualityAndPerronFordKernel.lean) (883 lines) | `Conjectures.Goldbach.Ms06ShortScaleGramDualityAndPerronFordKernel` (`L-goldbach-ms06-short-scale-gram-duality-and-perron-ford-kernel`) | Discrete Halász–Montgomery / Schur dual second-moment Gram bound over separated frequency sets, together with the three-regime short-scale ($W \in [\tfrac{1}{2}\exp(L^{0.98}), 2x]$) Perron–Ford Archimedean oscillatory kernel decay bound $C_g(\lvert v\rvert^{-1} + \exp(-c_2 L^{0.94}))$ | [`CGandGameEngineLearner/goldbach-proofs@2b4c317f52`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2b4c317f52a6968155fb40641fffde6ccd2e6380) ([PR #10611](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10611), SHA-256 `21e00eef7068...`) |

## Build & Reproduce

To verify all standalone modules in `Proofs/`:

```bash
lake exe cache get
lake build
```

To replay the multi-module archives in `UpstreamGoldbach/`, place them under their corresponding `Conjectures/...` module paths in a pinned checkout of [`CGandGameEngineLearner/goldbach-proofs`](https://github.com/CGandGameEngineLearner/goldbach-proofs) (`Lean 4.36.0`).

## License

Apache-2.0
