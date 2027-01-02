# Package of HeightsOfFilteredBinaryForms

The accepted design (8 layers, 42 sections) is written out in `packages/HeightsOfFilteredBinaryForms/`:

- `README.md`, the roadmap;
- `Suggested.lean`, its acceptance test;
- `metadata.toml`: `topic = "math.NT"` and `core = true`, as the roadmaps on main have;
- `additions.json`;
- `sources.toml`, unchanged.

No section, Check or worked example of the design was removed. The README keeps the design's order: overview, Conventions, Layers 1–8, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

## Headline theorems

These are the four results of the Summary, as the layers state them.

| headline | README | status | Lean name |
|---|---|---|---|
| interpolation at distinct points: the stacked jet map is onto, with kernel V_q·Form_e | 1.4 (first sentence) | stated | `range_stackedJetMatrix_eq_top_and_ker_eq` |
| the rank of the sections, e·mass + Σ_v (m(z_v) + R_v·mass) | 4.3(b) | stated | `PointData.rank_sections_add` |
| the slope inequality T_E(c) ≤ ⟨c(p), h_E(p)⟩ | 6.7(a) | stated | `PointData.totalJetPairing_sub_integratedDegree_le` |
| equality at c = h_E: T_E(h_E) = ‖h_E(p)‖², with h_E a saturated filtration | 6.7(c), 5.4(a) | stated | `PointData.totalJetPairing_sub_integratedDegree_saturatedFiltration` |
| the distance bound d(h_E(p), h_(E′)(p)) ≤ Σ_v d(z_v, z′_v) | 6.8(a), fibre form | stated | `PointData.filtrationDist_saturatedFiltration_le` |
| two points: h_E(p) = z_0 ⊞ z_1 | 6.8(c), k = 2 | stated | `PointData.fibreFiltration_saturatedFiltration_eq_supConv` |
| existence of Frobenius limits | 7.3(1) | stated | `exists_tendsto_frobeniusApprox` |
| Frobenius limits are 1-Lipschitz | 7.3(4), first claim | stated | `filtrationDist_le_of_tendsto_frobeniusApprox` |
| superadditivity Σ_v ⟨z_v, u⟩ ≤ ⟨FL, u⟩ | 7.4(5) | stated | `sum_filtrationPairing_le_of_tendsto_frobeniusApprox` |
| FL at one and at two points | 7.4(8) | stated | `tendsto_frobeniusApprox_singleton_and_pair` |
| the master inequality at the trivial change | 8.2(c) | stated | `IntegralData.master_le_deg_sections` |
| deg(S(e)) ≥ −Σ_v D(z_v) − 90·e²·log(2He) for e ≥ 2ΣR | 8.3(A), trivial change | stated | `IntegralData.neg_ninety_le_deg_sections` |
| the bounds in low degrees, for deg(S(e)) and for Σ_P δ_P(e)·log P | 8.3(B) | stated | `IntegralData.neg_ninety_le_deg_sections_of_le` |
| the reduction of sections and the rank jump 0 ≤ rank S′(e) − rank S(e) ≤ δ_P(e) | 8.4 | stated | `IntegralData.rank_reduce_sections_sub_le` |
| the master inequality and the bound (A) for a nontrivial change ν | 8.2, 8.3(A) | not statable at the pins | — |

The forms for a nontrivial change of integral structure are not statable. They concern the changed degree deg_ν(S) = deg S + Σ_(ℓ∈supp ν) log ℓ·h_(r_ℓ)(S, n_ℓ) of a subspace. The local heights h_(r_ℓ)(S, n) (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.2, from LatticeSystemsWithRealScalingAndPlaces Layer 13) have no carrier in the pinned Mathlib or Tau Ceti. Nor do the companion files of the suppliers have one: ArakelovDegreesOnArithmeticGaussianGeometriesPartII states only the changed filtration height, through its place pairing. Both statements are stated at the trivial change. That is the form in which the Summary names the headline, and the README now states it as 8.2(c). The module docstring says this.

The definitions added so that the statements can be made all have real bodies. None is a stand-in, none is sorry'd data, and none uses `Classical.choose`:

- 1.1–1.4: `formMul`, `formSubst` (through Tau Ceti `Polynomial.homogSubst`), `formEval`, `jetMatrix` and `stackedJetMatrix`;
- 2.1, 2.2 and 2.6: `IsSaturatedFamily`, `familyRank`, `familyDegree`, `fibre`, `IsSaturatedFiltration`, `integratedDegree` and `fibreFiltration`;
- 4.1, 4.5, 5.1 and 5.4: `PointData`, `PointData.IsValid`, `PointData.sections`, `PointData.generatedSections`, `PointData.hull` and `PointData.saturatedFiltration`;
- 6.2, 6.4 and 6.5: `familyJetPairing`, `jetPairing` and `PointData.totalJetPairing`;
- Layer 7: `stdMatrix`, `stdPoint` and `frobeniusApprox`;
- 8.1 and 8.2: `IntegralData`, `IntegralData.IsValid`, `IntegralData.toPointData`, `IntegralData.height`, `IntegralData.jetMap`, `IntegralData.jetLevels`, `IntegralData.jetDefect`, `reducedFiltration` and `IntegralData.reduce`.

There are 34 definitions and 14 theorems in all. The 71 supplier carriers and `filtrationPairing` are restated with their supplier bodies (see Elaboration).

## What the README could not support

Nothing of the design was left out. 7.1(a) keeps its outlined route, as accepted. The only thing not stated in Lean is the pair 8.2 and 8.3(A) for a nontrivial ν, which stays in the README (above).

## Notions moved down from later roadmaps

None. The README cites no roadmap later in the merge order. Its suppliers are ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, EntropyProfilesAndGaussianModels, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries and ArakelovDegreesOnArithmeticGaussianGeometriesPartII, which are earlier in the merge order, and CATZeroSpaces and ArithmeticInterpolationDeterminants, which are on main.

## Duplication sweep

Swept by object with `roadmaps grep` on main and at the open heads. The pinned Mathlib and Tau Ceti were swept by grep of the objects and by `#check`. The objects searched were:

- saturated families, saturation by linear forms;
- Hermite and jet interpolation, binary forms with coefficients, local coefficients;
- product filtrations, jet pairings, the generic pairing, hull families;
- the slope inequality for data at points, Frobenius limits, evaluation at finitely many points.

Findings:

- **Hermite interpolation.** ArithmeticInterpolationDeterminants (on main), §§1.1 and 1.2, states Hermite interpolation with Hasse jets at distinct points of a field. The pinned Tau Ceti proves it in `TauCeti/LinearAlgebra/HermiteInterpolation.lean`: `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub` and `Polynomial.hermiteJetEquiv`.
  - 1.4 is not that statement. It admits the point ∞ of P¹(K), forms of every degree and coefficients in the module W of a system. For W = K and points of K it reduces to the library's statement after dehomogenisation, since the local coefficients at [[1, −a], [0, 1]] are the Hasse derivatives at a.
  - So 1.4 stays as a variant. It gains a Check *Agreement with the library* naming the three declarations and the two sections, and the Scope gains "Stated elsewhere and kept here as variants".
  - The contracts gain "From Tau Ceti" entries and a subsection "From TauCetiRoadmap.ArithmeticInterpolationDeterminants".
  - Tau Ceti's homogeneous jet interpolation (`TauCeti.homogeneousJetMap`) treats first jets of multivariate forms and is another object.
- **Saturation.** Tau Ceti `Submodule.saturation` (`TauCeti/Algebra/Module/Submodule/Saturation.lean`) saturates a submodule by a submonoid.
  - The saturation sat(𝔞) of 2.4 is a join in the continuous rank lattice Sub(e). It agrees with that one in the field system, where the directed join is a union.
  - 2.4 stays, with a Check *Agreement with the library*, a Scope bullet and a contract entry.
- **Other hits** are other objects: saturated families of sweep-outs and of formal-group vectors; product filtrations of nilmanifolds and of conditional expectations; inverse Frobenius limits of perfectoid rings. "Jet pairing", "hull family", "generic pairing", "slope inequality for data" and "binary forms with coefficients" have no hit.
- **Removals.** None. No statement of this roadmap is stated by another roadmap or proved by the pinned libraries at the same generality.

Ownership against open work was checked with `roadmaps grep` and `roadmaps show` at the heads of the open pull requests of the suppliers and of the closest roadmaps of the overlap report:

- ArakelovDegreesOnArithmeticGaussianGeometriesPartII;
- ArithmeticGaussianGeometriesPartII;
- ArakelovDegreesOnArithmeticGaussianGeometries;
- LatticeSystemsWithRealScalingAndPlaces;
- EntropyProfilesAndGaussianModelsPartII.

None of them owns an object of Layers 1–8. The search of all open heads by object found no second owner. No `Suggested.lean` declaration has the fully qualified name of a declaration of another roadmap: everything lives in the namespace `TauCetiRoadmap.HeightsOfFilteredBinaryForms`.

## Supplier additions

The plan has one `gaps` entry, `product-filtrations`. Its home, ContinuousRankLatticesAndFiltrationsPartII Layer 8, is a roadmap still in a pull request. So it is section 6.1 of this roadmap, whose closing sentence names that home; the Scope and the contracts say the same.

`additions.json` has one record:

    {"slug": "product-filtrations", "supplier": "HeightsOfFilteredBinaryForms", "layer": "Layer 6: Jet pairings and the slope inequality", "id": "6.1", "title": "Product filtrations"}

There is no unit file. The README names no `gap:` token and no "must provide" line.

## Review notes of the accepting review, applied

- **C01** (7.1(a), the equivariance in the outlined route): the sentence now reads "the equivariance γ·pull_q(𝔟) = pull_q(γ^(q)·𝔟) of pullbacks under substitution, for graded families 𝔟 closed under linear forms, …; LC_g(A) is closed under linear forms by 1.2(d)". A new Check, *Closure is needed for the equivariance*, records the reviewer's instance (recomputed below) and the agreement for LC_1(A).
- **N01** (8.2 and 8.3(B) take e ≥ 1, while the source bounds e only from above): a new Check *Degree 0* in 8.3 says that the source states (B) for every e ≤ 2ΣR + 1 and that e = 0 is trivial. At e = 0:
  - S(0) = 0 has degree 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b));
  - D ≥ 0 (that roadmap's §3.1(a)), and the error is nonnegative;
  - δ_P(0) is the image defect of the invertible matrix −1, which is 0.

## Other corrections and additions made here

- **2.3(f)** (new item): for every Λ ∈ Sub(q), the ranks rank(jet^g_q(𝔟(e)) ∩ Λ) increase with e, and rank(jets^g_q(𝔟) ∩ Λ) is their supremum. Its route uses ContinuousRankLatticesAndFiltrations §1.3(b) and (d), both already on 2.3's Needs line.
  - 6.2 says that the first term of j_g is this supremum.
  - Lean writes `familyJetPairing` through it, so no join in Sub(q) has to be formed.
- **8.2(c)** (new clause): the inequality at the trivial change for every finite set of primes, and its form for e ≥ 2ΣR with s empty, which is the Summary's headline. Its route adds ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(c), already on the Needs line. Lean states this clause.
- **Conventions, formal statements**: a bullet naming the stated sections and saying why 8.2 and 8.3(A) for a nontrivial ν are not stated. It lists the formal conventions:
  - Sub(1) is carried by a complete lattice with an order isomorphism;
  - forms are written through their dehomogenisations;
  - the local coefficients are f∘g⁻¹, or f∘adj(m) over ℤ;
  - jet pairings are taken in integer-step form;
  - the pairing is written through distances;
  - Frobenius limits are stated as limits;
  - P¹(K) is `OnePoint`.
- **Lean sentences**: each section with a declaration ends with "Lean: …", and the Summary has no Lean name and no locator.
- **Checks added by the duplication sweep**: 1.4 and 2.4 each gain an *Agreement with the library* Check (above).

## Elaboration

`lake env lean` was run on `packages/HeightsOfFilteredBinaryForms/Suggested.lean` from the content checkout, at the pinned Mathlib and Tau Ceti. It gave exactly **14** warnings `declaration uses 'sorry'`, one per headline theorem, and no other message. It took about 3 s.

About the file:

- It has 1675 lines and starts with `module`.
- It imports seven Mathlib modules and two Tau Ceti modules: `TauCeti.Algebra.Polynomial.Homogenize.Substitution` and `TauCeti.InformationTheory.LabelEntropy`.
  - The header came from `#min_imports`, plus `Mathlib.FieldTheory.Perfect` for `frobeniusEquiv`.
  - The file was elaborated again with this header.
- It has no `variable`, no `set_option`, no sorry'd definition and no `example`.

The carriers are restated from the companion files of the suppliers, with the bodies they have there:

- 71 declarations were extracted by a dependency closure from the head file of ArakelovDegreesOnArithmeticGaussianGeometriesPartII, which restates those of its own suppliers. To these the file adds `filtrationPairing` from ContinuousRankLatticesAndFiltrationsPartII §7.2.
- 65 of the 71, and `filtrationPairing`, were compared after removing docstrings and whitespace. Each equals the text of some current supplier head: ContinuousRankLatticesAndFiltrations, its Part II, EntropyProfilesAndGaussianModels, its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ArithmeticGaussianGeometriesPartII or ArakelovDegreesOnArithmeticGaussianGeometries.
- The other six are copied unchanged from the head of ArakelovDegreesOnArithmeticGaussianGeometriesPartII: `firstMoment`, `IsFinitelyStepGenerated`, `IsOnGrid`, `filtrationTrunc`, `filtrationDisc` and `filtrationHeight`. They are that roadmap's own definitions, or written from statements of ContinuousRankLatticesAndFiltrations §4.3. Their docstrings name ArakelovDegreesOnArithmeticGaussianGeometriesPartII instead of "README".

`#check @name` was run on all 48 own declarations in one scratch copy, and each elaborated type was compared with its README statement:

- every declaration carries in its own signature every binder its statement needs;
- the field and finite-mass hypotheses are present, `[Infinite K]` is present in Layers 6 and 7, and `[Nonempty ι]` and `[DecidableEq ι]` are present where 8.2 needs them.

The first elaboration added only two binders: `[DecidableEq (OnePoint K)]` for the two-point Finset of 7.4(8), and `[DecidableEq ι]` for the identity matrix in `IntegralData.jetDefect` and the theorems using it. Nothing else changed.

Proved witness tests in that scratch copy (not in the package) all pass:

| definition | witness | proved value |
|---|---|---|
| `formSubst` | e = 2, γ = [[1, 1], [0, 1]] | [[1, 1], [0, 1]], i.e. (f_0, f_1)∘γ = (f_0 + f_1, f_1) |
| `formMul` | X and Y on Form_2 | X·(f_0, f_1) = (0, f_0, f_1) and Y·(f_0, f_1) = (f_0, f_1, 0) |
| `formEval` | e = 2 | ev_p(f) = f_0·p₂ + f_1·p₁ |
| `formSubst` at g⁻¹ | g = [[1, −a], [0, 1]], g⁻¹ = [[1, a], [0, 1]], e = 3 | the column of X² is the coefficient vector of (x + a)², the Taylor coefficients a², 2a, 1 |
| `stdMatrix`, `stdPoint` | a ∈ ℚ and ∞ | determinant 1 in both cases; stdPoint ∞ = (1, 0) |

Library names of the README were checked at the pins:

- by `#check` (19, all found): `Filter.cofinite`, `Infinite.exists_notMem_finset`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MvPolynomial.IsHomogeneous`, `MvPolynomial.linearSubst`, `OnePoint`, `PerfectRing`, `Polynomial.expand`, `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix`, `Polynomial.homogenize`, `Real.log`, `TauCeti.SpecialLinear.binaryForms`, `ZMod`, `add_pow_char_pow`, `frobeniusEquiv`;
- by reading the pinned source, since their object files are not built on this host: `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub` and `Polynomial.hermiteJetEquiv` (namespace `Polynomial`, `TauCeti/LinearAlgebra/HermiteInterpolation.lean`), `Submodule.saturation` (`TauCeti/Algebra/Module/Submodule/Saturation.lean`) and `TauCeti.SpecialLinear.frobeniusBinaryForms`.

Every Mathlib file the contracts name exists at the pin and contains its declaration.

## Adversarial pass

The rows cover every statement written or changed here, every Lean definition and every Lean headline. In the rows, V is the system of all subspaces of the powers of K², with rank the dimension.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `formMul` (1.1) | u = x and u = 1 of degree 1, e = 2 | (0, f_0, f_1) and (f_0, f_1, 0), proved | agrees with the witness; the reversed rule u_(j−i) would give (f_1, …) | none |
| `formSubst` (1.1) | e = 0; e = 1; e = 2 with γ = [[1, 1], [0, 1]]; γ = 1 | Fin 0 matrix; [1]; [[1, 1], [0, 1]], proved; identity, since (1·x + 0)^j·1 = x^j | agrees; the transpose convention would give [[1, 0], [1, 1]] and is excluded | none |
| `formEval` (1.1) | e = 0, 1, 2; p = 0, e = 1 | empty; f_0; f_0·p₂ + f_1·p₁; at p = 0, e = 1, ev = f_0 since 0^0 = 1 | agrees; junk at p = 0 is excluded by p ≠ 0 in every theorem | none |
| `jetMatrix` (1.2) | g = 1; g = [[1, −a], [0, 1]], e = 3; rows j ≥ e | truncation to q coordinates; Taylor coefficients a², 2a, 1, proved; zero rows | agrees with c^g_j = 0 for j ≥ e | none |
| 1.4 / `range_stackedJetMatrix_eq_top_and_ker_eq` | k = 0; one point g = 1; q_v = 0; e = 0; g_0 = g_1 = 1 | onto Fin 0, kernel = Form_e = range of multiplication by 1; truncation, kernel X^q·Form_e with V = x^q; no condition; bijective, kernel 0; hrows fails (1·0 − 0·1 = 0) | agrees; distinct points needed, as its Check says | none |
| 1.4, Check *Agreement with the library* | a = 0, q = 2, e = 0 | Hasse jets (f(0), f′(0)) on degree < 2: bijective, `Polynomial.hermiteJetEquiv` | agrees | Check added |
| `IsSaturatedFamily` (2.1) | const S; 𝔞(e) = l_p·Form_(e−1); n = 0 | left-inverse K-matrix keeps S^(e+1) → S^e; l_p·1 ∈ 𝔞(2), 1 ∉ 𝔞(1) = 0; Form_0 = 0, so the condition is trivial | example passes, non-example fails | none |
| `familyRank`, `familyDegree` (2.2) | const S; tautological line, rank 𝔟(e) = e − 1 (e ≥ 1) | increments rank S, degree 0; increments 0, 1, 1, …: rank 1, n − (n − 1) = 1: degree 1 | agree with 2.2 Checks | none |
| `fibre` (2.2) | tautological line at p | ev_p(𝔟(e)) = K·p for e ≥ 2, 0 below; sSup = K·p | agrees with fibre K·p | none |
| 2.3(f) (new) | tautological line, g = 1, q = 2, Λ = L × W with L = K·(0, 1) | rank(jet(𝔟(e)) ∩ Λ) = 0, 0, 1, 2, 2, … for e = 0, 1, 2, 3, 4; sup 2 = rank J_2 | increasing, sup = rank of the meet | added |
| 2.4, Check *Agreement with the library* | field system, 𝔞(e) = l_p·Form_(e−1) | Submodule.saturation by products of linear forms: l_p·f ∈ 𝔞 for every f, so ⊤ = const K, as 2.4's first Check | agrees | Check added |
| `IsSaturatedFiltration` (2.6) | const(1_S); a ↦ const W (a < 0), const 0 (a ≥ 0) | values const W, const S, const 0, left-constant everywhere; on (−ε, 0] the second takes const W and const 0 | example passes, non-example fails `locally_const_left` | none |
| `integratedDegree` (2.6) | const(z); the tautological filtration of 6.3, Checks | 0; degree 1 on (0, 1]: 1 | agrees with 6.7, Checks | none |
| `PointData.IsValid` (4.1) | g = 1, z = 1_S, R = 1; z = const_(1/2); g_0 = g_1 | valid; IsOnGrid fails (value ⊤ at 1/2, ⊥ at ⌈1/2⌉ = 1); rows fail | agrees with 4.1 | none |
| `PointData.sections` (4.1) | one point, g = 1 | formSubst 1⁻¹ = identity: S(e) = {f : f_j ∈ z_(R−j)}; levels z_(R−j) at real R − j | agrees with 4.1, Checks | none |
| `PointData.generatedSections` (4.5) | g = 1, z = 1_S, R = 1, G(1, 2) | 1·S ↦ (s, 0), x·S ↦ (0, s): S × S; rank 2·rank S = rank S(1) + ρ_1 | agrees with 4.5, Checks | none |
| `PointData.hull`, `PointData.saturatedFiltration` (5.1, 5.4) | level index at a = ΣR − j; a > ΣR; a ≤ −ΣR; V for g = 1 | n = j + 1; n = 0, H_0 = const 0; n ≥ 2ΣR + 1, const W; V = x^(2R) = X^(2R) | agrees with 5.4(b) and 5.1(b) | none |
| 4.3(b) / `PointData.rank_sections_add` | one point, z = 1_S, R = 1, e = 0; k = 0; all z_v = const_0 | rank S(2) = rank S + mass = m(1_S) + mass; e·mass = e·mass; (e + ΣR)·mass on both sides | agrees | none |
| `familyJetPairing` (6.2) | tautological line, g = 1, z = 1_L, R = 1 | Λ = (z_1, z_0) = (L, W); value 1 if L = K·(0, 1), else 0 | agrees with 6.2, Checks | none |
| `jetPairing` (6.4) | c_a = const W far left, const 0 far right | j_g(const W; z, R) = Σ_(i<2R) rank z_(R−i) − R·mass = m(z) cancels [a < 0]·m(z); j_g(const 0) = 0 | integrand of bounded support | none |
| 6.7(a) / `PointData.totalJetPairing_sub_integratedDegree_le` | one point at 0, R = 1, z = 1_L, c = tautological filtration | T = δ − 1, ⟨1_(K·p), 1_L⟩ = rank(K·p ∩ L) ≥ 0 ≥ δ − 1 | agrees; p = 0 excluded by hp | none |
| 6.7(c) / `…_saturatedFiltration` | one point | h_E = const(z), ∫degree 0, T = J(const(z); z) = ‖z‖² | agrees | none |
| 6.8(a) / `PointData.filtrationDist_saturatedFiltration_le` | one point; E′ with other radii | d(z, z′) = d(z, z′); radii do not change h_E (5.5) | equality in the first; hypothesis is the same matrices only | none |
| 6.8(c) / `…_eq_supConv` | two lines in V; z_0 = z_1 = 0 | const_1 = 1_(ℓ₁) ⊞ 1_(ℓ₂); 0 = 0 ⊞ 0 | agrees | none |
| `stdMatrix`, `stdPoint` (Layer 7) | a; ∞ | P_g = (−g₀₁, g₀₀) = (a, 1) and (−1, 0) ∝ (1, 0); determinants 1, proved | zero of the matrix = representative | none |
| `frobeniusApprox` (7.2) | p = 2, one point, z = const_(1/2), f ≥ 1; f = 0; N = ∅ | 2^f·z = const_(2^(f−1)); truncation at f·2^f ≥ 2^(f−1) and rounding keep it; dilation by 2^(−f) gives const_(1/2). At f = 0, truncation at 0 gives const_0. For N = ∅ the value is const_0 | agrees with 7.3, Checks | none |
| disc(trunc) has integer steps | trunc at R ∈ ℕ, then disc_(1,0) | value at −R is ⊤; for a ∈ (R, R + 1), ⌈a⌉ = R + 1 > R gives ⊥ | IsOnGrid 1 R holds, so the data of the approximant are valid | none |
| 7.3(1), (4) / Lean | N = ∅; z = z′; z′ = 0 | limit const_0; 0 ≤ 0; ‖x‖ ≤ Σ_v ‖z_v‖ | agree | none |
| 7.4(5), (8) / Lean | one point; const_(1/2); two lines | ⟨z_a, u⟩ = ⟨z_a, u⟩; limit const_(1/2) = z_a; const_1 = 1_(ℓ₁) ⊞ 1_(ℓ₂) | agree | none |
| 7.1(a), C01 equivariance | q = 2, char 2, γ = [[1, 1], [0, 1]], 𝔟(1) = W, 𝔟(e) = 0 otherwise, degree 3 | e_0 = 2, e_1 = 1: pull = {w·XY}; γ·pull = {w·(XY + Y²)}; pull(γ^(2)·𝔟) = {w·XY} | fails without closure | C01 applied, Check added |
| 7.1(a), closed family | 𝔟 = LC_1(A), same q, γ, degree 3 | f∘γ = (f_0 + f_1 + f_2)Y² + f_1·XY + f_2·X² in char 2; both sides {h : h_1 ∈ A_0, h_2 ∈ A_1, h_0 + h_2 ∈ A_0} | equal | recorded in the Check |
| `IntegralData.height`, `jetMap` (8.1) | m = [[1, −1], [0, 1]], e = 3 | H = 1; adj m = [[1, 1], [0, 1]]: columns (1, 0, 0), (1, 1, 0), (1, 2, 1), so rows (1, 1, 1), (0, 1, 2), (0, 0, 1), max 2 ≤ (2H)² = 4 | agrees with 8.1, Checks | none |
| `IntegralData.jetDefect` (8.2) | full levels Λ_E = W^κ; e = 0 | ldef([co_e ∣ −1], W^e ⊕ W^κ) = 0 (supplier §4.1, Checks); [−1] invertible gives 0 | agrees | none |
| 8.2(c) / `IntegralData.master_le_deg_sections` | full levels; e = 1, ΣR = 1 | −2ΣR·(e − 1)·log 2H − 3λ ≤ 0; error 0 + 3λ(5) = 15·log 10 ≈ 34.5 | agrees; k ≥ 1 gives H ≥ 1 and N = (2H)^(e−1) ≥ 1 | clause added |
| 8.3(A) at the trivial change / Lean | ΣR = 0, k ≥ 1, e ≥ 1; e = 0; k = 0 | S(e) = W^e, deg 0 ≥ −90·e²·log(2He); S(0) = 0, log 0 = 0; H = 0, log 0 = 0 | agrees | none |
| 8.3(B) / Lean, constant | μ = 1, 2; e = 3, ΣR = H = 1 | log 14 ≈ 2.639 ≤ 4·log 2 ≈ 2.773; log 28 ≈ 3.332 ≤ 8·log 4 ≈ 11.09; 4·log 2 + 21·log 14 ≈ 58.19 ≤ 90·log 2 ≈ 62.38 | agrees | none |
| 8.3, Check *Degree 0* (N01) | e = 0 | deg(S(0)) = 0; −ΣD − 90(ΣR)²·log(2HΣR) ≤ 0; δ_P(0) = ldef(−1, Λ_E) = 0 ≤ ΣD + error | both claims hold | Check added |
| 8.4 / `IntegralData.rank_reduce_sections_sub_le` | one point; all z_v = 0; P dividing a minor | jump 0 ≤ δ_P; jump 0; excluded by hP, the reduced points would collide | agrees | none |
| `reducedFiltration`, `IntegralData.reduce` (8.1) | one point at P ∤ minors | reduced matrix m̄ has det 1; red_P(z_a) distinguished by the residue data's `mapsTo`, so exactly one element of 𝔏′ | sSup of a singleton | none |

## Dependency check

    depcheck: 49 roadmaps, 176 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The roadmap is in the merge order, after ArakelovDegreesOnArithmeticGaussianGeometriesPartII. The new edge to ArithmeticInterpolationDeterminants (from the Check of 1.4) points to a roadmap on main.

## Other checks

- The full gate on a scratch copy of the three files gave: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. The one failure is `git: … not a git repository`, which comes from the scratch copy.
- The worker's checks:
  - `additions.package_problems`: `[]`;
  - `board.file_problems`: `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json;
  - `gates.manifest_text_problems`: `[]`.
- `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name that resolves nowhere. The library names were checked at the pins by hand (above).
- The content repository's reader (`gen_umbrella`, `Tree.refs`) was run on a scratch tree holding the package README and the supplier READMEs at their heads. It read 541 references, none unresolved, and none of the 200 own references points forward or to its own section.
- The README is timeless. Its Summary has no Lean identifier and no locator. Every section ends with Examples and Dependencies as in the design.

## Sources

AAC26 only, the manifest's one key. `sources.toml` is unchanged: every section was already listed in `cited_for`, and no locator changed. No text was requested and `needs-references.toml` was not written.

## Suspicious text

None found in the reviews, supplier texts, library files or source files read.
