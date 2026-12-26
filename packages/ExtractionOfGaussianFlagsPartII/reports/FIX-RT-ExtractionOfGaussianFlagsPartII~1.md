# FIX-RT-ExtractionOfGaussianFlagsPartII~1

Repair of red-team round 1 (passes a and b). Three findings (two of them the same and settled once), eight small corrections and format notes (three overlapping between the passes), one note disputed. Everything changed is in section 4.27 and its Lean file, the Summary, the Conventions, Layer 1's Needs and Dependencies, and the supplier contracts.

## RT-ExtractionOfGaussianFlagsPartII~1a/F01, RT-ExtractionOfGaussianFlagsPartII~1b/F01 (P2) — applied

Old → new: `MidpointPseudometric` had its own fields `d`, `d_self`, `d_comm`, `d_triangle`. Now it `extends PseudoMetric M K` (Mathlib) and keeps only `μ` and `d_mid`. The theorem reads the distance as `P.toPseudoMetric`, the ℝ example sets `toFun`/`refl'`/`symm'`/`triangle'`, and the file imports `Mathlib.Topology.MetricSpace.BundledFun`. The README matches: 4.27 definition, route (`PseudoMetric.nonneg`), Needs, Conventions, From Mathlib.

Evidence: at the pin, `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`) is a structure over `[Zero R] [Add R] [LE R]` with fields `toFun`, `refl'`, `symm'`, `triangle'`. These are the old fields one for one, and a linearly ordered field supplies the instances. `PseudoMetric.nonneg` in the same file needs `[AddCommMonoid R] [LinearOrder R] [AddLeftStrictMono R]`. I checked in Lean that `P.toPseudoMetric.nonneg x y : 0 ≤ P.toPseudoMetric x y` and `P.d_mid x y a b`, read through the coercion, elaborate for `P : MidpointPseudometric K M`. Tau Ceti uses the same pattern: `TauCeti.LambdaMetric` in `TauCeti/GroupTheory/LambdaTree/Basic.lean` is declared `extends PseudoMetric X Λ`. The new carrier admits exactly the same inputs as the old one. The theorem's statement is unchanged apart from the clause removed under C05 below.

Pattern: no other statement in the README or Lean file restates the pseudometric axioms as Lean fields. The pseudometric on flags (4.15(a), HyperfiniteLengthCategoriesPartVI §4.13(a)) is supplier mathematics, not a Lean carrier. No roadmap, board package or open head mentions `MidpointPseudometric` or its old fields (`roadmaps grep`: no match; board packages: only this one).

## RT-ExtractionOfGaussianFlagsPartII~1b/F02 (P2) — applied

Old → new, docstring of `MidpointPseudometric.exists_seeds_consensus`: "the hypothesis at any `t < n` forces `r ≥ 0`" → "the hypothesis at any `t < n` and any vertex `i` forces `r ≥ 0`, and when `n = 0` or `I` is empty the conclusion asks nothing".

Evidence: with `I` empty, `n = 1` and `r = −1`, `hY` quantifies over `i : I` and holds vacuously, so the old sentence was false. The theorem stays true there, because its conclusion also quantifies over `I` and `S` nonempty gives some σ. Pattern: the README route of 4.27 already had the correct wording, and I kept it. No other text claims that r ≥ 0 follows from the hypothesis. 4.15(b) assumes 0 ≤ r as filed.

## RT-ExtractionOfGaussianFlagsPartII~1a/C01 (small correction) — applied

Old → new, Conventions bullet "Comparisons up to tiny errors": "for x, y ∈ R_G, x ≲ y means x ≤." → "… means x ≤ y." This is the filed convention ("in R_G it is ≤"), and 1.2(d) ("(c) at the scale G, where ≲ is ≤") agrees with it.

## RT-ExtractionOfGaussianFlagsPartII~1a/C02 (small correction) — applied

Old → new, last sentence of the fourth headline of the Summary: "This is the consensus step on which midpoint iteration rests, in its general form." → "This is the consensus step of midpoint iteration in its form for finite averages in any pseudometric space with midpoints; the residue form that Gossip uses is a statement of its own with the same route." This agrees with the Comparison of 4.27, which says 4.15(b) is not an instance.

## RT-ExtractionOfGaussianFlagsPartII~1a/C03, RT-ExtractionOfGaussianFlagsPartII~1b/C01 (small correction) — applied

Old → new, Check "A common seed is no substitute" of 4.27: the old example had one vertex, where the common seed s = 2 works. It is replaced by pass b's example: S = I = {1, …, 10}, n = 1, a = b = id, x₀ = 0, and Y(1, i, s) = 10 for s = i and 0 otherwise. The title now holds.

Recomputed: each average is 10/10 = 1, so r = 1 and the bound is 5. Any common seed s₀ has error |10 − 0| = 10 at the vertex i = s₀. g(1, i, i) = 90/10 = 9 and g(1, i, s) = 10/10 = 1 for s ≠ i, so the route chooses σ(1, i) ≠ i, with error |0 − 0| = 0 at every vertex.

## RT-ExtractionOfGaussianFlagsPartII~1a/C04, RT-ExtractionOfGaussianFlagsPartII~1b/N01 (small correction) — applied

Old → new, status line of 4.27: "Status: T1, written here; not a statement of the collection's Lean development." gains "Route: that of OAI26lib, X/DAG/Consensus.lean (consensus), the collection's proof of the residue form 4.15(b)."

Evidence: the declaration consensus (OAI26lib, file X/DAG/Consensus.lean, line 36 of the worker's extraction of that file) assumes 0 ≤ r and bounds by `(1 + 4 * G.res n) * r` (lines 43–44). It proceeds through g (line 45), the bound via propagate (lines 47–69), a minimising choice (lines 71–78) and the final triangle bound (lines 82–92): the route of 4.27.

## RT-ExtractionOfGaussianFlagsPartII~1a/C05, RT-ExtractionOfGaussianFlagsPartII~1b/C02 (small correction) — applied

Old → new: the clause Z(0, i) = x₀(i) is removed from the conclusion of 4.27 and of `MidpointPseudometric.exists_seeds_consensus` (Lean: `(∀ i, Y 0 i (σ 0 i) = x₀ i) ∧` deleted). The route and the docstring say it holds for every σ, by the hypothesis on Y(0). Both conclusions now have the shape of 4.15(b) and of the collection's consensus, neither of which has the clause. The hypothesis `hY₀` stays: the route uses it for g(0, i, s) = 0.

## RT-ExtractionOfGaussianFlagsPartII~1a/N01 (format note) — applied

Old → new, From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI: "§4.13(a): … ; mid(X, Y) = scale(X + Y, 1/2)" → "§4.13(a)–(b): … (its (a)); mid(X, Y) = scale(X + Y, 1/2) (its (b))". In that roadmap's design, clause (b) of 4.13 opens with the definition of mid.

## RT-ExtractionOfGaussianFlagsPartII~1a/N02 (format note) — applied

Old → new: the Needs line of 1.2 gains "1.1 (for the second Check only);". Layer 1's Dependencies gains "The second Check of 1.2 alone uses 1.1(g). The first Check of 1.2 alone uses HyperfiniteLengthCategories §4.13." The second sentence records an existing use, which the supplier contracts already list. 1.1 needs nothing from 1.2, so no cycle results, and the section check stays at 0.

## RT-ExtractionOfGaussianFlagsPartII~1b/N02 (format note) — disputed

The note conditions its own change on a future state: "once those roadmaps have text in the roadmap repository". That does not hold yet. ExtractionOfGaussianFlags and HyperfiniteLengthCategories I–IV and VI exist only as accepted designs on the board. If their signed citations moved onto the Needs lines now, the section check would report them as UNRESOLVED, a blocking line; the package recorded 75 such lines. The device is explained under Conventions, "Needs lines and Dependencies". No change.

## RT-ExtractionOfGaussianFlagsPartII~1b/N03 (format note) — applied

Old → new, Comparison of 4.27: "a midpoint pseudometric asks instead the midpoint inequality" becomes three statements. Every CN space is a midpoint pseudometric with values in ℝ, with the derivation. ℝ² with the ℓ¹ norm and μ = average is not a CN space. A midpoint pseudometric is therefore the weaker notion.

Derivation, recomputed. Put p = m(x, y) and q = m(x, b). CN at x for (x, y) gives d(p, x)² ≤ d(x, y)²/4. CN at b for (x, y) gives d(p, b)² ≤ (d(b, x)² + d(b, y)²)/2 − d(x, y)²/4. CN at p for (x, b) then gives d(p, q)² ≤ d(x, y)²/8 + (d(b, x)² + d(b, y)²)/4 − d(x, y)²/8 − d(x, b)²/4 = d(y, b)²/4. Exchanging the arguments gives d(m(x, b), m(a, b)) ≤ d(x, a)/2, and the triangle inequality adds the two bounds. Only (CN) of MetricPoincareInequalities §2.4 (its open head) is used. ℓ¹ check: a = (1, 0), b = (0, 1), z = 0, m = (1/2, 1/2): d(z, m)² = 1 and (1 + 1)/2 − 2²/4 = 0.

## Checks run

- **Elaboration.** `lake env lean packages/ExtractionOfGaussianFlagsPartII/Suggested.lean`, run from the content checkout, printed one line, the warning "declaration uses `sorry`" for `exists_seeds_consensus`. No error. The proved ℝ example elaborates.
- **Signatures.** I put `#check @` for `MidpointPseudometric`, `MidpointPseudometric.mk`, `MidpointPseudometric.d_mid` and `MidpointPseudometric.exists_seeds_consensus` into a scratch copy, inside the namespace, and elaborated it once. `mk` takes `(toPseudoMetric : PseudoMetric M K) (μ : M → M → M)` and the midpoint inequality for `toPseudoMetric.toFun`. The theorem keeps all its binders (`K` with its three instances, `M`, `P`, `S` with `[Fintype S] [Nonempty S]`, `I`, `n r a b x₀ Y hY₀ hY`), and its conclusion is `∃ σ, ∀ t < n, ∀ i, P.toPseudoMetric … ≤ (1 + 4 * ↑n) * r`. That equals the README statement of 4.27. It differs from the record only by the coercion and the removed start clause.
- **Full gate on a scratch copy** of the three package files: `set_option=0 … readme-ids-missing=0 … depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. `git=1` comes from the scratch copy not being a git repository. The section check is skipped there and run separately below.
- **Dependency check** (command of the brief):

      depcheck: 156 roadmaps, 815 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- **Section check** (command of the brief):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
      sections: 0 finding(s) against 0abd367b29e6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `MidpointPseudometric` (extends `PseudoMetric M K`) | ℝ, abs(x − y), (x + y)/2; μ = x + y; constant μ; old fields vs new | example elaborates; at x = 1, y = a = b = 0: 1 > 1/2 (fails); constant μ: 0 ≤ (d(x, a) + d(y, b))/2 (passes, as the Check says); toFun/refl'/symm'/triangle' = d/d_self/d_comm/d_triangle | same class of inputs as before | F01 |
| d ≥ 0 via `PseudoMetric.nonneg` | K a linearly ordered field | instances `AddCommMonoid`, `LinearOrder`, `AddLeftStrictMono` found; Lean example elaborates | holds | route cites it |
| consensus 4.27 | n = 0; I empty, n = 1, r = −1; I nonempty, n ≥ 1, r < 0; S a point; general | conclusion empty (σ exists, S nonempty); vacuous; `hY` unsatisfiable (average of terms ≥ 0 ≤ r < 0); factor 1; error ≤ 2(t + 1)r + r + 2t·r = (4t + 3)r ≤ (4n − 1)r ≤ (1 + 4n)r | holds | start clause removed (C05) |
| Check "A common seed is no substitute" | S = I = {1, …, 10}, n = 1 | averages 1; common seed: error 10 > 5; g = 9 at s = i, 1 elsewhere; route's σ: error 0 | holds | new example |
| docstring "r ≥ 0" | I empty, n = 1, r = −1 | `hY` vacuous, r < 0 | old sentence false | F02 |
| CN space ⇒ midpoint pseudometric | general CN space; ℓ¹ on ℝ² | d(p, q)² ≤ d(y, b)²/4 and d(m(x, b), m(a, b))² ≤ d(x, a)²/4; ℓ¹: 1 ≤ 0 fails | implication holds, converse fails | N03 |
| ≲ on R_G | 1.2(d) | "(c) at the scale G, where ≲ is ≤" agrees with "x ≤ y" | holds | C01 |
| 1.2 second Check, 1.1(g) | G < H, n = ⌈v(H)⌉ | steps res_H(1/n), whose value is G-tiny by 1.1(g); total 1 | holds; 1.1 needs nothing of 1.2 | N02 |

### Citations changed or added

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | HyperfiniteLengthCategories §4.13 | yes | yes | accepted design on the board: "Countable saturation, overspill, extension of sequences"; first Check only, in the Dependencies |
| 4.27 | MetricPoincareInequalities §2.4 | yes | yes | open head: CN space = pseudometric space with m satisfying (CN); comparison only, not a need |
| 4.12, 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | accepted design: (a) pseudometric, sums, scalings; (b) mid = scale(X + Y, 1/2); contract line only |

## For the maintainer

- **Changed Lean names.** `MidpointPseudometric` keeps its name. Its fields `d`, `d_self`, `d_comm` and `d_triangle` are replaced by the parent `toPseudoMetric : PseudoMetric M K`, and `μ` and `d_mid` keep their names. No other roadmap, board package or open head cites the structure, its fields or the theorem. ExtractionOfGaussianFlagsPartIII and PartIV cite 1.2(d), 3.11, 4.15(c)–(d) and 5.26(c), which are unchanged.
- **Ownership.** "Midpoint pseudometric", `extends PseudoMetric` and consensus by choice of seeds have no other owner on main, at the open heads or in the board packages. HyperfiniteLengthCategoriesPartVI plans a CATZeroSpaces section on metrics with values in an ordered field (CN points, Reshetnyak's and the quadrilateral inequality). It covers neither the midpoint inequality of Busemann convexity nor consensus.
- **Pass b's question for the author** (is the generality over any linearly ordered field used?): it is kept. 4.27 was planned in the accepted design at this generality, and Mathlib's `PseudoMetric` takes any such codomain, so the generality costs nothing. A real-valued consumer instantiates K = ℝ.
- **Other checkneeds leads.** Pass a raised one Check-only need, which I repaired. The other own ids that `checkneeds` reports in section bodies are supplier sections (cited in the Dependencies), Comparison or Status mentions, or forward pointers. None is a need of the statement, so I left them unchanged.
- `additions.json` stays `{"additions": []}`; `sources.toml`, `metadata.toml` (`core = true`) and `design/plan.json` are unchanged.

## Beyond the filed text

- The Comparison of 4.27 now says that every CN space (MetricPoincareInequalities §2.4) is a midpoint pseudometric with values in ℝ, with the derivation, and gives ℝ² with the ℓ¹ norm as an instance that is not a CN space.
- The new example of the Check "A common seed is no substitute" of 4.27.
- From Mathlib: `PseudoMetric` and `PseudoMetric.nonneg` (`Mathlib/Topology/MetricSpace/BundledFun.lean`).
- The route of 4.27 is credited to the collection's declaration consensus on its status line.

## Doubts about the filed text

None.

## Filed text

| Filed | Here | Status |
| --- | --- | --- |
| §2 Descent | 1.2 | same statement; the Needs line gains the Check-only need 1.1, and the Dependencies record the two Check-only uses |
| Notation and conventions (≲ in R_G) | Conventions, "Comparisons up to tiny errors" | same: "x ≤ y" restores the filed "in R_G it is ≤" |

Section 4.27 has no counterpart in the filed numbering, so the repairs of F01, F02, C03–C05 and N03 touch no filed section.
