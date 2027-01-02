# Roadmap: elliptic curve environments, part II: theta sections and metrics of theta models

**Summary.** The programme this roadmap serves ends in three results that a machine-written source collection reaches from named inputs: for an elliptic curve over ℚ, every zero of its completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and its rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). They pass through the collection's presentation of an elliptic curve y² = x³ + ax + b on the real torus, which Part I (EllipticCurveEnvironments) sets up and Part III (EllipticCurveEnvironmentsPartIII) and EllipticCurveTorsorPoints plan to use; this part supplies its calculus and its metrics at every place of ℂ, and proves none of the three results.

Part I defines, over *theta data* (τ in the upper half-plane, a scale s ≠ 0 and a gauge γ), a theta function σ on ℝ², the spaces S(d, z) of *theta sections* of degree d and label z, and coordinates x, y on T² = (ℝ/ℤ)²; a *theta model* adds integers a, b with 4a³ + 27b² ≠ 0 and an action of the automorphisms of ℂ; a *metrized theta model* adds, at each place w of ℂ, a distance δ_w and a quadratic function N_w on T² with |σ(z)|_w = δ_w([z])·exp(N_w([z])), under bounds with one constant. Every statement holds for every Hamel projection of Part I. The headline theorems:

- *Existence of the metric datum.* Every theta model underlies a metrized theta model, and its δ_w and N_w are unique; there is no hypothesis.
- *The addition law.* For u, v ∈ ℝ² outside ℤ², σ(u + v)σ(u − v) = σ(u)²σ(v)²(x([v]) − x([u])); X = σ²x and Y = σ³y, extended over ℤ² by 1 and −ε, are theta sections of degrees 2 and 3 with Y² = X³ + AXσ⁴ + Bσ⁶.
- *Theta sections.* S(d, z) has dimension d for d ≥ 1; the monomials σ^(d−2a−3b)X^aY^b with a ∈ ℕ, b ∈ {0, 1} and 2a + 3b ≤ d form a basis of S(d, 0); two sections of S(d, z) without common zero generate S(d + e, z + w) over S(e, w) when 0 < d ≤ e and, if e = d, [w] ≠ [z].
- *Discs.* For a field K with a nonarchimedean absolute value and a, b ∈ K of absolute value at most 1, the function ρ(P) = max(1, |x(P)|)^(−1/2) on the nonzero points of the group of nonsingular points of y² = x³ + ax + b, with ρ(O) = 0 at the point at infinity, satisfies ρ(P + Q) ≤ max(ρ(P), ρ(Q)), so every ball {ρ ≤ r} with r ≥ 0 is a subgroup. No condition on the discriminant, the characteristic or completeness enters.

How it sits in Tau Ceti. Part I supplies every object above. Tau Ceti's Weierstrass sigma function and its addition and duplication laws (ModularCurvesPartII, ThetaFunctionsAndUnitsOfCMLattices) give the addition law through the classical relation of θ₁ and σ; Tau Ceti's theta functions with characteristics give the dimension of S(d, z). The one-sided doubling limit used at the finite places has a general form, Tate's limit under an approximate upper parallelogram inequality, which HeightsRationalPointsAndObstructions states beside Tate's limit; likewise CanonicalModelsAndGonality states the base-point-free pencil trick for function fields, of which the pencil trick for theta sections is the genus-one case.

## How to read the build

Layer 0 states the absolute values of integers at the places of ℂ. Layer 1 states the addition law of σ, zeta sums, regular and elliptic functions, the dimension of S(d, z), the pencil trick and the Weierstrass basis. Layer 2 states the disc function with its ultrametric law, over T² and over every nonarchimedean valued field, and quadratic functions with a one-sided doubling limit. Layer 3 defines metrics at a place, constructs them at the places over primes and at the archimedean places, with the transport of σ across automorphisms of ℂ, and proves the existence theorem. Layer 4 states the estimates every metrized theta model satisfies and the weights that measure theta sections. A comparison with the manuscripts closes the specification. [Suggested.lean](Suggested.lean) states the disc law of 2.7a; the other headline theorems are statements about Part I's theta data, theta sections and metrized theta models, which are not carriers of Mathlib or Tau Ceti at the pins, and its docstring says so for each.

## Conventions

- **Numbering.** The other parts of this family and the roadmaps that use this one cite its sections as §1–§15 with their clause letters. The minor id is that number and the major id the layer: §§1–6 are 1.1–1.6, §§7–8 are 2.7–2.8, §§9–13 are 3.9–3.13 and §§14–15 are 4.14–4.15, so that "§n(x)" in the family's numbering is clause (x) of the section whose minor id is n. Section 2.7a states the disc law over every nonarchimedean valued field. Section 0.17 (Layer 0) states the facts about integers at the places of ℂ that the estimates use; its minor id is the next one free after the family's numbering. A clause this roadmap adds takes the next free letter of its section: 1.1(g). The family's §16, a comparison with the manuscripts, is the section "Relation to the manuscripts" after Layer 4.
- **Part I.** EllipticCurveEnvironments is called Part I in prose and cited by its own ids (1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14), so "Part I 2.7(d)" is clause (d) of its section 2.7. From it: ℝ² with |z| = max(|u|, |v|) for z = (u, v), T² = (ℝ/ℤ)², the class [z], the norm |P| ≤ 1/2 of P ∈ T², its lift P̃ ∈ [−1/2, 1/2)² and the grids G_n (Part I 1.1); the Hamel projection β, the phase φ and the Weil pairing χ_n (Part I 1.3); θ and its logarithmic derivative L (Part I 2.4); theta data T = (τ, s, γ), the coordinate c(z) = v(z)τ + u(z), the chart κ = s·c, the frame bicharacter q, σ, ψ_z, the coordinates x, y and the periodic zeta function ζ on T², ε, the multiplier μ, lead, the change of frame C_(d,z), the local expression t ↦ f(x + κ⁻¹t)/C_(d,z)(x, κ⁻¹t) of f at x, holomorphy for (d, z), the derivative D_(d,z)f, the spaces S(d, z) and regularity on a set (Part I 2.5); "generically" (Part I 2.7(c)); Λ_T = sΛ_τ, A = −g₂(Λ_T)/4, B = −g₃(Λ_T)/4, the laws of x, y and ζ, and the slope m(P, Q) (Part I 3.8); theta models with integers a, b and the action P ↦ g·P of an automorphism g of ℂ (Part I 3.10); places w of ℂ with absolute values |·|_w, good primes, and metrized theta models with δ_w, N_w and C_geo (Part I 4.11).
- **Discriminant.** For a theta model, Δ = −16(4a³ + 27b²), a nonzero integer; |Δ| is its real absolute value and |Δ|_w its absolute value at w.
- **The Hamel projection.** Every definition that involves the phase depends on the Hamel projection β fixed in Part I, and every statement of this roadmap holds for every β: no route uses more of β than Part I 1.3(a)–(b).
- **Junk values.** Where a formula of the collection divides by zero or takes the logarithm of zero, the value is 0 (t/0 = 0 and log 0 = 0); each place this occurs says so.
- **Words with other meanings.** β is only Part I's Hamel projection; the bicharacter of 3.11(c) is written Ω_g. The *Weierstrass weights* of a degree (1.6) are unrelated to the *weight* W(d, z, x) (4.15). The scale s of theta data appears without a subscript; the slack s_w of 4.14 always carries its place. A and B are the coefficients of theta data, except in 2.8, where no theta data occur and B is a real constant. c(z) is the coordinate of Part I 2.5 and c_w(P) the doubling correction of 3.10(c). D_(d,z) is a derivative; the distances of metrics are written δ. q is Part I's frame bicharacter; the quadratic functions of this roadmap are written N, N_w, N_g. m(P, Q) is the slope and m_(d,i) a monomial section (1.6). ζ is the periodic zeta function on T² and ζ_Λ Tau Ceti's Weierstrass zeta function of a lattice. The *residue section* of 1.2(c) is a theta-section construction, not the residue of a meromorphic function. An *exact point* (3.9(b)) has nothing to do with exact sequences. A function *elliptic on a set* in the sense of 1.3(b) is not an elliptic function of a lattice (Tau Ceti `PeriodPair.IsEllipticFunction`) nor an elliptic Weierstrass curve. The *disc function* ρ_w is not the discriminant Δ. A *place* is a place of ℂ (Part I 4.11(a)), not a place of a number field.
- **Names.** The disc function, metric at a place, exact point, raw metric, doubling correction, matched pairs, transport ratio, slack and weight are names of the collection's own objects, defined where they first appear; where the manuscripts have a name (canonical metric), the comparison after Layer 4 uses it.
- **Lean names.** The backticked names of this roadmap's own, `discFunction`, `discFunction_add_le_max` and `exists_addSubgroup_carrier_discFunction_le` (2.7a), are the declarations of [Suggested.lean](Suggested.lean), in the namespace TauCetiRoadmap.EllipticCurveEnvironmentsPartII, which states the headline theorems statable against the pinned Mathlib and Tau Ceti; its module docstring names the headline theorems that are not statable there and the carriers they lack (Part I's theta data, theta sections, theta models and metrized theta models). Every other backticked name is a declaration of the pinned Mathlib or Tau Ceti. Other declarations this roadmap proposes are described in prose.
- **Sources and statuses.** OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with EC = lean/OAI/NumberTheory/RankCircuits/EC; these are the library's names, not Lean names of this roadmap. OAI26BSD (M1) and OAI26TSF (M2) are the manuscripts, cited by printed number and page, and serve only the comparison after Layer 4. All three are machine-written and unrefereed. Each section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections; a T1 statement restates a declaration of the files at its locator that the collection's Lean development proves, apart from the clauses marked *argued here*, which are proved by the route written in this roadmap and have no counterpart in the collection's Lean.
- **Conventions with witnesses.**
  - *Sign of the addition law.* At τ = 0.3 + 1.1i, s = 1.3 − 0.4i, the trivial gauge, u = (0.2, 0.15) and v = (0.35, −0.1), both sides of 1.1(a) equal 0.03991 + 0.14430i; the difference x([u]) − x([v]) in place of x([v]) − x([u]) gives the negative.
  - *Sign at the 2-torsion.* At u = (1/2, 0), ε(2u) = ε(1, 0) = −1, and the same data give −(3x([u])² + A)σ(u)⁴ = −1.0000, as 1.1(e) says.
  - *Value of Y at the origin.* Y(0) = −ε(0) = −1 while X(0) = 1.
  - *Normalisation of the disc function.* On y² = x³ − 2, with P = (3, 5) and 2P = (129/100, −383/1000), the disc function at a place over 5 is ρ(P) = 1 and ρ(2P) = 25^(−1/2) = 1/5.
  - *Quadratic functions scale by 4 under doubling.* N(2P) = 4N(P), not 2N(P) (2.8(a)).

## Layer 0: integers at the places of ℂ

The estimates of Layers 2–4 compare absolute values at a place of ℂ with real absolute values of integers and use the triangle inequality with a loss that disappears at the places over primes. This layer states those facts for the places of Part I 4.11(a).

### 0.17 Absolute values of integers and the loss factor

Let w be a place of ℂ (Part I 4.11(a)) with absolute value |·|_w.

(a) At an archimedean place g, |r|_g = |r| for every rational r. At a place g over a prime p, |r|_g is the p-adic absolute value of r for every rational r; so |p|_g = 1/p, and for an integer n, |n|_g ≤ 1, with |n|_g = 1 if and only if p does not divide n.

(b) For every nonzero integer n and every place w: 1 ≤ |n| and |n|⁻¹ ≤ |n|_w ≤ |n|.

(c) The absolute value at w is nonarchimedean (|x + y|_w ≤ max(|x|_w, |y|_w) for all x, y ∈ ℂ) if and only if w lies over a prime.

(d) The *loss factor* is loss_w(r) = r if w is archimedean and loss_w(r) = 1 if w lies over a prime, for r ∈ ℝ. For x, y ∈ ℂ, |x + y|_w ≤ loss_w(2)·max(|x|_w, |y|_w); for a finite family (x_i)_(i∈I) and r ≥ 0 with |x_i|_w ≤ r for all i, |Σ_i x_i|_w ≤ loss_w(#I)·r.

(e) |ξ|_w = 1 for every root of unity ξ; in particular |φ(x, y)|_w = 1 for x, y ∈ ℝ², and |ε(l)|_w = |μ(l, x)|_w = 1 for l ∈ ℤ² and x ∈ ℝ².

Route. (a) An automorphism of ℂ fixes ℚ; an isomorphism g : ℂ → ℂ_p sends a rational r to its image in ℂ_p, whose norm extends that of ℚ_p (Mathlib `PadicComplex.norm_extends'`); then Mathlib `Padic.norm_p`, `Padic.norm_int_le_one` and `Padic.norm_intCast_lt_one_iff`. (b) At an archimedean place |n|_w = |n| ≥ 1. Over p, |n|_w = p^(−v) with v the p-adic valuation of n (Mathlib `Padic.norm_eq_zpow_neg_valuation`), and p^v divides n (Mathlib `padicValInt_dvd`), so p^v ≤ |n|. (c) The norm of ℂ_p is nonarchimedean (Mathlib `PadicComplex.isNonarchimedean`); at an archimedean place |1 + 1|_w = 2 > 1. (d) The triangle inequality at archimedean places, (c) at the others; sums by induction on #I, the empty sum being 0. (e) |ξ|_w^n = |ξ^n|_w = 1 with n ≥ 1; φ takes root-of-unity values (Part I 1.3(b)), ε(l)² = 1 (Part I 2.5) and μ(l, x) = ε(l)φ(l, x).

*Needs:* EllipticCurveEnvironments §§1.3, 2.5 and 4.11; Mathlib `PadicComplex.norm_extends'`, `PadicComplex.isNonarchimedean`, `Padic.norm_p`, `Padic.norm_int_le_one`, `Padic.norm_intCast_lt_one_iff`, `Padic.norm_eq_zpow_neg_valuation`, `padicValInt_dvd`, `IsNonarchimedean`.

These facts belong with the places of Part I 4.11(a); they are stated here for the disc function and the metrics of Layers 2–4.

Locators: OAI26lib EC/World.lean (v_inf, v_fin, v_rat_inf, v_rat_fin, v_int_fin, v_int_unit, v_p, v_int_both, not_ultra, loss, loss_cases, v_add, v_sum, v_of_pow, v_phase) and EC/MetricAt.lean (World.v_eps).

*Status:* T1.

**Checks.**

- At a place over 2, |12|_w = 1/4 lies in [1/12, 12], and |8|_w = 1/8 = 1/|8|: the lower bound of (b) is attained at powers of p, and the upper bound at every archimedean place.
- At an archimedean place, |1 + 1|_w = 2 = loss_w(2)·max(1, 1): the inequality of (d) is sharp, and the ultrametric inequality, which a definition with loss 1 everywhere would assert, fails.

### Examples

The absolute values of 12 at the places over 2, 3 and 5 (1/4, 1/3 and 1) and at an archimedean place (12) (0.17).

### Dependencies

0.17 needs EllipticCurveEnvironments §§1.3, 2.5 and 4.11 and the Mathlib declarations on p-adic norms named there.

## Layer 1: the addition law and theta sections

The collection measures a theta section against powers of σ and against the sections σ²x and σ³y. This layer states the addition law of σ with its consequences, the calculus of sums with the periodic zeta function, regular and elliptic functions on subsets, the dimension of S(d, z) with an interpolation basis, the pencil trick and the basis of Weierstrass monomials. Theta data T are fixed throughout.

### 1.1 The addition law and the sections X and Y

(a) For u, v ∈ ℝ² with [u] ≠ 0 and [v] ≠ 0: σ(u + v)σ(u − v) = σ(u)²σ(v)²(x([v]) − x([u])).

(b) Define X(u) = 1 if [u] = 0 and X(u) = σ(u)²x([u]) otherwise, and Y(u) = −ε(u) if [u] = 0 and Y(u) = σ(u)³y([u]) otherwise. Then X(0) = 1, Y(0) = −1, X(−u) = X(u), Y(−u) = Y(u), and σ(u) ≠ 0 or X(u) ≠ 0 for every u.

(c) For all u, v ∈ ℝ²: σ(u + v)σ(u − v) = σ(u)²X(v) − X(u)σ(v)², and ψ_v(u)ψ_(−v)(u) = σ(u + v)σ(u − v).

(d) X ∈ S(2, 0) and Y ∈ S(3, 0).

(e) σ(2u) = −2y([u])σ(u)⁴ for every u ∈ ℝ²; if [u] ≠ 0 and 2[u] = 0, then ε(2u) = −(3x([u])² + A)σ(u)⁴.

(f) Y² = X³ + A·X·σ⁴ + B·σ⁶ on ℝ².

(g) *Comparison with Weierstrass's sigma function* (argued here). For τ ∈ ℍ let σ_Λ be Tau Ceti's `PeriodPair.weierstrassSigma` of Λ_τ = ℤτ + ℤ and η its quasi-period map (ζ_Λ(w + l) = ζ_Λ(w) + η(l) for l ∈ Λ_τ). Then θ(τ, w) = σ_Λ(w)·exp(αw²/2) for all w ∈ ℂ, with α = −η(1) = −2ζ_Λ(1/2); equivalently L(τ, w) = ζ_Λ(w) + αw for w ∉ Λ_τ. This is the classical expression of σ through θ₁ (DLMF (23.6.9), with 2ω₁ = 1 and 2ω₃ = τ), in the normalisation of Part I 2.4(a).

Route. (g) θ(τ, ·) is entire and odd with simple zeros exactly on Λ_τ and θ′(τ, 0) = 1 (Part I 2.4(a)); so is σ_Λ (Tau Ceti `PeriodPair.weierstrassSigma_eq_zero_iff`, `PeriodPair.analyticOrderAt_weierstrassSigma_coe`, `PeriodPair.weierstrassSigma_neg`, `PeriodPair.hasDerivAt_weierstrassSigma_zero`). Hence h = θ(τ, ·)/σ_Λ extends to an entire function without zeros, even, with h(0) = 1, and h′/h = L − ζ_Λ off Λ_τ (Tau Ceti `PeriodPair.logDeriv_weierstrassSigma`). For l ∈ Λ_τ, (L − ζ_Λ)(w + l) − (L − ζ_Λ)(w) does not depend on w (Part I 2.4(a): L(w + 1) = L(w), L(w + τ) = L(w) − 2πi; Tau Ceti `PeriodPair.weierstrassZeta_add_coe`), so the derivative of the entire function h′/h is Λ_τ-periodic, hence constant (EllipticFunctionsLiouvilleTheory §2.1); h′/h is odd, so h′/h = αw and h = exp(αw²/2). At w = 1/2, L(τ, 1/2) = 0 (L is odd and 1-periodic) and ζ_Λ(1/2) = η(1)/2 (ζ_Λ is odd), which gives α. (a) By (g), σ(x) = s·σ_Λ(c(x))·E(x) with E(x) = exp(αc(x)²/2)·q(x, x). As c is ℝ-linear and q a bicharacter (Part I 2.5), E(u + v)E(u − v) = E(u)²E(v)²; c(u), c(v) ∉ Λ_τ (Part I 2.5), so the addition law of σ_Λ (Tau Ceti `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`; ThetaFunctionsAndUnitsOfCMLattices §6.1(c)) and x([v]) = ℘_τ(c(v))/s² (Part I 3.8(a)) give (a). (b) σ is odd and x even (Part I 2.6(c), 3.8(b)); ε(−l) = ε(l). (c) If [v] = 0: σ(u ± v) = μ(±v, u)σ(u), μ(v, u)μ(−v, u) = ε(v)² = 1 (Part I 2.6), X(v) = 1 and σ(v) = 0; the case [u] = 0 likewise, by oddness; otherwise (a). φ(v, u)φ(−v, u) = 1 gives the second identity. (d) Choose v with σ(v) ≠ 0 (Part I 2.6(c)); by (c), X = (X(v)σ² − ψ_vψ_(−v))/σ(v)², a combination of σ² ∈ S(2, 0) and ψ_vψ_(−v) ∈ S(2, 0) (Part I 2.6(b)). For Y: u ↦ σ(2u) lies in S(4, 0) and vanishes at 0, so σ(2·) = σ·h with h ∈ S(3, 0) (Part I 2.7(a), ψ_0 = σ); differentiating local expressions at 0 gives 2 = D_(1,0)σ(0)·h(0), so h(0) = 2. For [u] ≠ 0, (e) gives h(u) = −2σ(u)³y([u]); for [u] = 0 the multiplier gives h(u) = μ(u, 0)³h(0) = 2ε(u). So Y = h/(−2). (e) The first identity: by (g), σ(2u) = s·σ_Λ(2c(u))·E(u)⁴, the duplication law σ_Λ(2w) = −℘′_τ(w)σ_Λ(w)⁴ (Tau Ceti `PeriodPair.weierstrassSigma_two_mul`; ThetaFunctionsAndUnitsOfCMLattices §6.1(c)) and y([u]) = ℘′_τ(c(u))/(2s³) (Part I 3.8(a)). The second: write S_u(t) for the local expression of σ at u for (1, 0); then S_(2u)(2t) = −2y([u + κ⁻¹t])·S_u(t)⁴ for t near 0 (the first identity at u + κ⁻¹t, the frames being bicharacter expressions). Differentiate at t = 0: the left side gives 2D_(1,0)σ(2u) = 2ε(2u) (Part I 2.6(c)), the right side −2(3x([u])² + A)σ(u)⁴, since y([u]) = 0 and t ↦ y([u + κ⁻¹t]) has derivative 3x([u])² + A (Part I 3.8(b)). (f) y² = x³ + Ax + B (Part I 3.8(b)) multiplied by σ⁶ where [u] ≠ 0; where [u] = 0, Y² = ε(u)² = 1 = X³ and σ(u) = 0.

*Needs:* EllipticCurveEnvironments §§2.4, 2.5, 2.6, 2.7 and 3.8; ModularCurvesPartII §1.4a; SpecialFunctionsLame §5.1; ThetaFunctionsAndUnitsOfCMLattices §6.1; EllipticFunctionsLiouvilleTheory §2.1; Tau Ceti `PeriodPair.weierstrassSigma`, `PeriodPair.logDeriv_weierstrassSigma`, `PeriodPair.weierstrassSigma_eq_zero_iff`, `PeriodPair.analyticOrderAt_weierstrassSigma_coe`, `PeriodPair.weierstrassSigma_neg`, `PeriodPair.hasDerivAt_weierstrassSigma_zero`, `PeriodPair.weierstrassZeta_add_coe`, `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`, `PeriodPair.weierstrassSigma_two_mul`.

The lattice sigma function is ModularCurvesPartII §1.4a, whose logarithmic derivative is Tau Ceti's ζ_Λ (SpecialFunctionsLame §5.1); its addition and duplication laws are ThetaFunctionsAndUnitsOfCMLattices §6.1(c), with the reduced forms Tau Ceti `PeriodPair.reducedSigma_add_mul_reducedSigma_sub` and `PeriodPair.reducedSigma_two_mul`. The first identity of (e) is that duplication law in this normalisation; the collection derives it from (a) by differentiating at the origin of a local expression.

Locators: OAI26lib EC/Addition.lean (add_sigma', X, Y, X_zero, X_neg, X_cover, add_sigma, psi_pair, sec_X, sigma_double, eps_double, Y_zero, Y_neg, sec_Y, homogeneous). Clause (g) is written here; DLMF23 (23.6.9).

*Status:* T1; (g) argued here.

**Checks.**

- At [u] = [v] the right side of (a) is 0, and so is σ(u − v), as [u − v] = 0.
- The witness of the Conventions: at τ = 0.3 + 1.1i, s = 1.3 − 0.4i, trivial gauge, u = (0.2, 0.15), v = (0.35, −0.1), both sides of (a) agree to fifteen digits, and both sides of the first identity of (e) equal 0.49193 + 0.09824i.
- At the lifts (1/2, 0), (0, 1/2) and (1/2, 1/2) of the three nonzero points of G₂, ε(2u) = −1, and −(3x([u])² + A)σ(u)⁴ computed from θ equals −1 at each: the sign of (e); the same law without the minus sign would give +1.
- Y(0) = −1 = h(0)/(−2) in the route of (d): the variant extending σ³y by +ε over ℤ² takes the value +1 at 0 and is not the section h/(−2), so it does not lie in S(3, 0).
- (g) at the period τ: L(w + τ) − ζ_Λ(w + τ) − (L(w) − ζ_Λ(w)) = −2πi − η(τ) must equal ατ = −η(1)τ, which is Legendre's relation η(1)τ − η(τ) = 2πi for the positive basis (1, τ) (ModularCurvesPartII §1.4a).

### 1.2 Zeta sums

(a) The *tail* is the additive map tail(t) = 2πi·v(κ⁻¹t)/s of ℂ into ℂ (v the second coordinate). For P ∈ T² there is g analytic at 0 with ζ(P + [κ⁻¹t]) − tail(t) = [P = 0]/t + g(t) for all t near 0, t = 0 included (with 1/0 = 0), where [P = 0] is 1 if P = 0 and 0 otherwise.

(b) For d ∈ ℤ, z ∈ ℝ² and f, g : ℝ² → ℂ, f is *mild with defect g* for (d, z) if f has a multiplier of degree d and, for every x, the difference of the local expression of f at x and tail(t) times that of g is analytic at t = 0 (local expressions for (d, z)). Members of S(d, z) are mild with defect 0; a mild f with defect identically 0 lies in S(d, z); mildness is kept by sums, differences, constant multiples and finite sums, the defects being added and multiplied alike.

(c) For f ∈ S(d, z), n ∈ ℤ and P ∈ T², the *ζ-filling* of f along (n, P) is the function equal to D_(d,z)f(u)/n where n[u] + P = 0 and to f(u)·ζ(n[u] + P) elsewhere (with D_(d,z)f(u)/0 = 0). If f(u) = 0 whenever n[u] + P = 0, it is mild with defect u ↦ n·f(u). The *residue section* of f at P is the ζ-filling along (1, P).

(d) For f ∈ S(d, z) and g ∈ S(e, w): D_(d+e,z+w)(fg) = D_(d,z)f·g + f·D_(e,w)g; and D_(1,a)ψ_a(−a) = 1 for a ∈ ℝ².

(e) If [a] ≠ [b], there is f ∈ S(2, a + b) with f(−a) = ψ_b(−a) and f(u) = ψ_a(u)ψ_b(u)(ζ([u] + [a]) − ζ([u] + [b])) whenever [u] + [a] ≠ 0 and [u] + [b] ≠ 0.

(f) If [a] ≠ [b] and f ∈ S(2, a + b), there is c ∈ ℂ with f(u)/(ψ_a(u)ψ_b(u)) = c + (f(−a)/ψ_b(−a))·(ζ([u] + [a]) − ζ([u] + [b])) whenever [u] + [a] ≠ 0 and [u] + [b] ≠ 0.

Route. (a) Lift P to x; by Part I 3.8(c), ζ([x + κ⁻¹t]) = (L(τ, c(x) + t/s) + 2πi(v(x) + v(κ⁻¹t)))/s, as c(κ⁻¹t) = t/s; L is analytic off Λ_τ and L(τ, w) − 1/w is analytic at 0 (Part I 2.4(a): a simple zero of θ with θ′(0) = 1). For P ≠ 0 take g(t) = (L(τ, c(x) + t/s) + 2πi·v(x))/s, so that at t = 0 the identity reads ζ(P) = g(0). For P = 0 take g(t) = L₀(t/s)/s with L₀ the analytic extension of L(τ, w) − 1/w, odd as L is (Part I 2.4(a)), so L₀(0) = 0; at t = 0 the identity reads ζ(0) − tail(0) = 0 + g(0), that is 0 = 0, as ζ(0) = 0 (Part I 2.5) and tail is additive. (b) Local expressions are linear in f. (c) D_(d,z)f has a multiplier of degree d (the route of Part I 2.7(a)). At x put Q = n[x] + P; by (a) and tail(nt) = n·tail(t), the local expression of the filling at x is the local expression ℓ of f times n·tail(t) + g(nt), plus [Q = 0]·ℓ(t)/(nt), for t ≠ 0 near 0; when Q = 0, f(x) = 0, so ℓ(t)/t is the difference quotient of ℓ at 0 (Mathlib `dslope`), analytic with value D_(d,z)f(x), which matches the filling at x. For n = 0 the filling is f·ζ(P), or 0 when P = 0 (then f = 0 by hypothesis). (d) The product rule for local expressions, the change of frame of a product being the product of the changes of frame (Part I 2.6(b)); D_(1,a)ψ_a(−a) = ε(0)φ(a, −a) = 1 by Part I 2.6(c), φ being alternating. (e) g = ψ_aψ_b ∈ S(2, a + b) vanishes over −[a] and −[b]; the difference of its residue sections at [a] and [b] is mild with defect g − g = 0, so it is a section by (b); at −a its value is D_(2,a+b)(ψ_aψ_b)(−a) = ψ_b(−a) by (d). (f) f − k·(the section of (e)), with k = f(−a)/ψ_b(−a), vanishes at −a, so it is ψ_a·h with h ∈ S(1, b) (Part I 2.7(a)), and h = cψ_b (Part I 2.7(b)); divide by ψ_aψ_b.

*Needs:* EllipticCurveEnvironments §§2.4, 2.5, 2.6, 2.7 and 3.8; Mathlib `dslope`, `AnalyticAt`.

Compare: an elliptic function with at most simple poles at two points of a period parallelogram is a constant plus a multiple of the difference of two translates of ζ_Λ (Hermite's decomposition, EllipticFunctionsLiouvilleTheory §3.1). For f ∈ S(2, a + b), f/(ψ_aψ_b) is such a function of c(u), and ζ([u] + [a]) − ζ([u] + [b]) is (ζ_Λ(c(u) + c(a)) − ζ_Λ(c(u) + c(b)))/s plus a constant (Part I 3.8(c) and 1.1(g)); the route above does not use this.

Locators: OAI26lib EC/Zeta.lean (tail, zeta_near, withZeta, Mild, Sec.mild, Mild.sec, Mild.add, Mild.const_mul, Mild.sub, Mild.sum, Sec.withZeta, residue, Sec.residue, Sec.diff_mul, diff_psi, sec_zeta_pair, Sec.zeta_pair).

*Status:* T1.

**Checks.**

- The tail is not complex-linear: v(κ⁻¹t) = Im(t/s)/Im τ, so tail(it) ≠ i·tail(t) for t with Re(t/s) ≠ 0. ζ itself is therefore not meromorphic near 0, and (a) needs the tail removed.
- (f) at f = ψ_aψ_b: f(−a) = 0, so the formula gives f/(ψ_aψ_b) = c with c = 1, and the ζ-difference does not occur.
- (c) at n = 1, P = 0 and f = σ: the residue section of σ at 0 is D_(1,0)σ at every point, since D_(1,0)σ(u) = σ(u)ζ([u]) for [u] ≠ 0 (Part I 3.8(c)); so D_(1,0)σ is mild with defect σ for (1, 0), and is not a theta section, as σ ≠ 0.

### 1.3 Regular and elliptic functions

(a) For sets S′ ⊆ S ⊆ ℝ²: regularity for (d, z) on S (Part I 2.5) passes to S′ and to functions agreeing on S; members of S(d, z) are regular on every set; regular f, g for (d, z) give f + g, −f and f − g; f regular for (d, z) and g for (e, w) give fg for (d + e, z + w), 1/f for (−d, −z) and f/g for (d − e, z − w) when the denominator has no zero on S; x ↦ f(x + u)φ(du, x) is regular on S′ for (d, z + du) when S′ + u ⊆ S; and x ↦ f(nx) is regular on S′ for (n²d, nz) when nS′ ⊆ S (n ∈ ℤ).

(b) For U ⊆ T² and f : T² → ℂ, f is *elliptic on U* if u ↦ f([u]) is regular for (0, 0) on the preimage of U. Elliptic functions on U are kept by restriction, agreement on U, constants, sums, negatives, differences, products, quotients by functions without zero on U, powers, finite sums and finite products; P ↦ f(P + Q) is elliptic on U′ if U′ + Q ⊆ U, and P ↦ f(nP) is elliptic on U′ if nU′ ⊆ U.

(c) f is elliptic on U if and only if there are d, z and N, D ∈ S(d, z) with D(u) ≠ 0 and N(u) = f([u])D(u) whenever [u] ∈ U.

(d) If 0 ∉ U, x and y are elliptic on U. For n ∈ ℤ and p, q ∈ T² with nP + p ≠ 0 and P + q ≠ 0 for all P ∈ U, P ↦ ζ(nP + p) − nζ(P + q) is elliptic on U; so is P ↦ ζ(P + p) − ζ(P + q) when P + p ≠ 0 and P + q ≠ 0 on U, and P ↦ m(P, p) when P ≠ 0 and P + p ≠ 0 on U.

Route. (a) From the definition and Part I 2.6(b): for f = g/h and f′ = g′/h′ take gh′ + g′h over hh′, gg′ over hh′, h over g, and the translates or pull-backs of g and h. (b)–(c) Unwind the definitions; translation uses the lift Q̃ and φ(0, ·) = 1. (d) x = X/σ² and y = Y/σ³ (1.1); for ζ take D = (ψ_p̃∘n)·ψ_q̃ ∈ S(n² + 1, np̃ + q̃) and N the ζ-filling of D along (n, p) minus n times the residue section of D at q (1.2(c)): N is mild with defect nD − nD = 0, so N ∈ S(n² + 1, np̃ + q̃) (1.2(b)), and N = (ζ(n[u] + p) − nζ([u] + q))·D over U; m(P, p) = (ζ(P + p) − ζ(P)) − ζ(p).

*Needs:* §§1.1 and 1.2; EllipticCurveEnvironments §§2.5, 2.6, 2.7 and 3.8.

Locators: OAI26lib EC/Regular.lean (the regularity calculus, the predicate of ellipticity on a set and its laws, the criterion and the elliptic functions x, y, the ζ-sums and the slope).

*Status:* T1.

**Checks.**

- By (c), x is elliptic on U = T² ∖ {0} with D = σ² and N = X, both in S(2, 0). It is not elliptic on T²: a D without zero on T² has degree 0 and is a constant times φ(z, ·)² with [z] = 0 (Part I 2.7(b)), so N/D would be constant, while x takes every value of ℂ (Part I 3.8(b)).
- The constant function c is elliptic on T² by (c) with N ≡ c and D ≡ 1 in S(0, 0), so that N = c·D and D has no zero; the choice N = D = 1 satisfies the criterion only for c = 1.

### 1.4 The dimension of the spaces of theta sections

For d ∈ ℤ, z ∈ ℝ² and points u_1, …, u_n ∈ ℝ², *sampling* is the linear map S(d, z) → ℂⁿ, f ↦ (f(u_i))_i.

(a) Each S(d, z) is finite-dimensional.

(b) Let n ∈ ℕ and z ∈ ℝ², with [z] ≠ 0 if n = 0, and let 𝒫 be a property of points of ℝ² that holds generically (Part I 2.7(c)). Then there are u_1, …, u_n with 𝒫(u_i) for all i such that sampling S(n, z) → ℂⁿ is bijective.

(c) dim S(d, z) = d for every d ≥ 1 and every z; and dim S(0, z) = 0 when [z] ≠ 0.

(d) For d ≥ 1 there are u_1, …, u_d ∈ ℝ² and b_1, …, b_d ∈ S(d, z) with f(x) = Σ_i f(u_i)b_i(x) for every f ∈ S(d, z) and every x.

Route. (a) Choose max(d, 0) + 1 points of T²; sampling at lifts of them is injective, as members of S(d, z) agreeing over more than d points are equal (Part I 2.7(b)). (b) Induction on n. For n = 0, S(0, z) = 0 when [z] ≠ 0 (Part I 2.7(b)). From n to n + 1: choose a with 𝒫(a), ψ_z(a) ≠ 0 and σ(a) ≠ 0, all generic (Part I 2.7(c)); apply the induction hypothesis to the label z + a, for which [z + a] ≠ 0 because ψ_z(a) ≠ 0, and to the property "𝒫 and ψ_(−a) ≠ 0", obtaining u_1, …, u_n; take (a, u_1, …, u_n). Injective: if f vanishes at all of them, f(a) = 0 gives f = ψ_(−a)h with h ∈ S(n, z + a) (Part I 2.7(a)), and h(u_i) = 0 as ψ_(−a)(u_i) ≠ 0, so h = 0. Onto: for c ∈ ℂ^(n+1), let g = (c_0/H(a))·H with H = σⁿψ_z ∈ S(n + 1, z), H(a) ≠ 0; choose h ∈ S(n, z + a) with h(u_i) = (c_i − g(u_i))/ψ_(−a)(u_i); then f = hψ_(−a) + g ∈ S(n + 1, z) takes the values c, as ψ_(−a)(a) = 0. (c) For d ≥ 1, Part I 2.7(d) identifies S(d, z) linearly with Tau Ceti's theta functions with characteristics of level d, whose dimension is d (Tau Ceti `TauCeti.finrank_thetaSections`); the case d = 0 is Part I 2.7(b). (b) with 𝒫 always true gives (c) as well. (d) Pull back the standard basis of ℂ^d along the bijection of (b).

*Needs:* EllipticCurveEnvironments §§2.6 and 2.7; Tau Ceti `TauCeti.finrank_thetaSections`; Mathlib `Module.finrank`, `FiniteDimensional`.

Compare: through Part I 2.7(d), (c) is the count of theta functions of an Appell–Humbert multiplier on a lattice (ThetaFunctionsAndUnitsOfCMLattices §1.2(a); Tau Ceti `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData`, and `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar` for twists by a unitary character), the case of dimension one of Frobenius' formula for complex tori (AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2(c)); SpecialFunctionsTheta §1.5 has a basis for half-integral characteristics.

Locators: OAI26lib EC/RR.lean (sample, the instance of finite dimension, exists_sample, exists_sample', finrank_space, rr, interpolation).

*Status:* T1; (c) by citation, as the collection's finrank_space also proves it.

**Checks.**

- d = 0 and [z] = 0 give S(0, z) = ℂ·φ(z, ·)² (Part I 2.7(b)), of dimension 1: this is why [z] ≠ 0 is required at d = 0 in (b) and (c).
- For d < 0, S(d, z) = 0 (Part I 2.7(b)), of dimension 0 ≠ d: (c) is stated for d ≥ 0 only.
- For d = 1, S(1, z) = ℂψ_z, and sampling at one point u with ψ_z(u) ≠ 0, that is [u] ≠ −[z], is bijective; at u over −[z] it is zero.

### 1.5 The pencil trick

Let h₁, h₂ ∈ S(d, z) have no common zero (h₁(x) ≠ 0 or h₂(x) ≠ 0 for every x), with 0 < d ≤ e, and [w] ≠ [z] if e = d. Then every f ∈ S(d + e, z + w) is h₁k₁ + h₂k₂ for some k₁, k₂ ∈ S(e, w).

Route. The map (k₁, k₂) ↦ h₁k₁ + h₂k₂ from S(e, w)² to S(d + e, z + w) is linear. Its kernel lies in the image of c ↦ (h₂c, −h₁c) on S(e − d, w − z): if h₁k₁ + h₂k₂ = 0, the sections g₁ = h₂, g₂ = h₁ have no common zero and f₁ = k₁, f₂ = −k₂ satisfy f₁g₂ = f₂g₁, so gluing (Part I 2.7(a)) gives c ∈ S(e − d, w − z) with k₁ = h₂c and −k₂ = h₁c. Hence the kernel has dimension at most dim S(e − d, w − z) = e − d (1.4(c): e − d ≥ 0, and [w − z] ≠ 0 when e = d), the image has dimension at least 2e − (e − d) = d + e = dim S(d + e, z + w) (1.4(c); Mathlib `LinearMap.finrank_range_add_finrank_ker`), and the map is onto.

*Needs:* §1.4; EllipticCurveEnvironments §2.7; Mathlib `LinearMap.finrank_range_add_finrank_ker`.

Compare: this is the genus-one case, in the collection's normalisation, of the base-point-free pencil trick, which CanonicalModelsAndGonality §3.7 names as a step of Max Noether's theorem and which CanonicalModelsAndGonality §3.10 states for function fields (Exact supplier contracts, below). Tau Ceti has the pencil 1, z in high degree (`TauCeti.mem_riemannRochSpace_add_poles_iff`).

Locators: OAI26lib EC/RR.lean (multiply, pencil_trick).

*Status:* T1.

**Checks.**

- h₁ = σ² and h₂ = X in S(2, 0) have no common zero (X = 1 over ℤ², σ ≠ 0 elsewhere). For e = 2 and [w] ≠ 0 the map S(2, w)² → S(4, w) is onto, both sides of the count being 4. For e = 2 and w = 0 the pairs (Xc, −σ²c) with c constant form a kernel of dimension 1, the image has dimension 3 < 4 = dim S(4, 0): the hypothesis [w] ≠ [z] at e = d cannot be dropped.
- For d = e = 1, two sections of S(1, z) are multiples of ψ_z and have a common zero, so the hypothesis is never met at d = 1 with one label; the trick starts at degree 2.

### 1.6 The Weierstrass basis

For d ∈ ℕ, the *Weierstrass weights* of d are the i ∈ {0, …, d} with i ≠ 1; there are d of them if d ≥ 1, and one (i = 0) if d = 0. For i ∈ ℕ put a(i) = (i − 3·(i mod 2))/2, with truncated subtraction and integer division, and b(i) = i mod 2, so that 2a(i) + 3b(i) = i for i ≠ 1. The *monomial section* of degree d and weight i is m_(d,i)(u) = σ(u)^(d−i)X(u)^(a(i))Y(u)^(b(i)).

(a) For a Weierstrass weight i of d, m_(d,i) ∈ S(d, 0), and m_(d,i)(u) = σ(u)^d·x([u])^(a(i))y([u])^(b(i)) for [u] ≠ 0; m_(d,d)(0) = (−1)^(b(d)) and m_(d,i)(0) = 0 for i < d.

(b) For every d ∈ ℕ, c ↦ Σ_i c_i m_(d,i) is a linear bijection from the functions on the Weierstrass weights of d to S(d, 0); its inverse gives the coefficients of each f ∈ S(d, 0), with f(u) = Σ_i c_i(f)m_(d,i)(u).

Route. (a) 1.1(d) and Part I 2.6(b), with d − i + 2a(i) + 3b(i) = d; at 0, σ(0) = 0, X(0) = 1 and Y(0) = −1. (b) Injective: if Σ_i c_i m_(d,i) = 0, then Σ_i c_i x^(a(i))y^(b(i)) = 0 generically (divide by σ^d). If some c_i ≠ 0, let j be the largest weight with c_j ≠ 0; then F = Σ_(c_i≠0) c_i m_(j,i) ∈ S(j, 0) equals σ^j·Σ_i c_i x^(a(i))y^(b(i)) off [u] = 0, so it vanishes generically and is 0 (Part I 2.7(c)), while F(0) = c_j(−1)^(b(j)) ≠ 0 by (a). Onto: for d = 0, S(0, 0) is the constants (Part I 2.7(b)) and m_(0,0) = 1; for d ≥ 1 both spaces have dimension d (1.4(c)).

*Needs:* §§1.1 and 1.4; EllipticCurveEnvironments §§2.6 and 2.7.

Compare: for every elliptic Weierstrass curve over every field, Tau Ceti describes the Riemann–Roch space of n times the point at infinity as the p + qy with 2 deg p ≤ n and 2 deg q + 3 ≤ n (`WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`), of dimension n for n ≥ 1 (`WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`). (b) is that statement in the collection's normalisation, since m_(d,i)/σ^d is x^(a(i))y^(b(i)) off 0; ModularCurves §1.3 lists the same bases for n ≤ 6 over a base. The route above does not use these.

Locators: OAI26lib EC/Weierstrass.lean (weights, mem_weights, card_weights, xpow, ypow, weight_eq, mono, mon, sec_mon, mon_of_ne, mon_top, mon_lower, leading, mono_indep, monMap, monMap_bijective, coeff, coeff_expansion, Sec.expansion).

*Status:* T1.

**Checks.**

- The weights of 2 are {0, 2}, giving σ² and X; those of 3 are {0, 2, 3}, giving σ³, σX and Y (a(3) = 0, b(3) = 1), and Y(0) = −1 = (−1)^(b(3)).
- i = 1 gives (a(1), b(1)) = (0, 1) by truncated subtraction, with 2·0 + 3·1 = 3 ≠ 1: no monomial has weight 1, which is why 1 is excluded; i = 5 gives (1, 1) and i = 7 gives (2, 1), of weights 5 and 7.
- The monomials x^(a(i))y^(b(i)) with i ≤ n a weight are exactly the x^a and x^ay with 2a ≤ n and 2a + 3 ≤ n of Tau Ceti's description, n of them for n ≥ 1.

### Examples

The addition law at the numerical witness of the Conventions and the value ε(2u) = −1 at the 2-torsion (1.1); the section of S(2, a + b) built from two residue sections (1.2); x = X/σ² as an elliptic function on T² ∖ {0} (1.3); the pencil σ², X and the failure of surjectivity onto S(4, 0) (1.5); the basis σ³, σX, Y of S(3, 0) (1.6).

### Dependencies

1.1 needs EllipticCurveEnvironments §§2.4–2.7 and 3.8, ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1, ThetaFunctionsAndUnitsOfCMLattices §6.1 and EllipticFunctionsLiouvilleTheory §2.1, with the Tau Ceti declarations of the Weierstrass sigma function. 1.2 needs EllipticCurveEnvironments §§2.4–2.7 and 3.8. 1.3 needs §§1.1 and 1.2 and EllipticCurveEnvironments §§2.5–2.7 and 3.8. 1.4 needs EllipticCurveEnvironments §§2.6 and 2.7 and Tau Ceti's theta functions with characteristics. 1.5 needs §1.4 and EllipticCurveEnvironments §2.7. 1.6 needs §§1.1 and 1.4 and EllipticCurveEnvironments §§2.6 and 2.7.

## Layer 2: discs and quadratic functions

A metric at a place is compared with a disc function, which at the places over primes measures how close a point is to the origin of the curve, and is built from a quadratic function obtained as a doubling limit. This layer states the disc function with its ultrametric law and chord estimates, the same law over every nonarchimedean valued field, and quadratic functions on abelian groups with a doubling limit under a one-sided bound.

### 2.7 The disc function and good primes

Let a theta model be given (Part I 3.10(c)).

(a) The *disc function* at a place w is ρ_w : T² → ℝ with ρ_g(P) = |g·P| (the norm of T²) at an archimedean place g, and, at a place w over a prime, ρ_w(0) = 0 and ρ_w(P) = max(1, |x(P)|_w)^(−1/2) for P ≠ 0. At every place: ρ_w(−P) = ρ_w(P); 0 ≤ ρ_w ≤ 1; ρ_w(P) = 0 if and only if P = 0; ρ_w(P + Q) ≤ ρ_w(P) + ρ_w(Q); ρ_w(P + Q) ≤ loss_w(2)·max(ρ_w(P), ρ_w(Q)), with the two rearrangements ρ_w(P) ≤ loss_w(2)·max(ρ_w(P + Q), ρ_w(Q)) and ρ_w(Q) ≤ loss_w(2)·max(ρ_w(P), ρ_w(P + Q)), and the same three with P − Q in place of P + Q; and ρ_w(nP) ≤ loss_w(n)·ρ_w(P) for n ∈ ℕ.

(b) At a place w over a prime: for P ≠ 0, ρ_w(P)²·max(1, |x(P)|_w) = 1 and ρ_w(P)³·max(1, |y(P)|_w) = 1; ρ_w(P) = 1 if and only if P ≠ 0 and |x(P)|_w ≤ 1, and then |x(P)|_w ≤ 1 and |y(P)|_w ≤ 1; for all P, Q, ρ_w(P + Q) ≤ max(ρ_w(P), ρ_w(Q)) and ρ_w(nP) ≤ ρ_w(P) for n ∈ ℕ.

(c) At a place w over a prime, if ρ_w(P) = ρ_w(Q) = 1: max(1, |m(P, Q)|_w)·ρ_w(P + Q) = 1 when P + Q ≠ 0; |x(P) − x(Q)|_w ≤ ρ_w(P − Q) and |y(P) − y(Q)|_w ≤ ρ_w(P − Q); |Δ|_w ≤ max(|3x(P)² + a|_w, |2y(P)|_w)²; and √(|Δ|_w)·ρ_w(P − Q) ≤ max(|x(P) − x(Q)|_w, |y(P) − y(Q)|_w).

(d) For every ξ ∈ ℂ there is P ≠ 0 with x(P) = ξ. Δ ≠ 0. If p is good, then p does not divide Δ, |Δ|_w = 1 at every place w over p, and −16(4a³ + 27b²) ≠ 0 in every field of characteristic p.

Route. (a) P ↦ g·P is an additive bijection (Part I 3.10(d)); the norm of T² is even, at most 1/2, zero only at 0, subadditive, and |nP| ≤ n|P| (Part I 1.1); at the places over primes these follow from (b), the loss being 1 (0.17(d)). (b) The first identity is the definition. If |x| > 1, then |y|² = |x³ + ax + b| = |x|³ (|a|, |b| ≤ 1 by 0.17(a)), so |y| = |x|^(3/2); if |x| ≤ 1, |y| ≤ 1. The ultrametric law: for P, Q, P + Q ≠ 0 write x₁ = x(P), x₂ = x(Q), x₃ = x(P + Q) and t = y(P) − m·x₁ with m = m(P, Q); the chord of Part I 3.8(d) and 3.9(b) gives x₃ = m² − x₁ − x₂, x₁x₂ + x₂x₃ + x₃x₁ = a − 2mt and x₁x₂x₃ = t² − b. Then min(|x₁|, |x₂|) ≤ max(1, |x₃|): otherwise, say |x₁| ≥ |x₂| > max(1, |x₃|); then |x₁x₂ + x₂x₃ + x₃x₁| = |x₁x₂| > 1 ≥ |a|, so |2mt| = |x₁x₂|, while |m|² ≤ |x₁| and |t|² ≤ max(|x₁x₂x₃|, 1); if |x₁x₂x₃| ≥ 1 this gives |x₁|²|x₂|² ≤ |x₁|²|x₂||x₃|, so |x₂| ≤ |x₃|, and otherwise |x₁|²|x₂|² ≤ |x₁|, so |x₁||x₂|² ≤ 1; both contradict the assumption. In terms of ρ this is ρ(P + Q) ≤ max(ρ(P), ρ(Q)); the cases where P, Q or P + Q is 0 are immediate; nP by induction. (c) Slope: x(P + Q) = m² − x(P) − x(Q) with |x(P)|, |x(Q)| ≤ 1, so max(1, |x(P + Q)|) = max(1, |m|)². Distances: for P ≠ Q apply the chord to P and −Q (x(−Q) = x(Q), y(−Q) = −y(Q)) with slope m′: y(P) + y(Q) = m′(x(P) − x(Q)) and m′(y(P) − y(Q)) = x(P)² + x(P)x(Q) + x(Q)² + a (Part I 3.9(a)), both of absolute value at most 1, while ρ(P − Q) = 1/max(1, |m′|); if |m′| ≤ 1 the bounds are at most 1 = ρ(P − Q), otherwise |x(P) − x(Q)| ≤ 1/|m′| and |y(P) − y(Q)| ≤ 1/|m′|. Discriminant: the identity of Part I 3.9(a), −16(4a³ + 27b²) = d²·16((3x)² − 4d) + (2y)²·4(−4(3x)³ − 27y² + 18(3x)d) with d = 3x² + a, on the curve, with |x|, |y| ≤ 1. Lower bound: 3x(P)² + a = m′(y(P) − y(Q)) + (2x(P) + x(Q))(x(P) − x(Q)) and 2y(P) = m′(x(P) − x(Q)) + (y(P) − y(Q)), so max(|3x(P)² + a|, |2y(P)|) ≤ max(1, |m′|)·max(|x(P) − x(Q)|, |y(P) − y(Q)|), which is the right side divided by ρ(P − Q); combine with the discriminant bound. (d) Part I 3.8(b) with y a square root of ξ³ + Aξ + B (ℂ is algebraically closed, Mathlib `IsAlgClosed.exists_pow_nat_eq`); Δ ≠ 0 as 4a³ + 27b² ≠ 0; a good p is at least 5 and so does not divide 16, and |Δ|_w = 1 by 0.17(a).

*Needs:* §0.17; EllipticCurveEnvironments §§1.1, 3.8, 3.9, 3.10 and 4.11; Mathlib `IsAlgClosed.exists_pow_nat_eq`.

The ultrametric law of (b) and the clauses of (c) are the case K = ℂ, |·| = |·|_w of 2.7a, through the isomorphism of T² with the points of y² = x³ + ax + b (Part I 3.10(a)).

Compare: at a place over a prime, ρ_w(P) < 1 says that P reduces to the point at infinity of y² = x³ + ax + b, and then |x(P)/y(P)|_w = ρ_w(P) by (b). The formal group and its identification with the kernel of reduction are EllipticCurves §§1.10 and 4.2; the law of (b), which says nothing unless ρ_w(P), ρ_w(Q) < 1, says that each ball {ρ_w ≤ r} with 0 ≤ r < 1 is a subgroup.

Locators: OAI26lib EC/Disk.lean (Theta.x_surj, rho, rho_inf, rho_zero, rho_neg, rho_basic, rho_x, rho_y, rho_eq_one, chord_rule, rho_ultra, rho_nsmul_le, rho_triangle, rho_add, rho_nsmul, rho_add_rules, rho_sub_rules, xy_int, slope_exact, xy_dist, jac, xy_lower) and EC/Good.lean (disc_ne, Good.not_dvd, Good.unit, Good.smooth).

*Status:* T1.

**Checks.**

- At P = Q the distance bounds of (c) read 0 ≤ ρ_w(0) = 0.
- Three samples, the origin included in each: on y² = x³ − 2 (Δ = −1728) the thirteen points nP with |n| ≤ 6 for P = (3, 5); on y² = x³ − x + 1 the thirteen points n(1, 1) with |n| ≤ 6; and on y² = x³ − 7x + 10, with P = (1, 2) and Q = (2, 2), the 41 distinct points ±nP and ±nQ with n ≤ 6 and iP + jQ with |i|, |j| ≤ 2. At the places over 2, 3, 5, 7, 11, 13 and 383, the law ρ_w(P + Q) ≤ max(ρ_w(P), ρ_w(Q)) holds for all 14133 ordered pairs of points of one sample, and the two identities of (b) at all 448 nonzero point–place pairs. Through Part I 3.10(a) these are points of T² of the theta models of these curves.
- On y² = x³ + 1, Δ = −432 = −2⁴·3³: 5 is good and |Δ|_w = 1 over 5; 3 is not, and |Δ|_w = 1/27 over 3.
- At an archimedean place the ultrametric law fails: over ℝ, on y² = x³ − 2, max(1, |x|)^(−1/2) is 3^(−1/2) ≈ 0.577 at P = (3, 5) and (1.29)^(−1/2) ≈ 0.880 at 2P, which is why (a) carries the loss factor and the archimedean disc is the norm of T².

### 2.7a The ultrametric disc law over a nonarchimedean field

Let K be a field and |·| an absolute value on K that is nonarchimedean, let a, b ∈ K with |a| ≤ 1 and |b| ≤ 1, and let W be the Weierstrass curve y² = x³ + ax + b over K (coefficients a₁ = a₂ = a₃ = 0, a₄ = a, a₆ = b), with Mathlib's group `WeierstrassCurve.Affine.Point` of its points over K. For a point P put ρ(0) = 0 and ρ(P) = max(1, |x(P)|)^(−1/2) for P ≠ 0. No condition on the discriminant, the characteristic or completeness is imposed.

(i) 0 ≤ ρ ≤ 1, ρ(−P) = ρ(P), ρ(P) = 0 if and only if P = 0, ρ(P + Q) ≤ max(ρ(P), ρ(Q)) and ρ(nP) ≤ ρ(P) for n ∈ ℤ. Hence {P : ρ(P) ≤ r} is a subgroup of W(K) for every real r ≥ 0, and {P : ρ(P) < r} for every real r > 0.

(ii) For P ≠ 0: ρ(P)²·max(1, |x(P)|) = 1 and ρ(P)³·max(1, |y(P)|) = 1. ρ(P) = 1 if and only if P ≠ 0 and |x(P)| ≤ 1, and then |y(P)| ≤ 1.

(iii) If ρ(P) = ρ(Q) = 1: max(1, |m|)·ρ(P + Q) = 1 when P + Q ≠ 0, with m Mathlib's slope of the chord or tangent through P and Q (`WeierstrassCurve.Affine.slope`); |x(P) − x(Q)| ≤ ρ(P − Q) and |y(P) − y(Q)| ≤ ρ(P − Q); with Δ = −16(4a³ + 27b²), |Δ| ≤ max(|3x(P)² + a|, |2y(P)|)²; and √|Δ|·ρ(P − Q) ≤ max(|x(P) − x(Q)|, |y(P) − y(Q)|).

Define `discFunction` as ρ, for an absolute value v : K → ℝ (Mathlib `AbsoluteValue`) and a Weierstrass curve over K: 0 at the point at infinity and max(1, v(x))^(−1/2) at an affine point (x, y). Prove the ultrametric law of (i), `discFunction_add_le_max`, and its corollary, the subgroup statement of (i) for the closed balls, `exists_addSubgroup_carrier_discFunction_le` (the ball contains 0 as ρ(0) = 0 ≤ r, and is closed under negation as ρ(−P) = ρ(P)): for v nonarchimedean (Mathlib `IsNonarchimedean`) and a curve in short normal form (Mathlib `WeierstrassCurve.IsShortNF`, so a₁ = a₂ = a₃ = 0) with v(a₄) ≤ 1 and v(a₆) ≤ 1, ρ(P + Q) ≤ max(ρ(P), ρ(Q)) for all points P, Q, and for every real r ≥ 0 some additive subgroup of the points has carrier {P : ρ(P) ≤ r}. These are the headline statements of this layer in Suggested.lean.

Route. The argument of 2.7(b)–(c), not its statement, on Mathlib's points: there |a|, |b| ≤ 1 came from 0.17(a), here it is a hypothesis. For P = (x₁, y₁), Q = (x₂, y₂) with P, Q, P + Q ≠ 0, Mathlib's slope m and x₃ = x(P + Q) satisfy the polynomial identity (X − x₁)(X − x₂)(X − x₃) = X³ + aX + b − (mX + t)² with t = y₁ − mx₁ (Mathlib `WeierstrassCurve.Affine.addPolynomial_slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.Point.add_some`), which gives the three relations used in 2.7(b) in every characteristic; the bound |2| ≤ 1 holds as |·| is nonarchimedean. For (iii), Mathlib's slope is a chord slope in the sense of Part I 3.9(a), and the discriminant identity of Part I 3.9(a) holds for a, b ∈ K (Part I 3.9(f)). Negatives and multiples: −(x, y) = (x, −y), and ρ(nP) by induction.

*Needs:* EllipticCurveEnvironments §3.9; Mathlib `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.IsShortNF`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addPolynomial_slope`, `WeierstrassCurve.Affine.Point.add_some`, `AbsoluteValue`, `IsNonarchimedean`.

2.7(b) and 2.7(c) are the case K = ℂ with the absolute value at a place over a prime, through Part I 3.10(a).

Compare: for a complete discretely valued K with uniformiser π, an equation with integral coefficients and k ≥ 1, {ρ ≤ |π|^k} is the set of points that are 0 or have |x(P)| ≥ |π|^(−2k). For K the completion F_u of the fraction field of a Dedekind domain at a height-one prime u, and a Weierstrass equation over the integers of F_u that is elliptic over F_u, this set is the k-th group of the filtration that Tau Ceti describes by the valuation of x (`WeierstrassCurve.formalPointFiltration`, `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord`), the setting of those declarations; EllipticCurves §4.2 plans the kernel of reduction over a discrete valuation ring. (i) gives the subgroup property at every radius r ≥ 0, for every nonarchimedean absolute value, with no condition on Δ.

Locators: OAI26lib EC/Disk.lean (chord_rule, the inequality min(|x₁|, |x₂|) ≤ max(1, |x₃|) from the three chord relations, for a nonarchimedean absolute value on ℂ and integer coefficients; rho_ultra, the law on T²). The statement over K is written here.

*Status:* T1; argued here.

**Checks.**

- Integrality is needed: over ℚ₅, y² = x³ + 5⁻⁶ has P = (2/25, 3/125) with ρ(P) = 1/5 and 2P = (0, 1/125) with ρ(2P) = 1 > ρ(P).
- On the cuspidal curve y² = x³ (a = b = 0, Δ = 0), P ↦ x(P)/y(P) is an isomorphism of the nonsingular points onto the additive group of K, and ρ(P) = min(1, |x(P)/y(P)|), so (i) is the ultrametric inequality of K itself: the law needs no condition on Δ.
- For complete discretely valued K, k = 1 and an integral model: {ρ ≤ |π|} = {P : P = 0 or |x(P)| ≥ |π|⁻²}, the points with x of negative valuation, the kernel of reduction.
- Radii in (i): at r = 0 the closed ball is {0}, a subgroup, while {P : ρ(P) < 0} is empty and contains no identity, which is why the strict balls are taken for r > 0; for r < 0 both sets are empty.

### 2.8 Quadratic functions and a one-sided doubling limit

Let G be an abelian group.

(a) f : G → ℝ is *quadratic* if f(x + y) + f(x − y) = 2(f(x) + f(y)) for all x, y. Then f(0) = 0, f(2x) = 4f(x), f(−x) = f(x), f(nx) = n²f(x) for n ∈ ℤ, f(x + y + z) = f(x + y) + f(y + z) + f(x + z) − f(x) − f(y) − f(z), and the polar f(x + y) − f(x) − f(y) (Mathlib's `QuadraticMap.polar` of f) is additive in each variable and symmetric; moreover f(x) = 0 for x of finite order, and f(x + t) = f(x) for t of finite order.

(b) Let f : G → ℝ with f(0) = 0 and f(x + y) + f(x − y) ≤ 2(f(x) + f(y)) for all x, y; let B ∈ ℝ with 4f(x) − B ≤ f(2x) for all x; and let *safe* be a property of elements of G such that x safe implies 2x safe and f(2x) = 4f(x). Then there is a quadratic q : G → ℝ with f(x) − B ≤ q(x) ≤ f(x) for all x and q(x) = f(x) for safe x.

Route. (a) The laws other than the two on finite order are Tau Ceti `TauCeti.QuadraticMap.map_zero_of_parallelogram`, `TauCeti.QuadraticMap.map_neg_of_parallelogram`, `TauCeti.QuadraticMap.map_zsmul_of_parallelogram`, `TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram` and `TauCeti.QuadraticMap.polar_add_left_of_parallelogram`, whose hypothesis that doubling is injective on the target holds for ℝ; symmetry is Mathlib `QuadraticMap.polar_comm`; and f is a quadratic map over ℤ by `TauCeti.QuadraticMap.ofParallelogram`. For x of order n ≥ 1, n²f(x) = f(nx) = f(0) = 0 (Mathlib `addOrderOf_nsmul_eq_zero`); for t of finite order the polar at (x, t) is additive in t and vanishes on a multiple of t that is 0, so f(x + t) − f(x) − f(t) = 0, and f(t) = 0. (b) B ≥ 0, by the lower bound at x = 0. Let f_n(x) = f(2ⁿx)/4ⁿ. The upper inequality at y = x gives f(2x) ≤ 4f(x), so f_n(x) is nonincreasing in n; by induction f_n(x) ≥ f(x) − B for all x: f_0 = f and f_(n+1)(x) = f_n(2x)/4 ≥ (f(2x) − B)/4 ≥ (4f(x) − 2B)/4 ≥ f(x) − B. So q(x) = lim f_n(x) = inf_n f_n(x) exists (Mathlib `tendsto_atTop_ciInf`), with f(x) − B ≤ q(x) ≤ f(x), q(2x) = 4q(x), and the upper inequality passes to the limit, each f_n satisfying it. Applied at (x + y, x − y) and divided using q(2x) = 4q(x), it gives 4(q(x) + q(y)) ≤ 2(q(x + y) + q(x − y)), the reverse inequality, so q is quadratic. For safe x, f_n(x) = f(x) for all n, by induction, 2ⁿx being safe.

*Needs:* Tau Ceti `TauCeti.QuadraticMap.map_zero_of_parallelogram`, `TauCeti.QuadraticMap.map_neg_of_parallelogram`, `TauCeti.QuadraticMap.map_zsmul_of_parallelogram`, `TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram`, `TauCeti.QuadraticMap.polar_add_left_of_parallelogram`, `TauCeti.QuadraticMap.ofParallelogram`; Mathlib `QuadraticMap.polar`, `QuadraticMap.polar_comm`, `addOrderOf_nsmul_eq_zero`, `tendsto_atTop_ciInf`.

Compare: under the hypotheses of (b), 0 ≤ 4f(x) − f(2x) ≤ B, so Tate's limit of HeightsRationalPointsAndObstructions §0.18 (Tau Ceti `TauCeti.tateLimit`, `TauCeti.tendsto_tateLimit`, `TauCeti.abs_tateLimit_sub_le`, `TauCeti.tateLimit_comp`, `TauCeti.tateLimit_unique`), along doubling with d = 4 and C = B, is the function q of (b), with |q − f| ≤ B/3 and uniqueness among the functions with q(2x) = 4q(x) at bounded distance from f. That section of HeightsRationalPointsAndObstructions states neither that the limit is quadratic nor the one-sided bounds; HeightsRationalPointsAndObstructions §0.36 states both, for an approximate upper parallelogram inequality (Exact supplier contracts, below), and (b) is its case A = 0, with the weaker lower bound f − B in place of f − B/3 and with the clause on safe points. The polar of (a) is the analogue of the symmetric bilinear form of a canonical height (HeightsRationalPointsAndObstructions §0.21); Tau Ceti's canonical height on an elliptic curve satisfies the parallelogram law exactly (`WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`).

Locators: OAI26lib EC/Quadratic.lean (Quadratic, zero, dbl, neg, nsmul, zsmul, tors, triple, diff, diff_apply, symm, add_tors, exists_of_upper).

*Status:* T1; the laws of (a) other than the two on finite order by citation.

**Checks.**

- On G = ℤ, f(x) = x² + 1 for x ≠ 0 and f(0) = 0 satisfies the upper inequality and the lower bound with B = 3 (but not with B = 2: 4f(1) − 2 = 6 > 5 = f(2)); its iterates are f_n(x) = x² + 4⁻ⁿ for x ≠ 0 and f_n(0) = 0, decreasing to q(x) = x² (at x = 1 the values 2, 5/4, 17/16, …), and x² + 1 − 3 ≤ x² ≤ x² + 1 for x ≠ 0. The sharper bound f − B/3 ≤ q of HeightsRationalPointsAndObstructions §0.36 holds with equality at every x ≠ 0.
- B = 0 forces f(2x) = 4f(x), every f_n equals f, and q = f.
- f(x) = |x| on ℤ satisfies the upper inequality (|x + y| + |x − y| = 2max(|x|, |y|)) but no lower bound 4|x| − B ≤ 2|x|; its iterates |x|/2ⁿ tend to 0, and f − B ≤ q fails for every B at large x: the lower bound is needed.
- On a finite group every quadratic function is 0, by the clause on finite order.

### Examples

The disc function of y² = x³ − 2 at the places over 2, 3 and 5 on the multiples of (3, 5) (2.7); the ball {ρ ≤ 1/5} at a place over 5, which contains 2P (2.7, 2.7a); the doubling limit of x² + [x ≠ 0] on ℤ (2.8).

### Dependencies

2.7 needs §0.17 and EllipticCurveEnvironments §§1.1, 3.8, 3.9, 3.10 and 4.11. 2.7a needs EllipticCurveEnvironments §3.9 and Mathlib's Weierstrass point group. 2.8 needs Tau Ceti's quadratic maps from the parallelogram law and Mathlib.

## Layer 3: metrics at a place and their existence

A metrized theta model asks, at every place of ℂ, for a distance δ_w and a quadratic N_w factorising |σ|_w, comparable with the disc function. This layer states what a metric at a place is, constructs one at the places over primes by the doubling limit of 2.8(b) and one at the archimedean places from the gauge, transported across the automorphisms of ℂ, and assembles them into a metrized theta model over every theta model.

### 3.9 Metrics at a place

Let a theta model be given.

(a) |σ(z)|_w depends only on [z], at every place w.

(b) A point P is *exact* at w if w lies over a prime p and either p is good or ρ_w(P) < 1. No point is exact at an archimedean place.

(c) For C ∈ ℝ and N, δ : T² → ℝ, (N, δ) is a *metric at w with constant C* if: 1 ≤ C; N is quadratic (2.8(a)); |σ(z)|_w = δ([z])·exp(N([z])) for all z ∈ ℝ²; ρ_w(P) ≤ C·δ(P) and δ(P) ≤ C·ρ_w(P) for all P; δ(P)²·max(1, |x(P)|_w) ∈ [1/C, C] for P ≠ 0; and δ(P) = ρ_w(P) whenever P is exact at w.

(d) A metric at w with constant C is a metric at w with every constant C′ ≥ C.

(e) *Uniqueness* (argued here). If (N, δ) and (N′, δ′) are metrics at w, with any constants, then N = N′ and δ = δ′.

Route. (a) Two lifts differ by l ∈ ℤ², σ(l + z) = μ(l, z)σ(z) (Part I 2.6(c)), and |μ(l, z)|_w = 1 (0.17(e)). (d) δ ≥ 0, as |σ|_w ≥ 0 and exp > 0; so ρ_w ≤ Cδ ≤ C′δ, δ ≤ Cρ_w ≤ C′ρ_w, and 1/C′ ≤ 1/C. (e) With C″ the larger constant, δ(P) and δ′(P) lie in [ρ_w(P)/C″, C″ρ_w(P)] and ρ_w(P) > 0 for P ≠ 0, so N − N′ = log(δ′/δ) is bounded by 2·log C″ off 0, and N(0) = N′(0) = 0. N − N′ is quadratic, the parallelogram law being linear, and a bounded quadratic function f is 0, as |f(P)| = |f(nP)|/n² for n ≥ 1 (2.8(a)); then δ = δ′ by the factorisation.

*Needs:* §§0.17, 2.7 and 2.8; EllipticCurveEnvironments §§2.6, 3.10 and 4.11.

API.

- A metric at w has δ ≥ 0 and δ(P) = 0 if and only if P = 0, since σ vanishes exactly on ℤ² (Part I 2.6(c)).
- N determines δ: δ([z]) = |σ(z)|_w·exp(−N([z])). Two metrics at w with the same N coincide.
- N vanishes at 0, is even and satisfies N(2P) = 4N(P) (2.8(a)).

Locators: OAI26lib EC/MetricAt.lean (World.v_eps, v_sigma_congr, ExactAt, MetricAt, MetricAt.mono).

*Status:* T1 (definitions; (a) and (d) by the routes given); (e) argued here.

**Checks.**

- Constant C = 1 forces δ = ρ_w, and then δ(P)²·max(1, |x(P)|_w) = 1 for P ≠ 0, which holds at the places over primes by 2.7(b).
- At a place over a good prime every point is exact, so every metric there has δ = ρ_w and N = R, the raw metric of 3.10(d) (a later section, which this Check alone uses); by (e) it is the only one.
- The comparison with ρ_w is what makes (e) true: for a nonzero additive λ : T² → ℝ (one exists, T² modulo its torsion being a nonzero ℚ-vector space), (N + λ², δ·exp(−λ²)) factorises |σ|_w as (N, δ) does and N + λ² is quadratic, but δ·exp(−λ²) is not bounded below by a multiple of ρ_w.

### 3.10 The metric at a place over a prime

Let w lie over a prime and write ρ = ρ_w and |·| = |·|_w.

(a) For P, Q, P + Q ≠ 0 with ρ(P) = ρ(Q): 1/ρ(P + Q) = max(1/ρ(P), |m(P, Q)|), and |x(P) − x(Q)|·ρ(P)³ ≤ ρ(P + Q), |y(P) + y(Q)|·ρ(P)⁴ ≤ ρ(P + Q).

(b) For P, Q, P + Q, P − Q ≠ 0: |x(P) − x(Q)|·ρ(P)²ρ(Q)² ≤ ρ(P + Q)·ρ(P − Q).

(c) The *doubling correction* is c_w(P) = max(|3x(P)² + a|·ρ(P)⁴, |2y(P)|·ρ(P)³). For P ≠ 0: c_w(P) ≤ 1; c_w(P) = 1 if ρ(P) < 1; |Δ| ≤ c_w(P); and c_w(P)·ρ(2P) = |2y(P)|·ρ(P)⁴ if 2P ≠ 0.

(d) The *raw metric* is R(P) = log(|σ(P̃)|_w/ρ_w(P)), at every place w, with R(0) = 0 (the junk value log(0/0) = 0). R(−P) = R(P), and |σ(z)|_w = ρ_w([z])·exp(R([z])) for all z. At w over a prime: exp(R(2P) − 4R(P)) = c_w(P) for P ≠ 0; R(2P) ≤ 4R(P); and R(P + Q) + R(P − Q) ≤ 2(R(P) + R(Q)).

(e) There is a metric at w with constant |Δ|² (the square of the real absolute value of Δ).

Route. (a) Put r = 1/ρ(P) = 1/ρ(Q), so max(1, |x(P)|) = max(1, |x(Q)|) = r²; x(P + Q) = m² − x(P) − x(Q) (Part I 3.8(d)). If |m| > r, |x(P + Q)| = |m|² > 1. If |m| ≤ r, |x(P + Q)| ≤ r², and ρ(P + Q) ≤ ρ(P) (2.7(b)) gives max(1, |x(P + Q)|) ≥ r²; so max(1, |x(P + Q)|) = max(r, |m|)². For the two bounds use y(P) − y(Q) = m(x(P) − x(Q)) and m(y(P) + y(Q)) = x(P)² + x(P)x(Q) + x(Q)² + a (Part I 3.9(a)), with |x| ≤ r² and |y| ≤ r³ (2.7(b)): if |m| ≤ r, ρ(P + Q) = 1/r, |x(P) − x(Q)| ≤ r² = r³/r and |y(P) + y(Q)| ≤ r³ = r⁴/r; if |m| > r, ρ(P + Q) = 1/|m|, |m||x(P) − x(Q)| = |y(P) − y(Q)| ≤ r³ and |m||y(P) + y(Q)| ≤ r⁴. (b) If ρ(P) < ρ(Q), then |x(P)| = ρ(P)⁻² > max(1, |x(Q)|), so |x(P) − x(Q)|ρ(P)²ρ(Q)² = ρ(Q)², and ρ(P ± Q) = ρ(Q) by the ultrametric law used both ways; symmetrically. If ρ(P) = ρ(Q) = s′: (a) for (P, −Q) gives |x(P) − x(Q)|s′³ ≤ ρ(P − Q) and |y(P) − y(Q)|s′⁴ ≤ ρ(P − Q); (a) for (P, Q) gives 1/ρ(P + Q) = max(1/s′, |m|); if |m| ≤ 1/s′, then ρ(P + Q) = s′ and the first bound multiplied by s′ is the claim; otherwise |m| > 1/s′ ≥ 1, ρ(P + Q) = 1/|m|, and y(P) − y(Q) = m(x(P) − x(Q)) (Part I 3.8(d)) gives |x(P) − x(Q)|s′⁴ = |y(P) − y(Q)|s′⁴/|m| ≤ ρ(P − Q)ρ(P + Q). (c) With r = 1/ρ(P): if |x| ≤ 1, |3x² + a| ≤ 1 and |2y| ≤ 1; if |x| > 1, |x| = r², |y| = r³ and |a| ≤ 1 < r⁴, and |3| = 1 or |2| = 1 (as 3 − 2 = 1): so |3x² + a|ρ⁴ ≤ 1 with equality if |3| = 1, and |2y|ρ³ = |2| ≤ 1 with equality if |3| < 1; hence c_w(P) = 1 when ρ < 1, and c_w(P) ≤ 1 always. |Δ| ≤ c_w(P): if ρ(P) < 1, |Δ| ≤ 1 = c_w(P); if ρ(P) = 1, c_w(P) = max(|3x² + a|, |2y|) ≥ max(…)² ≥ |Δ| by 2.7(c). With 2P ≠ 0, m(P, P)·2y = 3x² + a (Part I 3.8(d)), and (a) at Q = P gives 1/ρ(2P) = max(r, |m|), so c_w(P)ρ(2P) = |2y|ρ⁴·max(|m|ρ, 1)·ρ(2P)/ρ = |2y|ρ⁴. (d) σ is odd (Part I 2.6(c)) and ρ even; the identity holds at P̃ by definition (|σ(P̃)| > 0 if and only if P ≠ 0, as σ vanishes exactly on ℤ², Part I 2.6(c)) and at every lift by 3.9(a). Doubling: if 2P ≠ 0, 1.1(e) gives |σ(2P̃)| = |2y||σ(P̃)|⁴, that is ρ(2P)e^(R(2P)) = |2y|ρ(P)⁴e^(4R(P)), and (c) gives the claim; if 2P = 0, 1.1(e) gives 1 = |ε(2P̃)| = |3x² + a|ρ(P)⁴e^(4R(P)) with y(P) = 0, so c_w(P) = |3x² + a|ρ(P)⁴ = e^(−4R(P)) = e^(R(0) − 4R(P)). Hence R(2P) ≤ 4R(P) by (c) for P ≠ 0, and at P = 0 both sides are 0. The upper inequality: if P, Q, P ± Q ≠ 0, 1.1(a) at (P̃, Q̃) gives ρ(P + Q)ρ(P − Q)e^(R(P+Q)+R(P−Q)) = ρ(P)²ρ(Q)²|x(Q) − x(P)|e^(2R(P)+2R(Q)) ≤ ρ(P + Q)ρ(P − Q)e^(2R(P)+2R(Q)) by (b); if P + Q = 0 or P − Q = 0 it is R(2P) ≤ 4R(P) or R(2Q) ≤ 4R(Q); if P = 0 or Q = 0, evenness. (e) Call P safe if ρ(P) < 1 or |Δ|_w = 1. A safe P has 2P safe (ρ(2P) ≤ ρ(P)) and R(2P) = 4R(P): for P = 0 because R(0) = 0 (c_w(0) = 0 plays no part); for P ≠ 0 by (d), as c_w(P) = 1, by (c) when ρ < 1 and by |Δ|_w ≤ c_w ≤ 1 when |Δ|_w = 1. For P ≠ 0, (c)–(d), |Δ|_w ≥ |Δ|⁻¹ and |Δ| ≥ 1 (0.17(b)) give 4R(P) − log|Δ| ≤ R(2P); at P = 0 this reads −log|Δ| ≤ 0. 2.8(b) with B = log|Δ| ≥ 0 gives a quadratic N with R − B ≤ N ≤ R and N = R on safe points. Put δ(P) = ρ(P)·exp(R(P) − N(P)) ∈ [ρ(P), |Δ|·ρ(P)]. Then |σ(z)|_w = δ([z])e^(N([z])); ρ ≤ δ ≤ |Δ|ρ ≤ |Δ|²ρ; for P ≠ 0, δ(P)²max(1, |x(P)|_w) = e^(2(R−N)(P)) ∈ [1, |Δ|²]; and an exact P (p good, so |Δ|_w = 1 by 2.7(d), or ρ(P) < 1) is safe, so N(P) = R(P) and δ(P) = ρ(P).

*Needs:* §§0.17, 1.1, 2.7, 2.8 and 3.9; EllipticCurveEnvironments §§2.6, 3.8, 3.9 and 4.11.

Locators: OAI26lib EC/FiniteMetric.lean (slope_norm, dx_mul, chordal_upper, correction, correction_upper, correction_exact, correction_lower, correction_of_ne, raw, raw_zero, raw_neg, sigma_raw, raw_double, raw_le_double, raw_add, exact_or, finite_metric).

*Status:* T1.

**Checks.**

- On y² = x³ + 1 with P = (2, 3) at a place over 3: 3x² + a = 12 and 2y = 6 have absolute value 1/3, so c_w(P) = 1/3 ≥ |Δ|_w = 1/27, and 2P = (0, 1) has ρ(2P) = 1, so c_w(P)ρ(2P) = 1/3 = |2y(P)|ρ(P)⁴. Here R(2P) − 4R(P) = log(1/3) < 0: R is not quadratic, and the doubling limit is needed.
- Zero slope: on y² = x³ − 7x + 10 at a place over 5, P = (1, 2) and Q = (2, 2) have m(P, Q) = 0, P + Q = (−3, −2) and P − Q = (13, 46), all of disc function 1; (a) gives 1/ρ(P + Q) = max(1, 0) = 1, while the form ρ(P + Q) = min(ρ(P), 1/|m|) with 1/0 = 0 would give 0. In (b), |x(P) − x(Q)| = 1 ≤ ρ(P + Q)ρ(P − Q) = 1.
- The identities and bounds of (a)–(c) hold at every sampled point and pair of the curves of the Checks of 2.7 at the places over 2, 3, 5, 7, 11, 13 and 383.
- At a place over a good prime every point is safe, δ = ρ and N = R.

### 3.11 Transport of σ across automorphisms of ℂ

Fix a theta model and an automorphism g of ℂ.

(a) The *matched pairs* form the subgroup M_g of ℝ² × ℝ² of the pairs (u, u′) with g·[u] = [u′]; write P(u, u′) = [u]. The *transport ratio* is r(u, u′) = g(lead(u))/lead(u′) (lead as in Part I 2.5), a nonzero number with r(0, 0) = 1.

(b) If [u] = 0, then r(u, u′) = g(ε(u))/ε(u′) and r(u, u′)² = 1. For every matched pair (u, u′): g(σ(u)) = r·σ(u′), g(X(u)) = r²·X(u′) and g(Y(u)) = r³·Y(u′), with r = r(u, u′). For matched pairs x, y and l with P(l) = 0: r(−x) = r(x); r(x + l) = r(x)r(l)·g(φ(l₁, x₁))/φ(l₂, x₂), indices 1 and 2 naming the two components; r(2x) = r(x)⁴; and r(x + y)r(x − y) = r(x)²r(y)².

(c) Ω_g(x, y) = r(x + y)/(r(x)r(y)) is a symmetric bicharacter of M_g into ℂ; so r(x + y) = r(x)r(y)Ω_g(x, y), Ω_g(x, x) = r(x)² and r(nx) = r(x)^(n²) for n ∈ ℕ.

(d) For n ∈ ℕ and matched pairs x, y with nP(x) = nP(y) = 0: g(φ(x₁, y₁)^(2n)) = φ(x₂, y₂)^(2n). Hence for n ∈ ℕ and P, Q, P′, Q′ ∈ G_n with g·P = P′ and g·Q = Q′, g(χ_n(P, Q)) = χ_n(P′, Q′), where χ_n(P, Q) = φ(Q̃, P̃)^(2n) is the formula of Part I 1.3(c); Part I defines its Weil pairing for n ≥ 1, and at n = 0 the formula gives χ₀ = 1 on G₀ = T² (Part I 1.1(b)), so that the clause reads g(1) = 1.

Route. (b) lead = σ off the lattice and ε on it (Part I 2.5); g(x(P)) = x(g·P), g(y(P)) = y(g·P) and g(a) = a (Part I 3.10); X = σ²x and Y = σ³y off the lattice (1.1(b)), and ε² = 1 on it. r(−x) = r(x), as σ is odd and ε even. The period law: lead(l + u) = μ(l, u)lead(u) (Part I 2.6(c)). Doubling: 1.1(e) on both components, with g(A) = A when 2P = 0 ≠ P; if P = 0 the period law gives r(2x) = r(x)² = 1 = r(x)⁴. Parallelogram: if P(x − y) = 0, write x = y + l and use the period and doubling laws; if P(x + y) = 0, the same for (x, −y); otherwise apply g to 1.1(c) at the first components and compare with 1.1(c) at the second, dividing by σ(u′ + v′)σ(u′ − v′) ≠ 0. (c) Ω_g is symmetric with Ω_g(x, 0) = 1. The parallelogram law at (x + y, z) and at (y, z) gives Ω_g(x, y + z)Ω_g(x, y − z) = Ω_g(x, y)² (∗); with z = y, Ω_g(x, 2y) = Ω_g(x, y)². (∗) at (y + z, z) gives Ω_g(x, y + 2z)Ω_g(x, y) = Ω_g(x, y + z)², and (∗) at (y + z, y − z) gives Ω_g(x, 2y)Ω_g(x, 2z) = Ω_g(x, y + z)²; so Ω_g(x, y + 2z) = Ω_g(x, y)Ω_g(x, 2z). For P(l) = 0 the period law gives Ω_g(x, l) = g(φ(l₁, x₁))/φ(l₂, x₂) and Ω_g(x, y + l) = Ω_g(x, y)Ω_g(x, l). Every z is 2u + l with u matched (halve the first lift and take any lift of its image under g) and P(l) = 0, so Ω_g(x, y + z) = Ω_g(x, y)Ω_g(x, z); symmetry gives the other variable. Ω_g(x, x) = r(2x)/r(x)² = r(x)², and r((n + 1)x) = r(nx)r(x)Ω_g(x, x)ⁿ = r(x)^((n+1)²). (d) Put t = g(φ(x₁, y₁))/φ(x₂, y₂). As P(nx) = P(ny) = 0, (c) gives Ω_g(y, nx) = tⁿ and Ω_g(x, ny) = t^(−n) (φ being alternating), while Ω_g(y, nx) = Ω_g(x, y)ⁿ = Ω_g(x, ny); so t^(2n) = 1. For χ_n take x, y over Q, P: χ_n(P, Q) = φ(Q̃, P̃)^(2n), and for n ≥ 1 the same power at any other lifts (Part I 1.3(c)); at n = 0 every such power is 1.

*Needs:* §1.1; EllipticCurveEnvironments §§1.1, 1.3, 2.5, 2.6 and 3.10.

Compare: for n ≥ 1, through Part I 1.3(d) (χ_n is the analytic Weil pairing), (d) is the Galois equivariance of the Weil pairing (Tau Ceti `WeierstrassCurve.weilPairing_torsionGaloisAction`) for the automorphisms of ℂ; the route above does not use it.

Locators: OAI26lib EC/Ratio.lean (fiber, Match, first, second, point, ratio, ratio_ne, ratio_zero, eps_ratio, ratio_sq, sigma_ratio, X_ratio, Y_ratio, ratio_neg, ratio_period, ratio_double, ratio_parallelogram, cross, cross_symm, cross_period, cross_add, transport, polar, ratio_add, polar_self, ratio_nsmul, phase_natural, chi_natural).

*Status:* T1.

**Checks.**

- For g the identity and the diagonal pairs (u, u), r = 1 and Ω_g = 1; for the pair (u, u + l) with l ∈ ℤ², r = lead(u)/lead(u + l) = μ(l, u)⁻¹, a root of unity.
- r(nx) = r(x)^(n²) at n = 0 gives r(0) = 1, and at n = 2 the doubling law r(2x) = r(x)⁴; a bicharacter-valued ratio with r(2x) = r(x)² would contradict (c) unless r(x)² = 1.
- At n = 2, χ₂ takes the values ±1, which every automorphism of ℂ fixes, as (d) requires.
- At n = 0, G₀ = T² and χ₀ = 1, and (d) reads g(1) = 1; χ₀ is not perfect (Part I 1.3(c) asserts perfectness for n ≥ 1 only), and the comparison with Tau Ceti's Weil pairing above is for n ≥ 1.

### 3.12 The metric at the archimedean places

Fix a theta model.

(a) N_∞(P) = log|γ(P, P)| (γ the gauge) is quadratic on T². The *basic distance* δ_∞(P) = |σ(P̃)|/exp(N_∞(P)) satisfies |σ(z)| = δ_∞([z])·exp(N_∞([z])) for all z, δ_∞ ≥ 0, and δ_∞(P) = 0 if and only if P = 0.

(b) There is a continuous F : ℝ² → [0, ∞) with F(0) = 1 and δ_∞([z]) = |κ(z)|·F(z) for all z; δ_∞ is continuous on T².

(c) There is C_∞ ≥ 1 with δ_∞(P) ≤ C_∞·|P| and |P| ≤ C_∞·δ_∞(P) for all P.

(d) For P, Q ≠ 0: δ_∞(P + Q)δ_∞(P − Q) = δ_∞(P)²δ_∞(Q)²|x(Q) − x(P)|.

(e) There is C_x ≥ 1 with δ_∞(P)²·max(1, |x(P)|) ∈ [1/C_x, C_x] for P ≠ 0.

(f) For each automorphism g of ℂ there is a quadratic N_g on T² with |g(σ(z))| = δ_∞(g·[z])·exp(N_g([z])) for all z.

(g) There is C_arch such that for every automorphism g of ℂ, (N_g, P ↦ δ_∞(g·P)) is a metric at the place g with constant C_arch.

Route. (a) γ is a bicharacter of T² (Part I 2.5), so γ(P + Q, P + Q)γ(P − Q, P − Q) = γ(P, P)²γ(Q, Q)²; the identity at other lifts by 3.9(a); δ_∞(P) = 0 exactly when σ(P̃) = 0, that is when P = 0 (Part I 2.6(c)). (b) F(z) = |θ̂(c(z))|·exp(−π·v(z)·Im c(z)), with θ̂ the difference quotient of θ(τ, ·) at 0 (Mathlib `dslope`, continuous with θ̂(0) = θ′(τ, 0) = 1 by Part I 2.4(a)), from σ(z) = sθ(τ, c(z))q(z, z), |q(z, z)| = exp(−π·v(z)·Im c(z))·|γ([z], [z])| (Part I 2.5) and κ = s·c; continuity on T² as [·] is a quotient map (Mathlib `Topology.IsQuotientMap.continuous_iff`). (c) On the closed ball |z| ≤ 1/2, F > 0 (a zero gives δ_∞([z]) = 0, so [z] = 0 as σ vanishes exactly on ℤ² (Part I 2.6(c)), and then z = 0, where F = 1), so F ∈ [1/C₀, C₀] by compactness (Mathlib `isCompact_closedBall`, `IsCompact.exists_bound_of_continuousOn`); with a′ and b′ the operator norms of κ and κ⁻¹, |κ(P̃)| ≤ a′|P| and |P| ≤ b′|κ(P̃)| (Mathlib `ContinuousLinearMap.le_opNorm`), so C_∞ = C₀·max(1, a′, b′) works. (d) Absolute values in 1.1(a), with N_∞ quadratic. (e) Choose Q ≠ 0 with x(Q) = 0 (2.7(d)); H(P) = max(δ_∞(P)², δ_∞(P + Q)δ_∞(P − Q)/δ_∞(Q)²) is continuous and positive on the compact T² (at P = 0 the second term is δ_∞(Q)δ_∞(−Q)/δ_∞(Q)² > 0), so H ∈ [1/C_x, C_x]; by (d), H(P) = δ_∞(P)²·max(1, |x(P)|) for P ≠ 0. (f) Put N_g(P) = log(|g(σ(P̃))|/δ_∞(g·P)) for P ≠ 0 and N_g(0) = 0; the identity holds, both sides vanishing exactly over 0 (Part I 2.6(c)), by 3.9(a). For a matched pair x of 3.11, exp(N_g(P(x))) = |r(x)|·exp(N_∞(g·P(x))) (3.11(b); at P(x) = 0 both sides are 1); so the parallelogram law of |r| (3.11(b)) and the quadraticity of N_∞ give that of N_g, every pair of points being P(x), P(y) for matched pairs x, y (take u′ the lift of g·[u]). (g) C_arch = max(C_∞, C_x), from (c) and (e): ρ_g(P) = |g·P|; for P ≠ 0, g·P ≠ 0 and |x(g·P)| = |g(x(P))|; no point is exact at an archimedean place.

*Needs:* §§0.17, 1.1, 2.7, 2.8, 3.9 and 3.11; EllipticCurveEnvironments §§1.1, 2.4, 2.5, 2.6, 3.8 and 3.10; Mathlib `dslope`, `Topology.IsQuotientMap.continuous_iff`, `isCompact_closedBall`, `IsCompact.exists_bound_of_continuousOn`, `ContinuousLinearMap.le_opNorm`.

Locators: OAI26lib EC/ArchMetric.lean (archQ, exp_archQ, archQuad, archD, archMetric, archD_nonneg, archD_eq_zero, archFactor, archContinuous, arch_compare, arch_chord, arch_x, arch_transport, arch_metric).

*Status:* T1.

**Checks.**

- For the trivial gauge, N_∞ = 0 and δ_∞(P) = |σ(P̃)|; F(0) = 1 is the normalisation θ′(τ, 0) = 1 of Part I 2.4(a), so δ_∞(P)/|κ(P̃)| → 1 as P → 0.
- As P → 0, δ_∞(P)²·|x(P)| → 1, since x([z]) = ℘_τ(c(z))/s² behaves like 1/κ(z)² near 0 and F(0) = 1: consistent with (e), and with the value 1 that Part I 4.11(c) prescribes at the places over good primes.
- For g the identity, N_g = N_∞, since then r = 1 on the diagonal pairs (3.11, Checks).

### 3.13 Existence of the metric datum

For every theta model E (Part I 3.10(c)) there is a metrized theta model (Part I 4.11(c)) whose underlying theta model is E. The statement has no hypothesis; with Part I 3.10(b)–(c), every pair of integers a, b with 4a³ + 27b² ≠ 0 has a metrized theta model.

Route. Let C_arch be the constant of 3.12(g), n₀ ∈ ℕ with n₀ > max(C_arch, |Δ|²), and C_geo = n₀ + |a| + |b| + 1, a natural number with |a| + |b| ≤ C_geo and max(C_arch, |Δ|²) ≤ C_geo. At each place w choose a metric (N_w, δ_w) with constant C_geo: from 3.12(g) at the archimedean places and from 3.10(e) at the places over primes, enlarged by 3.9(d). The laws of Part I 4.11(c): the factorisation |σ(z)|_w = δ_w([z])exp(N_w([z])) and the parallelogram law of N_w are fields of a metric; the bounds on δ_w²·max(1, |x|_w) are the x-field; at an archimedean g, δ_g(P) ≤ C_geo·|g·P| and |g·P| ≤ C_geo·δ_g(P) since ρ_g(P) = |g·P|; at g over p and P ≠ 0 with p good or |g(x(P))| > 1: in the second case ρ²·|x| = 1 with |x| > 1 gives ρ(P) < 1 (2.7(b)); so P is exact, δ_g(P) = ρ_g(P), and δ²·max(1, |x|) = 1 (2.7(b)).

*Needs:* §§0.17, 2.7, 3.9, 3.10 and 3.12; EllipticCurveEnvironments §§3.10 and 4.11.

By 4.14(g) the functions δ_w and N_w of a metrized theta model are determined by its theta model; the metrized theta model of this statement is therefore unique up to the constant C_geo. The laws that a base of Part I 4.12 asks of its metrics (on the seed points, at the auxiliary prime and at the bad primes) are not consequences of this statement, and the existence of environments (Part I 4.14(d)) is not proved here.

Locators: OAI26lib EC/MetricExists.lean (Model.exists_geo), whose statement has no hypothesis and no class argument and whose proof chooses the metrics place by place; here the statement is an existence statement and nothing is chosen in a definition.

*Status:* T1.

**Checks.**

- For (a, b) = (0, 1), Δ = −432 and |Δ|² = 186624, so C_geo is at least 186627 by this construction; it is a natural number at least 1 with |a| + |b| = 1 ≤ C_geo, as Part I 4.11(c) requires.
- At a place over a good prime p the metric of 3.10(e) has δ = ρ (3.10, Checks), so the law of Part I 4.11(c) at good p, δ²·max(1, |x|) = 1, holds by 2.7(b).

### Examples

The doubling correction of (2, 3) on y² = x³ + 1 at the place over 3 (3.10); the transport ratio of the identity automorphism (3.11); the basic distance for the trivial gauge (3.12); the constant C_geo for y² = x³ + 1 (3.13).

### Dependencies

3.9 needs §§0.17, 2.7 and 2.8 and EllipticCurveEnvironments §§2.6, 3.10 and 4.11. 3.10 needs §§0.17, 1.1, 2.7, 2.8 and 3.9 and EllipticCurveEnvironments §§2.6, 3.8, 3.9 and 4.11. 3.11 needs §1.1 and EllipticCurveEnvironments §§1.1, 1.3, 2.5, 2.6 and 3.10. 3.12 needs §§0.17, 1.1, 2.7, 2.8, 3.9 and 3.11, EllipticCurveEnvironments §§1.1, 2.4, 2.5, 2.6, 3.8 and 3.10, and Mathlib's compactness and difference quotients. 3.13 needs §§0.17, 2.7, 3.9, 3.10 and 3.12 and EllipticCurveEnvironments §§3.10 and 4.11.

## Layer 4: estimates on metrized theta models

Every metrized theta model, whether built by 3.13 or given otherwise, satisfies the same estimates at every place, with one slack factor that is 1 at the places over good primes. This layer states them, and the weights through which the absolute value of a theta section factorises into distances to its zeros.

### 4.14 Estimates

Let E be a metrized theta model (Part I 4.11(c)), w a place, δ = δ_w, N = N_w, ρ = ρ_w and |·| = |·|_w.

(a) N is quadratic, so (2.8(a)) N(0) = 0, N(−P) = N(P), N(nP) = n²N(P), N vanishes on points of finite order and N(P + T) = N(P) for T of finite order; δ ≥ 0, δ(P) = 0 if and only if P = 0, and δ(−P) = δ(P).

(b) w is *standard* if it lies over a good prime; no archimedean place is standard. The *slack* is s_w = 1 if w is standard and s_w = max(2, C_geo) otherwise; 1 ≤ s_w, loss_w(2) ≤ s_w and s_w ≤ max(2, C_geo).

(c) For P ≠ 0, Z = δ(P)²·max(1, |x(P)|) satisfies Z ≤ s_w and 1 ≤ s_w·Z. For all P: δ(P) ≤ s_w·ρ(P), ρ(P) ≤ s_w·δ(P) and δ(P) ≤ s_w. At a standard place δ = ρ; at a place over a prime, δ(P) = ρ(P) whenever ρ(P) < 1.

(d) For P, Q ≠ 0: δ(P)²δ(Q)²|x(P) − x(Q)| = δ(P + Q)δ(P − Q). For z, u ∈ ℝ²: |ψ_z(u)| = δ([u] + [z])·exp(N([u] + [z])).

(e) |a| ≤ s_w and |b| ≤ s_w; δ(P)²|x(P)| ≤ s_w and δ(P)³|y(P)| ≤ s_w⁵; if P, Q, P + Q ≠ 0 and 0 ≤ r ≤ δ(P), δ(Q), δ(P + Q), then |m(P, Q)|·r ≤ s_w².

(f) For z ∈ ℝ², with H = exp(2N([z])) and F = max(|σ(z)|², |X(z)|): H ≤ s_w·F and F ≤ s_w·H; and |Y(z)| ≤ s_w⁵·exp(3N([z])).

(g) *Uniqueness* (argued here). If E′ is a metrized theta model with the same underlying theta model as E, then δ′_w = δ_w and N′_w = N_w at every place w.

Route. (a) The quadratic law is a field of the metrized theta model (Part I 4.11(c)); |σ(z)| = δ([z])e^(N([z])) with σ vanishing exactly on lifts of 0 and odd (Part I 2.6(c)). (b) loss_w(2) is 2 or 1 (0.17(d)). (c) At a standard place Z = 1 (the last law of Part I 4.11(c)); otherwise Z ∈ [1/C_geo, C_geo] ⊆ [1/s_w, s_w]. At a place over a prime ρ²max(1, |x|) = 1 (2.7(b)), so (δ/ρ)² = Z ∈ [1/s_w, s_w] and δ/ρ ∈ [1/s_w, s_w] as s_w ≥ 1; at an archimedean g the two comparison laws with C_geo ≤ s_w; δ ≤ s_wρ ≤ s_w. Where ρ(P) < 1 at a place over a prime, |x(P)| = ρ⁻² > 1, so the last law gives δ²|x| = 1 = ρ²|x|. (d) Absolute values in 1.1(a), the factors e^N cancelling by the parallelogram law; ψ_z(u) = σ(u + z)φ(z, u) with |φ|_w = 1 (0.17(e)). (e) Over a prime |a|, |b| ≤ 1 (0.17(a)); at archimedean places |a| + |b| ≤ C_geo ≤ s_w. δ²|x| ≤ Z ≤ s_w and δ² ≤ Z ≤ s_w. From y² = x³ + ax + b: δ⁶|y|² ≤ δ⁶|x|³ + |a|δ⁴(δ²|x|) + |b|δ⁶ ≤ s_w³ + s_w·s_w²·s_w + s_w·s_w³ ≤ 3s_w⁴ ≤ s_w¹⁰ at archimedean places, where s_w ≥ 2; over a prime the ultrametric inequality bounds it by the largest term, at most s_w⁴; so δ³|y| ≤ s_w⁵. Slope: m² = x(P + Q) + x(P) + x(Q) (Part I 3.8(d)), so |m|²r² ≤ 3s_w ≤ s_w⁴ at archimedean places and |m|²r² ≤ s_w over a prime. (f) If [z] ≠ 0: |σ|² = δ²e^(2N) and |X| = δ²|x|e^(2N), so F = Z·H with Z as in (c); if [z] = 0: X = 1, σ = 0 and N(0) = 0, so F = H = 1. |Y| = δ³|y|e^(3N) off the lattice; on it |Y| = |ε| = 1. (g) With C the larger of the two constants C_geo, the x-laws of Part I 4.11(c) give (δ′_w/δ_w)² ∈ [1/C², C²] off 0, so N_w − N′_w = log(δ′_w/δ_w) is bounded, and it is quadratic and vanishes at 0; it is 0 as in the route of 3.9(e), and then δ′_w = δ_w.

*Needs:* §§0.17, 1.1, 2.7 and 2.8; EllipticCurveEnvironments §§2.6, 3.8 and 4.11.

Compare (argued here): with ν = −log δ_w off 0, the factorisation of |σ|_w, 1.1(e) and (a) give ν(2P) = 4ν(P) − log|2y(P)|_w for P, 2P ≠ 0, and (c) gives |ν(P) − ½·log max(1, |x(P)|_w)| ≤ ½·log s_w; these are the doubling equation and the bounded comparison that HeightsRationalPointsAndObstructions §0.24 states for its elliptic Néron function ν_v (2y is the division polynomial ψ₂ there). For w = g over the place v of ℚ, P ↦ P_w = (g(x(P)), g(y(P))), with 0 ↦ the point at infinity, is a group isomorphism of T² onto the points of y² = x³ + ax + b over the completed algebraic closure at v (Part I 3.9(c)–(d) and 3.10(a)), where ν_v is defined. Two functions with both properties differ by a bounded D with D(2P) = 4D(P) for P, 2P ≠ 0, so D(P) = 4⁻ⁿD(2ⁿP) = 0 if no 2ⁿP is 0: −log δ_w(P) = ν_v(P_w) at every such P. This identification is not used by the routes of this roadmap.

Locators: OAI26lib EC/Metric.lean (quad, logN_zero, logN_neg, logN_nsmul, logN_tors, logN_add_tors, delta_nonneg, delta_eq_zero, delta_pos, delta_zero, delta_neg, StandardAt, slack, slack_fin, slack_good, slack_inf, slack_basic, one_le_slack, slack_max, Cgeo_ge, delta_x, delta_compare, delta_le, delta_good, delta_small, chordal, v_psi, v_coeff, delta_xy, slope_three, X_bounds, Y_bound).

*Status:* T1; (g) and the comparison with Néron functions argued here.

**Checks.**

- The archimedean bounds use s_w ≥ 2: 3s⁴ ≤ s¹⁰ and 3s ≤ s⁴ hold for s ≥ 3^(1/3) ≈ 1.44 and fail at s = 1, so with a slack of 1 at the archimedean places the route's bounds fail, and (e) itself can fail: δ = 1, x = 1 and a = b = 1 meet (c) and |a|, |b| ≤ s with s = 1, and give δ³|y| = √3 > 1 = s⁵; at s = 2 the sum s³ + 2s⁴ = 40 ≤ 2¹⁰.
- At a standard place s_w = 1 and (c) reads δ = ρ and δ²·max(1, |x|) = 1, the last law of Part I 4.11(c).
- (f) at z = 0: H = F = 1 and |Y(0)| = 1 ≤ s_w⁵.

### 4.15 Weights and the size of theta sections

Let E be a metrized theta model and w a place.

(a) The polar of N_w is ⟨P, Q⟩ = N_w(P + Q) − N_w(P) − N_w(Q): symmetric, additive in each variable (2.8(a)), and zero when P or Q has finite order.

(b) For d ∈ ℤ and z, x ∈ ℝ², the *weight* is W(d, z, x) = exp(d·N_w([x]) + ⟨[x], [z]⟩) > 0. Then W(d + e, z + t, x) = W(d, z, x)W(e, t, x); W(d − e, z − t, x) = W(d, z, x)/W(e, t, x); W(0, 0, x) = 1; W depends on z only through [z]; W(d, z, x) = 1 when [x] has finite order, in particular at x = 0; W(d, z, x + y) = W(d, z + dy, x)W(d, z, y); W(d, z, mx) = W(m²d, mz, x) for m ∈ ℤ; W(nd, nz, x) = W(d, z, x)ⁿ for n ∈ ℕ; and W(n, Σ_i a_i, x) = ∏_i W(1, a_i, x) for a_1, …, a_n ∈ ℝ².

(c) |ψ_z(x)|_w/W(1, z, x) = exp(N_w([z]))·δ_w([x] + [z]); if [z] ≠ 0, |ψ_z(x)/σ(z)|_w/W(1, z, x) = δ_w([x] + [z])/δ_w([z]).

(d) If f ∈ S(d, z) is not identically 0, there are n ∈ ℕ with d = n, points P_1, …, P_n ∈ T² and c > 0 with |f(x)|_w/W(d, z, x) = c·∏_i δ_w([x] − P_i) for all x. For every f ∈ S(d, z), zero included, there are P_1, …, P_k with k = max(d, 0) and c ≥ 0 with the same identity.

Route. (a)–(b) The exponents: N_w(x + y) = N_w(x) + N_w(y) + ⟨x, y⟩ and N_w(mx) = m²N_w(x), with the bilinearity of the polar (2.8(a)). (c) 4.14(d): N_w([x] + [z]) = N_w([x]) + N_w([z]) + ⟨[x], [z]⟩. (d) Part I 2.7(b): f = c₀φ(l, ·)²∏_(i<n)ψ_(a_i) with c₀ ≠ 0, l ∈ ℤ² and l + Σ_i a_i = z; |φ|_w = 1 (0.17(e)), W depends only on [z] = [Σ_i a_i], W(n, Σ_i a_i, x) = ∏_i W(1, a_i, x), and (c) for each factor gives c = |c₀|_w·∏_i exp(N_w([a_i])) and P_i = −[a_i]; for f = 0 take c = 0.

*Needs:* §§0.17, 2.8 and 4.14; EllipticCurveEnvironments §§2.6, 2.7 and 4.11.

Locators: OAI26lib EC/Weight.lean (polarN, polarN_def, polarN_swap, polarN_tors, weight, weight_pos, weight_add, weight_zero, weight_zero_zero, weight_tors, weight_at_zero, weight_sub, weight_relabel, weight_translate, weight_pull, weight_pow, cost_psi, cost_psi_ratio, weight_prod_psi, cost_factor, cost_zero, cost_bound_factor).

*Status:* T1.

**Checks.**

- On G = ℤ with N(x) = x², the polar is 2xz and W(d, z, x) = exp(dx² + 2xz); every law of (b) holds identically in d, e, z, t, x, y, m and n (checked on random integers), and W(d, z, 0) = 1.
- (d) at f = σ ∈ S(1, 0): σ = ψ_0, so n = 1, P_1 = 0 and c = exp(N_w(0)) = 1, and |σ(x)|_w/W(1, 0, x) = δ_w([x]), the factorisation of Part I 4.11(c) with N_w([x]) = log W(1, 0, x).
- For d < 0 every f ∈ S(d, z) is 0 and k = 0: the identity reads 0 = 0·(empty product).

### Examples

The slack of a metrized theta model at a standard place, at a place over a bad prime and at an archimedean place (4.14); the weight of σ and the factorisation of |σ|_w (4.15).

### Dependencies

4.14 needs §§0.17, 1.1, 2.7 and 2.8 and EllipticCurveEnvironments §§2.6, 3.8 and 4.11. 4.15 needs §§0.17, 2.8 and 4.14 and EllipticCurveEnvironments §§2.6, 2.7 and 4.11.

## Relation to the manuscripts

OAI26BSD §3.2, "Evaluating sections on a translated torsion grid" (p. 24), and OAI26TSF §2.2, "Discriminant and height estimates for points on a torsor" (p. 20), use the objects of this part. The jet evaluations, transfer operators and their estimates (OAI26BSD Definitions 3.4–3.5, p. 25, and Theorem 3.7, pp. 25–26) are outside it. The differences, one each:

1. OAI26BSD Definition 3.4 (p. 25): the manuscript states that the jet evaluation on the grid is an isomorphism, taking the equality of dimensions from the Riemann–Roch theorem; here the dimension count is 1.4(c), and the sampling isomorphism of 1.4(b) uses values, not jets, at generic points, not at a grid.
2. OAI26BSD Definition 3.6 (p. 25) and Theorem 3.7(iv) (p. 26): the manuscript states characters χ_p from a trivialised Poincaré fibre; here the Weil pairing χ_n is that of Part I 1.3(c), and its equivariance under the automorphisms of ℂ is 3.11(d).
3. OAI26BSD §3.2.2 (p. 26): the manuscript states the canonical metric of Θ = O_E([0]) by iterating doubling with a bounded log ratio to a projective metric; here, at a place over a prime, the metric is a doubling limit with a one-sided bound from an upper parallelogram inequality (2.8(b), 3.10(e)), and at the archimedean places it is explicit, |σ|/|γ(P, P)| transported by the ratio of 3.11 (3.12).
4. OAI26BSD §3.2.2 (p. 26): the manuscript states that at almost all finite places ‖σ‖ is the absolute value of the parameter on the formal open unit disc and 1 off it; here δ_w = ρ_w at every place over a good prime and wherever ρ_w < 1 (4.14(c)), with ρ_w = 1 exactly off the disc |x|_w > 1 (2.7(b)); Part III (EllipticCurveEnvironmentsPartIII) plans to compare ρ_w with x/y in its §1(a).
5. OAI26BSD §3.2.2 (p. 26): the manuscript states that at infinity a point of order n is at distance at least a constant over n from 0 and that ‖σ‖ is comparable with that distance; here 3.12(c) gives δ_∞ comparable with |P| with one constant, and Part III plans to state the torsion bound in its §1(g).
6. OAI26BSD §§3.2.2–3.2.4 (pp. 26–28): the manuscript states Cauchy estimates on Tate algebras and the maximum principle; this part has no counterpart (compare the plan of Part III, its §§2–4).
7. OAI26TSF Definition 2.9 (p. 22): the manuscript states the canonical metric making [2]*Θ ≅ Θ^⊗4 an isometry, by contraction by 1/4; 3.10 and 3.12–3.13 give the metric data of this roadmap, with the constant C_geo in place of the manuscript's bounded log ratio, and 4.14(g) shows that they are determined by the theta model. The canonical point metrics of HeightsRationalPointsAndObstructions §0.23 are made by the same contraction for a polarised projective variety; no identification with them is made here.
8. OAI26TSF Definition 2.7 (p. 20), the log root discriminant, and the Minkowski estimates of OAI26TSF §2.2 have no counterpart in this part.

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- EllipticCurveEnvironmentsPartIII, the next part of this family: it plans to use 1.1, 1.3, 1.6, 2.7, 2.8, 3.9, 3.11, 3.13, 4.14 and 4.15, with the clauses 1.3(b), 1.6(b), 2.7(a), (b), (d), 2.8 and 4.15(b)–(d), and to state environments for every elliptic curve over ℚ over the metrized theta models that 3.13 provides, given the existence statement of Part I 4.14(d) as a hypothesis.
- EllipticCurveTorsorPoints plans to use 2.7, 2.8, 3.11, 3.13 and 4.14, with 2.7(b)–(d), 2.8(a), 3.11(b) and 4.14(c)–(d); EllipticCurveTorsorPointsPartIII plans to use 1.1, 1.4, 1.5, 1.6, 2.7, 3.11, 4.14 and 4.15, with 1.5, 3.11(a) and 4.14(c)–(d); EllipticCurveTorsorPointsPartIV plans to use 2.7 and 4.14, with 2.7(b), (d) and 4.14(c); EllipticCurveTorsorPointsPartV plans to use 2.7 and 4.14. Those of their statements made on Mathlib's point groups can use 2.7a.
- AmbientAbelianVarietiesPartIII plans to use 2.8(a), quadratic functions on abelian groups.
- Every consumer of the metrized theta models of Part I 4.11(c) can use 3.13 for the existence of one over each theta model.

## Scope and ownership

This roadmap owns: the absolute values of integers and the loss factor at the places of ℂ (0.17), which belong with the places of Part I 4.11(a) and are stated here, where the disc function and the metrics use them; the addition law of σ in the collection's normalisation with the sections X and Y, and the comparison of θ with Weierstrass's σ at the lattice Λ_τ (1.1); zeta sums, mild functions, ζ-fillings and residue sections (1.2); regularity on sets and elliptic functions on subsets of T² (1.3); sampling, the dimension of S(d, z) and interpolation bases (1.4); the pencil trick for theta sections (1.5); the Weierstrass basis of S(d, 0) (1.6); the disc function at every place of ℂ with its ultrametric law and chord estimates, and the consequences of goodness for the discriminant (2.7(d)), good primes themselves being Part I's (4.11(b)); the ultrametric disc law over every nonarchimedean valued field (2.7a); the laws of quadratic functions on abelian groups at points of finite order, and the one-sided doubling limit with its safe clause (2.8); metrics at a place and exact points (3.9); the raw metric, the doubling correction and the metric at the places over primes (3.10); the transport ratio, its bicharacter and the equivariance of χ_n (3.11); the archimedean metric from the gauge (3.12); the existence of the metric datum over every theta model (3.13); the estimates on metrized theta models and the slack (4.14); weights and the factorisation of |f|_w (4.15). LocalDifferentsThroughEmbeddings §4.10 states 0.17(a)–(d) and the root-of-unity clause of 0.17(e) for its worlds, which are the places of Part I 4.11(a); 0.17, earlier in the merge order, is their owner.

Stated by other roadmaps and cited: theta data, theta sections, their calculus, division and factorisation, the coordinates and the slope, curves given by coordinates, theta models, places and metrized theta models (Part I, EllipticCurveEnvironments §§1.1–1.3, 2.4–2.7, 3.8–3.10 and 4.11); Weierstrass's lattice sigma function (ModularCurvesPartII §1.4a), its logarithmic derivative (SpecialFunctionsLame §5.1) and its addition and duplication laws (ThetaFunctionsAndUnitsOfCMLattices §6.1); Liouville's theorem for entire periodic functions (EllipticFunctionsLiouvilleTheory §2.1).

Compared, not used as prerequisites: Hermite's decomposition (EllipticFunctionsLiouvilleTheory §3.1), compared in 1.2; the dimension of theta spaces of lattices and complex tori and theta functions with characteristics (ThetaFunctionsAndUnitsOfCMLattices §1.2, AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2, SpecialFunctionsTheta §1.5), compared in 1.4; Max Noether's theorem (CanonicalModelsAndGonality §3.7), compared in 1.5; the pole bases of an elliptic curve (ModularCurves §1.3), compared in 1.6; the formal group and the reduction filtration (EllipticCurves §§1.10 and 4.2), compared in 2.7 and 2.7a; Tate's limit, the symmetric bilinear form of a canonical height, canonical point metrics and local Néron functions (HeightsRationalPointsAndObstructions §§0.18, 0.21, 0.23 and 0.24), compared in 2.8, 4.14 and the relation to the manuscripts.

General forms stated by their owners: the base-point-free pencil trick for function fields (CanonicalModelsAndGonality §3.10), of which 1.5 is the genus-one case in the collection's normalisation; Tate's limit under an approximate upper parallelogram inequality (HeightsRationalPointsAndObstructions §0.36), of which 2.8(b) is the case A = 0 with a safe clause. Each statement here keeps its own route.

Already in the library and cited, not restated: Mathlib's p-adic norms and the nonarchimedean norm of ℂ_p, difference quotients, compactness, the polar of a function and monotone convergence, Weierstrass curves with their point groups, the short normal form, slopes and addition polynomials; Tau Ceti's Weierstrass sigma and zeta functions with the zeros, oddness, derivative at 0, quasi-periods, logarithmic derivative and the addition and duplication laws of σ, the dimension of theta functions with characteristics, quadratic maps from the parallelogram law, Tate's limit, the Riemann–Roch spaces of multiples of the point at infinity, the formal filtration of the points of an elliptic curve with an integral equation over the completion of the fraction field of a Dedekind domain at a height-one prime, and the Galois equivariance of the Weil pairing.

This roadmap does not treat: the laws a base of Part I 4.12 asks of its metrics (values on seed points, at the auxiliary prime and at the bad primes); the existence statement of environments (Part I 4.14(d)); the local parameter, torsion distances and the Cauchy estimates of Part III; the jet evaluations, transfer operators and their estimates of OAI26BSD §3.2.

## Exact supplier contracts

### From Mathlib

- `PadicComplex.norm_extends'`, `PadicComplex.isNonarchimedean`, `Padic.norm_p`, `Padic.norm_int_le_one`, `Padic.norm_intCast_lt_one_iff`, `Padic.norm_eq_zpow_neg_valuation`, `padicValInt_dvd`, `IsNonarchimedean`, `AbsoluteValue` (0.17, 2.7a): the norm of ℂ_p extends that of ℚ_p and is nonarchimedean; |p|_p = 1/p; integers have p-adic norm at most 1, less than 1 exactly when p divides them, and equal to p^(−v) with p^v dividing them.
- `IsAlgClosed.exists_pow_nat_eq` (2.7(d)): square roots in ℂ.
- `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.IsShortNF`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addPolynomial_slope`, `WeierstrassCurve.Affine.Point.add_some` (2.7a): the point group of a Weierstrass curve over a field (decidable equality on the field), with no condition on the discriminant, the short normal form a₁ = a₂ = a₃ = 0, the slope of the chord or tangent, the x-coordinate of a sum, and the factorisation of the addition polynomial as −(X − x₁)(X − x₂)(X − x₃).
- `QuadraticMap.polar`, `QuadraticMap.polar_comm`, `addOrderOf_nsmul_eq_zero`, `tendsto_atTop_ciInf` (2.8): the polar f(x + y) − f(x) − f(y), its symmetry, the order of an element killing it, and the convergence of a nonincreasing sequence bounded below to its infimum.
- `dslope`, `AnalyticAt`, `Module.finrank`, `FiniteDimensional`, `LinearMap.finrank_range_add_finrank_ker` (1.2, 1.4, 1.5, 3.12): difference quotients, analyticity, dimensions and rank–nullity.
- `Topology.IsQuotientMap.continuous_iff`, `isCompact_closedBall`, `IsCompact.exists_bound_of_continuousOn`, `ContinuousLinearMap.le_opNorm` (3.12): continuity through a quotient map, compactness of closed balls, bounds of continuous functions on compact sets, operator norms.

### From Tau Ceti

- `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean`: `PeriodPair.weierstrassSigma` (the canonical product z∏(1 − z/l)exp(z/l + z²/(2l²))), `PeriodPair.weierstrassSigma_eq_zero_iff` (zeros exactly on the lattice), `PeriodPair.analyticOrderAt_weierstrassSigma_coe` (simple zeros), `PeriodPair.weierstrassSigma_neg` (odd), `PeriodPair.hasDerivAt_weierstrassSigma_zero` (derivative 1 at 0), `PeriodPair.logDeriv_weierstrassSigma` (σ′/σ = ζ off the lattice) (1.1).
- `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Zeta.lean`: `PeriodPair.weierstrassZeta_add_coe` (ζ(z + l) = ζ(z) + η(l)) (1.1(g)).
- `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Addition.lean`: `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub` (σ(u + v)σ(u − v) = (℘(v) − ℘(u))σ(u)²σ(v)² for u, v off the lattice), `PeriodPair.weierstrassSigma_two_mul` (σ(2z) = −℘′(z)σ(z)⁴ for all z) (1.1); `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/ReducedSigma.lean`: `PeriodPair.reducedSigma_add_mul_reducedSigma_sub`, `PeriodPair.reducedSigma_two_mul` (the same laws for the reduced sigma function; compared in 1.1).
- `TauCeti/NumberTheory/ModularForms/JacobiTheta/Sections.lean`: `TauCeti.finrank_thetaSections` (for k ≥ 1 and Im τ > 0 the theta functions with characteristics of level k form a space of dimension k) (1.4(c)).
- `TauCeti/Analysis/Complex/AppellHumbert/LatticeSigma.lean`: `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData`; `TauCeti/Analysis/Complex/AppellHumbert/Frobenius.lean`: `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar` (compared in 1.4).
- `TauCeti/FieldTheory/FunctionField/RiemannRoch/Pencil.lean`: `TauCeti.mem_riemannRochSpace_add_poles_iff` (the pencil 1, z in degree at least 2g − 1; compared in 1.5).
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean`: `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`, `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity` (compared in 1.6).
- `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`: `WeierstrassCurve.formalPointFiltration`, `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` (for a Weierstrass curve over the integers of the completion F_u of the fraction field of a Dedekind domain at a height-one prime u, elliptic over F_u: for k ≥ 1 the k-th group of the formal filtration consists of 0 and the points whose x has valuation at least exp(k)²; compared in 2.7a).
- `TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean`: `TauCeti.QuadraticMap.map_zero_of_parallelogram`, `TauCeti.QuadraticMap.map_neg_of_parallelogram`, `TauCeti.QuadraticMap.map_zsmul_of_parallelogram`, `TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram`, `TauCeti.QuadraticMap.polar_add_left_of_parallelogram`, `TauCeti.QuadraticMap.ofParallelogram` (a function satisfying the parallelogram law into a group where doubling is injective is a quadratic map over ℤ) (2.8(a)).
- `TauCeti/NumberTheory/Height/TateLimit.lean`: `TauCeti.tateLimit`, `TauCeti.tendsto_tateLimit`, `TauCeti.abs_tateLimit_sub_le`, `TauCeti.tateLimit_comp`, `TauCeti.tateLimit_unique` (compared in 2.8); `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean`: `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law` (compared in 2.8).
- `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Galois.lean`: `WeierstrassCurve.weilPairing_torsionGaloisAction` (compared in 3.11).

### From TauCetiRoadmap.EllipticCurveEnvironments

Part I, the base of this roadmap. Used: §1.1 (the torus, its norm, lifts and grids G_n), §1.3 (Hamel projections, the phase and the Weil pairing χ_n), §2.4 (θ and L in the normalisation of the chart), §2.5 (theta data, σ, ψ_z, ε, μ, lead, changes of frame, local expressions, D_(d,z), S(d, z), regularity), §2.6 (the calculus of theta sections and the laws of σ and ψ_z), §2.7 (division, gluing, factorisation, "generically", and the comparison with Tau Ceti's theta functions), §3.8 (the coordinates, ζ, the slope and the chord law on T²), §3.9 (chord slopes, the discriminant identity, curves given by coordinates and their comparison with Mathlib's points), §3.10 (theta models and the action of the automorphisms of ℂ) and §4.11 (places of ℂ, good primes and metrized theta models). Assumed: every statement of these sections holds for every Hamel projection, as Part I states.

### From TauCetiRoadmap.ModularCurvesPartII

- §1.4a (1.1): the lattice sigma function, entire, odd, with σ′(0) = 1, simple zeros exactly on the lattice, and its quasi-periods with the oriented Legendre relation; implemented by Tau Ceti `PeriodPair.weierstrassSigma` and its lemmas above.

### From TauCetiRoadmap.SpecialFunctionsLame

- §5.1 (1.1): the logarithmic derivative of the lattice sigma function is Tau Ceti's ζ off the lattice; implemented by Tau Ceti `PeriodPair.logDeriv_weierstrassSigma`.

### From TauCetiRoadmap.ThetaFunctionsAndUnitsOfCMLattices

- §6.1 (1.1): its clause (c), the addition and duplication laws σ_W(u + v)σ_W(u − v) = (℘(v) − ℘(u))σ_W(u)²σ_W(v)² for u, v off the lattice and σ_W(2z) = −℘′(z)σ_W(z)⁴; implemented by Tau Ceti `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub` and `PeriodPair.weierstrassSigma_two_mul`.
- §1.2 (compared in 1.4): the dimension m of the theta functions of degree m for an Appell–Humbert multiplier.

### From TauCetiRoadmap.AbelianSchemesWithThetaStructuresAndTheirCohomology

- §1.2 (compared in 1.4): Frobenius' dimension formula.

### From TauCetiRoadmap.EllipticFunctionsLiouvilleTheory

- §2.1 (1.1(g)): an entire function with every lattice vector as a period is constant.
- §3.1 (compared in 1.2): Hermite's decomposition of an elliptic function into translates of ζ and its derivatives.

### From TauCetiRoadmap.SpecialFunctionsTheta

- §1.5 (compared in 1.4): theta functions of order N with characteristics in {0, 1}.

### From TauCetiRoadmap.ModularCurves

- §1.3 (compared in 1.6): the bases 1; 1, x; 1, x, y; …; 1, x, y, x², xy, x³ of the functions with a pole of order at most n ≤ 6 at the origin of an elliptic curve over a base.

### From TauCetiRoadmap.EllipticCurves

- §§1.10 and 4.2 (compared in 2.7 and 2.7a): the formal group over a complete valued field, its identification with the kernel of reduction, and the reduction filtration over a discrete valuation ring.

### From TauCetiRoadmap.CanonicalModelsAndGonality

- §3.7 (compared in 1.5): Max Noether's theorem, whose route names the base-point-free pencil trick.
- §3.10 (compared in 1.5): the base-point-free pencil trick. Assumed of it: for a function field F/k of one variable, divisors D and E, s, t ∈ L(D) not both zero, and the base divisor B of the pencil (B(P) = D(P) + min(ord_P s, ord_P t), the largest B ≥ 0 with s, t ∈ L(D − B)), the sequence 0 → L(E − D + B) → L(E)² → L(D + E), with c ↦ (tc, −sc) and (a, b) ↦ sa + tb, is exact; hence the image of (a, b) ↦ sa + tb has dimension 2ℓ(E) − ℓ(E − D + B), and when B = 0 the map is onto if and only if ℓ(D + E) = 2ℓ(E) − ℓ(E − D). Its corollary: if k is algebraically closed in F, F has genus one, B = 0, deg D ≥ 1, and either deg E > deg D, or deg E = deg D and E − D is not principal, the map is onto. 1.5 is this corollary in the collection's normalisation, with its own route.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §§0.18, 0.21, 0.23 and 0.24 (compared in 2.8, 4.14 and the relation to the manuscripts): Tate's limit along a self-map with its two-sided bound and uniqueness, the symmetric bilinear form of a canonical height, canonical point metrics made by contraction, and the elliptic Néron function with ν(2P) = 4ν(P) − log|ψ₂(P)|_v.
- §0.36 (compared in 2.8): Tate's limit under an approximate upper parallelogram inequality. Assumed of it: for an abelian group G, real numbers A and B, and f : G → ℝ with f(x + y) + f(x − y) ≤ 2f(x) + 2f(y) + A for all x, y and 4f(x) − B ≤ f(2x) for all x, one has −B ≤ f(2x) − 4f(x) ≤ 3A/2 for all x, and Tate's limit q of f along doubling with d = 4 (its §0.18) satisfies the parallelogram law q(x + y) + q(x − y) = 2q(x) + 2q(y) and f − B/3 ≤ q ≤ f + A/2. 2.8(b) is its case A = 0, with the bound f − B ≤ q there weaker than f − B/3 ≤ q, and with a clause on safe points; 2.8(b) keeps its own route.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name: NumberTheory/RankCircuits/EC (World, MetricAt, Addition, Zeta, Regular, RR, Weierstrass, Disk, Good, Quadratic, FiniteMetric, Ratio, ArchMetric, MetricExists, Metric, Weight).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (file paper.pdf of its preprint folder); machine-written, not refereed. Cited by printed number and page: §3.2 (p. 24); Definitions 3.4–3.6 (p. 25); Theorem 3.7 (pp. 25–26, clause (iv) on p. 26); §3.2.2 (p. 26); §§3.2.3–3.2.4 (pp. 27–28).
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, same repository; machine-written, not refereed. Cited by printed number and page: §2.2 and Definition 2.7 (p. 20); Definition 2.9 (p. 22).
- [DLMF23] NIST Digital Library of Mathematical Functions, §23.6 "Relations to Other Functions", equation (23.6.9): Weierstrass's sigma function through θ₁ and the quasi-period η₁.
