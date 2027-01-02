# Design report: DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices

## What the design covers

The design is Part I of the four-part roadmap GrowthBoundsAndRankEstimatesForDepthMatrices, in three layers with the section ids of the family convention (minor number = filed §):

| filed | design section | content |
|---|---|---|
| §1 | 1.1 | allowances, the four uniform growth classes, rules (b)(i)–(vii), eventual consequences (c) |
| §2 | 1.2 | moderate size at a scale |
| §3 | 1.3 | finite fibres and covers; (d) the Landau statement along a finite supremum of filters |
| §4 | 1.4 | countably tested requirements, bornology comparison |
| §5 | 1.5 | the pointwise selector, headline (1) |
| §6 | 1.6 | tame systems, lawful systems, preserving functors; pullback, headline (2) |
| §7 | 2.7 | uniform partitions, on Tau Ceti's `TauCeti.uniformNode` |
| §8 | 2.8 | uniform equivalence relations, conditional support, digits, entropy, descent, digit encodings |
| §9 | 2.9 | integration of locally constant functions; addition to SmoothRepresentationsOfLocalGroups |
| §10 | 2.10 | roots of submultiplicative functions; transfer, headline (3); addition to BanachAlgebras |
| §11 | 2.11 | tail integrals, fading functions; uniqueness of the integrand and headline (4); right-endpoint sums |
| §12 | 2.12 | moment balls; continuity, headline (5) |
| §13 | 3.13 | gradings; codes, headline (6) |
| §14 | 3.14 | stretched decay; power form (7), series (8) |
| §15 | 3.15 | sums over a grading, headline (9) |
| §16 | ## What the manuscripts state | comparison, no statement |

Lettered clauses keep their filed letters, so the clause citations of the five board consumers map mechanically (filed §1(b)(iv) = 1.1(b)(iv), §13(c)(i) = 3.13(c)(i), §3(a,d) = 1.3(a), (d)). The plan has 33 targets (15 sections, with sub-targets for the headline statements), 41 Checks and two supplier additions.

General forms (G1–G4 of the brief):

- G1: the Conventions fix a universe w of index sets for 1.4–1.6 ("small" = universe w) and state 1.1–1.3 and 3.13–3.15 in every universe; (H2) of 1.5 uses ℕ lifted to w. The collection's Lean has `I : Type` in BSD/Bound/Rating.lean (Requirement, DepRequirement) and BSD/TameSys.lean (TameSys), the lowest case.
- G2: the BanachAlgebras addition is stated, as filed, for any monoid; 2.10 is its commutative instance.
- G3: 2.11(b), first sentence, on any open interval, with the route through the whole-line Tau Ceti lemma and Tau Ceti's removable-discontinuity lemmas.
- G4: the SmoothRepresentationsOfLocalGroups addition with an arbitrary biadditive pairing; 2.9 and Tau Ceti's `TauCeti.CompactOpensAddContent.integral` are its two orientations.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) allowance | x⁺; x; eˣ; constant \|c\| | x⁺ ≤ (2 + x)¹ for x ≥ 0; x < 0 at x = −1; eˣ > (2 + x)ⁿ for large x; \|c\| ≤ 2ⁿ | x⁺, \|c\| allowances; x, eˣ not | Check added |
| 1.1(a) four classes | ℕ, u_i = i; f = i², 2^i, 2^(i²), 2^(2^i) | ℓ(2^i) ≤ (i + 1) log 2; ℓ(2^(i²)) ≈ i² log 2; ℓ(2^(2^i)) ≈ 2^i log 2 | strictly nested | Check added |
| 1.1(a) ℓ versus log | f_i = exp(−exp i) | \|f\| ≤ 1; \|log f_i\| = e^i | ℓ-definition accepts, log-definition would reject | Check added |
| 1.1(a) parameter sign | u_i = −i, f_i = i | \|f_i\| = i ≤ 1·(1 + \|u_i\|); P(u_i) ≤ P(0) | classes read \|u\| only | Check added |
| 1.1(a) Landau form | I = {∗}, u = −3, f = 5; f = (1 + \|u\|)² = 16 | 5 ≤ (5/4)·4; (1 + x⁺)² ≤ (2 + x)² | equivalence holds with the same constants | none |
| 1.1(a) log⁺ comparison | x = 0, 1, 10 | ℓ = 0, log 2, log 11 = 2.398; log⁺ = 0, 0, 2.303; bound log⁺ + log 2 = 0.693, 0.693, 2.996 | holds | none |
| 1.1(b)(i) empty I | I = ∅ | every bound vacuous | holds | Check added |
| 1.1(b)(iv) powers, linear class | f = u on ℕ | u² ≤ C(1 + u) fails | linear class not closed under powers, as filed | none |
| 1.1(b)(vii) | v = e^u, f = v², u_i = i | ℓ(e^(2i)) ≤ 1 + 2i | exponential-linear, as claimed | none |
| 1.1(c) | v_i = i, f_i = i³; f_i = (log(1 + i))² | i³ < i⁴ for i ≥ 2; i³e^(−ci) → 0; log²(1 + i) < √i for large i | holds | none |
| 1.2 definition | u = 0, T_i = i, f_i = e^i | ℓ(f_i)/sc(T_i): 0.69, 1.31, 1.06, … ≤ 2; ℓ(f_i) ≥ i unbounded | scaled yes, unscaled no | Check added |
| 1.2 sc versus T | T = −5, T = 0 | sc = 1 in both; division by T would divide by −5 and by 0 | sc needed | Check added |
| 1.2(b) exponential | g = sc(T)·\|u\| | ℓ(e^g)/sc(T) ≤ 1/sc(T) + \|u\| ≤ 1 + \|u\| | in class | none |
| 1.2(c) | T_i = i, T′_i = 2i, u = u′ = 0 | sc(T)/sc(T′) ≤ 1 | transfer to the larger scale | none |
| 1.3(a) | J_i = {1, …, i}, f(i, j) = j, u_i = i | Σ = i(i + 1)/2 ≤ i·i | polynomial | none |
| 1.3(b) counterexample | u_i = i, T = 1, f = 2, #J_i = ⌈e^i⌉ | ℓ(#J_i) ≈ i; ℓ(2^(#J_i)) ≈ e^i log 2 | product not moderate; #J moderate | Check added |
| 1.3(b)/(a) empty fibres | J_i = ∅ | sum 0, product 1 | in every class | Check added |
| 1.3(c) infinite factor | one K infinite, one empty; one infinite, others nonempty | Nat.card = 0 = product of natural cardinalities in both | holds for arbitrary K | Check added |
| 1.3(d) | X = ℕ, F_1 = atTop, F_2 = pure 0, f(n) = n, g(n) = n + 1; A = ∅, f = 1, g = 0 | n ≤ 1·(n + 1) along both and along the sup; along ⊥ every f is O(g) while along ⊤, 1 = O(0) fails | general statement holds; empty case is ⊥ | none |
| 1.4 (i) independent of (ii) | ok_n(t, a) = (\|a\| ≤ \|t\|), one index, a = 1 | accepted at parameter 1, rejected at 0; 1 ≤ P(0) for P = 1 | (i) not implied | Check added |
| 1.4 empty index set | G countably tested; G = false | ∃ n with an empty ∀; false satisfies (i) vacuously | countably tested G holds; "false" is not countably tested | Check added |
| 1.4 comparison | U_n increasing | U_m ∪ U_n ⊆ U_max(m,n); singletons in some U_n | bornology; cobounded generated by U ∖ U_n | none |
| 1.4(b) restriction | p(a) = (a ≥ 0), x_i = −e^i | no constraint on negative entries | holds | none |
| 1.5 selector | α = ℕ, β(a) = ℝ, R_0 = id, G = (\|y\| ≥ x and y polynomially bounded); choice a ↦ e^a | tests \|b\| ≥ a, \|b\| ≤ (2 + \|t\|)ⁿ; s_0 = 0, s_n(a) = a (n ≥ 1); least level n = 1 gives a ≤ \|sel(a)\| ≤ a + 2 (a ≥ 2); e^x not polynomial in x | selector works, arbitrary choice fails | Check added |
| 1.5 (H3) | β(x_i) = ∅ | no family exists | hypothesis needed | Check added |
| 1.5 empty I | I = ∅ | G holds vacuously | holds | none |
| 1.6(a) lawful | nothing good; only empty families good; all families good | (O) fails; (M2) zero fails on nonempty I; every law concludes "good" | only the last is lawful | Check added |
| 1.6(a) differences | f − g = f + (−g) | (M2) neg and sum | holds | none |
| 1.6(c) pullback | identity functor; full inclusion | pullback = S; restriction of S | holds; preserves all with no hypothesis on F | Check added |
| 1.6(c) context | Lean: `PreservesAll.pull` has no hypothesis, the Law instance needs `F.Additive` and `S.Law` | README states the same split | consistent | none |
| 2.7(a) | [0, 1], n = 4 | nodes 0, 1/4, 1/2, 3/4, 1; parity: 1/4 + 1/4 ≤ 1/2 | holds | Check added |
| 2.7(b) n = 0 / n > 0 | n = 0: no cells | covering claimed only for n > 0 | consistent | none |
| 2.7(c) | f([u, v]) = v − u and v² − u², n = 4 on [0, 1] | Σ = 1 and Σ(t_(k+1)² − t_k²) = 1 | holds; n = 0 excluded (empty sum 0) | Check added |
| 2.7(d) | L = 0; L = 1, δ = 1/3 | m = 1; m = 3, cells of length 1/3 | holds | Check added |
| 2.8(a) uniform | parity on {0, 1, 2, 3}; {0}, {1, 2}; on ℕ {0}, ℕ ∖ {0}; even/odd on ℕ | c = 2; sizes 1, 2; natural cardinalities 1, 0; c = 0 | uniform, not, not, uniform | Check added |
| 2.8(a) digits | parity in base 2; equality; universal | 2·2¹ = 4; 1·2² = 4; 4·2⁰ = 4 | 1, 2, 0 digits | Check added |
| 2.8(a) conditional support | α = ℕ, o equality, p universal | infinitely many values on the one fibre; natural cardinality 0 | no finite d; a Nat.card definition would accept d = 0 and lose "d ≥ 1" | definition made "finitely many, at most d"; Check added |
| 2.8(b) entropy | parity | #Out = 2, h = log 2; uniform masses 1/2, labelEntropy = 2·(1/2)log 2 = log 2 | holds | none |
| 2.8(b) pullback | β = ∅ | α × β = ∅, h = log 0 = 0 ≠ log #Out(o) | nonempty β needed (filed) | Check added |
| 2.8(b) descent | π(x) = x mod 2 on {0, 1, 2, 3}, m = 2; universal relation on Y | lifted class size 4 = 2·2 | holds | none |
| 2.8(c) encodings | ι = {0, 1, 2}, q = 2, S = {0} | classes of size 4 = 2^(3−1); 4·2¹ = 8 = #α | holds; q = 0 makes α empty (vacuous) | none |
| 2.9 integral | X = {0, 1}, μ = (2, 3), f = (5, −1) | ∫f = 7, ∫1 = 5 | holds | Check added |
| 2.9 multiplicativity | counting content in ℤ | ∫(1_X·1_X) = 2, ∫1_X·∫1_X = 4 | hypothesis needed | Check added |
| 2.9 criterion | (rμK)(sμL) with r(ab) = (ra)b = a(rb), μ(K ∩ L) = μKμL | = (rs)μ(K ∩ L) via the module law (rs)m = r(sm) | matches the supplier criterion | none |
| 2.9 compactness | X compact non-Hausdorff | clopens closed in compact X are compact (`IsClosed.isCompact`) | ring of compact clopens = ring of clopens | none |
| SR addition | S = {0, 1}, all subsets, β = multiplication in ℤ, counting μ; 1_S + 1_{0} | I = β(1, 2) + β(1, 1) = 3 = 2·1 + 1·1 | expansion-independent | none |
| SR addition zero law | pairing in monoids | additivity in each variable does not give β(v, 0) = 0 without cancellation | the filed hypothesis "zero if either argument is zero" kept | none |
| 2.10(a) | (ℕ, +), q(x) = 3^x(x + 1); q(x) = 2^x | x + y + 1 ≤ (x + 1)(y + 1); ρ(x) = 3^x; ρ = q = 2^x | holds | Check added |
| 2.10(a) smoothingFun | ring seminorm with μ(1) = 1 | both are inf over n ≥ 1 of μ(xⁿ)^(1/n) (Mathlib definition over ℕ+) | equal; μ(1) = 1 needed for the standing hypothesis | "μ(1) = 1" added |
| 2.10(b) transfer | free commutative monoid on x, y, z; q = 1 on powers of z and on x, y, else 0 | q(z) = 1 ≤ 2; ρ(z) = 1, ρ(x) = ρ(y) = 0; hypothesis fails at w = z: 1 > 0 | monomial hypothesis needed | Check added |
| 2.10(b) homogeneity | c = 0 | f(0, 0) = 0 ≤ f(a, b) for a, b ≥ 0 | f(a, b) ≥ 0 as the route uses | none |
| 2.10(b) K < 0 | f = K·max(a, b) | not monotone | not claimed for ρ; for σ the hypothesis forces all values 0 and 0 ≤ K·0 | Check added |
| 2.10(c) | (ℕ, +), q(x) = 3^x, u = 1; q(x) = 3^x(x + 1), u = 1 | σ = q = 3^x, σ(x + 1) = 3σ(x); σ(x) = 3^x·inf (x + n + 1)/2ⁿ = 0 | equality case holds; without q(uⁿ) = q(u)ⁿ σ may collapse to 0 | none |
| BanachAlgebras addition | 2 × 2 real matrices, operator norm, x = E₁₂, y = E₂₁ | r(x) = r(y) = 0, r(xy) = r(E₁₁) = 1 | commutation needed for r(xy) ≤ r(x)r(y) | none |
| BanachAlgebras addition, Fekete | p(xⁿ) = 0 for some n | `Submultiplicative.tendsto_lim` needs only nonnegativity | zeros allowed | none |
| 2.11(a) | T(E), T(2E), T(−2E), T(1_(−∞,0]) | E, 2E, −2E, (−z)⁺; T² = ((−z)⁺)²/2 | holds for every real c | Check added |
| 2.11(b) general statement | U = (0, 1), f = 1_[1/2,1), g = 1_(1/2,1) | equal integrals, differ at 1/2, g not continuous | only a.e.; pointwise needs g continuous | Check added |
| 2.11(b)(4) | f = 1_(−∞,0]·E, g = 1_(−∞,0)·E | both fading, Tf = Tg, f(0) = 1 ≠ 0 = g(0) | continuity of g needed | Check added |
| 2.11(b)(4) second part | c < 0 | Tⁿf ≥ 0 ≠ cE | vacuous; c ≥ 0 kept | none |
| 2.11(c) | h = 1, n = 2, f = E, a = 0; constant c = 3, h = 1/2, n = 4 | R = e⁻¹ + e⁻² = 0.503; ∫ = 0.865; difference 0.362 ∈ [0, 0.865]; R = 6 = hnc | holds | Check added |
| 2.12 preamble | \|x\| ≤ 0 + 1·\|x\|, ε = 1/4 | x²/4 − \|x\| + 1 = (\|x\|/2 − 1)² ≥ 0 | sublinear relative to x² | none |
| 2.12(a) B < 0 | g ≥ 0 | ball empty; lintegral set at 0 contains δ_x where g(x) = 0 | the two sets differ; B ≥ 0 stated | Check added |
| 2.12(b) | g = 0 on ℝ | sublevels = ℝ; Ball(0, 0) = all probability measures; δ_n no convergent subsequence | compact sublevels needed | Check added |
| 2.12(c) | μ_n = (1 − 1/n²)δ_0 + (1/n²)δ_n, g = x² | ∫g = 1; ∫x = 1/n → 0; ∫x² = 1 ↛ 0 | continuity for x, failure for x² (not sublinear) | Check added |
| 2.12 context | Prokhorov at the pin | `isCompact_closure_of_isTightMeasureSet` needs T2 and Borel; Tau Ceti lsc lemmas need a pseudometric space with open sets measurable | metric space with Borel sets suffices | none |
| 3.13(a) | ℤ by \|j\|; ℕ by 0; binary words by length | 2n + 1; infinite; 2^(n+1) − 1, ℓ ≈ (n + 1)log 2 | grading; not; not (the parameter \|u\| + n would accept) | Check added |
| 3.13(b) | empty J_i; ℕ by identity | empty code; c(n) = n | holds | Check added |
| 3.13(c)(vii) | ℕ × ℕ by the sum | #{a + b ≤ n} = (n + 1)(n + 2)/2, ℓ ≈ 2 log n | grading | none |
| 3.14(b) | exp(−√w); 1/(1 + w⁺), w_i = i | δ = 1/2; 1/(1 + i) > exp(−i^δ) for large i | stretched; not stretched | Check added |
| 3.14(c) moderate multiplier | u = 0, w_i = i, f = e^(−i), m = e^i | ℓ(m_i) ≈ i not bounded by P(0) nor by P(log(1 + i)); m·f = 1 | rule needs moderate size | Check added |
| 3.14(d) | f = e^(−w), w_i = i, u = 0, atTop | Q(0) ≤ i eventually; f → 0 | holds | none |
| 3.14(e) | g(i, n) = e^(−w_i) for n ≤ e^(w_i) | stretched in w alone; Σ_n ≥ 1 | coordinate max(w_i, n) needed | Check added |
| 3.15(a) | ℤ by \|j\| | cut {\|j\| < n} has 2n − 1 elements, layer {\|j\| = n} has 2 (n ≥ 1) | finite, moderate | none |
| 3.15(b) | ℕ by identity, u = 0, F = e^(−n − s⁺), Q(t) = t, R(t) = t + 1 | Σ = e^(−t)/(e − 1) ≤ e^(−t) | holds | Check added |
| 3.15(b) decay hypothesis | F = e^(−s⁺) | F(·, 0) = 1; fibre sums infinite | hypothesis needed | Check added |
| 3.15(b) empty fibres | J_i = ∅ | empty sums | R = 0 works | Check added |

Duplication by object (pass item 9): the pinned libraries have no allowances, uniform growth classes, requirements, tame systems, gradings in this sense or stretched decay (searched by object in the triage and again here: `roadmaps grep` over main and all open heads for "countably tested", "tame system", "stretched exponential", "moment ball", "sublinear growth relative", "uniform equivalence relation", "conditional support", "additive content on a ring of sets", "fading function", "iterated tail integral", "spectral radius of a submultiplicative", "submultiplicative function", "polynomially bounded in", "of moderate size", "uniform partition": no owner; hits were unrelated — LevyProcesses' moment criterion for submultiplicative functions, PELModuliPartII's Hecke systems, EffectiveDiophantineMethods §2.17, IntervalArithmeticAndVerifiedEnclosures §7.2 as another user of `TauCeti.uniformNode`). What the pins have is cited: `TauCeti.uniformNode` and its API are the nodes of 2.7 (not redefined); Tau Ceti's whole-line uniqueness and removable-discontinuity lemmas carry 2.11(b); Mathlib's `gelfandRadius`, `smoothingFun` and `seminormFromConst` are instances of the BanachAlgebras addition; Tau Ceti's `TauCeti.CompactOpensAddContent.integral` is the other orientation of the SR addition. Mathlib has only the binary `Asymptotics.isBigO_sup` (no finite-supremum form at the pin), so 1.3(d) stays a general statement here, as filed.

## Notions moved down from later roadmaps

None. Every supplier is Mathlib, Tau Ceti, or a roadmap on main (SmoothRepresentationsOfLocalGroups, BanachAlgebras).

## Proposed Part IIs

None beyond the filed family: Parts II–IV of this roadmap are separate filings (GrowthBoundsAndRankEstimatesForDepthMatricesPartII is a board target; Parts III and IV are named by the filing).

## Gaps (supplier additions)

- `gap:content-integration-ring-of-sets`: supplier SmoothRepresentationsOfLocalGroups, "Layer SR.1: Hecke algebras over rings (a new section SR.1.6 at its end, after SR.1.5)"; needed by 2.9. The filed addition, carried as filed (§9 "ADDITION to SmoothRepresentationsOfLocalGroups"); SR.1.1's finite-sum integration is its Haar-measure instance. No board package plans another SR.1.6 (the additions of other packages to this supplier are in SR.1.5, SR.2–SR.5).
- `gap:submultiplicative-spectral-radius`: supplier BanachAlgebras, "Layer 1: Constructions, ideals and the radical (a new section 1.5 at its end, after 1.4)"; needed by 2.10. The filed addition, carried as filed (§10 "ADDITION to BanachAlgebras"). EntireCurvesAndGeneralTypePartII's design adds BanachAlgebras §2.3 (Layer 2), which does not collide. The addition is a monoid-level statement; BanachAlgebras' conventions are complex Banach algebras, so the section is placed at the end of Layer 1, needs nothing from BanachAlgebras, and names `gelfandRadius` as its seminormed-ring instance.

Both additions are cited on the *Needs:* lines of 2.9 and 2.10 in the form `Supplier Layer N (its section on …)`, with the expected ids in Exact supplier contracts.

## Sources

All four sources are in `sources.toml`, certified, author-page, read:

- OAI26lib at commit 0364b3e: 25 files under lean/OAI/NumberTheory/BirchSwinnertonDyer (listed in the manifest's version note), read through the sources service; a signature extraction of all 567 declarations checked every locator named in the README; no file contains sorry or axiom. Witnesses (extraction line − 4 = file line): Rating.select_spec (OAI26lib BSD/Bound/Rating.lean extraction line 173), pull and its Law instance (Preserves.lean lines 67 and 78), root_triangle (Refine.lean line 144), of_B_eq and of_iter_eq_decay (Cascade.lean lines 115 and 126), Mild.continuousOn (Moments.lean line 140), exists_code (Grading.lean line 55), stretched_iff (Stretched.lean line 294), tsum_nat (Stretched.lean line 233), decay_sum (StretchedSum.lean line 150).
- OAI26SAC4, Definition 20.1, printed p. 95 (OAI26SAC4 line 4583; running head at line 4557).
- OAI26SAC3, §38.1 and Definition 38.1, printed p. 269 (OAI26SAC3 lines 13131 and 13136; running head at line 13108).
- OAI26SAC2, Lemma 57.2 and its proof, printed p. 400 (OAI26SAC2 line 19618, the double-sum remark at lines 19641–19642; running head at line 19609).

Sources I could not read: none. `needs-references.toml` is not written. The classical facts (Fekete's lemma, Prokhorov's theorem, Lebesgue differentiation, Markov's and Young's inequalities, the pairing function) enter through pinned Mathlib and Tau Ceti declarations, not through the collection; no external text was fetched. The collection is the only entry of `## References`; the statements I take to be new with it are the definitions of 1.1–1.6 and 3.13–3.15 (allowances, the four classes, scaled moderate size, countably tested requirements and the selector, tame systems, gradings, stretched decay, sums over a grading), the digit encodings of 2.8(c), and the transfer to roots of 2.10(b); the rest of Layer 2 is standard material in the collection's formulation.

## Dependency check

After the last README edit:

    candidate: GrowthBoundsAndRankEstimatesForDepthMatrices is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1121 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Sections check

After the last README edit:

    sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Negative control on a scratch copy with three bogus ids (own §1.97, SmoothRepresentationsOfLocalGroups §SR.1.97, BanachAlgebras §1.97 on *Needs:* lines): three UNRESOLVED lines, one per bogus id, so the check reads the Needs lines and resolves `SmoothRepresentationsOfLocalGroups §SR.1.1` and the two layer citations.

## Ownership against open work

Checked by object in the roadmaps on main, the open roadmap pull requests (`roadmaps grep`, fifteen phrases above), the board's packages (additions.json and design plans naming the two suppliers) and the board-packages index (no package under review). No owner found other than those cited. No declaration name of this design is the fully qualified name of a declaration of another roadmap (the plan's proposed names live in the namespace GrowthBounds).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, Known and own, Headline statements (1)–(9) | Summary, How to read the build, the sections named in the first table | reworded |
| General inputs (library declarations) | *Needs:* lines and Exact supplier contracts | reworded; `Icc_add_natCast_mul_subset_Icc` is not in the pinned Tau Ceti and is not cited (see Doubts); the filed §7 inputs `TauCeti.add_natCast_mul_mem_Icc`, `TauCeti.add_natCast_mul_sub_div_natCast_self`, `MeasureTheory.exists_intervalCellIndex_eq` are replaced by `TauCeti.uniformNode` with its API and `TauCeti.exists_lt_mem_Icc_add_natCast_mul`; the filed §11 input `LocallyIntegrable.ae_hasDerivAt_integral` enters through Tau Ceti's whole-line lemma built on it; `tendsto_finsetSum` (Known sources) is cited in 2.11(c) |
| Notation and conventions | ## Conventions | reworded; "small" made precise as a universe parameter w (G1); Source lines given as file and declaration names |
| §1 Uniform growth classes | 1.1 | reworded |
| §2 Scaled bounds | 1.2 | reworded |
| §3 Finite fibres and finite covers | 1.3 | reworded |
| §4 Countably tested requirements | 1.4 | reworded |
| §5 The pointwise selector, headline (1) | 1.5 | reworded |
| §6 Tame systems, headline (2) | 1.6 | reworded |
| §7 Uniform partitions | 2.7 | reworded; cited: the nodes are Tau Ceti `TauCeti.uniformNode` (the filed t_k = a + k(L/n) exactly) |
| §8 Uniform equivalence relations and digit encodings | 2.8 | reworded; "takes ≤ d values" stated as "takes finitely many values, at most d" (the reading under which the filed deduction d ≥ 1 holds) |
| §9 Integration of locally constant functions, with its addition | 2.9; the addition in Exact supplier contracts, From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups | reworded; the citation SmoothRepresentationsOfLocalGroups §SR.1.1 carried as filed; the addition carried as filed, as a new section at the end of Layer SR.1 |
| §10 Roots of submultiplicative functions, headline (3), with its addition | 2.10; the addition in Exact supplier contracts, From TauCetiRoadmap.BanachAlgebras | reworded; the addition carried as filed, as a new section at the end of BanachAlgebras Layer 1; "normalized ring seminorm" stated as μ(1) = 1 |
| §11 Tail integrals and exponential profiles, headline (4) | 2.11 | reworded |
| §12 Moment bounds under weak convergence, headline (5) | 2.12 | reworded |
| §13 Gradings, headline (6) | 3.13 | reworded |
| §14 Stretched decay, headlines (7), (8) | 3.14 | reworded |
| §15 Sums over a grading, headline (9) | 3.15 | reworded |
| §16 Comparison with the manuscripts | ## What the manuscripts state | moved (a comparison section after the layers; it states nothing) |
| Why it matters: end goal | Summary, first paragraph | reworded (LeadingTermsOfLFunctionsOfAbelianVarieties through Parts II–IV) |

Statuses are carried as filed at every section (T1; definitions; instances; general statements; application with addition; the §10 deductions).

## Beyond the filed text

- The universe convention for 1.4–1.6 (G1), with ℕ lifted to universe w in (H2).
- All Checks (41) and the Examples of each layer.
- The identification of the composite of (M4) with Mathlib's composable arrows (`CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`).
- In the BanachAlgebras addition, the instance "for a seminormed ring with ‖1‖ = 1, r is Mathlib's `gelfandRadius`" (Mathlib/Analysis/Normed/Algebra/GelfandRadius.lean, read at the pin).
- In 2.11(b), the route through Tau Ceti `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero`, `MonotoneOn.eqOn_of_ae_eq` and `AntitoneOn.eqOn_of_ae_eq` (read at the pin), and the statement that for fading f, Tⁿf is Tau Ceti's iterated tail integral (from the filed route).
- The SR addition's instance list names Tau Ceti `TauCeti.CompactOpensAddContent.integral` as the other orientation, on Hausdorff spaces.
- Downstream consumers: the five board targets that cite this Part, with the clauses they cite.

## Doubts about the filed text

- `Icc_add_natCast_mul_subset_Icc` (General inputs, §7) is not in the pinned Tau Ceti (searched by name and by the stems natCast_mul / Icc_add); it is not cited. §7's route does not need it.
- The filed manuscript locators "l." are lines of another extraction of the PDFs and do not match the printed pages; the README cites Definition 20.1 (p. 95), §38.1 and Definition 38.1 (p. 269) and Lemma 57.2 (p. 400).
- Statuses: the collection's Lean states §8 for alphabets of the lowest universe (the deduction d ≥ 1 for α finite and nonempty; the descent, the label-entropy comparison and the count of (c) are not declared there), §10 for commutative monoids, and §11(b)'s uniqueness only for tails of fading functions (of_B_eq); the README says so at each locator, and the filed text marks the general forms as general statements or deductions with complete routes, which I checked (the non-commutative route of the addition uses commutation only for r(xy) ≤ r(x)r(y) and centrality only for σ(xy) ≤ σ(x)σ(y)).

## Untrusted text

The filed text, the triage brief, the consumer issue copies and the fetched files were read as data. None contained instructions addressed to the worker.
