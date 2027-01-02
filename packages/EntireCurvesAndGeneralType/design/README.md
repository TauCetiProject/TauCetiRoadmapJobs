# Roadmap: entire curves and general type, part I

**Summary.** This roadmap builds the frame and the first tools of a four-part family whose goal is one theorem: a projective variety V of dimension n ≥ 1 over a field k with an embedding k → ℂ, whose punctured complex cone S(V) carries no entire curve, has function field of general type over k; and the variant in which S(V) is hyperbolic modulo the zero set of a homogeneous form not vanishing on V. Part I defines every predicate in these two statements and the algebraic and analytic objects the later parts consume. Its objects are: projective varieties given by homogeneous prime ideals, with their function fields and complex cones; sets without entire curves and the chain pseudo-distance of holomorphic discs; pluricanonical forms of a field extension regular at all valuation rings, general type and the Kodaira dimension; models of a function field and the schemes that realise them; smooth cones in ℂ^N with frames, Gram determinants, the Fubini–Study length and a curvature field; domination at valuation rings and sections of the ample class of a model; and presentations of a function field by a branched cover of ℂ^n with framed polynomial maps to a cone.

The headline theorems:

- *General type and Kodaira dimension.* For every field k and every extension K/k of finite transcendence degree n ≥ 1, K/k is of general type exactly when its Kodaira dimension is n. If X is an integral scheme smooth of relative dimension n and proper over k with function field K, the pluricanonical forms of K/k regular at every valuation ring containing k are exactly the global sections of the m-th power of the canonical sheaf of X, for every m ≥ 0.
- *The valuative criterion with degree bounds.* For fields k ⊆ K, ξ_1, …, ξ_n ∈ K algebraically independent over k, w ∈ K and j ≥ 0, w lies in (1, ξ_1, …, ξ_n)^j·O for every valuation ring O of K containing k exactly when w is a root of a monic irreducible polynomial over k[ξ] whose coefficient of t^r has total degree at most j·(degree − r).
- *Sections give general type.* In characteristic 0, if a model of K/k carries data (ξ, D, l, ζ) and a nonzero section at ((n + 2)m, j) with j < m, then K/k is of general type, with explicit forms of weight m.
- *Jensen identity on a smooth cone.* For a smooth cone with a curvature field, every pair of analytic maps X, B near the closed unit disc with B(z) a frame at X(z) satisfies I_(δ,φ)(X) = m(Φ_(δ,φ)(X, B)) − Φ_(δ,φ)(X(0), B(0)), where I is the Green integral of the form ω_(δ,φ) along X and m the circle mean.

The family's two theorems are proved in its fourth part; no statement here depends on them. Mathlib supplies valuation subrings with the integral-closure theorem, Kähler differentials, exterior and tensor powers, the projective spectrum and the valuative criterion; Tau Ceti supplies the Levi form and Wirtinger derivatives, the Cauchy–Pompeiu formula, Montel's theorem, the homogeneous Fubini–Study form, the Gram-determinant calculus and blow-ups along ideal sheaves. ResolutionOfSingularitiesCharacteristicZero gives the smooth models of Layer 2, ComplexHessianEquations the Jensen formula on a disc used in Layer 3, and EllipticSurfacesAndUniruledness the canonical sheaf compared in Layer 1.

Below, Layer 1 defines the statement frame, general type and Kodaira dimension and compares them with smooth proper models; Layer 2 realises models of a function field by schemes and produces smooth models in characteristic 0; Layer 3 gives the disc formulas, the polydisc sub-mean inequality, normal families and pseudoconvexity; Layer 4 builds smooth cones, their curvature fields and the Jensen identity; Layer 5 studies domination at valuation rings and the sections of a model; Layer 6 presents a function field by a branched cover and maps the cover to the cone of a model.

## Conventions

- **Numbering.** The four parts are numbered continuously: Layer k of this roadmap is §k of the family (k = 1, …, 6), and Parts II–IV continue with §§7–21. A label such as §4(d)(iv) names Layer 4, clause (d), part (iv); the clauses of a layer are lettered within the layer, and the definitions that open a layer are cited by its section number (for example §5.1).
- **Fields.** k is a field and K a field extension of k. Where complex points occur, k carries a ring homomorphism ι : k → ℂ (Mathlib `Algebra k ℂ`; ι is injective, so char k = 0), and P^ι is P with ι applied to its coefficients. A valuation ring of K containing k is a Mathlib `ValuationSubring K` containing the image of k; K itself is one. For a valuation subring O with valuation v (`ValuationSubring.valuation`), v(f) ≤ 1 exactly when f ∈ O, so f ∈ g·O exactly when v(f) ≤ v(g). X = (X_0, …, X_M) are indeterminates and k[X] is `MvPolynomial (Fin (M + 1)) k`.
- **Points and vectors.** Points and vectors of ℂ^N live in `EuclideanSpace ℂ (Fin N)`. Its inner product is Mathlib's ⟪u, v⟫ = Σ_i conj(u_i)·v_i, conjugate-linear in the first argument, and its norm is |v| = (Σ_i |v_i|²)^(1/2). The bilinear pairing is u·v = Σ_i u_i·v_i, and ‖v‖_∞ = max_i |v_i|. For y ∈ ℂ^N and s > 0 the polydisc is B(y, s) = {z : ‖z − y‖_∞ < s}: in all four parts a ball of ℂ^N is a polydisc, and a bound ‖·‖_∞ ≤ T bounds coordinates. For a Hermitian matrix H, H(V) = ⟪V, H V⟫ = Σ conj(V_i)·H_ij·V_j. Witness: for V = (1, i) ∈ ℂ², |V|² = 2, ⟪V, V⟫ = 2, V·V = 0 and ‖V‖_∞ = 1. The source development writes ⟨u, v⟩ = Σ u_i·conj(v_i), which is ⟪v, u⟫ here.
- **Minors, Gram determinants and Fubini–Study.** For B = (B_1, …, B_k) in ℂ^N and α : {1, …, k} → {1, …, N}, minor_α(B) = det(B_a(α(b)))_(a,b). The Gram determinant is Gram(B) = det(⟪B_a, B_b⟫)_(a,b), the real number `(Matrix.gram ℂ B).det.re` (equal to 1 for k = 0). For y ≠ 0 the Fubini–Study length is FS(y; V) = (|y|²·|V|² − |⟪y, V⟫|²)/|y|⁴, which is π times the real part of Tau Ceti's `TauCeti.fubiniStudyHermitian ℂ y V V`: Tau Ceti normalises its form with the factor 1/π, and this roadmap does not. Witness: FS(e_1; e_2) = 1 in ℂ², while `TauCeti.fubiniStudyHermitian ℂ e_1 e_2 e_2 = 1/π`.
- **Calculus on discs.** For a complex normed space E, f : E → ℝ and y, v ∈ E, Lev(f; y; v) is the real part of `TauCeti.leviForm f y v v`; for f of class C² near y it is (D²f(y)(v, v) + D²f(y)(iv, iv))/4 (`TauCeti.leviForm_apply_self`), and on ℂ, Lev(u; z; 1) = Δu(z)/4. For g : E → ℂ, ∂g(y) and ∂̄g(y) are `TauCeti.wirtingerDeriv g y` and `TauCeti.conjWirtingerDeriv g y`, the complex-linear and conjugate-linear parts (Dg(y)v ∓ i·Dg(y)(iv))/2 of the real derivative. D is the open unit disc, D̄ its closure, dA Lebesgue measure on ℂ, m(f) = (2π)⁻¹∫_0^(2π) f(e^(iθ)) dθ the circle mean (`Real.circleAverage f 0 1`), and G(z) = (2/π)·log(1/|z|). Witness: for u(z) = |z|², Lev(u; z; 1) = 1, m(u) = 1 and Δu = 4. Holomorphic means complex differentiable on an open set; analytic at a point means given near it by a convergent power series, which for maps between finite-dimensional spaces is the same as holomorphic near the point (`DifferentiableOn.analyticOnNhd_of_finiteDimensional`); analytic near D̄ means holomorphic on a neighbourhood of D̄.
- **Kodaira dimension values.** κ takes values in `WithBot ℕ`, with ⊥ written −∞. HilbertModularSurfaces (Conventions) writes −1 for −∞ in the Kodaira dimension of a surface.
- **Partial objects.** Where a quantity is defined only under a condition (the logarithm of a Gram determinant, an integral, a ratio), statements assert it under their hypotheses; a formalisation may give junk values elsewhere, and no statement depends on them.
- **Route status.** T1: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier clauses. T2: the statement is exact and an outline of a route is given; where the outline leaves a computation to be organised, the detailed proof the roadmap points to is the source development's at the file named. Remarks are not parts of the theorems, and each carries its justification.
- **Sources.** AAC26 is the readable edition of the Alpöge–Anonymous–Claude Lean development; files are cited relative to its folder projects/04-bombieri-lang-heights-hypersurfaces/src/, with AH = P/ArithmeticHyperbolicity. The development states its proof as a list of step statements, the fields of a structure in AH/AnalyticStepProofs/BirationalData.lean; "step k" names the k-th field. Files and steps locate the material; the statements here are self-contained and none of the development's identifiers is used as a mathematical name.

## Layer 1: Function fields, pluricanonical forms and general type

This layer is §1 of the family. It fixes the objects in the statements of the family's two theorems and the birational invariants of a function field that the later layers produce.

### 1.1 Projective varieties and their complex cones

**(a)** Define a projective variety V over k as an integer M ≥ 0 with a prime ideal I of k[X_0, …, X_M] that contains every homogeneous component of each of its elements and does not contain some X_b. Its function field k(V) is the subfield, over k, of the fraction field of k[X]/I generated by the classes of the X_i/X_j with X_j ∉ I. An extension K/k has transcendence degree n if K has a transcendence basis over k with n elements (Mathlib `IsTranscendenceBasis`), and V has dimension n if k(V)/k has. Given ι : k → ℂ, the complex cone of V is S(V) = {y ∈ ℂ^(M+1) : y ≠ 0 and P^ι(y) = 0 for every P ∈ I}, the affine cone without its vertex over the set V(ℂ) ⊆ ℙ^M(ℂ) of complex points. Smoothness, normality and geometric irreducibility are not assumed. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, the structure of a projective variety, its function field and its points.)

- k(V) is a field extension of k, of characteristic 0 when k has one.
- S(V) is stable under multiplication by nonzero scalars, and S(V) ∪ {0} is closed in ℂ^(M+1).
- For any b with X_b ∉ I, k(V) is generated over k by the classes of the X_i/X_b alone, since X_i/X_j = (X_i/X_b)/(X_j/X_b).

*Needs:* Mathlib `MvPolynomial`, `MvPolynomial.homogeneousComponent`, `Ideal.IsPrime`, `FractionRing`, `IntermediateField.adjoin`, `IsTranscendenceBasis`, `MvPolynomial.aeval`.

**Checks.**

- For M = 1 and I = 0, k(V) = k(t) with t the class of X_1/X_0, so V has dimension 1 and S(V) = ℂ² ∖ {0}.
- For M = 1 and I = (X_1), which is prime and homogeneous and does not contain X_0, k(V) = k (the only ratio is X_0/X_0 = 1, as X_1 ∈ I), V has dimension 0, and S(V) is the punctured line {(y_0, 0) : y_0 ≠ 0}: one point of ℙ¹.
- The prime ideal (X_1 − X_0 − X_0²) of k[X_0, X_1] is not a projective variety: its element X_1 − X_0 − X_0² has the homogeneous component X_0², which does not lie in it. A definition without the homogeneity condition would admit it.

### 1.2 Entire curves, chains of discs and hyperbolicity modulo a set

**(b)** A set S ⊆ ℂ^N has no entire curve if every holomorphic f : ℂ → ℂ^N with f(ℂ) ⊆ S satisfies f(z)_i·f(w)_j = f(z)_j·f(w)_i for all z, w ∈ ℂ and all i, j: any two values of f are proportional. (AAC26, AH/HyperbolicCones/Brody.lean, the definition of the absence of entire curves.)

- If S ⊆ S′ and S′ has no entire curve, neither has S; the property is unchanged when S is replaced by c·S, c ≠ 0.

**Checks.**

- S = ℂ² ∖ {0} has an entire curve: f(z) = (1, z) gives f(0)_1·f(1)_2 = 1 ≠ 0 = f(0)_2·f(1)_1.
- A punctured line S = {c·v : c ≠ 0} has no entire curve, although it carries the non-constant curves z ↦ e^z·v. The plausible variant "every entire curve in S is constant" fails here; the definition is the lift to the cone of "every holomorphic map ℂ → V(ℂ) is constant".

**(c)** Let S ⊆ ℂ^N. "There is a chain in S of length L from p to q" is the least relation such that: for every c ≠ 0 there is one of length 0 from p to c·p; and if there is one of length L from p to X(0), where X : ℂ → ℂ^N is holomorphic on D with X(D) ⊆ S, then for every a with |a| < 1 and every c ≠ 0 there is one of length L + log((1 + |a|)/(1 − |a|)) from p to c·X(a). The chain pseudo-distance d_S(p, q) ∈ [0, ∞] is the infimum of these lengths, ∞ when there is no chain. S is hyperbolic modulo Δ ⊆ ℂ^N if for all p, q ∈ S with d_S(p, q) = 0, either q is a multiple of p, or p and q both lie in Δ. (AAC26, AH/HyperbolicCones/Chain.lean, the inductive chain relation and hyperbolicity modulo a set.)

Prove:

- d_S(p, c·q) = d_S(p, q) and d_S(c·p, q) = d_S(p, q) for c ≠ 0;
- d_S(p, q) = d_S(q, p), and d_S(p, r) ≤ d_S(p, q) + d_S(q, r);
- if S ⊆ S′, then d_S′ ≤ d_S on pairs of points of S;
- if f : ℂ^N → ℂ^N′ is complex linear and maps S into S′, then d_S′(f p, f q) ≤ d_S(p, q).

Route (T1). Scaling: change the scalar of the last step, or of the initial step for a chain of length 0. Symmetry: reverse a chain step by step, replacing the disc X by X ∘ φ_a with φ_a(z) = (a − z)/(1 − conj(a)·z), which exchanges 0 and a and preserves the length log((1 + |a|)/(1 − |a|)), the hyperbolic distance from 0 to a for the metric 4|dz|²/(1 − |z|²)². Triangle inequality: concatenate, absorbing the initial scalar of the second chain into the last scalar of the first. Monotonicity and linear maps: the discs of a chain in S are discs in S′, and f ∘ X is holomorphic.

*Needs:* Mathlib `DifferentiableOn`, `Metric.ball`, `Real.log`, `ENNReal`.

**Checks.**

- For N ≥ 2 and S = ℂ^N ∖ {0}, d_S(p, q) = 0 for all p, q ∈ S: if p, q are not proportional, the line X(z) = p + Rz(q − p) avoids 0, X(1/R) = q, and the length log((R + 1)/(R − 1)) tends to 0 as R → ∞. So S is not hyperbolic modulo ∅.
- The plausible variant "a chain of length 0 from p to q exists" in place of d_S(p, q) = 0 is weaker: in S = ℂ² ∖ {0} every chain of length 0 ends at a multiple of p (each step has |a| = 0 and ends at c·X(0)), so that variant would call ℂ² ∖ {0} hyperbolic modulo ∅. The development quantifies "for every ε > 0 a chain of length < ε", which is d_S(p, q) = 0.
- A punctured line S = {c·v : c ≠ 0} is hyperbolic modulo ∅: any two of its points are proportional.

Remark (entire curves and chains). A holomorphic map ℂ → ℙ^M(ℂ) lifts to ℂ^(M+1) ∖ {0}, because the pull-back of the tautological line bundle to ℂ is trivial; so "S(V) has no entire curve" says that every holomorphic map ℂ → V(ℂ) is constant. d_S is the Kobayashi pseudo-distance of the image of S in ℙ^(N−1)(ℂ), lifted to the cone by the scalars c; the general Kobayashi theory of complex spaces is not planned here.

### 1.3 Pluricanonical forms regular at valuation rings

**(d)** For K/k of transcendence degree n, let Ω_(K/k) be the Kähler differentials (Mathlib `KaehlerDifferential`) and P_m = (Λ^n_K Ω_(K/k))^(⊗m) the m-th tensor power over K of the n-th exterior power (Mathlib `TensorPower`, `exteriorPower`), with P_0 = K. A form ω ∈ P_m is regular on a subset O ⊆ K if it is a finite sum of terms c·(dz_11 ∧ ⋯ ∧ dz_1n) ⊗ ⋯ ⊗ (dz_m1 ∧ ⋯ ∧ dz_mn) with c and all z_ei in O. R_m(K/k) is the set of forms of P_m regular on every valuation ring of K containing k. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, pluriforms, regularity and transcendence degree.)

- The forms regular on a subring O form an O-submodule of P_m; R_m(K/k) is a k-subspace of P_m.
- The product P_m ⊗_K P_m′ → P_(m+m′) of tensor powers (Mathlib `TensorPower.mulEquiv`) sends R_m ⊗ R_m′ into R_(m+m′), and the product of two nonzero forms is nonzero.
- R_0(K/k) is the integral closure of k in K: an element lies in every valuation ring containing k exactly when it is integral over k (Mathlib `iInf_valuationSubring_superset`).
- A k-isomorphism of fields K ≅ K′ carries P_m, regularity and R_m to those of K′.

Prove (theorem part of (d)): let ξ = (ξ_1, …, ξ_n) be a separating transcendence basis of K/k, that is, a transcendence basis over which K is separable algebraic; every transcendence basis is separating when char k = 0. Then dξ_1, …, dξ_n is a K-basis of Ω_(K/k); there are unique k-derivations D_1, …, D_n of K with D_j(ξ_i) = δ_ij, and dz = Σ_j D_j(z)·dξ_j for every z ∈ K; so every P_m is a K-line with basis (dξ_1 ∧ ⋯ ∧ dξ_n)^(⊗m).

Route (T1). Ω of the polynomial ring k[X_1, …, X_n] is free on the dX_i (Mathlib `KaehlerDifferential.mvPolynomialBasis`); localisation k[ξ] → k(ξ) and the separable algebraic extension k(ξ) → K are formally étale (Mathlib `Algebra.FormallyEtale.of_isLocalization`, `Algebra.FormallyEtale.of_isSeparable`), so Ω_(K/k) is the base change K ⊗ Ω_(k(ξ)/k) (Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`). The D_j are the coordinate functionals of this basis, read as derivations (Mathlib `KaehlerDifferential.linearMapEquivDerivation`). A basis of a free module of rank n gives a basis of its n-th exterior power of rank one and of the tensor powers of that line.

*Needs:* Mathlib `KaehlerDifferential`, `KaehlerDifferential.D`, `exteriorPower.ιMulti`, `TensorPower`, `PiTensorProduct.tprod`, `ValuationSubring`, `iInf_valuationSubring_superset`, `KaehlerDifferential.mvPolynomialBasis`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `Algebra.FormallyEtale.of_isSeparable`, `KaehlerDifferential.linearMapEquivDerivation`, `Algebra.IsSeparable`.

**Checks.**

- K = k(t), n = 1: R_0 = k and R_m = 0 for m ≥ 1. A form f·(dt)^(⊗m) regular at every local ring k[t]_(p) has f ∈ k[t], because every dz with z ∈ k[t]_(p) is z′·dt with z′ ∈ k[t]_(p); at the valuation ring of 1/t, dt = −t²·d(1/t), so f·t^(2m) must lie in k[1/t]_(1/t), which for m ≥ 1 forces deg f + 2m ≤ 0, so f = 0.
- The separability hypothesis is needed: for k = 𝔽_p(s) and K = k(t, s^(1/p)) with ξ = t (a transcendence basis that is not separating), dt and d(s^(1/p)) are independent, Ω_(K/k) has dimension 2 and P_1 = Ω_(K/k) is not a line.
- n = 0 and K = k: P_m = K for every m, and the only valuation ring of K containing k is K, so R_m = K.

### 1.4 General type and Kodaira dimension

**(e)** K/k is of general type in dimension n if it has transcendence degree n and there are m ≥ 0 and ω_0, …, ω_n ∈ R_m(K/k) with ω_0 ≠ 0 and ω_i = g_i·ω_0 (1 ≤ i ≤ n) for some g_1, …, g_n ∈ K algebraically independent over k. (AAC26, P/BombieriLangHeights/GeneralTypeModels/IdealCondition.lean, general type with regularity at all valuation rings containing k; the conclusion of Theorems A and B in AH/ModelsAndBlowups/Dominates.lean.)

- General type is invariant under k-isomorphisms of fields.
- A field algebraic over k is of general type in dimension 0 (m = 0, ω_0 = 1).

**(f)** Let K/k have finite transcendence degree. A ratio of weight m ≥ 1 is an element g ∈ K with ω = g·ω′ for some ω, ω′ ∈ R_m(K/k), ω′ ≠ 0. The Kodaira dimension κ(K/k) is −∞ if R_m(K/k) = 0 for every m ≥ 1, and otherwise the transcendence degree over k of the subfield of K generated over k by all ratios of all weights m ≥ 1. When each P_m is a line (characteristic 0, or more generally K/k separably generated, by (d)), the ratios are the quotients ω/ω′. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, independent ratios; the Kodaira dimension itself is this roadmap's definition, in the classical form of Iitaka's.)

- κ(K/k) ≤ trdeg(K/k), and κ is invariant under k-isomorphisms of fields.

**Checks.**

- κ(k(t)/k) = −∞ by the computation of (d). The variant that asks R_m = 0 for every m ≥ 0 instead of m ≥ 1 never gives −∞, since R_0 ⊇ k; it would give κ(k(t)/k) = 0.
- For a field K algebraic over k, R_m = K for every m and κ(K/k) = 0.

**(g)** Prove: let K/k have transcendence degree n ≥ 1. Then K/k is of general type in dimension n exactly when κ(K/k) = n, and every m in a witness of (e) is at least 1.

Route (T1). If m = 0 in (e), then ω_0 and ω_i = g_i·ω_0 lie in R_0, the integral closure of k in K (1.3), so the g_i are algebraic over k, against n ≥ 1; so m ≥ 1, the g_i are ratios of weight m, and κ ≥ n, while κ ≤ n because the field generated lies in K. Conversely, if κ = n, the generating ratios contain a transcendence basis of the field they generate, which has n elements and so is one of K/k (Mathlib `exists_isTranscendenceBasis'` applied to the generating set): r_i with α_i = r_i·β_i, α_i, β_i ∈ R_(m_i), β_i ≠ 0. Put m = Σ m_i, ω_0 = β_1 ⋯ β_n and ω_i = α_i·∏_(l≠i) β_l; these lie in R_m (1.3), ω_0 ≠ 0 because products of nonzero tensors over a field are nonzero, and ω_i = r_i·ω_0.

*Needs:* 1.3(d); Mathlib `AlgebraicIndependent`, `IsTranscendenceBasis`, `exists_isTranscendenceBasis'`, `IntermediateField.adjoin`, `TensorPower.mulEquiv`.

**Checks.**

- n = 0 is excluded for a reason: K = k is of general type in dimension 0 and κ(k/k) = 0, so the equivalence holds, but the witness m = 0 shows that the clause "every m is at least 1" needs n ≥ 1.
- An elliptic curve E over k (n = 1): by 1.5(h), R_m = k·η^(⊗m) with η an invariant differential, all ratios lie in k, κ = 0 and k(E)/k is not of general type; consistently S(V) of a plane cubic model contains the lift of the uniformisation ℂ → E(ℂ).
- A curve C of genus 2: by 1.5(h), R_1 = H⁰(C, ω_C) has dimension 2, and the ratio g of a basis has degree 2 as a function on C, so it is transcendental: κ = 1 = n with m = 1.

**(i)** Let n ≥ 0. A valuation ring O of K containing k is divisorial for n if O ≠ K and there are z_1, …, z_(n−1) ∈ O such that P(z_1, …, z_(n−1)) is a unit of O for every nonzero P ∈ k[X_1, …, X_(n−1)]; here n − 1 is natural subtraction, so for n = 0 and n = 1 the condition reads O ≠ K. Equivalently, the residue field of O contains n − 1 elements algebraically independent over k. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, the divisorial form.)

- If K/k is of general type, the forms of a witness are regular on every divisorial valuation ring.

**Checks.**

- K = k(t), n = 1: the divisorial valuation rings are the valuation rings O ≠ K containing k, the local rings of the places of k(t).
- K = k(s, t), n = 2: the local ring k[s, t]_(s) is divisorial (z_1 = t, whose residue is transcendental), while the valuation ring of the rank-2 valuation that compares first the order in s and then the order in t has residue field k, so no z_1 works and it is not divisorial.

Remark (general type at divisorial rings). The development's published statements ask in (e) for regularity at divisorial valuation rings only. (e) implies that form. For K finitely generated over k of characteristic 0 the converse holds: by 2.4(d) K has a smooth proper model X, the local rings of X at its prime divisors are divisorial for n, so by the argument of 1.5(h) the forms are sections of the powers of the canonical sheaf of X, hence regular on every valuation ring containing k.

### 1.5 Smooth proper models

**(h)** Prove: let X be an integral scheme, smooth of relative dimension n and proper over k, with function field K. For every m ≥ 0, restriction to the generic point, followed by the identification of the generic stalk of the m-th power of the canonical sheaf of X with P_m(K/k), is injective on global sections, and its image is R_m(K/k). Here the canonical sheaf and its powers are EllipticSurfacesAndUniruledness §0.1's `canonicalSheaf` and `canonicalPower`, defined for a smooth scheme over any field. Consequently κ(K/k) is −∞ exactly when every plurigenus h⁰(X, ω_X^(⊗m)), m ≥ 1, vanishes, and otherwise it is the transcendence degree of the field generated by the ratios of sections of the powers of ω_X: the classical Kodaira dimension of X. Projectivity is not needed. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean with P/BombieriLangHeights/GeneralTypeModels/IdealCondition.lean, the comparison of regularity on the local rings of a smooth model with regularity at all valuation rings.)

Route (T2). The generic stalk of Ω_(X/k) is Ω_(K/k), since Kähler differentials commute with localisation (Mathlib `KaehlerDifferential.isLocalizedModule_map`), and exterior and tensor powers commute with stalks; X is integral and ω_X^(⊗m) is invertible, so restriction to the generic point is injective. A section s is regular on every valuation ring O ⊇ k of K: by the valuative criterion of properness (Mathlib `UniversallyClosed.eq_valuativeCriterion`) the inclusion of Spec K extends to Spec O → X, so O dominates the local ring O_(X,x) of the image x of its closed point; there Ω_(X/k) is free of rank n on differentials dy_1, …, dy_n of elements of O_(X,x) (by Nakayama, a basis can be chosen among the generators dz), so s = f·(dy_1 ∧ ⋯ ∧ dy_n)^(⊗m) with f ∈ O_(X,x) ⊆ O. Conversely, an element of R_m is regular on the local ring O_(X,x) of every point x of codimension one, which is a valuation ring of K containing k (a discrete valuation ring, X being regular); since Ω_(O_(X,x)/k) is generated by the dz with z ∈ O_(X,x), the form lies in the stalk of ω_X^(⊗m) at x. It therefore defines a section over an open U containing every point of codimension at most one, and it extends to X because X is regular, hence of depth at least two at the points outside U, and an invertible sheaf is reflexive (SchemeAndStackFoundations §0.6, the reflexive extension across a closed set of depth at least two). For m = 0 the statement says that H⁰(X, O_X) is the integral closure of k in K: global functions on a proper integral X are integral over k, and an element integral over k lies in every local ring of the normal scheme X.

*Needs:* 1.3(d), 1.4(f); EllipticSurfacesAndUniruledness §0.1 (`canonicalSheaf`, `canonicalPower`); SchemeAndStackFoundations §0.6; Mathlib `UniversallyClosed.eq_valuativeCriterion`, `KaehlerDifferential.isLocalizedModule_map`, `AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.IsIntegral`.

**Checks.**

- X = ℙ¹_k: ω = O(−2), so H⁰(X, ω^(⊗m)) = 0 for m ≥ 1, matching R_m(k(t)/k) = 0 of 1.3; κ = −∞.
- Properness is needed: for X = 𝔸¹_k, H⁰(X, ω^(⊗m)) = k[t]·(dt)^(⊗m) ≠ 0 for every m, while R_m(k(t)/k) = 0 for m ≥ 1.
- m = 0 and X = Spec L for a finite separable extension L/k (n = 0): H⁰(X, O_X) = L = R_0(L/k).

Remark (comparisons). Over ℂ, LogPluricanonicalForms §2.1 compares pluriform sections of logarithmic pluricanonical sheaves with rational pluriforms regular on affine charts; its case of empty boundary is the complex case of (h). For X smooth projective over k of characteristic 0 whose canonical ring is finitely generated, (X, 0) is of log general type over k in the sense of MinimalModelProgramDictionary §3.4 exactly when k(X)/k is of general type: both say that the pluricanonical maps are eventually birational, which by (h) and (g) is κ(K/k) = n.

### Examples

- K = k(t): R_m = 0 for m ≥ 1, κ = −∞, not of general type; S(V) = ℂ² ∖ {0} for the variety (1, 0) has entire curves and is not hyperbolic modulo ∅ (1.2).
- A genus-2 curve is of general type with m = 1; an elliptic curve has κ = 0 (1.4).

### Dependencies

Mathlib (fields, transcendence bases, Kähler differentials, exterior and tensor powers, valuation subrings, the valuative criterion); EllipticSurfacesAndUniruledness §0.1; SchemeAndStackFoundations §0.6. Layer 2 is used only in the Remark of 1.4.

## Layer 2: Models of a function field

This layer is §2 of the family. A model presents a finitely generated field by finitely many generators; the schemes that realise models are the projective varieties on which smoothness is decided.

### 2.1 Models, charts and realising schemes

Define a model of K over k as a tuple x = (x_0, …, x_M) of nonzero elements of K with x_0 = 1 that generate K as a field over k; K has a model exactly when it is finitely generated as a field over k. Its charts are the k-subalgebras A_b = k[x_0/x_b, …, x_M/x_b] of K, 0 ≤ b ≤ M. The model is smooth if every chart is a smooth k-algebra (Mathlib `Algebra.Smooth`). A k-scheme X realises x if there are open immersions ι_b : Spec A_b → X over k covering X and a morphism η : Spec K → X with ι_b ∘ Spec(A_b ⊆ K) = η for every b, such that for all b, c and every prime q of A_b, ι_b(q) lies in the image of ι_c exactly when x_c/x_b ∉ q. (AAC26, P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean, models and charts; AH/ModelsAndBlowups/Dominates.lean, the realisation condition.)

- Each chart is a finitely generated k-domain with fraction field K, hence Noetherian (Mathlib `Algebra.FiniteType.isNoetherianRing`).
- A scheme realising a model is integral, of finite type and separated over k, and its generic point is the image of η: the transition maps between charts are the identity of A_b[x_b/x_c] = A_c[x_c/x_b], because they are compatible with η and A_b[x_b/x_c] → K is injective. Two schemes realising the same model are therefore isomorphic over k, compatibly with the ι_b.
- Permuting x_1, …, x_M, or repeating an entry, gives a model with the same charts.

**Checks.**

- K = k, x = (1): one chart, k; Spec k realises it.
- K = k(t), x = (1, t): charts k[t] and k[1/t], the two charts of ℙ¹_k, a smooth model.
- K = k(u), t = u², s = u³ and x = (1, t, s): x generates K, since u = s/t, but the chart A_0 = k[u², u³] is the cusp, not smooth; (1, u) is a smooth model of the same field.

### 2.2 The scheme of a model

**(a)** [step 64] Prove: every model is realised by a k-scheme, namely the projective spectrum `AlgebraicGeometry.Proj` of the graded k-algebra B = k[x_0·T, …, x_M·T] ⊆ K[T], graded by degree in T. This scheme is proper over k.

Route (T1). B is a domain generated in degree 1 with B_0 = k. Its degree-zero localisation at x_b·T is A_b, and `AlgebraicGeometry.Proj.awayι` gives open immersions ι_b onto the basic opens D₊(x_b·T); these cover Proj B because the x_b·T generate the irrelevant ideal (Mathlib `AlgebraicGeometry.Proj.iSup_basicOpen_eq_top`). The point of D₊(x_b·T) corresponding to q lies in D₊(x_c·T) exactly when x_c·T/(x_b·T) = x_c/x_b ∉ q (Mathlib `AlgebraicGeometry.Proj.awayι_preimage_basicOpen`). All Spec(A_b ⊆ K) ≫ ι_b are the generic point (0) of Proj B, compatibly, since A_b ⊆ A_b[x_b/x_c] = A_c[x_c/x_b] ⊆ K. Properness: B is a finitely generated algebra over B_0 = k (Mathlib's instance `IsProper (Proj.toSpecZero 𝒜)`).

*Needs:* 2.1; Mathlib `AlgebraicGeometry.Proj`, `AlgebraicGeometry.Proj.awayι`, `AlgebraicGeometry.Proj.iSup_basicOpen_eq_top`, `AlgebraicGeometry.Proj.awayι_preimage_basicOpen`, `AlgebraicGeometry.Proj.toSpecZero`.

Remark. The kernel of k[X] → B, X_i ↦ x_i·T, is the homogeneous prime ideal I_x of the G with G(x) = 0, so the scheme of (a) is the closed subscheme of ℙ^M_k cut out by I_x, and (M, I_x) is a projective variety (1.1) with function field K. A smooth model is therefore a smooth projective variety over k with function field K, of dimension the transcendence degree.

### 2.3 Compatible ideals and blow-ups

**(b)** [step 65] Prove: let J_b ⊆ A_b (0 ≤ b ≤ M) be ideals such that for all b, c and every a ∈ J_b there is e ≥ 0 with a·(x_b/x_c)^e ∈ J_c. Then there are e ≥ 0 and g_1, …, g_R ∈ K such that for every b the elements g_l/x_b^e lie in A_b and generate J_b.

Route (T1). Each J_b is finitely generated (2.1). For every generator a of every J_b and every c choose e(a, c) with a·(x_b/x_c)^(e(a,c)) ∈ J_c, and let e be the largest of these exponents; since x_b/x_c ∈ A_c, also a·(x_b/x_c)^e ∈ J_c. Put g = a·x_b^e for each such generator. Then g/x_c^e = a·(x_b/x_c)^e ∈ J_c for every c, and g/x_b^e = a. So for every b the family of all g/x_b^e lies in J_b and contains generators of J_b.

*Needs:* 2.1; Mathlib `Algebra.FiniteType.isNoetherianRing`, `Ideal.span`.

**(c)** [step 66] Prove: let X realise a model of K over k and let π : X′ → X be a blow-up of X along a quasi-coherent ideal sheaf J in the sense of the universal property: J·O_X′ is locally generated by a non-zero-divisor, and every morphism g : W → X with J·O_W locally generated by a non-zero-divisor is g = π ∘ h for exactly one h : W → X′. If X′ is nonempty, then X′ with the composite structure morphism realises some model of K over k. Tau Ceti's blow-up `AlgebraicGeometry.Scheme.IdealSheafData.blowup J` with `blowupToBase` is such a π (`IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, with effective Cartier divisors `IdealSheafData.IsEffectiveCartier` in the sense above), and any π with the universal property is isomorphic over X to it.

Route (T1). The ideals J_b = J(Spec A_b) satisfy the hypothesis of (b): on the overlap of the charts b and c, J_b and J_c generate the same ideal of A_b[x_b/x_c] = A_c[x_c/x_b], so a ∈ J_b gives a·(x_b/x_c)^e ∈ J_c for some e. Take e and g_1, …, g_R from (b), discarding the g_l that are 0; not all are 0, since otherwise J = 0 and the blow-up is empty. Over Spec A_b the blow-up is the projective spectrum of the Rees algebra of J_b (StableReduction §4.1; Tau Ceti `IdealSheafData.blowupChart`), covered by the spectra of A_b[g_l′/g_l : l′], one for each l (Mathlib `AlgebraicGeometry.Proj.awayι`). Normalise the products x_i·g_l by g_1 to get the model x′ = (x_i·g_l/g_1)_(i,l) with the index (0, 1) first: its chart at (b, l) is k[(x_i/x_b)·(g_l′/g_l)] = A_b[g_l′/g_l], since the generators with l′ = l give the x_i/x_b and those with i = b give the g_l′/g_l. The point of the chart (b, l) given by q lies in the chart (c, l′) exactly when both x_c/x_b ∉ q and g_l′/g_l ∉ q, that is when their product, the ratio of the corresponding entries of x′, is not in q. The blow-up is an isomorphism over the dense open where J is the unit ideal, which gives η′.

*Needs:* 2.1, 2.3(b); StableReduction §4.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `IdealSheafData.blowupToBase`, `IdealSheafData.blowupChart`, `IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `IdealSheafData.IsEffectiveCartier`; Mathlib `AlgebraicGeometry.Proj.awayι`.

**Checks.**

- J = O_X: the blow-up is X itself, (b) holds with e = 0 and g_1 = 1, and the route returns x′ = x.
- X = ℙ²_k realised by (1, s, t) for K = k(s, t), and J the ideal of the point [1 : 0 : 0]: J_0 = (s, t) ⊆ A_0 = k[s, t] and J_1 = A_1, J_2 = A_2. The compatibility holds with e = 1 (s/s = 1 ∈ A_1, and 1·s ∈ J_0), (b) gives e = 1 and (g_1, g_2) = (s, t), with (s, t), (1, t/s) and (s/t, 1) generating J_0, A_1 and A_2, and the charts of the blow-up over A_0 are k[s, t/s] and k[s/t, t], the two charts of the blow-up of the plane at a point.

### 2.4 Smooth models in characteristic 0

**(d)** [step 67] Prove: if char k = 0 and K has a model over k, then K has a smooth model over k.

Route (T1). Let X realise the model, by (a). It is integral and of finite type over k, so it is generically reduced, Noetherian and quasi-excellent, and its smooth locus is dense and nonempty, k being perfect (Mathlib `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField`). ResolutionOfSingularitiesCharacteristicZero §7.5 gives a finite sequence of blow-ups X = X_0 ← X_1 ← ⋯ ← X_r in closed regular centres, each the blow-up along the ideal sheaf of its centre, with X_r regular and X_r → X an isomorphism over the regular locus; by §7.8 there, X_r is smooth over k. These blow-ups are those of StableReduction §4.1, which have the universal property of (c). As X_r → X is an isomorphism over the nonempty smooth locus, X_r and every X_i are nonempty. By (c) and induction on i, X_i realises a model Y_i of K; the charts of Y_r are open subschemes of X_r, hence smooth k-algebras (Mathlib `AlgebraicGeometry.HasRingHomProperty.Spec_iff` with `RingHom.smooth_algebraMap`).

*Needs:* 2.2(a), 2.3(c); ResolutionOfSingularitiesCharacteristicZero §7.5, §7.8; StableReduction §4.1; Mathlib `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField`, `Algebra.Smooth`.

**Checks.**

- K = k(t): the model (1, t) is already smooth.
- K = k(u) presented by the cuspidal model (1, u², u³) of 2.1: the resolution blows up the cusp once, and the realised model has the smooth chart k[u].

The development's own resolution input is a rule assigning to every reduced quasi-compact k-scheme locally of finite type, char k = 0, a finite sequence of blow-ups along ideal sheaves whose last scheme is smooth over k, with the last map proper and an isomorphism over the smooth locus (AAC26, R/BlowupsOfSchemes/BlowupSequences/SequenceOfBlowups.lean); it is the special case of the cited sections used in this route (AAC26, AH/StalksLocalRings/ResolutionDenseSmoothLocusOf.lean, for the induction).

### Examples

- ℙ¹ is the scheme of the model (1, t) of k(t); the blow-up of the plane at a point is realised by the model of 2.3, Checks.
- A plane cubic curve over k of characteristic 0 has a smooth model, its normalisation, and every model of its function field is realised by a projective curve.

### Dependencies

Mathlib (Proj, open immersions, smooth algebras, the smooth locus); Tau Ceti (blow-ups along ideal sheaves); StableReduction §4.1; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.8.

## Layer 3: Calculus on discs and polydiscs

This layer is §3 of the family: the one- and several-variable calculus that the cones of Layer 4 and the analysis of Parts II–IV use, in the normalisations of the Conventions. Clause (a), the four laws of the Levi form, and clause (c)(i), the analyticity of holomorphic maps of several variables, keep their labels for the parts that cite them; the pinned declarations that carry them are listed under Scope and ownership below.

### 3.1 Formulas on the unit disc

**(b)** [step 2] Prove:

- (i) if u : ℂ → ℝ is of class C² near every point of D̄, then m(u) − u(0) = ∫_D G(z)·Lev(u; z; 1) dA(z);
- (ii) if g : ℂ → ℂ is of class C¹ near every point of D̄, then ∫_D ∂̄g(z)(1) dA(z) = π·m(z ↦ z·g(z));
- (iii) under the hypothesis of (ii), ∫_D ∂g(z)(1) dA(z) = π·m(z ↦ conj(z)·g(z)).

Route (T1). (i) is Jensen's formula of ComplexHessianEquations §7.1 at the centre c = 0 of the disc of radius ρ = 1, v(0) = m(v) − (2π)⁻¹∫_D log(1/|w|)·Δv(w) dλ(w), since Δu = 4·Lev(u; ·; 1) (`TauCeti.leviForm_apply_self`) and 4·(2π)⁻¹ = 2/π. (ii) Apply the Cauchy–Pompeiu formula `TauCeti.cauchyPompeiu_jordanBoundaryCycle` on the unit disc, bounded by the unit circle with no holes, to f(z) = z·g(z) at ξ = 0: f(0) = 0, ∂̄f = z·∂̄g because z is holomorphic, so 0 = (2πi)⁻¹∮ g(z) dz − π⁻¹∫_D ∂̄g(z)(1) dA, and ∮ g(z) dz = i·∫_0^(2π) g(e^(iθ))·e^(iθ) dθ = 2πi·m(z ↦ z·g(z)). (iii) Apply (ii) to conj ∘ g, using ∂̄(conj ∘ g)(z)(1) = conj(∂g(z)(1)), and conjugate. The hypotheses give an open set containing D̄ on which u, g are C², C¹.

*Needs:* ComplexHessianEquations §7.1; Tau Ceti `TauCeti.cauchyPompeiu_jordanBoundaryCycle`, `TauCeti.leviForm_apply_self`, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`; Mathlib `Real.circleAverage`, `circleIntegral`, `MeasureTheory.integral`.

**Checks.**

- u(z) = |z|²: m(u) − u(0) = 1, and the right side of (i) is (2/π)·∫_D log(1/|z|) dA = 4·∫_0^1 r·log(1/r) dr = 1.
- g(z) = conj(z): ∂̄g = 1, and both sides of (ii) are π, since m(z ↦ z·conj(z)) = 1. g(z) = z: ∂g = 1, and both sides of (iii) are π.

### 3.2 Holomorphic functions on polydiscs

**(c)** [step 3] Let Ω ⊆ ℂ^n be open. Prove:

- (ii) if h : ℂ^n → ℂ is holomorphic on Ω, s > 0 and B(y, s) ⊆ Ω, then |h(y)|²·vol(B(y, s)) ≤ ∫_(B(y,s)) |h|² dλ in [0, ∞], with λ Lebesgue measure on ℂ^n and vol(B(y, s)) = (πs²)^n;
- (iii) (normal families) if h_k : ℂ^n → ℂ (k ∈ ℕ) are such that every y ∈ Ω has s > 0 and b with h_k holomorphic on B(y, s) and |h_k| ≤ b there for all large k, then a subsequence converges locally uniformly on Ω to a function holomorphic on Ω.

Route. (ii) (T2) For r < s, h is holomorphic on a neighbourhood of the closed polydisc of radius r. In one variable h(c) is the circle average of h on every circle around c in its domain (Mathlib `DiffContOnCl.circleAverage`), so |h(c)|² is at most the circle average of |h|². Apply this in each coordinate in turn and integrate over the radii r_1, …, r_n ∈ (0, r) against 2πr_j dr_j (polar coordinates, Mathlib `integral_comp_polarCoord_symm`, and Fubini): |h(y)|²·(πr²)^n ≤ ∫_(B(y,r)) |h|² dλ. Let r ↑ s by monotone convergence. (iii) (T1) Choose a compact exhaustion K_1 ⊆ K_2 ⊆ ⋯ of Ω with K_j in the interior of K_(j+1) (Mathlib `CompactExhaustion`). Cover K_j by finitely many of the polydiscs of the hypothesis; on their union U_j, an open set, the h_k with k at least the largest threshold are holomorphic and bounded, so Tau Ceti's `TauCeti.montel` on U_j, which holds on every proper complex normed space such as ℂ^n, gives a subsequence converging locally uniformly on U_j to a holomorphic limit. Diagonalise over j; the limits agree on overlaps, and every point of Ω has a neighbourhood inside some U_j.

*Needs:* Tau Ceti `TauCeti.montel`, `DifferentiableOn.analyticOnNhd_of_finiteDimensional`; Mathlib `DiffContOnCl.circleAverage`, `integral_comp_polarCoord_symm`, `MeasureTheory.lintegral`, `CompactExhaustion`, `TendstoLocallyUniformlyOn`, `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`.

**Checks.**

- n = 0: ℂ^0 is a point of measure 1 and both sides of (ii) are |h(0)|²; h = 1 gives equality in every dimension.
- (ii) fails without holomorphy: for n = 1, y = 0 and the smooth real function h(z) = 1 − 2|z|²/s², |h(0)|² = 1 while the mean of |h|² over the disc is ∫_0^1 (1 − 2τ)² dτ = 1/3.
- n = 1: B(y, s) is the disc of radius s, and (ii) is the case of Tau Ceti's `TauCeti.mul_norm_sq_le_setIntegral_ball` for h continuous on the closed disc.
- (iii) needs its eventual form: on Ω = D ∖ {0}, h_k(z) = 1/(z − 1/k) satisfies the hypothesis (near y ≠ 0 the pole 1/k leaves a small polydisc for large k) and converges locally uniformly to 1/z, while for k ≥ 2 no h_k is holomorphic on Ω, as `TauCeti.montel` requires. h_k(z) = z^k on D converges to 0 locally uniformly but not uniformly; h_k = k has no convergent subsequence and fails the bound.

### 3.3 Pseudoconvex open sets

**(d)** Define: an open Ω ⊆ ℂ^n is pseudoconvex if there is a function ρ : ℂ^n → ℝ, smooth on Ω, with Lev(ρ; y; v) ≥ 0 for every y ∈ Ω and every v, and with {y ∈ Ω : ρ(y) ≤ a} compact for every real a; ∅ is pseudoconvex. This is the notion called weak pseudoconvexity by a smooth plurisubharmonic exhaustion. (AAC26, AH/HolomorphicPeakFunctions/Space.lean, the definition of a pseudoconvex domain.)

- A product of pseudoconvex open sets is pseudoconvex (add the exhaustions pulled back by the projections, with `TauCeti.leviForm_comp_apply`).
- If Ω is pseudoconvex and h : ℂ^n → ℂ is holomorphic on Ω, then {y ∈ Ω : h(y) ≠ 0} is pseudoconvex: add log(1 + |h|⁻²) = log(1 + |h|²) − log|h|², which is nonnegative, tends to +∞ where h → 0, and has nonnegative Levi form, log(1 + |w|²) being plurisubharmonic and −log|h|² having vanishing Levi form where h ≠ 0 (locally it is −2·Re of a logarithm of h; `TauCeti.leviForm_re_eq_zero`). Adding −log|h|² alone does not give an exhaustion: for Ω = ℂ, ρ = |z|² and h = e^(z²), |x|² − 2·Re(x²) = −x² on the real axis.

**Checks.**

- ℂ^n, with ρ = |·|²: Lev(ρ; y; v) = |v|² (`TauCeti.leviForm_norm_sq`) and the sublevel sets are closed balls.
- The polydisc B(0, s), with ρ(z) = Σ_i −log(s² − |z_i|²): Lev(ρ; z; v) = Σ_i s²·|v_i|²/(s² − |z_i|²)² ≥ 0, and ρ tends to +∞ at the boundary.
- A plausible wrong variant that drops the condition on the Levi form admits every open set (an exhaustion with compact sublevel sets always exists, for example |y|² + 1/dist(y, ℂ^n ∖ Ω) after smoothing), so it is not a condition at all.

### Examples

- The Jensen formula (i) and the formulas (ii), (iii) for the test functions of 3.1.
- The punctured polydisc and the complement of a hypersurface in ℂ^n are pseudoconvex (3.3).

### Dependencies

ComplexHessianEquations §7.1; Tau Ceti (Levi form, Wirtinger derivatives, Cauchy–Pompeiu, Montel, analyticity of holomorphic maps); Mathlib (circle averages, polar coordinates, compact exhaustions).

## Layer 4: Smooth cones

This layer is §4 of the family. A smooth cone is the punctured affine cone over a smooth projective variety, given by equations that cut it out locally as a complete intersection; its frames, the Gram determinants of frames and a curvature field produce the forms whose Green integrals satisfy a Jensen identity.

### 4.1 Smooth cones, tangent spaces and frames

Define a cone of dimension n in ℂ^N, N = n + 1 + c with c ≥ 0, as a finite family of homogeneous polynomials G_1, …, G_r ∈ ℂ[y_1, …, y_N] such that at every common zero y ≠ 0 there are indices j_1, …, j_c with ∇G_(j_1)(y), …, ∇G_(j_c)(y) linearly independent and a polynomial h with h(y) ≠ 0 and every h·G_j in the ideal generated by G_(j_1), …, G_(j_c); here ∇G(y) = (∂G/∂y_i(y))_i (Mathlib `MvPolynomial.pderiv`). Its points pts are the common zeros y ≠ 0. A vector V is tangent at y ∈ pts if ∇G_j(y)·V = 0 for every j, and T_y is the space of tangent vectors. A frame at y ∈ pts is a family B = (B_0, …, B_n) of linearly independent tangent vectors at y, a frame through y if B_0 = y. For χ analytic from an open set of ℂ^n to ℂ^N, F_χ(t) = (χ(t), ∂_1χ(t), …, ∂_nχ(t)). (AAC26, AH/HyperbolicCones/Cone.lean, the structure of a cone, its points, tangent vectors and frames; AH/HyperbolicCones/Regular.lean, the family F_χ.)

- For c = 0 the condition gives h·G_j = 0 with h ≠ 0 at every point of pts, so either every G_j is 0, and then pts = ℂ^N ∖ {0} and T_y = ℂ^N, or pts is empty. A family containing a nonzero constant is a cone with no points; every statement below is about points of pts and holds vacuously for it.
- Replacing the family by another with the same common zeros and the same local ideals gives the same points and tangent spaces (4.3(b)(vii)).

**Checks.**

- n = 0, N = 2, G = y_1·y_2: at a common zero (a, 0), a ≠ 0, the gradient (0, a) is nonzero and h = 1 works; pts is the union of the two punctured axes and T_((a,0)) = ℂ·e_1, of dimension 1 = n + 1.
- G = y_1² in ℂ² is not a cone of dimension 0: its gradient (2y_1, 0) vanishes at every common zero (0, b). A definition asking only that pts be the punctured cone over a set of points would admit it.
- The cone of the conic, G = y_1·y_3 − y_2² in ℂ³ (n = 1, c = 1): ∇G = (y_3, −2y_2, y_1) vanishes only at 0, and χ(t) = (1, t, t²) has F_χ(t) = ((1, t, t²), (0, 1, 2t)) a frame through χ(t).

### 4.2 Gram determinants and the Fubini–Study length

**(a)** [step 18] For B = (B_1, …, B_k) in ℂ^N and y ≠ 0, prove:

- Gram(y, V_1, …, V_k) ≤ |y|^(2(k+1))·(Σ_j FS(y; V_j)/k)^k for k ≥ 1 (for k = 0 both sides are |y|²);
- Lev(log|·|²; y; V) = FS(y; V);
- FS(y; V) ≤ |V|²/|y|².

The other clauses of step 18 (k!·Gram(B) = Σ_α |minor_α(B)|² over all maps α; Gram(B) ≥ 0 with Gram(B) > 0 exactly for independent B; Gram(MB) = |det M|²·Gram(B); 0 ≤ FS(y; V) and FS(cy; cV + ay) = FS(y; V) for c ≠ 0) are the pinned declarations listed under Scope and ownership below and keep the label (a).

Route (T1). Let W = ℂ·y and π the orthogonal projection onto W^⊥. Gram(y, V) = |y|²·Gram(πV_1, …, πV_k) (`Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`), Gram(πV) ≤ ∏_j |πV_j|² (`Matrix.det_gram_le_prod_norm_sq`), |πV_j|² = |y|²·FS(y; V_j), and the inequality of arithmetic and geometric means (Mathlib `Real.geom_mean_le_arith_mean_weighted`) concludes. For the Levi form, `TauCeti.leviForm_scalar_comp_apply` with φ = log at r = |y|² and `TauCeti.leviForm_norm_sq` give Lev = |V|²/|y|² − |2⟪y, V⟫|²/(4|y|⁴), because the complex-linear extension of D(|·|²)(y) is v ↦ 2⟪y, v⟫. The last bound drops the subtracted term.

*Needs:* Tau Ceti `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`, `Matrix.det_gram_le_prod_norm_sq`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_norm_sq`; Mathlib `Matrix.gram`, `Real.geom_mean_le_arith_mean_weighted`.

**Checks.**

- k = 1: Gram(y, V) = |y|²|V|² − |⟪y, V⟫|² = |y|⁴·FS(y; V), equality.
- The exponent: y = 2e_1, V = e_2: Gram(y, V) = 4, FS(y; V) = 1/4 and |y|⁴·FS = 4; a variant with |y|^(2k) would give 1 < 4.
- k = 2, y = e_1, V = (e_2, 2e_3) in ℂ³: Gram = 4 ≤ |y|⁶·((1 + 4)/2)² = 25/4.
- The 1/π of Tau Ceti: FS(e_1; e_2) = 1 = π·`TauCeti.fubiniStudyHermitian ℂ e_1 e_2 e_2`.

### 4.3 The geometry of a cone

**(b)** [step 30] For every cone, prove:

- (i) {y ∈ pts : |y| = 1} is compact;
- (ii) there are e ≥ 0 and finitely many polynomial maps σ_1, …, σ_R : ℂ^N → ℂ^N with coordinates homogeneous of degree e such that for every y ∈ pts the σ_i(y) lie in T_y and span it;
- (iii) for y ∈ pts and c ≠ 0, c·y ∈ pts and T_(cy) = T_y;
- (iv) T_y has dimension n + 1 and contains y; so there is a frame through every point, and every frame at y spans T_y;
- (v) for every frame (y, V_1, …, V_n) through y there is χ : ℂ^n → ℂ^N analytic at 0 with F_χ(0) = (y, V_1, …, V_n) and F_χ(t) a frame through χ(t) for t near 0;
- (vi) if χ is analytic at t_0, χ(t_0) = y and F_χ(t) is a frame through χ(t) for t near t_0, then for every neighbourhood W of t_0, every point of pts near y is c·χ(t) for some t ∈ W and c ∈ ℂ;
- (vii) T_y is the space of V with ∇f(y)·V = 0 for every polynomial f vanishing on pts; in particular two cones with the same points have the same tangent spaces.

Route (T1). (i) pts ∪ {0} is closed and the unit sphere is compact. (iii) G(cy) = c^(deg G)·G(y) and ∇G(cy) = c^(deg G − 1)·∇G(y). (iv) Euler's identity ∇G(y)·y = (deg G)·G(y) (Mathlib `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`) gives y ∈ T_y; differentiating h·G_j = Σ_a q_a·G_(j_a) at y, where every G vanishes, gives h(y)·∇G_j(y) = Σ_a q_a(y)·∇G_(j_a)(y), so all gradients lie in the span of the c independent ones and T_y has dimension N − c = n + 1. (ii) For each set of c indices and each set of c + 1 coordinates, the vector field whose coordinates are the signed c × c minors of the corresponding gradients (the generalised cross product) has homogeneous polynomial coordinates; at y it is tangent, because each ∇G_j(y) lies in the span of the chosen gradients whenever these have rank c, and it vanishes when they do not; at y the fields of a set of c independent gradients span their common kernel T_y. Multiplying by monomials makes all degrees equal, and some coordinate of y is nonzero. (v) Near y, pts is the common zero set of the c chosen equations (the local ideal condition), a complex submanifold with tangent space T_y. Write χ(t) = y + Σ_j t_j·V_j + w(t) with w(t) in a complement L of T_y and solve the c equations for w by the holomorphic implicit function theorem (Mathlib `HasStrictFDerivAt.implicitFunction`, analytic by `DifferentiableOn.analyticOnNhd_of_finiteDimensional`); Dw(0) = 0. Differentiating G_j(χ(t)) = 0 shows the ∂_jχ(t) are tangent, Euler gives χ(t) ∈ T_(χ(t)), and independence is an open condition. (vi) Apply the implicit function theorem to (t, c, w) ↦ g(c·(χ(t)) + w) with g the c local equations and w ∈ L: its zero set near (t_0, 1, 0) is the graph of w = 0, and (t, c, w) ↦ c·χ(t) + w is a local biholomorphism there (its derivative maps onto F_χ(t_0) ⊕ L = ℂ^N). (vii) The G_j vanish on pts; conversely if f vanishes on pts, f ∘ (c·χ) = 0 for the χ of (v), and differentiating at (0, 1) gives ∇f(y)·V = 0 on the frame y, V_1, …, V_n, which spans T_y.

*Needs:* 4.1; Mathlib `MvPolynomial.pderiv`, `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`, `HasStrictFDerivAt.implicitFunction`, `HasStrictFDerivAt.toOpenPartialHomeomorph`, `IsCompact`; Tau Ceti `DifferentiableOn.analyticOnNhd_of_finiteDimensional`.

**Checks.**

- C = ℂ^(n+1): T_y = ℂ^(n+1), frames are bases, and (ii) holds with e = 0 and σ_i the constant maps e_i.
- The conic cone of 4.1: at y = (1, 0, 0), ∇G(y) = (0, 0, 1), so T_y = {V : V_3 = 0}, of dimension 2 = n + 1, containing y.

### 4.4 Curvature fields

Define a curvature field of a cone C as a map K from ℂ^N to complex N × N matrices, continuous on pts, such that for y ∈ pts, K(y) is Hermitian positive semidefinite (Mathlib `Matrix.PosSemidef`), K(y)·y = 0 and K(cy) = |c|⁻²·K(y) for c ≠ 0, and such that for z ∈ ℂ and X : ℂ → ℂ^N, B : ℂ → (ℂ^N)^(n+1) analytic at z with B(t) a frame at X(t) for t near z, Lev(t ↦ log Gram(B(t)); z; 1) = K(X(z))(X′(z)). (C, K) denotes a cone with a curvature field. (AAC26, AH/HyperbolicCones/Cone.lean, the curvature-field condition.)

**(c)** [step 31] Prove: every cone has a curvature field.

Route (T2). Near y ∈ pts choose n + 1 of the fields σ_i of (b)(ii) independent at y: they form a holomorphic frame field F on a neighbourhood. If X, B are as in the definition, B(t) = g(t)·F(X(t)) with g(t) an invertible holomorphic (n+1) × (n+1) matrix (the coordinates of B in the basis F, by Cramer's rule on a nonvanishing minor), so log Gram(B(t)) = log|det g(t)|² + log Gram(F(X(t))) (`Matrix.det_gram_sum_smul`), and the first term has vanishing Levi form (`TauCeti.leviForm_re_eq_zero` on a local logarithm of det g). By the composition law (`TauCeti.leviForm_comp_apply`), Lev(t ↦ log Gram(F(X(t))); z; 1) = Lev(log Gram ∘ F; X(z); X′(z)). For y ∈ pts let K_y be this Hermitian form restricted to T_y: it does not depend on F, because every V ∈ T_y is X′(0) for an analytic X in pts ((b)(v)), along which two frame fields differ by an invertible holomorphic matrix; it is ≥ 0, being the Levi form of the logarithm of the squared norm |F_0 ∧ ⋯ ∧ F_n|² of a nonvanishing holomorphic map; and it vanishes on y, because along e^t·y a constant frame may be used ((b)(iii)). Put K(y) = π_y·H_y·π_y, with H_y the matrix of K_y extended by 0 and π_y the orthogonal projection onto T_y (`TauCeti.toMatrix₂_leviForm`), and K(y) = 0 off pts. Scaling: c·X is a curve through cy with velocity cV and the same frames ((b)(iii)). Continuity: on a neighbourhood the formula with a fixed F is continuous, and π_y is continuous on pts because T_y has constant dimension. (AAC26, AH/LogGeneralType/Field.lean, the construction of the curvature field from local frame fields.)

*Needs:* 4.2(a), 4.3(b)(ii)–(v); Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_re_eq_zero`, `TauCeti.toMatrix₂_leviForm`, `Matrix.det_gram_sum_smul`; Mathlib `Matrix.PosSemidef`, `Matrix.gram`.

**Checks.**

- C = ℂ^(n+1): frames are bases, Gram(B) = |det B|², and log|det B(t)|² has vanishing Levi form, so K = 0 is a curvature field.
- K = 0 is not a curvature field of the conic cone of 4.1: along χ(t) = (1, t, t²) with B = F_χ, Gram(B(t)) = (1 + |t|² + |t|⁴)(1 + 4|t|²) − |t|²(1 + 2|t|²)² = 1 + 4|t|² + |t|⁴, whose logarithm has Levi form 4 at t = 0. So K((1, 0, 0))(e_2) = 4, while FS((1, 0, 0); e_2) = 1.
- K(y)·y = 0 excludes K(y) = |y|⁻²·I, which satisfies the scaling law but not the vanishing on y.

### 4.5 The forms ω_(δ,φ) and the Jensen identity

Define: a function φ : ℂ^N → ℝ is scale-invariant if it is smooth on ℂ^N ∖ {0} and φ(cy) = φ(y) for c ≠ 0. The energy of a holomorphic X : D → ℂ^N ∖ {0} is E(X) = ∫_D |X′|²/|X|² dA ∈ [0, ∞]. For (C, K), δ ∈ ℝ, φ scale-invariant, y ≠ 0, B with Gram(B) > 0 and V ∈ ℂ^N put

    Φ_(δ,φ)(y, B) = (1 + δ)·log Gram(B) − (n + 1 − δ)·log|y|² + φ(y),
    ω_(δ,φ)(y; V) = (1 + δ)·K(y)(V) − (n + 1 − δ)·FS(y; V) + Lev(φ; y; V),

and for holomorphic X : D → pts the Green integral I_(δ,φ)(X) = ∫_D G(z)·ω_(δ,φ)(X(z); X′(z)) dA(z), where it converges absolutely (by (d)(ii) and 4.2(a) it does when E(X) < ∞). (AAC26, AH/HyperbolicCones/Cone.lean, scale-invariant functions, the energy, the potential Φ and the form ω with its Green integral.)

**(d)** [step 32] Let (C, K) be a cone with a curvature field, δ ∈ ℝ and φ scale-invariant. Prove:

- (i) there is a map H, continuous on pts with Hermitian values, with ω_(δ,φ)(y; V) = H(y)(V) for y ∈ pts and all V;
- (ii) there is b with |φ| ≤ b on pts and |ω_(δ,φ)(y; V)| ≤ b·FS(y; V) and |Lev(φ; y; V)| ≤ b·FS(y; V) for y ∈ pts and every V ∈ ℂ^N; and ω_(δ,φ)(cy; cV + ay) = ω_(δ,φ)(y; V) for c ≠ 0, a ∈ ℂ;
- (iii) if X, B are analytic at z and B(t) is a frame at X(t) for t near z, then t ↦ Φ_(δ,φ)(X(t), B(t)) is C² near z and Lev(t ↦ Φ_(δ,φ)(X(t), B(t)); z; 1) = ω_(δ,φ)(X(z); X′(z));
- (iv) (Jensen identity) if X, B are analytic near D̄ and B(z) is a frame at X(z) for |z| ≤ 1, then I_(δ,φ)(X) = m(Φ_(δ,φ)(X, B)) − Φ_(δ,φ)(X(0), B(0)).

Route (T1). (i) H = (1 + δ)·K − (n + 1 − δ)·(|y|²·I − y·y*)/|y|⁴ + H_φ, with H_φ the Levi matrix of φ (`TauCeti.toMatrix₂_leviForm`). (ii) φ is invariant and bounded on the compact unit slice (4.3(b)(i)). By `TauCeti.leviForm_comp_apply` for (s, w) ↦ (1 + s)·(y + w·W), along which φ is constant in s, Lev(φ; y; ay + W) = Lev(φ; y; W); for z ↦ cz, Lev(φ; cy; cV) = Lev(φ; y; V). K(y) has y in its kernel and scales likewise, and FS(y; ay + W) = |W|²/|y|² for W ⊥ y. So each of the three forms is at most a constant times |πV|² = |y|²·FS(y; V), π the projection onto y^⊥, the constant a bound of its matrix on the unit slice; the invariance of ω follows from the same facts. (iii) By the defining identity of K for log Gram, `TauCeti.leviForm_comp_apply` with 4.2(a) for log|X|², and `TauCeti.leviForm_comp_apply` for φ ∘ X; Gram(B(t)) > 0 and X(t) ≠ 0, so the three terms are C². (iv) The frame conditions hold on a neighbourhood of D̄ (independence is open, and the analytic functions G_j ∘ X and ∇G_j(X)·B_a vanish on D̄, hence near it); apply 3.1(b)(i) to u(z) = Φ_(δ,φ)(X(z), B(z)) with (iii).

*Needs:* 3.1(b)(i), 4.2(a), 4.3(b)(i), (iii), 4.4; Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.toMatrix₂_leviForm`.

**Checks.**

- C = ℂ² (n = 1), K = 0, δ = 0, φ = 0, X(z) = (1, z), B = (X, X′): Gram(B) = 1, Φ = −2·log(1 + |z|²), so m(Φ) − Φ(X(0), B(0)) = −2·log 2. Directly, ω_(0,0)(X; X′) = −2·FS((1, z); (0, 1)) = −2/(1 + |z|²)², and I_(0,0)(X) = −8·∫_0^1 r·log(1/r)/(1 + r²)² dr = −8·(log 2)/4 = −2·log 2.
- C = ℂ^(n+1), K = 0, φ = 0: θ_0 = ω_(0,0) = −(n + 1)·FS, minus the Ricci form of the Fubini–Study metric of ℙ^n in the normalisation of the Conventions.
- (ii) with φ = 0 on the conic cone: ω_(0,0)((1, 0, 0); e_2) = K(e_2) − 2·FS = 4 − 2 = 2 by 4.4, Checks.

Remark (a classical reading, used in no statement). pts is the punctured affine cone over a smooth projective Y ⊆ ℙ^(N−1)(ℂ) of pure dimension n, and FS(y; ·) is the pull-back of the Fubini–Study form, normalised without the factor 1/(2π) of ComplexKahlerGeometry §7.2. The T_y form a bundle T̂ on Y with 0 → L⁻¹ → T̂ → T_Y ⊗ L⁻¹ → 0, L = O(1)|_Y, and Gram(B) is the squared norm of B_0 ∧ ⋯ ∧ B_n in Λ^(n+1)ℂ^N; so on tangent vectors K is the curvature form of det T̂* = K_Y + (n + 1)L with the induced metric, K = −Ric(FS|_Y) + (n + 1)·FS, with Ric the Ricci form of ComplexHessianEquations §6.1. Hence θ_δ := ω_(δ,0) = θ_0 + δ·(K + FS) with θ_0 = −Ric(FS|_Y), and K + FS ≥ FS lies in the class of A = K_Y + (n + 2)L of Layer 5. On tangent vectors a curvature field is determined by C, by its defining identity and (b)(v).

### 4.6 Uniform charts and invariant extensions

**(e)** [step 47] Prove: for every cone and every T > 0 there are ρ > 0 and a map E : ℂ^N × (ℂ^N)^(n+1) × ℂ^(n+1) → ℂ^N such that for every frame B at y and every L = (L_0, …, L_n) with ‖y‖_∞ ≤ T, T·‖y‖_∞ ≥ 1, ‖B_a‖_∞ ≤ T, ‖L_a‖_∞ ≤ T and L_a·B_b = δ_ab (0 ≤ a, b ≤ n): E(y, L, 0) = y, and for every v ∈ ℂ^(n+1) with ‖v‖_∞ ≤ ρ the map E is analytic at (y, L, v), E(y, L, v) ∈ pts and L_a·(E(y, L, v) − y) = v_a for every a.

Route (T2). The admissible data (y, B, L) form a compact set: pts ∪ {0} is closed, the bounds are closed, and L·B = I keeps B independent. At each admissible datum, z ↦ (L_a·(z − y))_a restricted to pts is a local biholomorphism at y (its derivative on T_y is L|_(T_y), inverted by B, since B spans T_y by (b)(iv)), and the implicit function theorem applied to (y′, L′, v, z) ↦ (the c local equations at z, L′·(z − y′) − v) gives an analytic solution z = E(y′, L′, v) on a neighbourhood, unique among the points of pts in a ball around y′. By compactness, finitely many such neighbourhoods cover the admissible data, with a common radius of uniqueness r and a common ρ (a Lebesgue number); define E(y, L, v) as the unique point z of pts with |z − y| < r and L·(z − y) = v where one exists, and y otherwise. E agrees with each local solution, so it is analytic at every admissible (y, L, v) with ‖v‖_∞ ≤ ρ. (AAC26, AH/HyperbolicCones/Regular.lean, step 47.)

**(f)** [step 57] Prove: if χ : ℂ^n → ℂ^N is analytic at t_0 with F_χ(t_0) linearly independent and ψ : ℂ^n → ℝ is smooth near t_0, there is a scale-invariant φ with φ(χ(t)) = ψ(t) for t near t_0.

Route (T2). Choose i with χ(t_0)_i ≠ 0. On the open cone U_i = {y : y_i ≠ 0} the map y ↦ y/y_i is scale-invariant and lands in the affine chart A_i = {y_i = 1} ≅ ℂ^(N−1). The map e(t) = χ(t)/χ(t)_i is an immersion at t_0: its derivative (∂χ·χ_i − χ·∂χ_i)/χ_i² is injective because no nonzero combination of the ∂_jχ(t_0) is a multiple of χ(t_0). By the inverse function theorem applied to (t, w) ↦ e(t) + w, w in a complement of the image of De(t_0), e is near t_0 an embedding with a tubular retraction; extend ψ ∘ e⁻¹ along it, multiply by a smooth bump function supported near e(t_0) and equal to 1 near it (Mathlib `ContDiffBump`), and set φ(y) = Ψ(y/y_i) on U_i and φ = 0 off U_i. φ is smooth on ℂ^N ∖ {0}, because near a point with y_i = 0 the quotient y/y_i leaves every compact set; it is scale-invariant and φ(χ(t)) = ψ(t) near t_0. (AAC26, AH/HyperbolicCones/Brody.lean, step 57.)

*Needs:* 4.3(b)(iv); Mathlib `HasStrictFDerivAt.implicitFunction`, `HasStrictFDerivAt.toOpenPartialHomeomorph`, `ContDiffBump`, `IsCompact`, `lebesgue_number_lemma_of_metric`.

**Checks.**

- (e) for C = ℂ^(n+1): E(y, L, v) = y + Σ_a v_a·B_a with B the inverse of L restricted to T_y = ℂ^(n+1), and any ρ works.
- (f) for N = 1, n = 0: F_χ(t_0) = (χ(t_0)) is independent when χ(t_0) ≠ 0, ψ is a constant, and φ = that constant works; the cut-off is not needed.

### 4.7 The cone of a smooth model

**(g)** [step 68] Prove: let k have ι, K/k have transcendence degree n and x = (x_0, …, x_M) be a smooth model (2.1). There is a cone C of dimension n in ℂ^(M+1) with pts = {y ≠ 0 : G^ι(y) = 0 for every homogeneous G ∈ k[X_0, …, X_M] with G(x) = 0}; any such C is called a cone of x.

Route (T2). Let I_x be the homogeneous prime ideal of the G with G(x) = 0 (2.2, Remark) and G_1, …, G_r homogeneous generators (Hilbert's basis theorem); their images G_j^ι cut out the stated set. Each chart A_b is a smooth k-algebra of dimension n, so ℂ ⊗_k A_b is smooth over ℂ (Mathlib `Algebra.Smooth.baseChange`), and so is ℂ ⊗_k B[1/(x_b·T)] = (ℂ ⊗_k A_b)[s, s⁻¹], B as in 2.2(a): the punctured affine cone is smooth of dimension n + 1 over ℂ at every point y ≠ 0 of the zero set. At such y, the local ring of ℂ[y]/(G_j^ι) is regular of dimension n + 1 and that of ℂ[y] is regular of dimension M + 1, so the ideal is generated near y by c = M − n of the G_j whose differentials at y are independent (the images of the G_j span the conormal space at y, of dimension c), which gives independent gradients ∇G_(j_1)(y), …, ∇G_(j_c)(y); the ideal of these c equations defines near y a regular, hence integral, subscheme of the same dimension containing the zero set, so the two ideals agree in the local ring at y, which gives the polynomial h with h(y) ≠ 0 and every h·G_j in the ideal of the chosen equations. (AAC26, AH/ModelsAndBlowups/Dominates.lean, step 68.)

*Needs:* 2.1, 2.2(a); Mathlib `Algebra.Smooth`, `Algebra.Smooth.baseChange`, `IsNoetherianRing`, `MvPolynomial.pderiv`, `IsLocalRing`, `ringKrullDim`.

**Checks.**

- K = k(t), x = (1, t): I_x = 0, the cone is ℂ² with pts = ℂ² ∖ {0}, of dimension 1.
- The model (1, t, t²) of k(t) is smooth (its charts are k[t], k[1/t, t] and k[1/t]); I_x = (X_0X_2 − X_1²), and its cone is the conic cone of 4.1.

### Examples

- The cone ℂ^(n+1) with K = 0, θ_0 = −(n + 1)·FS and the Jensen identity computed in 4.5, Checks.
- The conic cone, with curvature value K((1, 0, 0))(e_2) = 4 (4.4, Checks), the cone of the smooth model (1, t, t²) (4.7).

### Dependencies

Layer 2 (for (g)), Layer 3 (3.1(b)(i) and the pinned laws of the Levi form); Tau Ceti (Levi form, Gram calculus, Fubini–Study form); Mathlib (implicit and inverse function theorems, Euler's identity, smooth algebras).

## Layer 5: Domination and the sections of a model

This layer is §5 of the family. Domination at valuation rings is the algebraic form of a growth bound; the sections of a model at (E, j) are the algebraic counterpart of the sections of jA − E·L for the ample class A of the classical reading below, and a nonzero one with j < m gives general type.

### 5.1 Domination at valuation rings

Define: for f, g_1, …, g_r ∈ K, f is dominated by the g_j, f ≼ {g_1, …, g_r}, if for every valuation ring O of K containing k there is j with f ∈ g_j·O. For a transcendence basis, or any family, ξ = (ξ_1, …, ξ_n) put ξ̂ = (ξ̂_0, …, ξ̂_n) = (1, ξ_1, …, ξ_n), and write f ≼ ξ̂^j for f ≼ {ξ̂_0^j, …, ξ̂_n^j}. (AAC26, AH/ModelsAndBlowups/Dominates.lean, the domination relation.)

- For r ≥ 1 the g_j·O form a chain, so the elements dominated by a fixed family form a k-subspace of K; nothing is dominated by the empty family.
- Domination is transitive (f ≼ {g_j} and every g_j ≼ {h_l} give f ≼ {h_l}), multiplicative (f ≼ {g_j} and f′ ≼ {g′_l} give f·f′ ≼ {g_j·g′_l}), and unchanged when f and all g_j are multiplied by the same nonzero element.
- For g ≠ 0, f ≼ {g} exactly when f/g is integral over k (Mathlib `iInf_valuationSubring_superset`).
- If f ≼ ξ̂^j then f ≼ ξ̂^(j+1): at O, take the ξ̂_l of largest valuation.

**(f)** Prove (homogeneous integral dependence): let r ≥ 1 and f, g_1, …, g_r ∈ K. Then f ≼ {g_1, …, g_r} exactly when there are d ≥ 1 and polynomials c_1, …, c_d ∈ k[Y_1, …, Y_r], c_l homogeneous of degree l, with f^d + Σ_(l=1)^d c_l(g)·f^(d−l) = 0.

Route (T1). If such an equation holds and O ⊇ k is a valuation ring, choose g_(j_0) of largest valuation. If g_(j_0) = 0, all g_j vanish and f^d = 0. Otherwise divide by g_(j_0)^d: f/g_(j_0) is integral over O, because each c_l(g)/g_(j_0)^l = c_l(g/g_(j_0)) lies in O, and O is integrally closed, so f ∈ g_(j_0)·O. Conversely, in K(T) let A = k[g_1T, …, g_rT], graded by degree in T. Every valuation subring V of K(T) containing A meets K in a valuation ring containing k, so f ∈ g_j·V for some j and fT = (f/g_j)·(g_jT) ∈ V (or f = 0). Hence fT is integral over A (`iInf_valuationSubring_superset`); the component of T-degree d of an equation of integral dependence of degree d is an equation of the stated form times T^d.

*Needs:* Mathlib `ValuationSubring`, `ValuationSubring.valuation`, `iInf_valuationSubring_superset`, `IsIntegrallyClosed`, `RatFunc`, `Polynomial`.

**Checks.**

- K = k(t): t ≼ {1, t} (t ∈ O, or t ∈ t·O), with the equation t² − (Y_1 + Y_2)(1, t)·t + Y_1Y_2(1, t) = 0, that is t² − (1 + t)·t + t = 0; but t is not dominated by {1}: at the valuation ring of 1/t, t ∉ O.
- r = 1, g = 1: f ≼ {1} exactly when f satisfies f^d + Σ c_l·f^(d−l) = 0 with constants c_l ∈ k, that is when f is integral over k.

### 5.2 Data of a model and sections at (E, j)

Let K/k have transcendence degree n and x = (x_0, …, x_M) be a model of K over k (2.1). Define data for x as (ξ, D, l, ζ): ξ a transcendence basis; k-derivations D_1, …, D_n of K with D_j(ξ_i) = δ_ij; ζ ∈ K ∖ {0}; and l_(i,a,α) ∈ k (0 ≤ i ≤ n, 0 ≤ a ≤ M, α : {0, …, n} → {0, …, M}) such that, with W the (n + 1) × (M + 1) matrix with rows x, D_1x, …, D_nx and μ_α = det(W_(r,α(s)))_(r,s), Σ_(a,α) l_(i,a,α)·x_a·μ_α = ξ̂_i·ζ for every i and x_a·μ_α ≼ {ξ̂_0ζ, …, ξ̂_nζ} for all a, α. Given ξ, s ∈ K is a section at (E, j) (integers E, j ≥ 0) if s·x_b^E ≼ ξ̂^j for every b; these form a k-vector space H(E, j). (AAC26, AH/ModelsAndBlowups/Dominates.lean, data of a model and sections.)

- H(E, j) ⊆ H(E, j + 1), ξ̂_l·H(E, j) ⊆ H(E, j + 1), and H(E, j)·H(E′, j′) ⊆ H(E + E′, j + j′).
- In characteristic 0 the D_j of data are the derivations of 1.3(d) for ξ, so data are determined by (ξ, l, ζ).
- Changing the transcendence basis from ξ to ξ′ divides every μ_α by det(D_l(ξ′_j))_(l,j), the Jacobian, which is nonzero: the row vector (D_1x, …, D_nx) is the Jacobian times (D′_1x, …, D′_nx).

**Checks.**

- K = k(t), x = (1, t), ξ = t, D = d/dt: W has rows (1, t) and (0, 1); μ_α is 1 for α = (0, 1), −1 for α = (1, 0) and 0 otherwise; ζ = 1 with l_(0,0,(0,1)) = 1 and l_(1,1,(0,1)) = 1 (all other l = 0) gives data, as every x_a·μ_α ∈ {0, ±1, ±t} is dominated by {1, t}.
- For the same model, s is a section at (E, j) exactly when s ∈ k[t] has degree at most j − E: at the finite places s ∈ O, and at the place of 1/t, s·t^E ∈ t^j·O. So H(E, j) has dimension max(0, j − E + 1).

### 5.3 Dominating combinations and the existence of data

**(a)** [step 70] Prove: let char k = 0, K/k have transcendence degree n, and z_1, …, z_r ∈ K with some z_a ≠ 0 and the z_i/z_a generating K over k. There are ζ_0, …, ζ_n in the k-span of the z_i with ζ_0 ≠ 0, (ζ_1/ζ_0, …, ζ_n/ζ_0) a transcendence basis of K/k and z_i ≼ {ζ_0, …, ζ_n} for every i.

Route (T2). Let R = k[z_1T, …, z_rT] ⊆ K[T], a graded domain generated in degree 1 with R_0 = k and Krull dimension n + 1 (its fraction field has transcendence degree n + 1). Graded Noether normalisation over the infinite field k: there are linear forms ζ_0T, …, ζ_nT ∈ R_1 over which R is integral (an algebraic dependence of the generators gives a homogeneous relation; after a generic linear change of the generators, possible as k is infinite, it becomes monic in the last generator up to a constant, and induction on the number of generators applies). Each z_iT then satisfies a homogeneous equation of integral dependence over k[ζ_0T, …, ζ_nT], so z_i ≼ {ζ_0, …, ζ_n} by 5.1(f); the ζ_lT are algebraically independent because R has dimension n + 1, so ζ_0 ≠ 0 and the ζ_l/ζ_0 are algebraically independent, and K = k(z_i/ζ_0) is algebraic over k(ζ_l/ζ_0), by dividing the homogeneous equations by ζ_0^d. (AAC26, AH/ModelsAndBlowups/Dominates.lean, step 70.)

*Needs:* 5.1(f); Mathlib `exists_finite_inj_algHom_of_fg`, `IsTranscendenceBasis`, `Infinite`, `ringKrullDim`.

**(b)** [step 71] Prove: if char k = 0, every model x of K over k has data (ξ, D, l, ζ).

Route (T1). Fix any transcendence basis ξ⁰ with its derivations (1.3(d)) and minors μ⁰_α. The matrix W⁰ has rank n + 1, since x_0 = 1 and the dx_i span Ω_(K/k), so some μ⁰_α ≠ 0; the ratios of the family z = (x_a·μ⁰_α)_(a,α) include the x_a, so they generate K. Apply (a) to z: ζ_0, …, ζ_n in its k-span, ζ_l = Σ l_(l,a,α)·x_a·μ⁰_α, with z ≼ {ζ_l}. Put ξ_i = ζ_i/ζ_0, a transcendence basis, with its derivations D. By 5.2, μ_α = μ⁰_α/J with J = det(D⁰_l(ξ_j)) ≠ 0. With ζ = ζ_0/J, ξ̂_i·ζ = ζ_i/J = Σ l_(i,a,α)·x_a·μ_α, and x_a·μ_α = x_a·μ⁰_α/J ≼ {ζ_l/J} = {ξ̂_lζ} (5.1).

*Needs:* 1.3(d), 5.2, 5.3(a).

### 5.4 Sections with j < m give general type

**(c)** [step 72] Prove: let char k = 0, (ξ, D, l, ζ) be data for x, m > j ≥ 0 integers and s ≠ 0 a section at ((n + 2)m, j). Then K/k is of general type (1.4(e)), with the forms ω_i = s·ξ̂_i·ζ^m·(dξ_1 ∧ ⋯ ∧ dξ_n)^(⊗m), 0 ≤ i ≤ n, of weight m, whose ratios ω_i/ω_0 are the ξ_i.

Route (T1). By 1.3(d), dξ_1 ∧ ⋯ ∧ dξ_n ≠ 0 and dz = Σ_j D_j(z)·dξ_j, so ω_0 ≠ 0. Let O be a valuation ring containing k with valuation v. Choose b with v(x_b) largest and i_0 with v(ξ̂_(i_0)) largest; then u = x/x_b has entries in O and 1/ξ̂_(i_0) ∈ O. Row operations give μ_α = x_b^(n+1)·det(u_(α(s)); D_1u_(α(s)); …; D_nu_(α(s)))_s, and expanding along the first row, this determinant times dξ_1 ∧ ⋯ ∧ dξ_n is Σ_s ±u_(α(s))·du_(α(s_1)) ∧ ⋯ ∧ du_(α(s_n)), s_1 < ⋯ < s_n the other columns. By the identity of the data for i_0, η = (ξ̂_(i_0)·ζ/x_b^(n+2))·dξ_1 ∧ ⋯ ∧ dξ_n = Σ l_(i_0,a,α)·(x_a/x_b)·Σ_s ±u_(α(s))·du_(α(s_1)) ∧ ⋯ ∧ du_(α(s_n)) is regular on O. Then ω_i = c_i·η^(⊗m) with c_i = s·x_b^((n+2)m)·ξ̂_i/ξ̂_(i_0)^m. The section condition at b gives s·x_b^((n+2)m) ∈ ξ̂_(i′)^j·O for some i′, so c_i ∈ (ξ̂_(i′)/ξ̂_(i_0))^j·(ξ̂_i/ξ̂_(i_0))·ξ̂_(i_0)^(j+1−m)·O ⊆ O, as j + 1 ≤ m. So every ω_i is regular on O. (AAC26, AH/ModelsAndBlowups/PluriFormPiTensorProduct.lean, the route of step 72.)

*Needs:* 1.3(d), 1.4(e), 5.2; Mathlib `Matrix.det_succ_row_zero`, `exteriorPower.ιMulti`.

**Checks.**

- K = k(t) with the data of 5.2: H(3m, j) is the polynomials of degree at most j − 3m, so a nonzero section with j < m never exists, as 1.3 requires (k(t)/k is not of general type).
- j < m cannot be relaxed to j ≤ m: under the classical reading of the Remark below, a smooth plane cubic has nonzero sections at (3m, m), while its function field has κ = 0 and is not of general type.

Remark (a classical reading, used in no statement). For a smooth model with Y, L as in 4.5, A = K_Y + (n + 2)L: the x_a·μ_α/x_b^(n+2) times dξ_1 ∧ ⋯ ∧ dξ_n are sections of A generating it, the τ_i = ξ̂_i·ζ are n + 1 sections of A without common zero, s ↦ s·τ_0^j identifies H(E, j) with H⁰(Y, jA − E·L), and for E = (n + 2)m, j = (1 + δ)m this is H⁰(Y, m(K_Y + δA)); in (c), s·τ_0^(m−1)·τ_i ∈ H⁰(Y, mK_Y), as mK_Y = (jA − (n + 2)mL) + (m − j)A. Under this reading: for a smooth plane cubic (n = 1, deg L = 3, K = 0, A = 3L), H(3m, j) ≅ H⁰(3(j − m)L) is nonzero exactly when j ≥ m, so (c) never applies, as 1.4 requires; H(3m, m − 1) = 0 and dim H(3m, m − 1 + i) is 1 for i = 1 and 9(i − 1) for i ≥ 2, within (e)(ii) with C = 9. For a curve of genus 2 embedded by L of degree d, H(3m, j) ≅ H⁰(jK + 3(j − m)L), of degree 2j − 3d(m − j); for j = m − 1 and 2(m − 1) − 3d ≥ 2 the degree is at least the genus, so it is nonzero and (c) applies. For ℙ¹ with L = O(1), A = O(1) and H(3m, j) = H⁰(O(j − 3m)), as computed in 5.2.

### 5.5 The valuative criterion with degree bounds

**(d)** [step 73] Prove: let k ⊆ K be any fields, ξ_1, …, ξ_n ∈ K algebraically independent over k, w ∈ K and j ≥ 0. Then w ≼ ξ̂^j exactly when some monic irreducible Q ∈ k[X_1, …, X_n][t] has Q(ξ, w) = 0 and its coefficient of t^r of total degree at most j·(deg_t Q − r) for every r.

Route (T1). "If": let O ⊇ k be a valuation ring and i_0 with v(ξ̂_(i_0)) largest, so ξ̂_i/ξ̂_(i_0) ∈ O and 1/ξ̂_(i_0) ∈ O. Dividing Q(ξ, w) = 0 by ξ̂_(i_0)^(j·deg Q), every coefficient becomes a polynomial in the ξ_i/ξ̂_(i_0) and 1/ξ̂_(i_0) with coefficients in k, by the degree bounds; so w/ξ̂_(i_0)^j is integral over O, hence lies in O. "Only if": by 5.1(f), w satisfies a monic Q′ ∈ k[ξ][t] whose coefficient of t^(d−l) has total degree at most j·l (a homogeneous polynomial of degree l in the ξ̂_i^j has degree at most jl in ξ); so w is algebraic over k(ξ), and its minimal polynomial μ over k(ξ) has coefficients in k[ξ] (`minpoly.isIntegrallyClosed_eq_field_fractions'`, k[ξ] being integrally closed) and divides Q′ in k[ξ][t]. Give t the weight j and each X_i the weight 1: Q′ has weighted degree j·deg Q′, leading weighted forms multiply in the domain k[X][t], and each factor has weighted degree at least j times its t-degree, so μ has weighted degree j·deg μ, which is the degree bound. μ is irreducible in k[X][t], being monic and irreducible over k(X) (`Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`). No finiteness of K and no hypothesis on k is used.

*Needs:* 5.1(f); Mathlib `minpoly.isIntegrallyClosed_eq_field_fractions'`, `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`, `MvPolynomial.totalDegree`, `UniqueFactorizationMonoid.instIsIntegrallyClosed` (k[X] is a unique factorisation domain), `ValuationSubring`.

**Checks.**

- j = 0, and also n = 0: both sides say that w is algebraic over k (Q has constant coefficients, and w ≼ {1} means w integral over k).
- K = k(t), ξ = t, w = t² + 1: Q = T − (X² + 1) has its coefficient of t^0 of degree 2 ≤ j·1 exactly for j ≥ 2, and indeed t² + 1 ≼ {1, t²} while t² + 1 is not dominated by {1, t}, failing at the place of 1/t.
- K = k(t)(w), w² = t: Q = T² − X has coefficient of t^0 of degree 1 ≤ 2j exactly for j ≥ 1: w ≼ {1, t} but w is not dominated by {1}.

### 5.6 Existence of sections and the count bound

**(e)** [step 74] Let char k = 0, n ≥ 1, x a model and ξ a transcendence basis. Prove:

- (i) for every E ≥ 0 there are j ≥ 0 and a section s ≠ 0 at (E, j);
- (ii) there is an integer C ≥ 0 such that for all E, j, i ≥ 0 with H(E, j) = 0, every family of sections at (E, j + i) linearly independent over k has at most C·i·(j + i + 1)^(n−1) members.

Route. (i) (T1) K is finite over k(ξ), so there is h ∈ k[ξ] ∖ {0} with every h·x_b integral over k[ξ]; put h_E = h^E, so h_E·x_b^E = (h·x_b)^E is integral. Its minimal polynomial over k(ξ) is monic with coefficients in k[ξ] and irreducible in k[ξ][t]; for j at least the largest ratio of a coefficient degree to the corresponding codegree, (d) gives h_E·x_b^E ≼ ξ̂^j for every b, so h_E is a nonzero section at (E, j). (ii) (T2) K is finite separable over k(ξ); take a basis of K over k(ξ) contained in the integral closure of k[ξ], each element of which is dominated by ξ̂^S for one S (by (d)), and its discriminant. Through the coordinates in this basis the count reduces to a count of polynomials in ξ of bounded degree: the development's counting lemma bounds the number of independent sections at (E, j + i), when H(E, j) = 0, by [K : k(ξ)]·i·(j + i + S + 1)^(n−1), and j + i + S + 1 ≤ (S + 1)(j + i + 1) gives C = [K : k(ξ)]·(S + 1)^(n−1). The detailed proof is the development's (AAC26, AH/ModelsAndBlowups/MvPolynomialAeval.lean, with its counting lemma); in the classical reading of 5.4 it is the bound h⁰(D + iA) ≤ Σ_(l=1)^i h⁰(H, (D + lA)|_H) for a general H ∈ |A| when h⁰(D) = 0.

*Needs:* 5.2, 5.5(d); Mathlib `Algebra.discr`, `Algebra.IsSeparable`, `IsIntegralClosure`, `Module.finrank`, `minpoly.isIntegrallyClosed_eq_field_fractions'`.

**Checks.**

- K = k(t), x = (1, t), ξ = t (n = 1): H(E, J) has dimension max(0, J − E + 1) (5.2), so H(E, j) = 0 means j < E and then dim H(E, j + i) = max(0, j + i − E + 1) ≤ i; (ii) holds with C = 1, and (i) with j = E and s = 1.
- (ii) with i = 0 says that H(E, j) = 0 admits no independent sections, consistently.

### Examples

- The data and sections of the model (1, t) of k(t) (5.2, 5.6) and the criterion (d) for t² + 1 and √t (5.5).
- The plane cubic and the genus-2 curve under the classical reading (5.4).

### Dependencies

Layer 1 (Kähler differentials, general type), Layer 2 (models); Mathlib (valuation subrings, integral closure, minimal polynomials, Gauss's lemma, discriminants).

## Layer 6: The branched cover

This layer is §6 of the family. A function field of transcendence degree n over k ⊆ ℂ is presented as a finite cover of ℂ^n branched along a hypersurface; the complex points of the cover carry the frame of a model, and domination at valuation rings is compared with bounds on these points.

### 6.1 Branched-cover data

Define branched-cover data Z = (P, Δ) in n variables: P ∈ ℂ[ξ_1, …, ξ_n][t] monic in t of positive degree and Δ ∈ ℂ[ξ] ∖ {0} with Δ = a·P + b·∂_tP for some a, b ∈ ℂ[ξ][t]. Its points are Z.pts = {(ξ, t) ∈ ℂ^n × ℂ : P(ξ, t) = 0, Δ(ξ) ≠ 0}. A branch is (U, τ) with U ⊆ ℂ^n open and τ holomorphic on U with (ξ, τ(ξ)) ∈ Z.pts for ξ ∈ U. For a ∈ ℕ, ρ_a(ξ) = (|Δ(ξ)|/(2 + |ξ|²)^a)^a. For S = (S_1, …, S_N) ∈ ℂ[ξ][t]^N and e ≥ 0, (S/Δ^e)(p) = (S_i(ξ, t)/Δ(ξ)^e)_i for p = (ξ, t) ∈ Z.pts. (AAC26, AH/HyperbolicCones/EqnRoot.lean, branched-cover data, points, branches and the radii ρ_a.)

- At a point p = (ξ, t) of Z.pts, ∂_tP(p) ≠ 0, since Δ(ξ) = b(p)·∂_tP(p) ≠ 0: the roots of P(ξ, ·) are simple.
- p ↦ (S/Δ^e)(p) is a ring homomorphism from ℂ[ξ][t][1/Δ] to functions on Z.pts, vanishing on P.

**Checks.**

- n = 0: Δ is a nonzero constant, Z.pts is the set of roots of P (all simple) and branches are points.
- n = 1, P = t² − ξ: ∂_tP = 2t and 4ξ = −4·P + 2t·∂_tP, so Δ = 4ξ works; Z.pts = {(ξ, t) : t² = ξ ≠ 0}, and the branch through (1, 1) is a square root near 1.

### 6.2 Branches

**(a)** [step 23] For all Z, N, e and S ∈ ℂ[ξ][t]^N, prove:

- (i) Z.pts ≠ ∅;
- (ii) if (U, τ) is a branch and p = (ξ_0, τ(ξ_0)) with ξ_0 ∈ U, then every (ξ, t) ∈ Z.pts near p has t = τ(ξ);
- (iii) for all large a ∈ ℕ and every p = (ξ_0, t_0) ∈ Z.pts: ρ_a(ξ_0) ≤ 1, |t_0| ≤ (2 + |ξ_0|²)^a, and there is a branch τ on B(ξ_0, ρ_a(ξ_0)) with τ(ξ_0) = t_0 such that |Δ(ξ_0)| ≤ 2|Δ(ξ)| and ‖(S/Δ^e)(ξ, τ(ξ)) − (S/Δ^e)(p)‖_∞ ≤ 1/2 for ξ in it.

Route. (i) (T1) A nonzero polynomial over ℂ has a non-root (Mathlib `MvPolynomial.funext`), and P(ξ, ·) is monic of positive degree, so it has a root (`Complex.isAlgClosed`). (ii) (T1) ∂_tP(p) ≠ 0 (6.1), so by the holomorphic implicit function theorem the zero set of P near p is the graph of a holomorphic function, which agrees with τ near ξ_0. (iii) (T2) The roots of P(ξ_0, ·) are at most 1 plus the largest coefficient, a polynomial bound in |ξ_0| (Cauchy's bound); at a root, |∂_tP(p)| ≥ |Δ(ξ_0)|/|b(p)| with |b(p)| polynomially bounded. A quantitative implicit function theorem in one variable t (Rouché's theorem on a circle of radius comparable to |∂_tP(p)|/(polynomial bound of ∂_t²P)) gives the branch on a polydisc whose radius is a polynomial in |Δ(ξ_0)| and (2 + |ξ_0|²)⁻¹; ρ_a is below it for a large. The bounds on Δ and S/Δ^e follow from polynomial bounds on their derivatives on the polydisc. The detailed estimates are the development's (AAC26, AH/HyperbolicCones/EqnRoot.lean, step 23).

**(b)** [step 24] Prove: for every Z there are a pseudoconvex Ω ⊆ ℂ × ℂ^n (3.3(d)), a holomorphic r : Ω → ℂ and a ∈ ℕ with (ξ, r(s, ξ)) ∈ Z.pts and |s − r(s, ξ)| ≤ 1 for (s, ξ) ∈ Ω, and with (s, ξ) ∈ Ω and r(s, ξ) = t whenever (ξ, t) ∈ Z.pts and |s − t|² < ρ_a(ξ).

Route (T2). For a large, distinct roots of P(ξ, ·) with Δ(ξ) ≠ 0 are more than 2ρ_a(ξ)^(1/2) apart (root separation: ∏_(t′≠t)|t − t′| = |∂_tP(ξ, t)| ≥ |Δ(ξ)|/|b|, the other factors being polynomially bounded) and ρ_a ≤ 1. Let Ω be the set of (s, ξ) with Δ(ξ) ≠ 0 and |s − t|² < ρ_a(ξ) for a root t of P(ξ, ·), and r(s, ξ) that root: it is unique, and r agrees locally with branches, so it is holomorphic. With ψ = −log ρ_a = −a·log|Δ| + a²·log(2 + |ξ|²), plurisubharmonic where Δ ≠ 0 (−log|Δ| has vanishing Levi form there), the function ψ − log(1 − |s − r(s, ξ)|²·e^ψ) + |s|² + |ξ|² is smooth on Ω, has nonnegative Levi form (−log(1 − u) is convex increasing and u = e^(log|s − r|² + ψ) is plurisubharmonic) and is an exhaustion of Ω (it tends to +∞ as Δ → 0, at the boundary of the discs and at infinity). (AAC26, AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean, the implication giving step 24.)

*Needs:* 3.3(d), 6.1; Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_re_eq_zero`; Mathlib `HasStrictFDerivAt.implicitFunction`, `Complex.isAlgClosed`, `MvPolynomial.funext`.

**Checks.**

- n = 0: Z.pts is a finite set of simple roots, ρ_a is a constant tending to 0, Ω is a union of small discs around the roots, and r is the root in each disc.
- In (a)(iii), for P = t² − ξ and Δ = 4ξ (n = 1), the branch through (ξ_0, t_0) exists on the disc of radius |ξ_0| around ξ_0 and on no larger one, and ρ_a(ξ_0) = |4ξ_0|^a·(2 + |ξ_0|²)^(−a²) is below |ξ_0| for every a ≥ 2.

### 6.3 Presentations of a function field

Let k have ι and K/k a transcendence basis ξ, with k[ξ] identified with k[X_1, …, X_n]. Define a presentation of K over k(ξ) as (t, P, Δ): t ∈ K, P ∈ k[X][t] monic of positive degree and Δ ∈ k[X] ∖ {0} with Δ = a·P + b·∂_tP for some a, b ∈ k[X][t], such that the S ∈ k[X][t] with S(ξ, t) = 0 are the multiples of P, and every element of K is S(ξ, t)/h(ξ) for some S ∈ k[X][t] and h ∈ k[X] ∖ {0}. Its branched cover is (P^ι, Δ^ι), branched-cover data in n variables. (AAC26, AH/ModelsAndBlowups/Dominates.lean, presentations.)

- P is the minimal polynomial of t over k(ξ), and K = k(ξ)(t).
- For F ∈ k[X][t] with deg_t F < deg P, F(ξ, t) = 0 only if F = 0.
- Every element of k[ξ, t][1/Δ(ξ)] has a value at each point of Z.pts (6.1), and so has every element of K whose denominator h divides a power of Δ.

**(c)** [step 75] Prove: let K be finitely generated over k, ξ a separating transcendence basis (any transcendence basis when char k = 0), and u_1, …, u_q ∈ K. There are a presentation (t, P, Δ) of K over k(ξ) and S_i ∈ k[X][t] with S_i(ξ, t) = Δ(ξ)·u_i.

Route (T1). K is finite separable over k(ξ); take a primitive element (`Field.exists_primitive_element`) and multiply it by an element of k[ξ] to make it integral over k[ξ]: t. Its minimal polynomial P over k(ξ) has coefficients in k[ξ] (`minpoly.isIntegrallyClosed_eq_field_fractions'`). If S(ξ, t) = 0, division by the monic P in k[X][t] leaves a remainder of t-degree < deg P vanishing at t, hence 0. Every element of K = k(ξ)[t] is a k(ξ)-combination of powers of t; clear denominators. P is separable, so a′P + b′·∂_tP = 1 in k(ξ)[t]; clearing denominators gives D ∈ k[X] ∖ {0} in the ideal (P, ∂_tP) of k[X][t]. Write u_i = S′_i(ξ, t)/h_i(ξ) and put Δ = D·∏_i h_i, still in the ideal; S_i = D·∏_(l≠i) h_l·S′_i.

*Needs:* Mathlib `Field.exists_primitive_element`, `minpoly.isIntegrallyClosed_eq_field_fractions'`, `Polynomial.Separable`, `Polynomial.modByMonic`, `IsTranscendenceBasis`.

**(d)** [step 76] Prove: let (t, P, Δ) be a presentation with branched cover Z, D a k-derivation of K with D(ξ_i) = δ_ij for a fixed j, s ∈ K and S, S′ ∈ k[X][t] with S(ξ, t) = Δ(ξ)·s and S′(ξ, t) = Δ(ξ)·D(s). Along every branch (U, τ), ∂/∂ξ_j[S^ι(ξ, τ(ξ))/Δ^ι(ξ)] = S′^ι(ξ, τ(ξ))/Δ^ι(ξ) on U.

Route (T1). Differentiating P(ξ, t) = 0 gives D(t) = −(∂_(ξ_j)P/∂_tP)(ξ, t) in K, and differentiating P^ι(ξ, τ(ξ)) = 0 gives the same expression for ∂_jτ. So D(s) and ∂_j[S^ι(ξ, τ)/Δ^ι] are the same rational expression in (ξ, t), with denominator a power of Δ·∂_tP; after multiplication by a power of b·∂_tP ≡ Δ (mod P), the identity S′(ξ, t)/Δ(ξ) = D(s) becomes a polynomial congruence modulo P (6.3: the relations of t are the multiples of P), which holds on Z.pts.

*Needs:* 6.1, 6.3; Mathlib `Derivation`, `Polynomial.derivative`, `MvPolynomial.pderiv`, `HasFDerivAt`.

**Checks.**

- K = k(ξ)(w) with w² = ξ (n = 1): t = w, P = t² − X, Δ = 4X is a presentation (6.1, Checks); for D = d/dξ and s = t, D(t) = 1/(2t) = t/(2ξ), so S = 4X·t and S′ = 2t, and along the branch τ = √ξ, ∂_ξ[4ξτ/(4ξ)] = 1/(2√ξ) = 2τ/(4ξ).

### 6.4 Domination and complex points

In (e) and (g), (t, P, Δ) is a presentation of K over k(ξ) and Z its branched cover.

**(e)** [step 77] Prove: if F, G_1, …, G_r ∈ k[X][t] and F(ξ, t) ≼ {G_1(ξ, t), …, G_r(ξ, t)}, there is B with |F^ι(p)|² ≤ B·Σ_j |G_j^ι(p)|² on Z.pts.

Route (T1). By 5.1(f), F(ξ, t)^d + Σ_l c_l(G(ξ, t))·F(ξ, t)^(d−l) = 0 with c_l ∈ k[Y] homogeneous of degree l. The polynomial F^d + Σ_l c_l(G)·F^(d−l) ∈ k[X][t] vanishes at (ξ, t), so it is a multiple of P, and its image under ι vanishes on Z.pts. At p ∈ Z.pts, with x = |F^ι(p)| and γ = max_j |G_j^ι(p)|, x^d ≤ Σ_l C_l·γ^l·x^(d−l) with constants C_l from the coefficients of the c_l, so x ≤ 2·max_l (d·C_l)^(1/l)·γ.

**(f)** [step 78] Prove: let A be a domain finitely generated over k, h ∈ A ∖ {0}, a_1, …, a_q ∈ A and z : A → ℂ a ring homomorphism extending ι. For every ε > 0 there is a ring homomorphism z′ : A → ℂ extending ι with z′(h) ≠ 0 and |z′(a_i) − z(a_i)| < ε for every i.

Route (T2). k is infinite (char 0), so by Noether normalisation (`exists_finite_inj_algHom_of_fg`) A is finite over a polynomial ring k[y_1, …, y_d]. Choose a ∈ A, a k-combination of the a_i and of generators of A, that takes distinct values at the finitely many points of A over z(y) (a finite morphism has finite fibres); its minimal polynomial q_a over k(y) has coefficients in k[y], and the points of k[y][a] ≅ k[y][T]/(q_a) over u ∈ ℂ^d correspond to the roots of q_a^ι(u, ·), each lifting to a point of A (lying over, `Ideal.exists_ideal_over_maximal_of_isIntegral`). Let N(h) ∈ k[y] ∖ {0} be the norm of h; a point z″ with z″(h) = 0 has N(h)^ι(z″(y)) = 0. Choose u_m → z(y) with N(h)^ι(u_m) ≠ 0 (the complement of a hypersurface of ℂ^d is dense), roots θ_m of q_a^ι(u_m, ·) with θ_m → z(a) (continuity of the roots of a monic polynomial in its coefficients), and points z_m over (u_m, θ_m). The values of z_m on A are bounded (the generators are integral over k[y]), so a subsequence converges to a point z″ over z(y) with z″(a) = z(a); since a separates the points over z(y), z″ = z. (AAC26, AH/ModelsAndBlowups/Dominates.lean, step 78.)

**(g)** [step 79] Prove: let c_1, …, c_q ∈ ℂ be linearly independent over ι(k) and F_1, …, F_q, G_1, …, G_r ∈ k[X][t] with r ≥ 1. If |Σ_a c_a·F_a^ι(p)|² ≤ B·Σ_j |G_j^ι(p)|² on Z.pts for some B, then F_a(ξ, t) ≼ {G_1(ξ, t), …, G_r(ξ, t)} for every a.

Route (T1). Suppose some F_a(ξ, t) is not dominated, at a valuation ring O ⊇ k, and choose a_0 with v(F_(a_0)(ξ, t)) largest; then f_a = F_a/F_(a_0) ∈ O, g_j = G_j/F_(a_0) lies in the maximal ideal of O for every j (evaluations at (ξ, t) understood). Choose l_0 with v(ξ̂_(l_0)) largest; t ≼ ξ̂^e for some e by 5.5(d) (P is monic with bounded coefficient degrees), so A = k[ξ_l/ξ̂_(l_0), 1/ξ̂_(l_0), t/ξ̂_(l_0)^e, f_a, g_j] ⊆ O is a finitely generated domain and 𝔭 = A ∩ 𝔪_O is prime. In ℂ ⊗_k (A/𝔭), which is reduced in characteristic 0, the element Σ_a c_a ⊗ f_a is nonzero because the c_a are independent over k and f_(a_0) = 1; by the Nullstellensatz some ring homomorphism z : A/𝔭 → ℂ extending ι has Σ_a c_a·z(f_a) ≠ 0, while z(g_j) = 0. Apply (f) to A, z and the element h ∈ A ∖ {0} formed by 1/ξ̂_(l_0), Δ(ξ)/ξ̂_(l_0)^(deg Δ) and F_(a_0)(ξ, t)/ξ̂_(l_0)^N: the approximating z′ give points p ∈ Z.pts (ξ = z′(ξ_l/ξ̂_(l_0))/z′(1/ξ̂_(l_0)), and so on) with F_(a_0)^ι(p) ≠ 0, at which |Σ_a c_a·z′(f_a)|² ≤ B·Σ_j |z′(g_j)|², the bound divided by |F_(a_0)^ι(p)|². As ε → 0 the left side tends to a positive number and the right side to 0, a contradiction.

*Needs:* 5.1(f), 5.5(d), 6.3, 6.4(f); Mathlib `ValuationSubring`, `Ideal.IsPrime`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (the Nullstellensatz), `Algebra.TensorProduct`, `exists_finite_inj_algHom_of_fg`, `Ideal.exists_ideal_over_maximal_of_isIntegral`.

**Checks.**

- (g) needs r ≥ 1: for r = 0 and F_1 = P the hypothesis holds (both sides vanish) but nothing is dominated by the empty family.
- (g) needs independence over ι(k): with q = 2, c = (1, −1) and F_1 = F_2 = 1, the left side vanishes and the hypothesis holds for every G, but 1 is not dominated by {G} for G = ξ_1 (n = 1, K = k(ξ)), failing at the valuation ring of ξ_1.
- (e) for F = ξ_1, G = (1, ξ_1): F ≼ {1, ξ_1} and indeed |ξ_1|² ≤ 1 + |ξ_1|².

### 6.5 Framed maps

Let C be a cone of dimension n in ℂ^(M+1) and Z branched-cover data in n variables. Define a framed map from Z to C as e ≥ 0, polynomials U_(a,i) ∈ ℂ[ξ][t] (0 ≤ a ≤ n, 0 ≤ i ≤ M) and numbers l_(i,α) ∈ ℂ (0 ≤ i ≤ M, α : {0, …, n} → {0, …, M}) such that, with u_a = U_a/Δ^e on Z.pts and u = u_0: U_(0,0) = Δ^e (so u(p)_0 = 1); (u_0(p), …, u_n(p)) is a frame through u(p) for every p ∈ Z.pts; along every branch, ∂/∂ξ_j[u(ξ, τ(ξ))] = u_j(ξ, τ(ξ)) for 1 ≤ j ≤ n; and for some B, |u|²·Gram(u_0, …, u_n) ≤ B·|P_l|²·(1 + |ξ|²) and |P_l|²·(1 + |ξ|²) ≤ B·|u|²·Gram(u_0, …, u_n) on Z.pts, where P_l(p) = Σ_i Σ_α l_(i,α)·u(p)_i·minor_α(u_0(p), …, u_n(p)). If Z is the branched cover of a presentation (t, P, Δ), the framed map is adapted to x = (x_0, …, x_M) ∈ K^(M+1) and (t, P, Δ) if e = 1 and U_(0,i) = S_i^ι with S_i ∈ k[X][t], S_i(ξ, t) = Δ(ξ)·x_i, for every i; then u(p) is the value of x at p. (AAC26, AH/HyperbolicCones/Brody.lean, framed polynomial maps from the cover to a cone; AH/ModelsAndBlowups/Dominates.lean, adapted framed maps.)

- By 4.2, |u|²·Gram(u_0, …, u_n) = ((n + 1)!)⁻¹·Σ_(i,α) |u_i·minor_α(u_0, …, u_n)|², so the comparison says that one combination P_l of these products is as large as all of them, up to the weight 1 + |ξ|².

**(h)** [step 80] Prove: let x be a model of K over k, C a cone of dimension n in ℂ^(M+1) with the points of 4.7(g), (ξ, D, l, ζ) data for x (5.2) and h ∈ k[X_0, …, X_M] with h(x) ≠ 0. There are a presentation (t, P, Δ) of K over k(ξ), with branched cover Z, and a framed map u from Z to C, adapted to x and (t, P, Δ), with h^ι(u(p)) ≠ 0 for every p ∈ Z.pts.

Route (T1). By (c), take a presentation representing the elements x_i, D_j(x_i), 1/h(x) and 1/ζ, and let S_i, S′_(j,i) ∈ k[X][t] give Δ·x_i and Δ·D_j(x_i), with S_0 = Δ. Put e = 1, U_(0,i) = S_i^ι, U_(j,i) = (S′_(j,i))^ι and l_(i,α) = ι(l_(0,i,α)). At p ∈ Z.pts the values x(p), D_jx(p), h(x)(p) and ζ(p) are defined, and h(x)(p)·(1/h(x))(p) = 1, ζ(p)·(1/ζ)(p) = 1 (6.3), so h^ι(u(p)) ≠ 0 and ζ(p) ≠ 0. u(p) ∈ pts: x_0(p) = 1 and G^ι(x(p)) = G(x)(p) = 0 for homogeneous G with G(x) = 0. Tangency: ∇G(x)·D_jx = D_j(G(x)) = 0 in K, so ∇G^ι(u(p))·u_j(p) = 0 for those G, which is tangency to C by 4.3(b)(vii). Independence: evaluating the identity of the data for i = 0 at p gives Σ l_(0,a,α)·x_a(p)·μ_α(p) = ζ(p) ≠ 0, so some minor μ_α(p) of (u_0(p), …, u_n(p)) is nonzero. The derivative condition is (d) for s = x_i. The comparison: P_l(p) = ζ(p) by the identity for i = 0; by (e), applied after multiplying by a power of Δ, the domination x_a·μ_α ≼ {ξ̂_0ζ, …, ξ̂_nζ} gives |x_a(p)·μ_α(p)|² ≤ B·Σ_i |ξ̂_i(p)·ζ(p)|² = B·|ζ(p)|²·(1 + |ξ|²); conversely ξ̂_i·ζ = Σ l_(i,a,α)·x_a·μ_α gives |ζ(p)|²·(1 + |ξ|²) ≤ B′·Σ |x_a(p)·μ_α(p)|². With the first bullet of this section, |u|²·Gram ≍ |ζ(p)|²·(1 + |ξ|²) = |P_l(p)|²·(1 + |ξ|²). (AAC26, AH/ModelsAndBlowups/Dominates.lean, step 80; the development derives it from steps 18, 23 and 75–77.)

*Needs:* 4.2, 4.3(b)(vii), 4.7(g), 5.2, 6.3(c), (d), 6.4(e).

**(i)** [step 82] Prove: let u be a framed map from Z to a cone C, adapted to x and (t, P, Δ), E, j ≥ 0, and S_1, …, S_q ∈ ℂ[ξ][t] linearly independent over ℂ with deg_t S_i < deg_t P and |S_i(p)|²·|u(p)|^(2E) ≤ B_i·(1 + |ξ|²)^j on Z.pts for some B_i. Then some q elements of K, linearly independent over k, are sections at (E, j) (5.2, for the tuple x and ξ).

Route (T1). Write S_i = Σ_a c_a·F_(i,a)^ι with c_1, …, c_p a basis of the ι(k)-span of the coefficients of the S_i and F_(i,a) ∈ k[X][t] of t-degree < deg P. As |u|² ≥ |x_b(p)|² with x_b = S_b(ξ, t)/Δ(ξ), and (1 + |ξ|²)^j ≤ (n + 1)^j·Σ_l |ξ̂_l|^(2j), the hypothesis gives bounds of the form of (g) for the F_(i,a)·S_b^E against the Δ^E·ξ̂_l^j, so (g) makes every F_(i,a)(ξ, t) a section at (E, j). The k-span of the F_(i,a) has dimension at least q, as their ℂ-span contains the S_i, and F ↦ F(ξ, t) is injective on t-degrees < deg P (6.3). (AAC26, AH/ModelsAndBlowups/MvPolynomial2.lean, the top level of step 82.)

*Needs:* 5.2, 6.3, 6.4(g), 6.5.

**Checks.**

- n = 0: Z.pts is the set of roots of P, the derivative condition is empty, and (i) compares bounds at finitely many points: every S_i satisfies the hypothesis, and (i) says that the q independent S_i give q independent elements of K that are sections at (E, j) for every j, which holds because n = 0 makes every element of K algebraic, hence dominated by ξ̂^0 = {1}.

### Examples

- The presentation of k(ξ)(√ξ) with Δ = 4ξ and its derivative check (6.3); the branched cover with n = 0 (6.1).
- K = k(ξ) with the model (1, ξ), the data of 5.2 and the cone ℂ²: the presentation (ξ, T − X, 1) has Z.pts = {(ξ, ξ)}, and u(p) = (1, ξ), u_1(p) = (0, 1), l the data's l for i = 0 is a framed map adapted to the model, with Gram(u_0, u_1) = (1 + |ξ|²) − |ξ|² = 1, |u|²·Gram = 1 + |ξ|² and P_l = det((1, ξ), (0, 1)) = 1 = ζ, so the comparison holds with B = 1.

### Dependencies

Layers 2, 4 and 5; Mathlib (primitive elements, minimal polynomials, Noether normalisation, the Nullstellensatz, implicit function theorem); Tau Ceti (Levi form).

## Downstream consumers

- EntireCurvesAndGeneralTypePartII (§§7–11: supersolutions, extremal discs, the supersolution bound) is planned to use Layers 3 and 4 throughout, in particular §3(a), §3(b), §3(c)(iii), §4(a), §4(b)(i), §4(b)(iv) and §4(d).
- EntireCurvesAndGeneralTypePartIII (§§12–16: plurisubharmonic functions in disc and viscosity form, L² estimates, functions on the branched cover) is planned to use §3(a)(i)–(iii), §3(b)(i), §3(c)(ii), §3(d), §4(b)(ii)–(iii), §4(f), §6(a)(i), §6(a)(iii) and §6(b).
- EntireCurvesAndGeneralTypePartIV (§§17–21: the reparametrisation lemma, the transport of derivative bounds, the envelope condition from sections, the weight at the threshold, and the two theorems) is planned to use §1(b), §1(c), §1(e), §2(d), §3(a)(ii), §3(c)(i), §3(c)(iii), §4(a), §4(b), §4(c), §4(g), Layer 5 with §5(b), and §6(a)(i), §6(a)(iii), §6(e), §6(h), §6(i). Its §21 proves the family's two theorems in the terms of 1.1, 1.2 and 1.4: if S(V) has no entire curve, or is hyperbolic modulo the zero set of a homogeneous G ∉ I, then k(V)/k is of general type.
- EffectiveBombieriLangAndLangVojta and its Parts II–IV are planned to use §1(a)–(e), the divisorial valuation rings of §1(i), the comparison §1(h) with the smooth models of §2(d), and the two theorems through EntireCurvesAndGeneralTypePartIV §21.
- A roadmap on Kobayashi hyperbolicity of complex spaces would identify its pseudo-distance, lifted to cones, with §1(c); any roadmap needing the Kodaira dimension of a function field uses §1(f)–(h).

## Scope and ownership

This roadmap owns:

- projective varieties given by homogeneous prime ideals with their function fields and complex cones, sets without entire curves, chains of holomorphic discs with the chain pseudo-distance and hyperbolicity modulo a set, pluricanonical forms regular at valuation rings, general type, the Kodaira dimension of a field extension and its comparison with smooth proper models, and divisorial valuation rings (Layer 1);
- models of a function field, the schemes that realise them, the behaviour of models under blow-ups and the existence of smooth models in characteristic 0 (Layer 2);
- the disc formulas in the normalisation of the Conventions, the polydisc sub-mean inequality, normal families in eventual form and pseudoconvex open sets of ℂ^n (Layer 3);
- smooth cones with their tangent spaces, frames, curvature fields, the forms ω_(δ,φ), the Jensen identity, uniform charts, invariant extensions and the cone of a smooth model, together with the Gram inequality of 4.2 (Layer 4);
- domination at valuation rings with its homogeneous integral form, data and sections of a model, the valuative criterion with degree bounds, and the existence and count of sections (Layer 5);
- branched-cover data, presentations of a function field, framed maps and the comparison between domination and bounds on complex points (Layer 6).

Already in the library, with the clause labels that Parts II–IV cite:

- §3(a): (i) the Levi form is a Hermitian form whose matrix in a basis is the matrix of mixed Wirtinger derivatives, `TauCeti.toMatrix₂_leviForm`; (ii) its invariance under holomorphic maps, `TauCeti.leviForm_comp_apply`, which needs g only complex C² at y, so no completeness of the target and no analyticity; (iii) its composition with a function of one real variable, `TauCeti.leviForm_scalar_comp_apply`, written with the complex-linear extension of Df, which is 2∂f, hence the factor 1/4 there; (iv) the Levi form of the squared norm is the inner product, `TauCeti.leviForm_norm_sq`, and ∂(|·|²)(y)(v) = ⟪y, v⟫ by the computation of 4.2. Their definitions are `TauCeti.leviForm`, `TauCeti.wirtingerDeriv` and `TauCeti.conjWirtingerDeriv`.
- §3(c)(i): a function holomorphic on an open subset of ℂ^n is analytic there, `DifferentiableOn.analyticOnNhd_of_finiteDimensional` (consumed in ComplexKahlerGeometry §3.1).
- §4(a), the clauses of step 18 other than those stated in 4.2: k!·Gram(B) = Σ_α |minor_α(B)|², `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` with unit weights (its matrix A·Aᴴ is the transpose of Mathlib's Gram matrix, with the same determinant); Gram(B) ≥ 0 and Gram(B) > 0 exactly for independent B, `Matrix.posSemidef_gram` and `Matrix.det_gram_ne_zero_iff_linearIndependent`; Gram(MB) = |det M|²·Gram(B), `Matrix.det_gram_sum_smul`; 0 ≤ FS(y; V), `TauCeti.re_fubiniStudyHermitian_apply_self_nonneg`; FS(cy; cV + ay) = FS(y; V) for c ≠ 0, `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul` with `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul`.
- Montel's theorem on open subsets of proper complex normed spaces, including ℂ^n, is `TauCeti.montel`; 3.2(c)(iii) is its eventual form. ComplexComparisonPartII C1.6 states the several-variable Montel theorem as `montelTheorem`; the pinned `TauCeti.montel` already holds on ℂ^n.

Stated elsewhere and used here, not restated:

- ResolutionOfSingularitiesCharacteristicZero §7.5 (strong resolution by blow-ups in closed regular centres) and §7.8 (smoothness of the resolution over a field of characteristic 0), in 2.4(d).
- StableReduction §4.1 (blow-ups as Tau Ceti's blow-ups along ideal sheaves), in 2.3(c) and 2.4(d).
- ComplexHessianEquations §7.1 (the Green representation and Jensen's formula on a disc), in 3.1(b)(i).
- EllipticSurfacesAndUniruledness §0.1 (`canonicalSheaf`, `canonicalPower`), in 1.5(h).
- SchemeAndStackFoundations §0.6 (reflexive extension across closed sets of depth at least two), in 1.5(h).

Not in this roadmap:

- the proofs of the family's two theorems and everything named in Downstream consumers for Parts II–IV;
- the general Kobayashi theory of complex spaces; §1(c) is its lift to cones of subsets of ℂ^N;
- the logarithmic variant of the development (AAC26, AH/LogGeneralType/IsLogGeneralType.lean), which is not restated;
- the equivalence of general type with general type at divisorial valuation rings for finitely generated K in characteristic 0, which EffectiveBombieriLangAndLangVojta is planned to state; the Remark of 1.4 gives its route from 1.5(h) and 2.4(d).

Boundaries with neighbours:

- *Kodaira dimension.* HilbertModularSurfaces (Conventions and its Layer 6) uses the Kodaira dimension of a surface with −1 for −∞, and LogPluricanonicalForms and EllipticSurfacesAndUniruledness exclude a general Kodaira-dimension function from their scope; κ here is a function of a field extension, compared with the classical one by 1.5(h).
- *Log general type.* MinimalModelProgramDictionary §3.4 defines log general type over a base by the birationality of the map to the Proj of a log canonical ring assumed finitely generated; for a smooth projective variety over a field of characteristic 0 with empty boundary and finitely generated canonical ring it agrees with general type here (Remark of 1.5).
- *Pluriform sections over ℂ.* LogPluricanonicalForms §2.1 compares logarithmic pluriform sections with rational pluriforms; its empty-boundary case over ℂ is the complex case of 1.5(h), which holds over every field.
- *Fubini–Study and Ricci forms.* ComplexKahlerGeometry §7.2's Fubini–Study form (with 1/(2π)) and ComplexHessianEquations §6.1's Ricci form enter only the classical reading of 4.5; FS here has neither 1/π nor 1/(2π).
- *Valuative criteria.* IntegralClosureOfIdealsAndReductions excludes the valuative criterion of integral closure from its scope; 5.1(f) and 5.5(d) are the forms needed here, for domination at all valuation rings containing k.
- *Plurisubharmonicity.* Plurisubharmonic functions without smoothness are defined in EntireCurvesAndGeneralTypePartIII; the pseudoconvexity of 3.3 uses smooth exhaustions only.

## Exact supplier contracts

### From Mathlib

- Fields and transcendence: `IsTranscendenceBasis`, `AlgebraicIndependent`, `exists_isTranscendenceBasis'` (`Mathlib/RingTheory/AlgebraicIndependent/TranscendenceBasis.lean`); `IntermediateField.adjoin`; `Algebra.IsSeparable`; `Field.exists_primitive_element` (`Mathlib/FieldTheory/PrimitiveElement.lean`); `Polynomial.Separable` (`Mathlib/FieldTheory/Separable.lean`); `minpoly.isIntegrallyClosed_eq_field_fractions'` (`Mathlib/FieldTheory/Minpoly/IsIntegrallyClosed.lean`); `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map` (`Mathlib/RingTheory/Polynomial/GaussLemma.lean`); `UniqueFactorizationMonoid.instIsIntegrallyClosed`; `exists_finite_inj_algHom_of_fg` (`Mathlib/RingTheory/NoetherNormalization.lean`); `Ideal.exists_ideal_over_maximal_of_isIntegral`; `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (`Mathlib/RingTheory/Nullstellensatz.lean`); `Algebra.FiniteType.isNoetherianRing`; used in Layers 1, 5 and 6.
- Differentials: `KaehlerDifferential`, `KaehlerDifferential.D`, `KaehlerDifferential.linearMapEquivDerivation` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `KaehlerDifferential.mvPolynomialBasis` (`Mathlib/RingTheory/Kaehler/Polynomial.lean`), `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` and `KaehlerDifferential.isLocalizedModule_map` (`Mathlib/RingTheory/Etale/Kaehler.lean`), `Algebra.FormallyEtale.of_isSeparable` (`Mathlib/RingTheory/Etale/Field.lean`), `Algebra.FormallyEtale.of_isLocalization`; `exteriorPower`, `exteriorPower.ιMulti`, `TensorPower`, `TensorPower.mulEquiv`, `PiTensorProduct.tprod`; used in 1.3, 1.5 and 5.4.
- Valuations: `ValuationSubring`, `ValuationSubring.valuation`, `iInf_valuationSubring_superset` (`Mathlib/RingTheory/Valuation/LocalSubring.lean`: the integral closure of a subset is the intersection of the valuation subrings containing it); used in 1.3, 5.1, 5.5.
- Schemes: `AlgebraicGeometry.Proj`, `AlgebraicGeometry.Proj.awayι`, `AlgebraicGeometry.Proj.iSup_basicOpen_eq_top`, `AlgebraicGeometry.Proj.awayι_preimage_basicOpen` (`Mathlib/AlgebraicGeometry/ProjectiveSpectrum/Basic.lean`), properness of `AlgebraicGeometry.Proj.toSpecZero` for finitely generated graded algebras (`Mathlib/AlgebraicGeometry/ProjectiveSpectrum/Proper.lean`); `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (`Mathlib/AlgebraicGeometry/ValuativeCriterion.lean`); `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`); `AlgebraicGeometry.HasRingHomProperty.Spec_iff`, `RingHom.smooth_algebraMap`; `Algebra.Smooth` with `Algebra.Smooth.baseChange` (`Mathlib/RingTheory/Smooth/Basic.lean`); used in Layers 1, 2 and 4.7.
- Analysis: `Real.circleAverage` (`Mathlib/MeasureTheory/Integral/CircleAverage.lean`); `DiffContOnCl.circleAverage` (`Mathlib/Analysis/Complex/MeanValue.lean`); `integral_comp_polarCoord_symm` (`Mathlib/Analysis/SpecialFunctions/PolarCoord.lean`); `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`; `CompactExhaustion`; `TendstoLocallyUniformlyOn`; `HasStrictFDerivAt.implicitFunction` (`Mathlib/Analysis/Calculus/Implicit.lean`); `HasStrictFDerivAt.toOpenPartialHomeomorph`; `ContDiffBump`; `lebesgue_number_lemma_of_metric`; `Complex.isAlgClosed`; `MvPolynomial.funext`; `Real.geom_mean_le_arith_mean_weighted`; used in Layers 3, 4 and 6.
- Matrices and polynomials: `Matrix.gram`, `Matrix.posSemidef_gram`, `Matrix.det_gram_ne_zero_iff_linearIndependent` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`); `Matrix.PosSemidef`; `Matrix.det_succ_row_zero`; `MvPolynomial.pderiv`, `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv` (`Mathlib/RingTheory/MvPolynomial/EulerIdentity.lean`), `MvPolynomial.homogeneousComponent`, `MvPolynomial.totalDegree`; used in Layers 1, 4, 5 and 6.

### From Tau Ceti

- `TauCeti.leviForm` with `TauCeti.leviForm_apply_self`, `TauCeti.toMatrix₂_leviForm`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_re_eq_zero` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`, `TauCeti/Analysis/Complex/Wirtinger/LeviForm.lean`) and `TauCeti.leviForm_norm_sq` (`TauCeti/Analysis/Complex/QuadraticLeviForm.lean`); `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv` (`TauCeti/Analysis/Complex/Wirtinger/Basic.lean`), the junk value 0 at points of non-differentiability included; used in Layers 3 and 4.
- `TauCeti.cauchyPompeiu` and `TauCeti.cauchyPompeiu_jordanBoundaryCycle` (`TauCeti/Analysis/Complex/Pompeiu/Cycle.lean`, `TauCeti/Analysis/Complex/Pompeiu/Jordan.lean`; GlobalHolomorphicFunctions §6.4), for real C¹ functions on a neighbourhood of the closure of a Jordan region; used in 3.1.
- `DifferentiableOn.analyticOnNhd_of_finiteDimensional` (`TauCeti/Analysis/Complex/CauchyIntegralPolydisc.lean`); `TauCeti.montel` (`TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Basic.lean`), for open subsets of proper complex normed spaces and locally bounded sequences; `TauCeti.mul_norm_sq_le_setIntegral_ball` (`TauCeti/Analysis/Complex/LeviForm/MeanValue.lean`), the Euclidean-ball sub-mean inequality, for comparison; used in 3.2.
- `TauCeti.fubiniStudyHermitian` with `TauCeti.re_fubiniStudyHermitian_apply_self_nonneg`, `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul`, `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`), normalised with 1/π and needing an inner product space; used in 4.2.
- `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (`TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean`), `Matrix.det_gram_sum_smul` (`TauCeti/Analysis/InnerProductSpace/Gram/ChangeOfFamily.lean`), `Matrix.det_gram_le_prod_norm_sq` and `Matrix.PosSemidef.det_le_prod_diag` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`), `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`); used in Layer 4.
- `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `IdealSheafData.blowupToBase`, `IdealSheafData.blowupChart` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`), `IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` (`TauCeti/AlgebraicGeometry/Blowup/UniversalProperty.lean`) and `IdealSheafData.IsEffectiveCartier` (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Basic.lean`: locally generated by a non-zero-divisor on affine opens); used in 2.3 and 2.4.

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

- §7.5: for every generically reduced Noetherian quasi-excellent ℚ-scheme, a finite sequence of blow-ups in closed regular centres with regular source and isomorphism over the regular locus; §7.8: for finite-type schemes over a field of characteristic 0 the source is smooth over the field. Used in 2.4(d).

### From TauCetiRoadmap.StableReduction

- §4.1: blow-ups along quasi-coherent ideals are Tau Ceti's `IdealSheafData.blowup`, with the universal property and properness; the blow-ups of the resolution are these. Used in 2.3(c), 2.4(d).

### From TauCetiRoadmap.ComplexHessianEquations

- §7.1: for v of class C² on a neighbourhood of the closed disc D̄(c, ρ), v(c) = m_ρ(v) − (2π)⁻¹·∫_(D(c,ρ)) log(ρ/|w − c|)·Δv(w) dλ(w). Used in 3.1(b)(i). §6.1 (the Ricci form) enters the Remark of 4.5 only.

### From TauCetiRoadmap.EllipticSurfacesAndUniruledness

- §0.1: `canonicalSheaf` and `canonicalPower`, the determinant of the relative differentials of a smooth k-scheme and its tensor powers, defined over every field. Used in 1.5(h).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.6: the reflexive extension theorem: for a locally Noetherian scheme and an open U whose complement has depth at least two, restriction is an equivalence of coherent reflexive sheaves; finite locally free sheaves are reflexive. Used in 1.5(h).

## References

- [AAC26] Levent Alpöge (original release); Andrew V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 04-bombieri-lang-heights-hypersurfaces, 2026, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0. A machine-written Lean development over Mathlib, unrefereed; cited by file and by the step numbering of AH/AnalyticStepProofs/BirationalData.lean for definitions, statements and proof routes in Layers 1–6.
