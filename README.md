# Homogeneous Braid Monoids Are Artin–Tits Monoids (arXiv:1905.03210)

Unconditional, self-contained Lean 4 resolution of Conjectures 1.1 and 3.9 of Ilya Alekseev and
Geidar Mamedov (*"On minimal crossing number braid diagrams and homogeneous braids"*,
[arXiv:1905.03210](https://arxiv.org/abs/1905.03210), 2019), together with a standalone AMS LaTeX
paper.

## Main Results

For an integer $n \ge 2$ and a sign vector `positive : Fin (n - 1) → Bool` encoding
$e = (e_0, \dots, e_{n-2}) \in \{+1, -1\}^{n-1}$, let $B_n$ be the $n$-strand Artin braid group
`PresentedGroup (braidRelators n)` on zero-indexed standard generators $\sigma_0, \dots, \sigma_{n-2}$,
let $\Phi_e$ (`evalSigned positive`) map each generator $i$ to $a_i = \sigma_i^{e_i}$ with image
$\mathrm{HBM}(e) \le B_n$ (`homogeneousSubmonoid positive`), and let $M(e)$ be the Artin–Tits
monoid `PresentedMonoid (homogeneousRelations positive)` defined by distant commutations
$a_i a_j = a_j a_i$ ($|i - j| \ge 2$) and equal-sign adjacent braid relations
$a_i a_{i+1} a_i = a_{i+1} a_i a_{i+1}$ ($e_i = e_{i+1}$). Building all cumulative Dynnikov,
Garside, and Dehornoy machinery from scratch, we establish:

1. **`Arxiv190503210.arxiv_1905_03210`** and **`Arxiv190503210.homogeneous_monoid_mulEquiv`**
   (Alekseev–Mamedov Conjecture 1.1): For all $n \ge 2$, all `positive : Fin (n - 1) → Bool`, and
   all words $u, v$, $\Phi_e(u) = \Phi_e(v)$ in $B_n$ if and only if $u = v$ in $M(e)$, yielding a
   canonical monoid isomorphism $M(e) \simeq_* \mathrm{HBM}(e)$.
2. **`Arxiv190503210.homogeneous_block_count_eq`** and
   **`Arxiv190503210.homogeneous_word_length_eq`** (Alekseev–Mamedov Conjecture 3.9): Whenever
   $n \ge 2$ and $\Phi_e(u) = \Phi_e(v)$ in $B_n$, the letter count `blockCount positive i u` in
   every homogeneous block and the total word length `u.toList.length` agree for $u$ and $v$.
3. **`Arxiv190503210.homogeneous_right_coset_rigidity`** (parabolic right-coset rigidity): For all
   $n \ge 3$, right-lower-free words $u, v$ (`IsRightLowerFree positive`), and
   $\eta \in B_{[0, n-3]}$ (`lowerParabolicSubgroup n`) with $\Phi_e(u) = \Phi_e(v) \cdot \eta$,
   one has $\eta = 1$ and $u = v$ in $M(e)$, proved by combining a local cumulative Dynnikov cut
   invariant, a dual boundary-arc invariant on the orbit of the rightmost puncture arc, Garside's
   positive-monoid fraction theory, and Dehornoy's comparison property.
4. **`Arxiv190503210.alternating_braid_monoid_iff`**: Direct, elementary proof (avoiding link
   polynomials, flypes, Garside theory, and handle reduction) of Alekseev–Mamedov Theorem 3.3 that
   alternating braid submonoids are right-angled Artin monoids.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
only two Mathlib imports (`Mathlib.Algebra.PresentedMonoid.Basic` and
`Mathlib.GroupTheory.PresentedGroup`).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (97 lines).
- `Solution.lean` — re-exports `Arxiv190503210` for mechanical verification by `lake comparator`.
- `Arxiv190503210.lean` — complete self-contained Lean 4 formalization (7,306 lines).
- `paper/arxiv_1905_03210.tex`, `paper/arxiv_1905_03210.pdf` — standalone 15-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (5 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
