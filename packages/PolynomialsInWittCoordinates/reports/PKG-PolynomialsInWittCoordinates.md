# PKG-PolynomialsInWittCoordinates

The accepted design (five layers, 29 sections, no gaps) is written out as `packages/PolynomialsInWittCoordinates/README.md`, with `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, as QWittVectors), `sources.toml` and `additions.json` (`{"additions": []}`: the plan has no `gaps` entry and the package found no missing supplier statement). `design/plan.json` is unchanged.

## Headline theorems

Listed before the Lean file was written; all are statable at the pins and all are stated.

| headline | README | Lean |
|---|---|---|
| Weighted homogeneity of Witt structure polynomials (homogeneous Φ of degree m gives weight m·p^n) | 1.1 | `isWeightedHomogeneous_wittStructureInt` |
| Digit-degree law: every monomial X^a of D_I(X^b) has d(a) + d(I) = d(b), over every commutative ring | 1.6 | `digitDegree_add_of_mem_support` |
| Composition law D_I∘D_J = Σ_L n_L·D_L, n_L ∈ ℤ independent of K, vanishing unless d(L) = d(I) + d(J) | 1.8 | `exists_coeffOp_comp` |
| p-th powers of invariant derivations when p·1 = 0 (step and top coordinate) | 2.2 | `coeffOp_single_pow`, `coeffOp_single_pow_eq_zero` |
| The Artin–Hasse exponential is a homomorphism W(A) → 1 + tA[[t]] for every ℤ_(p)-algebra A | 3.1(ii) | `artinHasse_add` |
| The residues of the coefficients of E_p form an Artin–Hasse residue sequence | 3.2(a) | `isArtinHasseResidueSeq_residues` |
| Factorisation of group-like polynomials into truncated Artin–Hasse factors over rings with p·1 = 0 | 4.4 | `exists_eq_prod_truncArtinHasse` |
| Existence of lift data over infinite fields of characteristic p | 4.6 | `exists_isLiftDatum` |
| The duality map over every field of characteristic p, N ≤ p | 5.2 | `exists_dualityMap` |
| Existence of coordinate duality data over every field of characteristic p | 5.3 | `exists_isCoordinateDualityDatum` |

5.4 (duality data with lift data) is the conjunction of 5.3 and 4.6 for the sequence of 3.2(a); the module docstring and the Conventions bullet "Formal statements" say so, and it is not restated. 3.2(a) is in the file because the hypothesis "c is an Artin–Hasse residue sequence" of 4.4, 4.6, 5.2 and 5.3 would otherwise not be known to be satisfiable.

Definitions the statements need (27, all with real bodies on Mathlib carriers, none sorry'd): `Coord` (Γ(dep) as a sigma type), `wittPoint`, `wittComul` (Δ as evaluation at X ⊕ Y, X in the coefficients and Y in the outer variables), `coeffOp`, `wittTranslate`, `digitDegree`, `revDigitDegree`, `coordWeight`, `revCoordWeight`, `coordHeight` (the last three as `Finsupp.weight`), `lowWeight`, `vanishingSubspace`, `artinHasseSeries` (`PowerSeries.exp` substituted into Σ_j X^(p^j)/p^j), `ratImage` (num·`Ring.inverse` den), `artinHasse` (coefficient m read from the finite product over k ≤ m of `PowerSeries.expand` (p^k) of `PowerSeries.rescale` ξ_k), `truncArtinHasse`, `IsArtinHasseResidueSeq`, `pointElement`, `IsGroupLikePoly`, `gradingPiece` (an `AddSubgroup.closure`), `depPlus`, `familyValue`, `IsGroupLikeFamily`, `familySpan`, `IsLiftDatum`, `lowWeightAnn` (`Submodule.dualAnnihilator` of the preimage in P_<N), `IsCoordinateDualityDatum` (a `structure` of Props). No `.choose`, `letI`, `set_option` or sorry'd data. The short names of the first draft (`comul`, `weight`, `height`, `translate`, `ann`) were renamed so that no stem of the gate's identifier rule meets a library name the README cites (`TauCeti.Bialgebra.comul_leftInvariantDerivation`, `Finsupp.weight`).

The README could support every headline. No notion was moved down from a later roadmap.

## Review notes applied

- **C01** (locators of 2.2 and 4.3(c′)): both now say that AH/Submodule.lean proves the step to the next coordinate, and the vanishing at the top coordinate only for coefficients of group-like polynomials; the vanishing for the operators is the roadmap's.
- **C02** (manifest): 4.4 is removed from the list of the roadmap's generalisations in the `version_note`, which now says the source has 4.4 over all rings with p·1 = 0 (algebras over K = 𝔽_p); the 4.4 locator in the README gains the same clause. The note was shortened to 990 characters.
- **N01** (Summary): the third headline now defines χ_n, the residue sequence c and F^i X_l before using them.

## Other corrections and changes

- **Finiteness of ι.** The design took ι finite throughout, but the Lean statements of Layers 1 and 2 hold for every ι (none sums over ι), and stating them with an unused `Fintype` would only narrow them. To keep the README's generality equal to the Lean's, the standing data now read "ι a type; from 3.4 on, and wherever a statement of Layers 1 and 2 says so, ι is finite". Two statements needed the hypothesis and now carry it: in 1.2 the clause "for each real γ finitely many a have w_1(a) ≤ γ" (false for infinitely many variables of depth 1 and γ = 1), and in 1.3 the sentence "R(dep) is the tensor product over ι". The basis of P_<N and the bijection a ↦ a^ρ hold for every ι and stay unconditional.
- **Summary** rewritten in the package shape (521 words with its headline bullets): objects, standing hypotheses, four headlines with their hypotheses, four neighbours, no Lean names or locators; the layer guide stays under "How to read the build".
- **Lean sentences.** Each section with a declaration ends with "Lean: …" naming it; the Conventions gain the bullet "Formal statements" (which sections are stated, 5.4 as a conjunction, and why the universe of the residue-sequence predicate loses nothing).
- **Contracts.** 3.1's needs line and the Mathlib contracts add `PowerSeries.subst`, `PowerSeries.expand`, `PowerSeries.rescale` (Substitution.lean line 157, Expand.lean line 33, Basic.lean line 559 at the pin) and `Ring.inverse` (Algebra/GroupWithZero/Units/Basic.lean line 86), which the Lean definitions of 3.1 use.

## Duplication sweep

No removals. Searched by object, with `roadmaps grep -i --readme-only` over main and the open heads and with `grep` over the board's packages and the pinned libraries:

- Artin–Hasse: on main and at the open heads only as the integrality lemma PadicDifferentialEquationsAndRigidCohomology §RD.1.63 (cited, the one supplier), its uses in that roadmap and in PeriodsAndSpecialValues (convergence of Dwork sums), and the integrality of exp(Σ X^(p^e)/p^e) in HodgeTateLatticesAndLubinTateLogarithms and LubinTateFormalModulesAndQuasiCanonicalLifts. None states the homomorphism from W(A). Neither pinned library declares an Artin–Hasse series (`grep -i 'artin.?hasse'` over Mathlib and Tau Ceti: no file); Tau Ceti `TauCeti/RingTheory/WittVector/Dwork.lean` is Dwork's ghost-component criterion, another object.
- "digit degree", "group-like polynomial", "coordinate duality": no hit outside this roadmap and its Part II target.
- "invariant derivation": the hits (ShortGRH roadmaps, TaylorBoundsAndDepthsOnHeightTwoFormalGroups, LieGroups, ReductiveGroups, EuclideanJordanAlgebras) concern one-dimensional formal group laws, Lie groups and reductive groups, not the coordinate ring of ∏ W_n; Tau Ceti's left-invariant derivations are consumed (2.1, 2.2).
- "Witt coordinate": the hits (PerfectoidSpaces, PerfectoidQuotients, PrismaticCohomology, CrystallineCohomology, QWittVectors, FiniteFlatGroupsAndIntegralPadicHodgeTheory and its Part II, AInfCohomology, PadicDifferentialEquationsAndRigidCohomology) use coordinates of Witt vectors; none builds the polynomial ring R(dep) with its weights and operators.
- "lift datum", "duality datum": unrelated objects (TangentialBordism, RefinedTraceMethods; EtaleDualityAndPerverseSheaves, AdjointFunctorsAndLocalizations, VStackSheavesAndLisseCategoriesPartII); the README already calls its data "coordinate duality data".
- Weighted homogeneity of Witt structure polynomials: Mathlib `RingTheory/WittVector` has no `IsWeightedHomogeneous` statement; Tau Ceti's only weighted-homogeneity uses are in `KnotTheory/Foam`.

Ownership against open work: checked through `roadmaps grep` over the README and Suggested.lean of the 410 open roadmap pull requests at their heads (which include the 49 of `scratch/open-pull-requests.md`) and the board's packages; `scratch/overlaps.md` lists no open pull request changing this roadmap, no dropped id and no second copy. No declaration of `Suggested.lean` carries the qualified name of a declaration of another roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main (`### RD.1.63 Artin–Hasse integrality`) | yes | E_p and its inverse lie in ℤ_p[[X]] for every prime p; 3.1(i) uses the integrality of E_p |

## Adversarial pass

"Depth 2" means one variable of depth 2. Values were computed by hand (Witt polynomials from the ghost equations) and, for the conventions of the Lean carrier, by small proved `example`s in a scratch copy of `Suggested.lean` (not in the file).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `wittComul` convention | any K, dep(l) ≥ 1, coordinate 0 | Lean proves Δ(X_(l,0)) = C(X_(l,0)) + X_(l,0) by `WittVector.add_coeff_zero`: X in the coefficients, Y in the variables | agrees with 1.3 | none |
| `coeffOp` convention | same | coefficient of Y_(l,0) in Δ(X_(l,0)) is 1 (the remaining goal is the coefficient of a constant at a nonzero exponent, 0) | D_(ε_0)X_0 = 1 | none |
| `wittTranslate` convention | point y over K | Lean proves τ_y(X_(l,0)) = (y_l)_0 + X_(l,0) | τ_y(P) = P(y ⊕ X) | none |
| `coordWeight`, `revCoordWeight`, `coordHeight`, `digitDegree`, `revDigitDegree` | p = 3, depth 2, X_0²X_1 | weights 3^(−1), 3^0; reversed 3^0, 3^(−1); w_1 = 2/3 + 1 = 5/3; w′_1 = 2 + 1/3 = 7/3; ht = 0 + 1·3^(−1) = 1/3; d = 2 + 3 = 5; d^rev = 3·2 + 1 = 7 | the Conventions witness | none |
| 1.1 `isWeightedHomogeneous_wittStructureInt` | p = 2, Φ = X_0X_1, n = 1; Φ = 1, n = 1 | X_(0,1)X_(1,0)² + X_(0,0)²X_(1,1) + 2X_(0,1)X_(1,1): weights 2 + 2, 2 + 2, 2 + 2 = 4 = 2·2; Φ = 1 gives 0, weighted homogeneous of every weight, here 0·2 = 0 | agrees; ordinary homogeneity fails for S_1 (degrees 1 and 2) | none |
| 1.6 `digitDegree_add_of_mem_support` | p = 2, depth 2, over ℤ, b = ε_1, I = ε_0; zero ring; b = 0 | D_(ε_0)(X_1) = −X_0: d(ε_0) + d(ε_0) = 1 + 1 = 2 = d(ε_1); zero ring: empty support; D_I(1) has support only for I = 0, 0 + 0 = 0 | agrees | none |
| 1.8 `exists_coeffOp_comp` | depth 1; p = 2, depth 2, I = J = ε_0 | depth 1: coefficient of X^i in D_j(X^L) is binom(L, j) at L = i + j, so D_i∘D_j = binom(i + j, i)·D_(i+j); depth 2: n_(2ε_0) = 2 from (X_0 + Y_0)², n_(ε_1) = −1 from S_1, d = 2 = 1 + 1 for both; on X_1: −1 both sides; on X_0²: 2 both sides | agrees; n is fixed by the formula over ℤ | none |
| 2.2 `coeffOp_single_pow`, `..._eq_zero` | 𝔽_2 and 𝔽_3, depth 2; ℚ, p = 2; depth 1 | 𝔽_2: ∇_0 = ∂_0 + X_0∂_1, ∇_0²(X_1) = 1, ∇_0²(X_0) = 0, so ∇_0² = ∇_1, and ∇_1² = ∂_1² = 0; 𝔽_3: ∇_0³(X_1) = −2 = 1; ℚ: ∇_0²(X_0²) = 2, not a derivation (hypothesis fails); depth 1: (∂/∂X)^p = 0 in characteristic p (p!·coefficient) | agrees; p·1 = 0 needed | none |
| 3.1 `artinHasseSeries`, `ratImage`, `artinHasse` | p = 2, 3; constant term; truncation | p = 2: b = 1, 1, 1, 2/3, 2/3, 7/15; p = 3: 1, 1, 1/2, 1/2; ratImage(b_0) = 1·inverse(1) = 1, so every factor is 1 + O(t^(p^k)); a factor with k > m has no term of degree 1 to m because p^k ≥ 2^(m+1) > m | the finite product gives the coefficient of the infinite one | none |
| 3.1 `artinHasse_add` | p = 2, A = ℤ_(2), ξ = η = [1], modulo t³; A = ℤ, p odd | [1] ⊕ [1] = (2, −1, …); factors E(2t) ≡ 1 + 2t + 4t² and E(−t²) ≡ 1 − t², product 1 + 2t + 3t²; E(t)² ≡ (1 + t + t²)² ≡ 1 + 2t + 3t²; coordinatewise (2, 0, …) would give 1 + 2t + 4t²; over ℤ with p odd, 2 is prime to p and not a unit, so the hypothesis fails and the junk value ratImage(1/2) = 0 is not claimed | agrees | none |
| 3.2(a) `isArtinHasseResidueSeq_residues` | p = 2, p = 3 | p = 2: residues of 1, 1, 1, 2/3, 2/3, 7/15 are 1, 1, 1, 0, 0, 1; p = 3: 1, 1, 2, 2; c_0 = c_1 = 1 since b_0 = b_1 = 1; p = 2, χ_2 modulo ν⁴: degree-3 terms ξ_0ξ_1 (and the control 1, 1, 0, … lacks ξ_0²η_0 + ξ_0η_0²) | agrees with the Checks of 3.2 | none |
| `IsArtinHasseResidueSeq` universe | the universal ring | (ξ ⊕ η)_k for k < n are integer polynomials in ξ_i, η_i (i ≤ k), so the identity holds in every S with p = 0 and ν^(p^n) = 0 iff it holds in 𝔽_p[ξ_(<n), η_(<n), ν]/(ν^(p^n)), which lies in universe 0 and in every universe after lifting | no loss | Conventions sentence |
| 3.4 `pointElement` | p = 2, characteristic 2, depth 2, z = 2 | ⟨2⟩ = (0, 1, …) in W(𝔽_2[X]); factor k = 0 is 1 (ξ_0 = 0), factor k = 1 is Σ_(i<4) c_i·ν^(2i) = 1 + ν² + ν⁴ + 0; e_c(2) = (1 + X_0² + X_0⁴)(1 + X_1² + X_1⁴) | agrees with the Check of 3.4 | none |
| 4.1 `IsGroupLikePoly` | depth 1, T = 1 + νX; T = 1; T = 0 | Δ(T) = 1 + ν(X + Y) and T(X)·T(Y) = 1 + ν(X + Y) + ν²XY: equal iff ν² = 0; T = 1 passes; T = 0 satisfies the product identity but fails T(0) = 1 | agrees with the Check of 4.1; the constant-term clause is needed | none |
| 4.1 `familyValue`, `IsGroupLikeFamily` | depth 1, N = 2, t_0 = id, t_1 = ∂ on span{1, X} | val_t(y) = 1 + y∂, which sends X to X + y = τ_y(X); val_t(y + y′) = 1 + (y + y′)∂ = (1 + y∂)(1 + y′∂) as ∂² = 0 on span{1, X} | agrees | none |
| 4.4 `exists_eq_prod_truncArtinHasse` | M = 0; dep(l) = 0; depth 1, M = 1, p = 2, T = 1 + νX with ν² = 0; i ≥ M | M = 0: every I ≠ 0 has some d_l(I) ≥ 1, so T = 1 = empty product; dep(l) = 0: no coefficient has d_l ≠ 0, the piece is 0, ν = 0, and the factor is the empty product 1; depth 1: χ_1(X, ν) = 1 + νX, ν ∈ piece of digit degree 1, ν² = 0; ν_(l,i) for i ≥ M is unconstrained by the product and 0 works | agrees | none |
| 4.5 `IsLiftDatum` | every depth 0 | Γ empty; clause 1 and 4 vacuous; clause 2 at a = 0, L = []: ϱ(1) − 1 = 0; clause 3: Span_t(p ≤ empty sum = 0) = 0, so J = ϱ(e(z)) = ϱ(1) = 1 ∈ K·t_0 is forced and works | agrees with the first Check of 4.5 | none |
| 4.6 `exists_isLiftDatum` | every depth 0; depth 1, s₀ = 0 | depth 0 as above with t = single 0 1; depth 1: t_i = t_1^i/i!, ϱ(e_c(z)) = Σ_(i<p) z^i t_1^i/i! = val_t(⟨z⟩), J = 1, f = Σ_(i<p) X^i/i! with f(0) = 1 | hypotheses satisfiable, conclusion not vacuous | none |
| 5.1 `lowWeightAnn`, `IsCoordinateDualityDatum` | N ≤ 0; depth 1 | N ≤ 0: weights ≥ 0, so P_<N = 0 and its dual is 0; surjectivity trivial; kernel = everything = span{w′_1 ≥ N} since w′_1 ≥ 0 ≥ N; depth 1: w_1 = w′_1 = total degree | agrees with the Checks of 5.1 | none |
| 5.2 `exists_dualityMap` | depth 1, p = 3, N = 3; p = 2, depth 2, N = 2 over 𝔽_2 | depth 1: π(X^a)(Q) = a!·Q_a with a! ∈ {1, 1, 2} nonzero for total degree < 3; N = 4 > p would kill X³ (3! = 0); depth 2: images of 1, X_1, X_1², X_1³, X_0, X_0X_1 are the functionals at 1, X_0, X_1, X_0X_1, X_0² + X_1, X_0³, and g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ on P_<2 | agrees; N ≤ p needed | none |
| 5.3 `exists_isCoordinateDualityDatum` | p = 2, depth 2, N = 2 | #{a : w′_1(a) < 2} = #{1, X_0, X_1, X_0X_1, X_1², X_1³} = 6 = #{1, X_0, X_0², X_0³, X_1, X_0X_1} | agrees with the Check of 5.3 | none |
| Standing data: ι finite from 3.4 on | ι infinite, every dep(l) = 1, γ = 1 | the X_l are infinitely many monomials of 1-weight 1 ≤ 1 | the finiteness clause of 1.2 needs ι finite | 1.2 and 1.3 now say so |
| 1.2 basis of P_<N for every ι | ι infinite | `MvPolynomial.restrictSupport` has the basis of its monomials for every index set; w′_1(a) = w_1(a∘ρ) termwise | holds for every ι | none |
| Summary headlines | against 1.6, 1.8, 2.2, 3.1, 3.2, 4.4, 5.2, 5.3 | same hypotheses: every commutative ring; p·1 = 0; integers prime to p units; p·1 = 0 and finite ι for the factorisation; a field of characteristic p, N ≤ p and finite ι for the duality | agrees | N01 |
| 2.2 and 4.3(c′) locators | AAC26 AH/Submodule.lean, read again in the cached extraction | line 99: the step identity D_(s·ε_(l,i))^p = D_(s·ε_(l,i+1)) for the operators, in the section of line 60 (field, infinite, `CharP`); line 52: the p-th power of the coefficient T_(s·ε_v) vanishes for s ≠ 0 at the top coordinate, over any commutative ring with p·1 = 0 (section of line 29); no vanishing statement for the operators | locators corrected | C01 |
| 4.4 manifest generality | AAC26 AH/DepExpand.lean line 207, read again | any field K with `CharP K p` (no infinitude) and any commutative K-algebra A; at K = 𝔽_p the K-span of the coefficients is the additive subgroup they generate, and every ring with p·1 = 0 is an 𝔽_p-algebra | the source has 4.4 at this generality | C02 |
| 4.4 Lean form | the conjuncts of the source's statement | the Lean statement puts the product first and states the cut-off as "a nonzero coefficient has every digit degree below p^M", in this roadmap's own names | same mathematics, own arrangement | Lean restated |

## Suggested.lean: elaboration

Run from the content checkout: `lake env lean <absolute path of packages/PolynomialsInWittCoordinates/Suggested.lean>`. Outcome: no errors; exactly **11** warnings, all `declaration uses 'sorry'` (one per theorem); no other message. The header imports twelve Mathlib modules (`Mathlib.Basic.Real.Basic`, `Mathlib.Data.Finsupp.Weight`, `Mathlib.Data.ZMod.Basic`, `Mathlib.LinearAlgebra.Dual.Defs`, `Mathlib.RingTheory.MvPolynomial.Homogeneous`, `Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous`, `Mathlib.RingTheory.PowerSeries.Exp`, `Mathlib.RingTheory.PowerSeries.Expand`, `Mathlib.RingTheory.PowerSeries.Substitution`, `Mathlib.RingTheory.WittVector.Basic`, `Mathlib.RingTheory.WittVector.StructurePolynomial`), chosen from the `#min_imports` suggestion (which also offered `Mathlib.Order.CompletePartialOrder` and `Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic`, not needed once the modules above are explicit); no Tau Ceti module is needed, as every statement is on Mathlib carriers.

Mechanical binder check: a scratch copy with `#check @name` for all 38 declarations was elaborated once and each elaborated type compared with its README statement. Every theorem carries its hypotheses in its own signature (`(p : K) = 0` in 2.2; `∀ n, n.Coprime p → IsUnit (n : A)` in 3.1; `[Fintype ι] [DecidableEq ι]`, `(p : A) = 0`, the group-like hypothesis and the cut-off in 4.4; `[Field K] [Infinite K] [CharP K p]` in 4.6; `[Field K] [CharP K p]` and `N ≤ p` in 5.2 and 5.3), and the residue-sequence hypothesis is taken in the universe of the rings it is applied to. `wittPoint`, `digitDegree` and the weights correctly carry no `Fact p.Prime`. The check found no missing binder; it was run again after the 4.4 statement was rearranged, with the same result.

## Checks run

- Dependency check (the brief's command): `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line; the merge order lists this roadmap right after PadicDifferentialEquationsAndRigidCohomology.
- Full gate on a scratch copy of the folder: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`; `git=1` is the scratch tree not being a repository.
- Worker checks run locally: `additions.package_problems` [], `board.file_problems` [] for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json, `gates.manifest_text_problems` [].
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Library names were checked at the pins separately: every backticked library name of the README is declared in the pinned Mathlib or Tau Ceti.
- Needs-line reader (the content repository's `gen_umbrella` on a scratch tree): one cross-roadmap edge, PadicDifferentialEquationsAndRigidCohomology §RD.1.63, and in-roadmap edges only to sections the needs lines name; nothing unresolved.

## Sources

No new source. AAC26 stays the one entry, `certified`; only its `version_note` changed (C02). No `needs-references.toml` was written. No fetched or read text contained an instruction.
