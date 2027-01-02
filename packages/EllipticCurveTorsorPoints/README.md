# Roadmap: elliptic curve torsor points

**Summary.** This roadmap serves the finiteness of Tate–Shafarevich groups of abelian varieties over number fields, stated from named inputs in TateShafarevichFiniteness: for elliptic curves over ℚ the source collection composes the headlines of two later parts, two prescribed reductions (EllipticCurveTorsorPointsPartIV) and the reduction of finite Tate–Shafarevich groups over ℚ to seeds (EllipticCurveTorsorPointsPartV), with one named input, both resting on EllipticCurveTorsorPointsPartIII. This first part builds what they start from: heights and twists on an elliptic curve over ℚ, the Tate–Shafarevich group inside the classes of twists, and the finiteness of classes of bounded period.

An elliptic curve y² = x³ + ax + b (a, b ∈ ℤ, 4a³ + 27b² ≠ 0) is presented by a *metrized theta model* E: its complex points form the torus T² = (ℝ/ℤ)², on which the automorphisms of ℂ act through the coordinates, with a metric at every place of ℂ (a *world*: an automorphism of ℂ or an isomorphism ℂ ≅ ℂ_p). The height, an adelic sum of local Green functions, is a nonnegative quadratic function on the algebraic points, over a number field K the canonical height relative to K divided by 2[K : ℚ]. A *twist* of E is a cocycle on Aut(ℂ) with values in T², algebraic and trivial on the fixer of a number field, with a centre at every isomorphism ℂ ≅ ℂ_p and a real point: a torsor under the curve, locally trivial everywhere.

For an elliptic Weierstrass curve W over ℚ, let Ш_loc(W/ℚ) be the classes in its Galois cohomology H¹(ℚ, W(ℚ̄)), with locally constant cocycles, that are trivial at ℝ and at every ℚ_p. The headline theorems:

- *Ш inside classes of twists.* For a frame of W on a metrized theta model E and every embedding j : ℚ̄ → ℂ, the induced map λ_j from H¹(ℚ, W(ℚ̄)) to the classes of E is injective, and for j through a real closure it maps Ш_loc(W/ℚ) onto the classes of twists of E. So Ш_loc(W/ℚ), and with it Tau Ceti's Tate–Shafarevich group of W, is finite exactly when E has finitely many classes of twists.
- *Bounded periods.* For every metrized theta model E and every m ≥ 1, the classes x of twists of E with m·x = 0 are finitely many.
- *Reduction to unbounded periods.* If for every metrized theta model E there is N such that, for every m ≥ N, no twist of E of period m is killed by m, then Ш_loc(W/ℚ) is finite for every elliptic W over ℚ.

Through a frame the three become statements about Mathlib's points W(ℂ): Tau Ceti's Tate–Shafarevich group of W is isomorphic, as a group, to the subgroup formed by the classes of twists of W(ℂ), these have finite m-torsion, and the group is finite once, for all large m, no twist of W(ℂ) of period m is killed by m.

How it sits in Tau Ceti. EllipticCurveEnvironments and its Parts II and III give theta models, metrics and short models; LocalDifferentsThroughEmbeddings and its Part II the Galois theory of ℂ over its subfields, isomorphisms ℂ ≅ ℂ_p, the adelic sum and the laws of local differents; TateShafarevichFiniteness owns the finiteness statement the descent lands in; AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartV build the abelian case on this roadmap.

## How to read the build

Layer 1 fixes the parameters of the construction. Layer 2 treats points over subfields of ℂ, the Green function and the chord, and the height with its laws. Layer 3 treats twists, their fields of definition and hardness, division fields and their ramification, the splitting field of a killed cocycle, and the approximation property, which is a definition here. Layer 4 treats classes and periods, frames (with the transport of twists to Mathlib's points), the Tate–Shafarevich group inside the classes of twists, and bounded periods. A closing section compares the roadmap with the manuscript.

## Conventions

- **Numbering.** The family's other parts cite this one as §1–§17 with their clause letters. Here the minor id is that number and the major id the layer: §1 is 1.1, §§2–5 are 2.2–2.5, §§6–13 are 3.6–3.13 and §§14–17 are 4.14–4.17, so that "§n(x)" in the family's numbering is clause (x) of the section whose minor id is n (§16(d) is 4.16(d)). Clauses this roadmap adds take the next free letter of their section: 3.8(d), 3.10(e), 3.12(d), 4.15(c)–(d), 4.16(f)–(i) and 4.17(e). The family's §18, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 4.
- **Citations of the family.** The other roadmaps of the family are cited by the ids their layers give them, the minor id being the section number of the family's numbering: LocalDifferentsThroughEmbeddings §§1–2 are its 1.1–1.2, §§3–4 its 2.3–2.4, §§5–9 its 3.5–3.9 and §§10–12 its 4.10–4.12, and "statement k" of its class of place data is statement k of its 3.8(b); LocalDifferentsThroughEmbeddingsPartII §1(a) and (c) are its 1.1(a) and (c), its §2 is its 1.2 and its §1(b) its 1.3, and "law k" is law k of its 1.1(a); EllipticCurveEnvironments §§1–3 are its 1.1–1.3, §§4–7 its 2.4–2.7, §§8–10 its 3.8–3.10 and §§11–14 its 4.11–4.14; EllipticCurveEnvironmentsPartII §§1–6 are its 1.1–1.6, §§7–8 its 2.7–2.8, §§9–13 its 3.9–3.13 and §§14–15 its 4.14–4.15; EllipticCurveEnvironmentsPartIII §§1–4 are its 1.1–1.4, §§5–9 its 2.5–2.9, §§10–14 its 3.10–3.14 and §§15–17 its 4.15–4.17. Each of these roadmaps is a supplier of this one.
- **The curve.** E is a metrized theta model (EllipticCurveEnvironments §4.11(c)) on its theta model (§3.10(c)): integers a, b with 4a³ + 27b² ≠ 0, the torus T² whose points are written P, Q, the coordinates x(P), y(P) with x(0) = y(0) = 0, and the action P ↦ g·P of every field automorphism g of ℂ, additive, with x(g·P) = g(x(P)) and y(g·P) = g(y(P)). P̃ is the lift of P of EllipticCurveEnvironments (Conventions); G_n is the grid of the points killed by n (§1.1(b)); Δ = −16(4a³ + 27b²); a prime p is *good* if p ≥ 5 and p ∤ 4a³ + 27b² (§4.11(b)), and *bad* otherwise.
- **Worlds.** A world w is a place of ℂ (EllipticCurveEnvironments §4.11(a)): an automorphism of ℂ, or a field isomorphism e : ℂ → ℂ_p (a *pad* at p), with absolute value |·|_w. At w, δ_w, N_w and C_geo are the data of the metrized theta model (§4.11(c)), ρ_w is the disc function (EllipticCurveEnvironmentsPartII §2.7(a)), and s_w is the slack, 1 at a world over a good prime and max(2, C_geo) otherwise (EllipticCurveEnvironmentsPartII §4.14(b)). At a world given by a pad e we write |·|_e, ρ_e and s_e.
- **Fields inside ℂ.** Amb is the set of subfields of ℂ, AutC the group of all field automorphisms of ℂ, alg the algebraic closure of ℚ in ℂ, "g fixes K" means g(z) = z for every z ∈ K, fixer K is the subgroup of the g fixing K (Mathlib `IntermediateField.fixingSubgroup`), of index [K : ℚ] when K is a number field, and g|_K is the restriction (LocalDifferentsThroughEmbeddings §§1.1–1.2); hull K, actions of fixer F on sets with orb_K, fld_K and Stab are those of its §1.2(e)–(h); padQ e and padAlg e are the copy of ℚ_p and the elements algebraic over it (§2.3(a)), inertia e and localDiff(K, e) are those of §2.4; w·g is the world with |z|_(w·g) = |g(z)|_w, and place_K, Over, field-finite functions and the adelic sum asum are those of §§4.11–4.12. For a number field K: R_K = log|disc K|/[K : ℚ] (PressureLawsAndTaggedPackets, Conventions); Unram(K, p) means p ∤ disc K, and diffLog(K, p) = −log‖disc K‖_p/[K : ℚ] (PressureLawsAndTaggedPacketsPartIII, Conventions); adelicCost K = 100(1 + log[K : ℚ])² + R_K (LocalDifferentsThroughEmbeddings §3.8(a)).
- **The class of laws of local differents** (LocalDifferentsThroughEmbeddingsPartII §1.1(a)) holds, by the theorem of its §1.3. Sections 3.10, 3.11, 3.12 and 4.17 use it, and no statement of this roadmap is conditional on it.
- **Logarithms.** log 0 = 0, as for Mathlib's `Real.log`.
- **Conventions with witnesses.**
  - *Cocycles of a left action.* AutC acts on T² on the left, (gh)·P = g·(h·P). A cocycle satisfies c(gh) = c(g) + g·c(h), the twisted action is g∗P = g·P + c(g), and the boundary of a point is ∂Q(g) = g·Q − Q. Witness: ∂Q is a cocycle, as ghQ − Q = (gQ − Q) + g·(hQ − Q); the right-action law c(gh) = c(h) + h·c(g) would require ghQ = hgQ, false for complex conjugation g, an automorphism h with h(∛2) = ζ₃∛2 and a point Q with x(Q) = ∛2: x(ghQ) = gh(∛2) = ζ₃²∛2 while x(hgQ) = hg(∛2) = ζ₃∛2.
  - *Worlds are acted on from the right.* |z|_(w·g) = |g(z)|_w, so |z|_((w·g)·h) = |h(z)|_(w·g) = |g(h(z))|_w = |z|_(w·(gh)).
  - *Normalisation of the height.* |height(P) − ½·ht(x(P))| ≤ ½·asum(w ↦ log s_w) for algebraic P, with ht = Mathlib's `NumberField.absLogHeight₁` (2.4, 4.15(c)): the height is half the absolute Néron–Tate height for the divisor 2(O); over a number field K it is Tau Ceti's canonical height divided by 2[K : ℚ].
  - *Period.* The period of a twist is the additive order of its class, 0 when the order is infinite; the trivial twist has period 1.
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | a twist (3.6): a cocycle on AutC with centres, admitting a real point | the twists of curves of EllipticCurves Layer 5, Tau Ceti's `WeierstrassCurve.quadraticTwist` |
  | height (2.4), −asum(log green) | Tau Ceti's `WeierstrassCurve.Affine.Point.canonicalHeight`, relative to the field (4.15(c) relates them); the Néron–Tate heights ĥ_L of HeightsRationalPointsAndObstructions §0.19; the height ht of an algebraic number |
  | the period of a twist (4.14) | periods of lattices |
  | a frame (4.15): an equivariant bijection W(ℂ) → T² | the frame bicharacters of EllipticCurveEnvironments §2.5 |
  | the centre ctr(e) of a twist at a pad (3.6) | the centre of an embedding of LocalDifferentsThroughEmbeddings §3.9 |
  | hard, Input, Fine, Often, Box, edge, tag | the collection's names, defined where they appear |
  | the constants a = 200, A, B, C, D, d, g, h, L, P, r, W, X of a parameter (1.1) | the coefficients a, b of the curve, a Weierstrass curve W, g ∈ AutC, a field L, a point P: a constant of 1.1 is always read at the parameter u |

- **Statuses and sources.** Each section carries a status, as the family uses them. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections. *Definitions*: the section defines and proves nothing beyond what it marks T1. A clause *argued here* is proved by the route written in this roadmap and has no counterpart in the collection's Lean. Outside the clauses argued here, every theorem of 1.1–4.17 restates a declaration of its locator that the collection's Lean development proves by a closed term. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness and RC = lean/OAI/NumberTheory/RankCircuits; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript (M2), cited by printed number and page; it serves only the comparison after Layer 4. Both texts are machine-written and unrefereed. Backticked names are Mathlib or Tau Ceti declarations, except the names `ComplexPoint`, `autAct`, `IsAlgebraicPoint`, `Twist`, `Twist.cls`, `Twist.KilledBy`, `boundary` and `TwistClassGroup` of 4.15(d) and the theorems `exists_addMonoidHom_sha_twistClasses` (4.16(i)), `finite_twistClasses_nsmul_eq_zero` and `finite_sha_of_not_killedBy_period` (4.17(e)), which are the declarations of [Suggested.lean](Suggested.lean) in the namespace TauCetiRoadmap.EllipticCurveTorsorPoints.

## Layer 1: parameters

The construction of points in the later parts is controlled by one natural number t and the sizes derived from it. This layer fixes them, with the group Γ of the later parts' gates and the horizontal sums, edges and tags on it.

### 1.1 Parameters

(a) A *parameter* u, the *base parameter* of the construction, is a natural number t = t(u) ≥ exp(10^100), with r = 2^t (a natural number), X = r as a real number, h = log X, L = 100h and the constants A = 2000 and B = 2·10^8. "For all large u" means for all u in the filter of large parameters, the preimage under t of the filter of neighbourhoods of +∞: the property holds for every u with t(u) ≥ N, for some N. The further constants are a = 200 and C = 2·10^7. Derived sizes: P = X^100; D = 2^(100Bt) = r^(100B) = X^(2·10^10) = P^B; d = 2^(10000t) = X^10000; W = 2^(6000100t) = X^6000100; Γ = (ℤ/D)², and Box is the set of maps {0, …, d − 1} → {0, …, W − 1}. Then #Γ = D², and g = log #Γ = 200·B·h.

(b) t, r, D, d, W > 0 and X, P, h, L, g > 0; t, r, X, h, P and L tend to +∞ along large u.

(c) For q : {0, …, d − 1} → Γ, x ∈ Box, z ∈ Γ and an integer b with 0 ≤ b < r, with Γ = (ℤ/D)² and the d, W, r of (a): the *horizontal sum* is horiz(q, x) = Σ_i x_i·q_i ∈ Γ; an *edge* is a nonzero map e : {0, …, d − 1} → ℤ with all values in {−1, 0, 1}; and the *tag* is tag(q, e, x, z, b) = Σ_i (x_i + b·e_i)·q_i + z ∈ Γ.

Route (T1). (a) D = 2^(100Bt) = (2^t)^(100B) = r^(100B) = X^(100B) with 100B = 2·10^10, and P^B = X^(100B); log #Γ = 2 log D = 2·100B·t·log 2 = 200B·h, as h = t·log 2. (b) t ≥ exp(10^100) > 0 and h = t·log 2 > 0; the limits hold since 2^t → ∞ and log and x ↦ x^100 are increasing and unbounded (Mathlib `Real.tendsto_log_atTop`, `Filter.tendsto_pow_atTop`). (c) Definitions.

*Needs:* Mathlib `ZMod`, `Filter.comap`, `Filter.atTop`, `Real.tendsto_log_atTop`, `Filter.tendsto_pow_atTop`.

Locators: OAI26lib SF/Base.lean (Param, large, a, A, C, B, r, r_eq, X, P, h, L, D, D_dyadic, D_eq, D_real, d, d_dyadic, d_eq, d_real, W, W_dyadic, W_eq, W_real, Γ, Box, card_Γ, g, g_eq, t_pos, r_pos, D_pos, d_pos, W_pos, X_pos, P_pos, h_pos, L_pos, g_pos, tendsto_t, tendsto_r, tendsto_X, tendsto_h, tendsto_P, tendsto_L, IsEdge, tag, horiz).

*Status:* T1.

**Checks.**

- At t = 1 (excluded by the bound, used only for the arithmetic): r = 2, D = 2^(2·10^10), #Γ = 2^(4·10^10) and g = 4·10^10·log 2 = 200B·log 2 = 200B·h.
- log D = 100B·t·log 2 = B·log P, as log P = 100·t·log 2: reading D as X^B, with P and X exchanged, would give a value of log D a hundred times smaller.
- tag(q, e, x, z, 0) = horiz(q, x) + z for every edge e: the tag of b = 0 does not see the edge, and tag(q, e, x, z, b) − tag(q, e, x, z, 0) = b·Σ_i e_i·q_i.

### Examples

The sizes at t = 1 (1.1, Checks); the tag at b = 0, a horizontal sum shifted by z.

### Dependencies

1.1 needs Mathlib only.

## Layer 2: heights on a metrized theta model

The height of the collection is an adelic sum of local Green functions, one at each world. This layer states points over subfields of ℂ and algebraic points; the Green function, the chord and the exact quasi-parallelogram law, rigidity of bounded quadratic functions and transport across automorphisms and worlds; the height with its laws; and three local tools used by the later parts.

### 2.2 Points over subfields

For K ∈ Amb, E(K) = {P ∈ T² : g·P = P for every g fixing K}, a subgroup of T²; E(alg) is the group of *algebraic* points.

(a) P ∈ E(K) if and only if x(P), y(P) ∈ K; E(K) ⊆ E(L) for K ⊆ L; E(K) ⊆ E(alg) for a number field K; every algebraic P lies in E(K) for some number field K; g·P is algebraic if and only if P is, and g·P ∈ E(g(K)) if and only if P ∈ E(K).

(b) If the orbit {g·P : g fixes alg} lies in a finite set, P is algebraic.

(c) For n ≥ 1, nP is algebraic if and only if P is; G_n ⊆ E(alg); so every point of finite order is algebraic.

Route (T1). (a) LocalDifferentsThroughEmbeddings §1.1(d) applied to x(P) and y(P), with x(g·P) = g(x(P)), y(g·P) = g(y(P)), and g·P = P whenever g fixes x(P) and y(P) (EllipticCurveEnvironments §3.10(d)); a number field containing x(P) and y(P) by LocalDifferentsThroughEmbeddings §1.2(a); and h fixes g(K) if and only if g⁻¹hg fixes K. (b) The orbits of x(P) and y(P) under the g fixing alg are finite, so x(P), y(P) ∈ alg by LocalDifferentsThroughEmbeddings §1.2(a). (c) If nP is algebraic and g fixes alg, then n(g·P − P) = 0, so g·P lies in the finite set P + G_n (EllipticCurveEnvironments §1.1(b)); apply (b).

*Needs:* LocalDifferentsThroughEmbeddings §§1.1 and 1.2; EllipticCurveEnvironments §§1.1 and 3.10.

Locators: OAI26lib SF/Green/Base.lean (Defined, Algebraic); SF/Green/Defined.lean (mem_defined, Defined.mono, Defined.algebraic, exists_defined, auto_mem_algebraic, auto_mem_defined_map, algebraic_of_finite_orbit, nsmul_mem_algebraic, grid_algebraic).

*Status:* T1.

**Checks.**

- A nonzero P ∈ G_2 has y(P) = 0, and x(P) is a root of x³ + ax + b. For y² = x³ + 1 the roots −1 and (1 ± √−3)/2 give one point of E(ℚ) and two points of E(ℚ(√−3)) outside E(ℚ), exchanged by complex conjugation.
- E(ℚ) consists of the points with rational coordinates, the elements of ℂ fixed by every automorphism being rational (LocalDifferentsThroughEmbeddings §1.1(e)); for y² = x³ + 1 the point with coordinates (2, 3) lies in E(ℚ) and has order 6 (EllipticCurveEnvironments §3.9, Checks), so it is algebraic by (c) as well.

### 2.3 The Green function and the chord

Fix E and a world w.

(a) green_w(P) = 1 if P = 0 and green_w(P) = δ_w(P) otherwise. Then green_w(−P) = green_w(P), 0 < green_w(P) ≤ s_w, and Z = green_w(P)²·max(1, |x(P)|_w) satisfies Z ≤ s_w and 1 ≤ s_w·Z.

(b) For u, v ∈ ℝ², chord(u, v) = lead(u + v)·lead(u − v)/(lead(u)²·lead(v)²), with lead as in EllipticCurveEnvironments §2.5; for P, Q ∈ T², chord(P, Q) is its value at the lifts P̃, Q̃, and it equals the value at any lifts. chord(P, Q) ≠ 0; g(chord(P, Q)) = chord(g·P, g·Q) for g ∈ AutC; and chord(P, Q) ∈ K if P, Q ∈ E(K).

(c) *Exact quasi-parallelogram law.* green_w(P + Q)·green_w(P − Q) = |chord(P, Q)|_w·green_w(P)²·green_w(Q)² for all P, Q ∈ T².

(d) *Rigidity.* Let G be an abelian group and q : G → ℝ quadratic, q(x + y) + q(x − y) = 2q(x) + 2q(y) for all x, y (EllipticCurveEnvironmentsPartII §2.8(a)). If q ≤ c everywhere for some real c, then q ≤ 0.

(e) *Transport.* Let K ∈ Amb, g ∈ AutC and w, w′ worlds with |g(z)|_(w′) = |z|_w for every z ∈ K. Then green_(w′)(g·P) = green_w(P) for every P ∈ E(K). Consequences: green_(w·g)(P) = green_w(g·P) for every P; for P ∈ E(K), w ↦ green_w(P) is Over K; if |z|_w = |z|_(w′) for every z ∈ K, then green_w = green_(w′) on E(K); likewise δ_(w·g)(P) = δ_w(g·P), and w ↦ δ_w(P) is Over K for P ∈ E(K); ρ_(w·g)(P) = ρ_w(g·P), and w ↦ ρ_w(P) is Over K for P ∈ E(K); and at finite worlds w, w′, ρ_(w′)(g·P) = ρ_w(P) whenever |g(x(P))|_(w′) = |x(P)|_w.

Route (T1).
- (a) EllipticCurveEnvironmentsPartII §4.14(c) for P ≠ 0; for P = 0, green_w(0) = 1 ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(b)) and Z = 1, as x(0) = 0.
- (b) |lead(z)|_w = green_w([z])·exp(N_w([z])) for z ∈ ℝ²: off the lattice this is the first law of EllipticCurveEnvironments §4.11(c), lead being σ there; on it lead = ε has absolute value 1 and N_w(0) = 0 (EllipticCurveEnvironments §4.11(d)). Moving a lift by l ∈ ℤ² multiplies lead by μ(l, ·) = ε(l)φ(l, ·) (EllipticCurveEnvironments §2.6(c)), and the factors cancel in the chord: moving the lift of P gives μ(l, u + v)μ(l, u − v)/μ(l, u)² = φ(l, v)φ(l, −v) = 1, φ being a bicharacter; moving the lift of Q gives μ(l, u + v)μ(−l, u − v)/μ(l, v)² = (ε(−l)/ε(l))·φ(l, u + v)φ(l, v − u)/φ(l, v)² = ε(−l)/ε(l) = 1, as ε(a, b) = exp(πi(a² + ab + b²)) is an even function on ℝ² (EllipticCurveEnvironments §2.5). lead has no zero (EllipticCurveEnvironments §2.6(c)), so the chord is nonzero. Equivariance: by definition of the transport ratio r of EllipticCurveEnvironmentsPartII §3.11(a), g(lead(u)) = r(u, u′)·lead(u′) on matched pairs, and r(x + y)r(x − y) = r(x)²r(y)² (its §3.11(b)), so the ratios cancel. If P, Q ∈ E(K), every g fixing K fixes chord(P, Q), so chord(P, Q) ∈ K (LocalDifferentsThroughEmbeddings §1.1(d)).
- (c) Take absolute values at w in (b): the exponentials cancel by the parallelogram law of N_w (EllipticCurveEnvironments §4.11(c)).
- (d) If q(x) > 0, choose n ∈ ℕ with n²q(x) > c; then q(nx) = n²q(x) > c (Tau Ceti `TauCeti.QuadraticMap.map_nsmul_of_parallelogram`, as in EllipticCurveEnvironmentsPartII §2.8(a)).
- (e) On the group E(K), f(P) = log green_(w′)(g·P) − log green_w(P) is quadratic: subtract the logarithm of (c) at w for P, Q from that at w′ for g·P, g·Q, using |chord(g·P, g·Q)|_(w′) = |g(chord(P, Q))|_(w′) = |chord(P, Q)|_w, as chord(P, Q) ∈ K. It is bounded: x(g·P) = g(x(P)) with |g(x(P))|_(w′) = |x(P)|_w, so (a) at both worlds gives 2|f(P)| ≤ log s_w + log s_(w′). Apply (d) to f and to −f. The consequences: K = ℂ and w′ = w·g read backwards for the first; for Over, place_K(w) = place_K(w′) exactly when w = w′·h with h fixing K (LocalDifferentsThroughEmbeddings §4.11(a)), and then green_w(P) = green_(w′)(h·P) = green_(w′)(P); g = 1 for the third; δ_w = green_w off 0; for ρ at finite worlds, ρ_w(P)²·max(1, |x(P)|_w) = 1 for P ≠ 0 (EllipticCurveEnvironmentsPartII §2.7(b)), and at an archimedean world g′, ρ_(g′)(P) = |g′·P| (its §2.7(a)).

*Needs:* EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.10 and 4.11; EllipticCurveEnvironmentsPartII 2.7; EllipticCurveEnvironmentsPartII 2.8; EllipticCurveEnvironmentsPartII 3.11; EllipticCurveEnvironmentsPartII 4.14; LocalDifferentsThroughEmbeddings §§1.1, 4.10 and 4.11; Tau Ceti `TauCeti.QuadraticMap.map_nsmul_of_parallelogram`.

*Remark* (argued here). For P, Q, P ± Q ≠ 0, comparing (c) with EllipticCurveEnvironmentsPartII §4.14(d), δ_w(P)²δ_w(Q)²|x(P) − x(Q)|_w = δ_w(P + Q)δ_w(P − Q), gives |chord(P, Q)|_w = |x(P) − x(Q)|_w. With λ_w = −log green_w, (c) is the quasi-parallelogram law λ_w(P + Q) + λ_w(P − Q) = 2λ_w(P) + 2λ_w(Q) − log|x(P) − x(Q)|_w of local Néron functions. EllipticCurveEnvironmentsPartII §4.14 compares: for w given by the automorphism or pad g over the place v of ℚ, and P with no 2ⁿP equal to 0, λ_w(P) is the value at (g(x(P)), g(y(P))) of the elliptic Néron function ν_v of HeightsRationalPointsAndObstructions §0.24. The collection's Lean contains no statement identifying the two.

Locators: OAI26lib SF/Green/Base.lean (green); SF/Green/Local.lean (green_zero, green_of_ne, green_neg, green_pos, green_le, v_lead, chordLift, chord, chord_ne, chord_pr, map_chord, chord_mem, green_chord, log_green_chord, green_xy, nonpos_of_quadratic, green_transport, green_wact, over_green, green_congr, delta_wact, over_delta, rho_fin_transport, rho_wact, over_rho).

*Status:* T1; the Remark argued here.

**Checks.**

- Q = 0: chord(P, 0) = lead(P̃)²/(lead(P̃)²·lead(0)²) = 1, since lead(0) = ε(0) = 1, and (c) reads green_w(P)² = green_w(P)².
- The quotient lead(u + v)/(lead(u)·lead(v)) is not independent of lifts: moving u by l multiplies it by μ(l, u + v)/μ(l, u) = φ(l, v), which is i for l = (1, 0) and v = (0, 1/2) (EllipticCurveEnvironments, Conventions); the four-factor chord of (b) is.
- (d) needs the quadratic law: the constant function 1 is bounded by 1 and positive, and it is not quadratic, as the law at x = y = 0 would give 2 = 4.

### 2.4 The canonical height

(a) For P ∈ T², height(P) = −asum(w ↦ log green_w(P)). All but finitely many primes are good. For algebraic P, w ↦ log green_w(P) is field-finite: it is Over every number field K with P ∈ E(K), and green_e(P) = 1 at every pad e over all but finitely many primes p. The function w ↦ log s_w is field-finite: Over ℚ, and zero at the worlds over good primes.

(b) For algebraic P, Q and g ∈ AutC: height(P + Q) + height(P − Q) = 2·height(P) + 2·height(Q), so height is quadratic on E(alg); height(P) ≥ 0; height(nP) = n²·height(P) for n ∈ ℤ; height(g·P) = height(P); height(P + T) = height(P) for T of finite order, and height(T) = 0; √height(P + Q) ≤ √height(P) + √height(Q), and likewise for P − Q; height(P ± Q) ≤ 2(height(P) + height(Q)); and for a finite family (P_i)_(i∈s) of algebraic points, √height(Σ_(i∈s) P_i) ≤ Σ_(i∈s) √height(P_i) and height(Σ_(i∈s) P_i) ≤ #s·Σ_(i∈s) height(P_i). For every P ∈ T², height(0) = 0 and height(−P) = height(P).

(c) *Cauchy–Schwarz for nonnegative quadratic functions* (HeightsRationalPointsAndObstructions §0.36, the section of its Layer 0 that complements the symmetric bilinear form of its §0.21): for an abelian group G and a quadratic q : G → ℝ with q ≥ 0, b(x, y) = q(x + y) − q(x) − q(y) satisfies b(x, y)² ≤ 4q(x)q(y), and √q(x + y) ≤ √q(x) + √q(y). In (b) it is applied to G = E(alg) and q = height.

Route (T1).
- (a) A prime p > 5 + |4a³ + 27b²| is good, 4a³ + 27b² being nonzero. Over K by 2.3(e). x(P) is algebraic (2.2(a)), so |x(P)|_e ≤ 1 at every pad e over all but finitely many p (LocalDifferentsThroughEmbeddings §4.12(c)); at such a p that is good, s_e = 1 and 2.3(a) gives 1 ≤ Z ≤ 1 with Z = green_e(P)², so green_e(P) = 1. s_w depends only on the kind of w and its prime, so log s is Over ℚ.
- (b) *Parallelogram:* apply the linear map asum to the logarithm of 2.3(c); w ↦ log|chord(P, Q)|_w has adelic sum 0, chord(P, Q) being a nonzero element of a number field (2.3(b), LocalDifferentsThroughEmbeddings §4.12(c)). *Nonnegativity:* −height is quadratic on E(alg), and −height(P) = asum(log green(P)) ≤ asum(log s) by monotonicity of asum on field-finite functions (LocalDifferentsThroughEmbeddings §4.12(b)) and green ≤ s; apply 2.3(d). *Values at 0, −P and nP:* EllipticCurveEnvironmentsPartII §2.8(a) on E(alg); for every P, green(0) = 1 and green(−P) = green(P) give equal functions, on which asum agrees. *Invariance:* green_(w·g)(P) = green_w(g·P) (2.3(e)), and asum is invariant under the action on field-finite functions (LocalDifferentsThroughEmbeddings §4.12(b)). *Torsion:* if nT = 0 with n ≥ 1, n²·height(P + T) = height(nP + nT) = n²·height(P), and T is algebraic (2.2(c)). *Triangle inequalities:* (c) applied to height on E(alg) gives height(P + Q) − height(P) − height(Q) ≤ 2√height(P)√height(Q); replace Q by −Q for P − Q; height(P ± Q) ≤ 2(height(P) + height(Q)) from the parallelogram law and height(P ∓ Q) ≥ 0. *Sums:* induction, then (Σ_(i∈s) √h_i)² ≤ #s·Σ_(i∈s) h_i (Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`, with one factor constant).

*Needs:* §§2.2 and 2.3; LocalDifferentsThroughEmbeddings §4.12; EllipticCurveEnvironmentsPartII 2.8; EllipticCurveEnvironmentsPartII 4.14; HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions); Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

*Remark* (argued here). The laws of (b) are those of the Néron–Tate height (HeightsRationalPointsAndObstructions §§0.19–0.21: quadratic, nonnegative, zero on torsion, invariant under translation by torsion, ĥ(Σ_(i≤m) P_i) ≤ m·Σ ĥ(P_i)). For algebraic P the height is the absolute Néron–Tate height for the divisor (O) of the short curve, half its canonical height in the normalisation of HeightsRationalPointsAndObstructions §0.24: if 2ⁿP = 0 both vanish, by (b) and its §0.19; otherwise, over a number field K of definition (2.2(a)), −log green_w(P) is the corresponding value of ν_v by the Remark of 2.3, asum averages over the embeddings of K at each rational place v (LocalDifferentsThroughEmbeddings §§4.11(c) and 4.12(a)–(b)), and each place u of K above v occurs [K_u : ℚ_v] times (its §3.6(c), with §3.5(e)), giving the weights [K_u : ℚ_v]/[K : ℚ]. The collection's Lean does not make this identification and no route of this roadmap uses it; 4.15(c) states the identification with Tau Ceti's canonical height.

Locators: OAI26lib SF/Green/Base.lean (Over, WFinite, asum, height); SF/Green/Height.lean (cofinite_good, slack_wact, WFinite.log_slack, cofinite_green, WFinite.log_green, height_parallelogram, quadratic_height, height_nonneg, height_zero, height_neg, height_nsmul, height_zsmul, height_auto, algebraic_of_tors, height_add_grid, height_add_tors, height_grid, height_tors, quadratic_cauchy, sqrt_height_add, height_add_le, sqrt_height_sub, height_sub_le, sqrt_height_sum, height_sum_le).

*Status:* T1; the Remark argued here.

**Checks.**

- (c) on G = ℤ with q(n) = n²: b(x, y) = 2xy and (2xy)² = 4x²y², with equality.
- (c) needs q ≥ 0: on ℤ², q(x, y) = x² − y² is quadratic, b((1, 0), (0, 1)) = q(1, 1) − q(1, 0) − q(0, 1) = 0 − 1 + 1 = 0, while 4q(1, 0)q(0, 1) = −4 < 0.
- For y² = x³ + 1 the point with coordinates (2, 3) has order 6, so its height is 0; so is that of (0, 1), its double (EllipticCurveEnvironments §3.9, Checks), as height(2P) = 4·height(P) requires.

### 2.5 Clearing the slack, a point of given depth, density

(a) There is a natural number N > 0 with |N|_e·s_e ≤ 1 at every finite world e.

(b) For every pad e at a prime p and every n ≥ 1 there is P ∈ E(padQ e) with ρ_e(P) = p^(−n).

(c) *Density* (LocalDifferentsThroughEmbeddings §2.3(f)): for every K ∈ Amb and every pad e, K is dense in K ⊔ padQ e for |e(·)|: for z ∈ K ⊔ padQ e and r > 0 some y ∈ K has |e(y − z)| < r.

Route (T1). (a) Let n satisfy 2^n > max(2, C_geo) and N = Π p^n over the finitely many bad p (2.4(a)). At a good p, s_e = 1 and |N|_e ≤ 1; at a bad p, |N|_e ≤ p^(−n) ≤ 2^(−n), while s_e = max(2, C_geo) < 2^n (EllipticCurveEnvironmentsPartII §4.14(b)). (b) Put t = p^(−n) ∈ ℚ, so |t|_e = p^n ≥ 2, and choose P ≠ 0 with x(P) = t² (EllipticCurveEnvironmentsPartII §2.7(d)). Every g ∈ AutC fixes x(P), t² being rational, so g·P = ±P (EllipticCurveEnvironments §§3.9(c) and 3.10(a)); hence P is algebraic (2.2(b)). Let g fix padQ e. If g·P = −P, then y(g·P) = g(y(P)) = −y(P); as t³ + y(P) ∈ padAlg e and g fixes padQ e, |t³ − y(P)|_e = |g(t³ + y(P))|_e = |t³ + y(P)|_e (LocalDifferentsThroughEmbeddings §2.3(e)); their sum 2t³ has absolute value at least |t|_e³/2, as |2|_e ≥ 1/2, so each has absolute value at least |t|_e³/2, while their product t⁶ − y(P)² = −(at² + b) has absolute value at most |t|_e², as |a|_e, |b|_e ≤ 1 ≤ |t|_e; then |t|_e⁶/4 ≤ |t|_e², impossible as |t|_e⁴ ≥ 16. So P ∈ E(padQ e), and ρ_e(P) = max(1, |t²|_e)^(−1/2) = p^(−n) (EllipticCurveEnvironmentsPartII §2.7(a)). (c) The cited statement.

*Needs:* §§2.2 and 2.4; LocalDifferentsThroughEmbeddings §§2.3 and 4.10; EllipticCurveEnvironments §§3.9 and 3.10; EllipticCurveEnvironmentsPartII 2.7; EllipticCurveEnvironmentsPartII 4.14.

Locators: OAI26lib SF/Green/Clear.lean (clear_slack); SF/Pad/Sample.lean (exists_depth); SF/Pad/Dense.lean (padApprox).

*Status:* T1.

**Checks.**

- (b) with n = 1 and p = 5: x(P) = 1/25, |x(P)|_e = 25 and ρ_e(P) = 25^(−1/2) = 1/5.
- (a) for y² = x³ + 1: 4a³ + 27b² = 27, so the bad primes are 2 and 3, and N = 2^n·3^n with 2^n > max(2, C_geo); at a world over 5, |N|_e = 1 = s_e.

### Examples

y² = x³ + 1 with its rational point (2, 3) of order 6 and its two 2-torsion points over ℚ(√−3) (2.2); the chord at Q = 0 (2.3); the height of a torsion point (2.4); the point of depth 1/5 over padQ e at p = 5 (2.5).

### Dependencies

2.2 needs LocalDifferentsThroughEmbeddings §§1.1 and 1.2, and EllipticCurveEnvironments §§1.1 and 3.10. 2.3 needs EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.10 and 4.11, EllipticCurveEnvironmentsPartII 2.7, EllipticCurveEnvironmentsPartII 2.8, EllipticCurveEnvironmentsPartII 3.11, EllipticCurveEnvironmentsPartII 4.14, LocalDifferentsThroughEmbeddings §§1.1, 4.10 and 4.11, and Tau Ceti's quadratic maps from the parallelogram law. 2.4 needs §§2.2 and 2.3, LocalDifferentsThroughEmbeddings §4.12, EllipticCurveEnvironmentsPartII 2.8, EllipticCurveEnvironmentsPartII 4.14, HeightsRationalPointsAndObstructions §0.36 and Mathlib. 2.5 needs §§2.2 and 2.4, LocalDifferentsThroughEmbeddings §§2.3 and 4.10, EllipticCurveEnvironments §§3.9 and 3.10, and EllipticCurveEnvironmentsPartII 2.7, EllipticCurveEnvironmentsPartII 4.14.

## Layer 3: twists, their fields and the approximation property

A twist is the collection's torsor under the curve: the action of AutC on T² twisted by a cocycle, with a centre at every pad and a real point. This layer states twists and their calculus, fields of definition and orbits, hardness, division fields with their degree and ramification, the splitting field of a killed cocycle with its cost, and the approximation property, which the later parts prove, as a definition.

### 3.6 Twists

(a) A *twist* T of E, the collection's presentation by cocycles of a torsor under the curve with a point at every place, consists of: a map c = c_T : AutC → T², its *cocycle*, with c(gh) = c(g) + g·c(h) for all g, h ∈ AutC, with algebraic values, and with c(g) = 0 for every g fixing K_T, for some number field K_T ∈ Amb; for every prime p and every pad e at p a point ctr(e) ∈ T², its *centre* at e, with g·ctr(e∘g) + c(g) = ctr(e) for all g ∈ AutC (the *first law*) and g·ctr(e) + c(g) = ctr(e) for every g fixing padQ e (the *second law*); and it is subject to the condition that some *real point* exists, a point P_∞ ∈ T² with g·P_∞ + c(g) = P_∞ for every g fixing ℝ pointwise. A real point is not part of the data: two twists with the same cocycle and the same centres are equal. The *twisted action* is g∗P = g·P + c(g). T is *defined over K at P*, written P ∈ T(K), if g∗P = P for every g fixing K, so that 0 ∈ T(K_T), as g∗0 = c(g): the point 0 is smooth for ∗, that is, defined over a number field (LocalDifferentsThroughEmbeddings §1.2(f)); T is *killed by* m ∈ ℕ if m·c(g) = 0 for all g, and *r-hard* (r ∈ ℝ) if r ≤ #S for every P and every finite S ⊆ T² containing all g∗P, g ∈ AutC; for K ∈ Amb, the *field of definition* of P over K is field_T(K, P) = fld_K(P) for the action ∗ (LocalDifferentsThroughEmbeddings §1.2(f), with F = ℚ).

(b) ∗ is an action of AutC on T², and the laws of LocalDifferentsThroughEmbeddings §1.2(g) hold for it, read with T(K) for the points ∗-defined over K and E(K) for those defined over K for P ↦ g·P (2.2). In particular c(1) = 0, g∗0 = c(g), g∗(P + Q) = g∗P + g·Q and 0 ∈ T(alg), and for P ∈ T(K): P ± Q ∈ T(K) when Q ∈ E(K); P − Q ∈ E(K) when Q ∈ T(K); g∗P ∈ T(g(K)); and g∗P = g′∗P when g and g′ agree on K. Centres: g∗ctr(e∘g) = ctr(e); ctr(e) ∈ T(padQ e); ctr(e) = ctr(e′) if |e(z)| = |e′(z)| for every z ∈ ℂ; and g∗ctr(e) = ctr(e′) if |e′(g(z))| = |e(z)| for every z ∈ ℂ. For E moreover: every c(g) is algebraic; g∗P is algebraic if and only if P is; a point of T(K), K a number field, is algebraic, and every algebraic P lies in T(K) for some number field K (the ∗-smooth points are the algebraic ones); ctr(e) ∈ E(padAlg e); and if {g∗P : g fixes alg} lies in a finite set, P is algebraic.

Route (T1). (b) The action: c(1) = c(1) + 1·c(1) gives c(1) = 0, so 1∗P = P, and (gh)∗P = g·(h·P) + g·c(h) + c(g) = g∗(h∗P); so LocalDifferentsThroughEmbeddings §1.2(g) applies, the points defined over K for P ↦ g·P being E(K) (2.2). g∗0 = c(g) as g·0 = 0, and g∗(P + Q) = g∗P + g·Q as P ↦ g·P is additive. For P ∈ T(K) and g fixing K: g∗(P ± Q) = P ± g·Q = P ± Q when Q ∈ E(K); g·(P − Q) = g∗P − g∗Q = P − Q when Q ∈ T(K); h fixes g(K) exactly when g⁻¹hg fixes K, so h∗(g∗P) = g∗((g⁻¹hg)∗P) = g∗P; and g′∗P = g∗((g⁻¹g′)∗P) = g∗P when g⁻¹g′ fixes K. 0 ∈ T(K_T), hence 0 ∈ T(alg), as K_T ⊆ alg. From the collection's laws: if |e(z)| = |e′(z)| for every z, then g = e′⁻¹∘e fixes padQ e (LocalDifferentsThroughEmbeddings §2.3(d)) and e′∘g = e, so ctr(e) = g∗ctr(e) = g∗ctr(e′∘g) = ctr(e′); hence, if |e′(g(z))| = |e(z)| for every z, the pads e and e′∘g have one absolute value and g∗ctr(e) = g∗ctr(e′∘g) = ctr(e′); the second law says that ctr(e) is ∗-defined over padQ e. Algebraic values, which the definition asks, also follow from the vanishing on fixer K_T: c vanishes on the h fixing alg (fixer K_T ⊇ fixer alg), so for such h, h·c(g) = c(hg) = c(g·(g⁻¹hg)) = c(g) + g·c(g⁻¹hg) = c(g), as g⁻¹hg fixes alg (LocalDifferentsThroughEmbeddings §1.1(e)); so c(g) is algebraic (2.2(b)). ctr(e) ∈ T(padQ e) ⊆ T(padAlg e) and 0 ∈ T(padAlg e), as alg ⊆ padAlg e (LocalDifferentsThroughEmbeddings §2.3(a)), so ctr(e) ∈ E(padAlg e). Algebraic points: P ∈ E(L) for a number field L (2.2(a)) and 0 ∈ T(K_T), so P ∈ T(K_T ⊔ L); a point of T(K) lies in E(K ⊔ K_T). Finite orbits: g∗P = g·P for g fixing alg; apply 2.2(b).

*Needs:* §2.2; LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 2.3.

*Remark.* The twisted action is the action of AutC on the complex points of the torsor, carried to T²; the centre ctr(e) is a point of it defined over the copy padQ e of ℚ_p, and the real point one defined over ℝ. For the comparison with classes trivial at the finite places, the action is transported by a frame (4.15(a)), for example the inverse of the coordinate isomorphism of EllipticCurveEnvironments §3.10(a) and (d) for the short curve. The real point imposes the condition at the infinite place for ℝ ⊆ ℂ. 4.16(d) constructs twists from classes and 4.14(c), (e) transport them; 4.16(f) states the converse.

Locators: OAI26lib SF/Twist/Defs.lean (Twist, twist, Defined, Killed, Hard, field); SF/Twist/Basic.lean (coc_one, twist_one, twist_zero, twist_mul, twist_injective, twist_inv_twist, twist_twist_inv, sub_twist, twist_add, twist_sub, twist_mem_algebraic, twist_ctr, defined_ctr, ctr_eq, twist_ctr_eq, defined_zero, defined_zero_alg, Defined.mono, Defined.sub, Defined.add, Defined.sub', defined_iff, Defined.algebraic, Defined.twist_congr, Defined.twist, ctr_mem_padAlg, exists_defined, algebraic_of_finite_orbit).

*Status:* T1 (the definitions and (b)).

**Checks.**

- c = 0 with ctr(e) = 0 is a twist, 0 being a real point: the *trivial twist*; T(K) = E(K) for it.
- With c = 0, constant centres ctr(e) = Q satisfy the first law only if g·Q = Q for every g ∈ AutC, that is x(Q), y(Q) ∈ ℚ (LocalDifferentsThroughEmbeddings §1.1(e)): the centres of a twist are not arbitrary points of E(padQ e).

### 3.7 Fields of definition and orbits

For algebraic P and K ∈ Amb, use LocalDifferentsThroughEmbeddings §1.2(f)–(h) with F = ℚ and the twisted action ∗ on T², which is smooth at P by 3.6(b).

(a) Stab(P) = {g ∈ AutC : g∗P = P} is the stabiliser for ∗; P ∈ T(K) if and only if fixer K ⊆ Stab(P); and g⁻¹h ∈ Stab(P) if and only if g∗P = h∗P.

(b) field_T(K, P) is the least extension of K defining P on T, with fixing subgroup fixer K ∩ Stab(P). It is a number field if K is.

(c) O_K(P) = orb_K(P) = {g∗P : g fixes K} has finite size [fixer K : fixer K ∩ Stab(P)]. For a number field K, [field_T(K, P) : ℚ] = #O_K(P)·[K : ℚ], hence at most #S·[K : ℚ] for every finite S containing all g∗P with g fixing K.

(d) hull K, the normal closure in ℂ of a number field K, with its laws and the two criteria for "Galois over ℚ" (g(K) ⊆ K for every g ∈ AutC; or g⁻¹fg fixes K whenever f fixes K, for every g): LocalDifferentsThroughEmbeddings §1.2(e).

Route (T1). The cited statements, ∗ being an action of the group AutC (3.6(a)): g⁻¹h ∈ Stab(P) if and only if g∗P = h∗P, as (g⁻¹h)∗P = g⁻¹∗(h∗P); the last clause of (c) since O_K(P) ⊆ S.

*Needs:* §3.6; LocalDifferentsThroughEmbeddings §1.2.

Locators: OAI26lib SF/Twist/Field.lean (stabilizer, mem_stabilizer, inv_mul_mem_stabilizer, defined_iff_le, Defined.field_le, le_field, numberField_field, fixer_field, fixes_field_iff, defined_field, field_le, orbit, mem_orbit, self_mem_orbit, ncard_orbit, finiteIndex_stabilizer, finite_orbit, finrank_field, finrank_field_le); SF/Twist/Hull.lean (hull, le_hull, hull_le, fixes_hull, isGalois_of_stable, isGalois_of_conj, map_mem_galois, hull_min).

*Status:* T1.

**Checks.**

- Trivial twist, P = 0: Stab(0) = AutC, field_T(K, 0) = K and #O_K(0) = 1.
- Trivial twist on y² = x³ + 1, P a 2-torsion point with x(P) = (1 + √−3)/2: field_T(ℚ, P) = ℚ(√−3) and O_ℚ(P) has the two points with x = (1 ± √−3)/2, so 2 = 2·1.
- The field is that of ∗, not of P ↦ g·P: for the shift of the trivial twist by an algebraic point Q (4.14(c)), with cocycle −∂Q, g∗Q = g·Q + Q − g·Q = Q for every g, so field_T(ℚ, Q) = ℚ even when x(Q) is irrational, whereas the field of definition of Q for the plain action is ℚ(x(Q), y(Q)).

### 3.8 Hardness

Let T be r-hard.

(a) If P ∈ T(K) for a number field K, then r ≤ [K : ℚ].

(b) If O_K(P) is finite, K a number field, then r ≤ #O_K(P)·[K : ℚ].

(c) *Moving finite sets apart.* If K is a number field and A, B ⊆ T² are finite with #A·#B·[K : ℚ] < r, some g fixing K has g∗x ∉ B for every x ∈ A.

(d) *For any group action* (added). Let a group H act on a set X, and let A, B ⊆ X be finite with #(H·x) > #A·#B for every x ∈ A, an infinite orbit allowed. Then some h ∈ H has h·x ∉ B for every x ∈ A.

Route (T1). (b) The restrictions g|_K, g ∈ AutC, are the [K : ℚ] ring maps K → ℂ (LocalDifferentsThroughEmbeddings §1.2(b)–(c)); choose g_1, …, g_n ∈ AutC, n = [K : ℚ], one with each restriction. Every g ∈ AutC is g_j·h for some j and some h fixing K, so g∗P = g_j∗(h∗P) lies in the set S of the g_j∗Q, j ≤ n and Q ∈ O_K(P), which has at most [K : ℚ]·#O_K(P) elements; r-hardness gives r ≤ #S. (a) is (b) with O_K(P) = {P}. (d) Otherwise every h ∈ H has some x ∈ A with h·x ∈ B. For each pair (x, y) ∈ A × B for which some h_(x,y) has h_(x,y)·x = y, the h with h·x = y form the left coset h_(x,y)·Stab_H(x). So H is covered by at most #A·#B left cosets of the subgroups Stab_H(x), x ∈ A, and by Mathlib `Subgroup.exists_index_le_card_of_leftCoset_cover` one of them has finite index at most #A·#B; as #(H·x) = [H : Stab_H(x)] (Mathlib `MulAction.index_stabilizer`), this contradicts the hypothesis. (If A is empty, h = 1 works.) (c) Apply (d) to H = fixer K acting by ∗: for x ∈ A, O_K(x) is infinite or, by (b), has at least r/[K : ℚ] > #A·#B elements.

*Needs:* §3.7; LocalDifferentsThroughEmbeddings §1.2; Mathlib `Subgroup.exists_index_le_card_of_leftCoset_cover`, `MulAction.index_stabilizer`.

Locators: OAI26lib SF/Twist/Hard.lean (Hard.le_finrank, Hard.of_orbit, Hard.disjoint). Clause (d) is written here.

*Status:* T1; (d) argued here.

**Checks.**

- A or B empty: the hypothesis of (c) is 0 < r, and g = 1 works.
- (d) is sharp: let H = ℤ/2 exchange the two points of X = {1, 2} and A = {1}. For B = {2}, #(H·1) = 2 > 1 and h = 1 works; for B = {1, 2}, #(H·1) = 2 = #A·#B and every h·1 lies in B.

### 3.9 Division fields

For m ≥ 1 let ℚ(E[m]) ∈ Amb be the field generated by x(P) and y(P) for P ∈ G_m, the *grid field*.

(a) ℚ(E[m]) ⊆ K if and only if G_m ⊆ E(K); G_m ⊆ E(ℚ(E[m])); ℚ(E[m]) ⊆ ℚ(E[n]) for m | n; and g fixes ℚ(E[m]) if and only if g·P = P for every P ∈ G_m.

(b) ℚ(E[m]) is a number field, Galois over ℚ, and [ℚ(E[m]) : ℚ] divides #GL₂(ℤ/m), so [ℚ(E[m]) : ℚ] ≤ m⁴.

Route (T1). (a) 2.2(a) and LocalDifferentsThroughEmbeddings §1.1(e) (fixing the field generated by a set is fixing every element of it); G_m is algebraic (2.2(c)) and finite (EllipticCurveEnvironments §1.1(b)). (b) G_m ≅ (ℤ/m)² (EllipticCurveEnvironments §1.1(b)); g ↦ (P ↦ g·P on G_m) is a homomorphism AutC → GL₂(ℤ/m), as g· maps G_m onto G_m additively, whose kernel is fixer ℚ(E[m]) by (a); so [ℚ(E[m]) : ℚ] = [AutC : kernel] (LocalDifferentsThroughEmbeddings §1.2(c)) is the order of the image, which divides #GL₂(ℤ/m) ≤ #M₂(ℤ/m) = m⁴; Galois by 3.7(d), the conjugate of an element fixing G_m pointwise fixing G_m pointwise.

*Needs:* §§2.2 and 3.7; EllipticCurveEnvironments §1.1; LocalDifferentsThroughEmbeddings §§1.1 and 1.2; Mathlib `Matrix.GeneralLinearGroup`, `Subgroup.index`, `IntermediateField.adjoin`.

Compare: through a frame (4.15), ℚ(E[m]) is the division field of the Weierstrass curve inside ℂ; Tau Ceti has the division field of an elliptic curve over a field inside a separable closure, Galois (`WeierstrassCurve.divisionField`, `WeierstrassCurve.isGalois_divisionField`).

Locators: OAI26lib SF/Twist/Grid.lean (gridField, gridField_le, grid_defined, gridField_mono, fixes_gridField, finrank_gridField_dvd, finrank_gridField_le, the instance IsGalois).

*Status:* T1.

**Checks.**

- m = 1: G_1 = {0}, ℚ(E[1]) = ℚ and #GL₂(ℤ/1) = 1.
- m = 2 for y² = x³ + 1: ℚ(E[2]) = ℚ(√−3), of degree 2, which divides #GL₂(ℤ/2) = 6.
- The bound m⁴ is not m²: for y² = x³ + x + 1 the cubic x³ + x + 1 is irreducible over ℚ with discriminant −31, not a square, so ℚ(E[2]) has degree 6 = #GL₂(ℤ/2) > 2².

### 3.10 Inertia at good primes

Let p be a good prime and e a pad at p.

(a) If P ∈ E(padAlg e) and g ∈ inertia e, then ρ_e(g·P − P) < 1.

(b) If moreover P is algebraic, p ∤ m and g·P − P ∈ G_m, then g·P = P.

(c) ℚ(E[m]) is unramified at p for every m ≥ 1 with p ∤ m.

(d) For a twist T: if P is algebraic and g ∈ inertia e, then ρ_e(g∗P − P) < 1; if moreover p ∤ m and g∗P − P ∈ G_m, then g∗P = P; and if T is killed by m and p ∤ m, then c(g) = 0 for every g ∈ inertia e.

(e) *At every prime not dividing Δ* (added). (a)–(d) hold at every prime p ∤ Δ, that is p odd with p ∤ 4a³ + 27b², in place of a good prime. Consequently 3.11(d) and 3.12(b) hold with "p ∤ Δ" in place of "p is good", and 3.12(c) for every finite set S of primes containing the primes dividing Δ.

Route (T1).
- (a) g fixes padQ e (LocalDifferentsThroughEmbeddings §2.4(b)), so |g(x(P))|_e = |x(P)|_e (its §2.3(e)); hence ρ_e(g·P) = 1 if and only if ρ_e(P) = 1 (EllipticCurveEnvironmentsPartII §2.7(b)). If ρ_e(P) = 1, then x(P), y(P) and their images under g are integral (its §2.7(b)) and, by law 2 of LocalDifferentsThroughEmbeddingsPartII §1.1(a), |e(g(x(P)) − x(P))| < 1, and likewise for y; then √|Δ|_e·ρ_e(g·P − P) ≤ max(|x(g·P) − x(P)|_e, |y(g·P) − y(P)|_e) (EllipticCurveEnvironmentsPartII §2.7(c)) with |Δ|_e = 1 at a good prime (its §2.7(d)), so ρ_e(g·P − P) < 1. If ρ_e(P) < 1, then also ρ_e(g·P) < 1 and ρ_e(g·P − P) ≤ max(ρ_e(g·P), ρ_e(P)) < 1 by the ultrametric law (its §2.7(b)).
- (b) A nonzero point of G_m with p ∤ m has ρ_e = 1 (EllipticCurveEnvironmentsPartIII §1.1(e)).
- (c) By (b), inertia e fixes ℚ(E[m]) for every pad e at p; LocalDifferentsThroughEmbeddingsPartII §1.1(c) (Unram(K, p) if and only if inertia e fixes K for every pad e at p).
- (d) g∗P − P = g·(P − ctr(e)) − (P − ctr(e)), using g∗ctr(e) = ctr(e) for g fixing padQ e, with P − ctr(e) ∈ E(padAlg e) (3.6(b)); apply (a) to P − ctr(e), then (b) as in its route; killed: g∗0 − 0 = c(g) ∈ G_m.
- (e) The routes of (a)–(d) use goodness only through |Δ|_e = 1 (EllipticCurveEnvironmentsPartII §2.7(c)–(d)), which holds exactly when p ∤ Δ (LocalDifferentsThroughEmbeddings §4.10(a)); EllipticCurveEnvironmentsPartIII §1.1(e) holds at every finite world. The routes of 3.11(d) and 3.12(b)–(c) use goodness only through (c) and (d).

*Needs:* §§2.2, 3.6 and 3.9; LocalDifferentsThroughEmbeddings §§2.3, 2.4 and 4.10; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.3; EllipticCurveEnvironmentsPartII 2.7; EllipticCurveEnvironmentsPartIII 1.1.

*Remark.* Classically, inertia acts trivially on the reduction of points over an algebraic closure of ℚ_p, and the prime-to-p torsion injects into the reduction. EllipticCurves §4.2 has the reduction filtration over a complete discretely valued field and HeightsRationalPointsAndObstructions §1.18 the injectivity of reduction on prime-to-p torsion; the inertia form for torsion of order prime to p is contained in (i) of EllipticCurves §4.3. For arbitrary points it is in the Tau Ceti library, for a Weierstrass curve with good reduction at a valuation of an extension L of the base field: an element of the inertia group does not change the reduction of a point of E(L) (`WeierstrassCurve.Affine.Point.reductionHom_map_of_mem_inertiaSubgroup`); for L the fraction field of a Dedekind domain and the valuation of a height-one prime 𝔭, it fixes P when it fixes nP with n ∉ 𝔭 (`WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`) and acts trivially on the N-torsion for N ∉ 𝔭 (`WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup`). The routes above go through pads and do not use these.

Locators: OAI26lib SF/Twist/Inertia.lean (rho_inertia, auto_inertia, unram_gridField, Twist.rho_inertia, Twist.twist_inertia, Twist.Killed.coc_inertia), with the class of laws of local differents as instance argument. Clause (e) is written here.

*Status:* T1; (e) argued here.

**Checks.**

- P = 0 in (a): ρ_e(0) = 0 < 1.
- (e) adds primes: for y² = x³ + x, 4a³ + 27b² = 4 and Δ = −64, so 3 ∤ Δ and (a)–(d) hold at p = 3, which is not good (3 < 5); for y² = x³ + 1, 4a³ + 27b² = 27 and 3 | Δ, so neither form applies at 3; and 2 always divides Δ.

### 3.11 Ramification of division fields

Let m ≥ 1.

(a) For every k ≥ 0 there is t ∈ ℕ with [ℚ(E[m^k]) : ℚ] dividing [ℚ(E[m]) : ℚ]·m^t.

(b) For a prime p ∤ m: diffLog(ℚ(E[m^k]), p) ≤ log p − log‖[ℚ(E[m]) : ℚ]‖_p, and localDiff(ℚ(E[m^k]), e) ≤ log p + 4 log m at every pad e at p; and log[ℚ(E[m]) : ℚ] ≤ 4 log m.

(c) For a number field K Galois over ℚ, a finite set S of primes and m ≥ 1 such that Unram(K, p) holds for every p ∉ S with p ∤ m: R_K ≤ log[K : ℚ] + Σ_(p∈S) log p + log m.

(d) If every p ∉ S is good, R_(ℚ(E[m])) ≤ Σ_(p∈S) log p + 5 log m.

Route (T1).
- (a) Induction on k, through the step n → nm for m | n: on fixer ℚ(E[n]), g ↦ (P ↦ g·P − P) maps into the functions G_(nm) → G_m, as m(g·P − P) = g·(mP) − mP = 0 with mP ∈ G_n, and is multiplicative, as g fixes g′·P − P ∈ G_n; EllipticCurveEnvironmentsPartIII §2.9(d) gives a subgroup on which it is trivial, of index dividing [ℚ(E[n]) : ℚ]·(m²)^(#G_(nm)), contained in fixer ℚ(E[nm]).
- (b) The first inequality is statement 7 of LocalDifferentsThroughEmbeddings §3.8(b) (diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p for K Galois), which LocalDifferentsThroughEmbeddingsPartII §1.2(e′) derives from its sharp extension bound without the class of place data, for K = ℚ(E[m^k]), with ‖[K : ℚ]‖_p ≥ ‖[ℚ(E[m]) : ℚ]‖_p·‖m‖_p^t by (a) and ‖m‖_p = 1. The second: localDiff = diffLog for Galois fields (law 9 of LocalDifferentsThroughEmbeddingsPartII §1.1(a)), and −log‖n‖_p = v_p(n)·log p ≤ log n for n ≥ 1, with log[ℚ(E[m]) : ℚ] ≤ log m⁴ (3.9(b)).
- (c) Let T be the set of primes outside S dividing m; K is unramified outside S ∪ T, so statement 8 of LocalDifferentsThroughEmbeddings §3.8(b), which LocalDifferentsThroughEmbeddingsPartII §1.2(e′) derives from its sharp extension bound without the class of place data, yields R_K ≤ log[K : ℚ] + Σ_(p∈S∪T) log p; and Σ_(p∈T) log p ≤ log m, as each p ∈ T divides m and Σ_p v_p(m)·log p = log m.
- (d) (c) with 3.10(c) and log[ℚ(E[m]) : ℚ] ≤ 4 log m.

*Needs:* §§3.9 and 3.10; LocalDifferentsThroughEmbeddings §3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3; EllipticCurveEnvironmentsPartIII 2.9.

*Remark.* (c) is a weaker form, at the base ℚ, of Serre's bound for relative discriminants (ExplicitNumberFields §0.7: for a Galois extension of number fields L/F, log ρ_L ≤ log ρ_F + (1 − 1/[L : F])·Σ log p + log[L : F], ρ the root discriminant and the sum over the rational primes below the primes of F ramified in L), with Σ_(p | m) log p ≤ log m. For any elliptic curve over ℚ with good reduction outside S, the Galois group of the division field acts faithfully on E[m] and so has order at most m⁴ (EllipticCurves Layer 2, as in 3.9(b)); at p ∉ S with p ∤ m, reduce the unramified Tate module T_ℓ modulo ℓ^(ord_ℓ(m)) for each ℓ dividing m (Néron–Ogg–Shafarevich, EllipticCurves §4.3(i)). So (c) gives the bound of (d), with 5 log m. 3.10(c) treats the good primes of this model, and 3.10(e) every prime not dividing Δ.

Locators: OAI26lib SF/Twist/GridBounds.lean (gridField_step, finrank_gridField_pow_dvd, cp_norm_nat_dvd, neg_log_cp_norm_nat, diffLog_gridField_pow, log_finrank_gridField_le, localDiff_gridField_pow, rdLog_bound, rdLog_gridField); RC/Place/Wild.lean (diff_bound, nat_log_sum, rd_bound), located, theorems with closed terms.

*Status:* T1.

**Checks.**

- m = 1: (d) reads R_ℚ = 0 ≤ Σ_(p∈S) log p.
- (c) at K = ℚ(i), S = {2} and m = 1: R_K = (log 4)/2 = log 2 ≤ log 2 + log 2.

### 3.12 The splitting field of a killed cocycle

Let T be a twist and m ≥ 1, and split_T(m) = field_T(ℚ(E[m]), 0).

(a) split_T(m) is a number field; 0 ∈ T(split_T(m)); G_m ⊆ E(split_T(m)); and g fixes split_T(m) if and only if g fixes ℚ(E[m]) and c(g) = 0.

(b) If T is killed by m: split_T(m) is Galois over ℚ; [split_T(m) : ℚ] ≤ m⁶, so log[split_T(m) : ℚ] ≤ 6 log m; split_T(m) is unramified at every good p with p ∤ m; and if every p ∉ S is good, R_(split_T(m)) ≤ Σ_(p∈S) log p + 7 log m.

(c) *Cost.* Let S be a finite set of primes containing every bad prime. For all large u, for every prime p, M ∈ ℕ and twist T with Input(S, u, p, M, T) (3.13(a); in particular p ≤ M, log M ≤ P^103 and T is killed by M), there is a number field L with 0 ∈ T(L), G_M ⊆ E(L) and adelicCost L ≤ P^210.

(d) *Cost, from the bounds on M alone* (added). For all large u, for every M ≥ 1 with log M ≤ P^103 and every twist T killed by M, there is a number field L with 0 ∈ T(L), G_M ⊆ E(L) and adelicCost L ≤ P^210. (c) follows, as Input gives M ≥ p ≥ 2.

Route (T1).
- (a) 3.7(b) and 3.9(a), with g∗0 = c(g).
- (b) Galois by 3.7(d): if f fixes split_T(m), then g⁻¹fg fixes ℚ(E[m]), which is Galois, and c(g⁻¹fg) = c(g⁻¹) + g⁻¹·c(fg) = c(g⁻¹) + g⁻¹·(f·c(g)) = c(g⁻¹) + g⁻¹·c(g) = c(1) = 0, using f·c(g) = c(g) as c(g) ∈ G_m. Degree: [split_T(m) : ℚ] = #O_(ℚ(E[m]))(0)·[ℚ(E[m]) : ℚ] (3.7(c)) with O_(ℚ(E[m]))(0) ⊆ G_m, as T is killed by m, so it is at most m²·m⁴. Unramified: inertia fixes ℚ(E[m]) (3.10(c)) and c vanishes on inertia (3.10(d)); LocalDifferentsThroughEmbeddingsPartII §1.1(c). The root discriminant: 3.11(c) with log[split_T(m) : ℚ] ≤ 6 log m.
- (d) Take L = split_T(M), and let S be the set of bad primes, finite as 4a³ + 27b² ≠ 0, so that every p ∉ S is good. For large u, P ≥ Σ_(p∈S) log p, as P → ∞ (1.1(b)). Then 0 ≤ log[L : ℚ] ≤ 6 log M ≤ 6P^103 and R_L ≤ P + 7P^103 by (b); with 1 ≤ P^103, adelicCost L = 100(1 + log[L : ℚ])² + R_L ≤ 100(7P^103)² + 8P^103 ≤ 4908·P^206 ≤ P^210, as P⁴ ≥ 2^(400t) > 4908. (c) is (d) at M ≥ p.

*Needs:* §§1.1, 3.7, 3.9, 3.10, 3.11 and 3.13; LocalDifferentsThroughEmbeddings §3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.3.

Locators: OAI26lib SF/Twist/Zero.lean (splitting, defined_splitting, grid_splitting, fixes_splitting, galois_splitting, finrank_splitting, log_finrank_splitting, unram_splitting, rdLog_splitting); SF/Twist/ZeroCost.lean (zero_cost). Clause (d) is written here.

*Status:* T1; (d) argued here.

**Checks.**

- Trivial twist: split_T(m) = ℚ(E[m]), of degree at most m⁴ ≤ m⁶.
- M = 1 in (d): a twist killed by 1 has c = 0, so L = split_T(1) = field_T(ℚ, 0) = ℚ and adelicCost ℚ = 100 ≤ P^210.
- The constant: 100·49 + 8 = 4908, and P⁴ = X^400 = 2^(400t), far above 4908 for t ≥ 1.

### 3.13 The approximation property (definition)

Let S be a finite set of primes, u a parameter, p a prime, M ∈ ℕ and T a twist.

(a) Input(S, u, p, M, T) means: p ∉ S; P ≤ log p ≤ 2P; p ≤ M; log M ≤ P^103; T is killed by M; and T is P^(10B)-hard.

(b) For a number field K ∈ Amb and a point Q, Fine(S, u, p, T, K, Q) means: Q ∈ T(K); G_D ⊆ E(K); Unram(K, p); log[K : ℚ] ≤ P^110; R_K ≤ P^900; and localDiff(K, e) ≤ L·√L for every q ∈ S and every pad e at q.

(c) *Fractions of embeddings.* For a number field K ∈ Amb, a prime p, a real number r and a property f of pads at p, Often_K(r, f) means: there is a finite set s of ring maps K → ℂ_p with r·[K : ℚ] ≤ #s and f(e) for every pad e at p with e|_K ∈ s. As the ring maps K → ℂ_p number [K : ℚ] and each is e|_K for some pad e at p (LocalDifferentsThroughEmbeddings §1.2(b)), Often_K(r, f) says that at least a fraction r of the embeddings of K into ℂ_p have f at every pad extending them. It is the collection's notion Often (OAI26lib SF/Twist/Approx.lean), owned by this roadmap.

(d) The *approximation property* is the statement: for every metrized theta model E and every finite set S of primes such that every q ∉ S is good, for all large u, for every prime p, M ∈ ℕ and twist T with Input(S, u, p, M, T):
- (*ordinary*) some number field K and point Q have Fine(S, u, p, T, K, Q), height(Q) ≤ P²/D² and Often_K(1 − P^(−200), e ↦ some τ ∈ G_D has ρ_e(Q − ctr(e) − τ) < 1); and
- (*switch*) for every τ ∈ G_D some K and Q, depending on τ, have Fine(S, u, p, T, K, Q), height(Q) ≤ X^20·√X, Often_K(X^(−40), e ↦ ρ_e(Q − ctr(e)) < 1) and Often_K(X^(−40), e ↦ ρ_e(Q − ctr(e) − τ) < 1).

Route. Definitions. X^(−40) = P^(−2/5), as P = X^100. The approximation property is proved in the collection's Lean development, with the class of laws of local differents as instance argument (OAI26lib SF/Seed/Approx.lean, approx, located only); EllipticCurveTorsorPointsPartIV proves it.

*Needs:* §§1.1, 2.4 and 3.6; LocalDifferentsThroughEmbeddings §§1.2, 2.3 and 2.4; EllipticCurveEnvironmentsPartII 2.7; PressureLawsAndTaggedPackets Conventions; PressureLawsAndTaggedPacketsPartIII Conventions.

Locators: OAI26lib SF/Twist/Approx.lean (Input, Fine, Often, Approx).

*Status:* Definitions.

**Checks.**

- r ≤ 0 makes Often_K(r, f) hold with s empty.
- Often_K(1, f) forces s to contain all [K : ℚ] ring maps K → ℂ_p, so it says that f holds at every pad at p.
- X^20·√X = X^20.5 = P^0.205 and X^(−40) = P^(−0.4): the switch height bound is far above P²/D² = P^(2 − 2B).

### Examples

The trivial twist, its splitting fields ℚ(E[m]) and its fields of definition (3.6–3.12); the shift of the trivial twist by an algebraic point, whose field of definition at that point is ℚ (3.7); y² = x³ + x + 1 with ℚ(E[2]) of degree 6 (3.9); y² = x³ + x at p = 3, a prime not dividing Δ that is not good (3.10).

### Dependencies

3.6 needs §2.2 and LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 2.3. 3.7 needs §3.6 and LocalDifferentsThroughEmbeddings §1.2. 3.8 needs §3.7, LocalDifferentsThroughEmbeddings §1.2 and Mathlib. 3.9 needs §§2.2 and 3.7, EllipticCurveEnvironments §1.1, LocalDifferentsThroughEmbeddings §§1.1 and 1.2, and Mathlib. 3.10 needs §§2.2, 3.6 and 3.9, LocalDifferentsThroughEmbeddings §§2.3, 2.4 and 4.10, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.3, EllipticCurveEnvironmentsPartII 2.7 and EllipticCurveEnvironmentsPartIII 1.1. 3.11 needs §§3.9 and 3.10, LocalDifferentsThroughEmbeddings §3.8, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2, LocalDifferentsThroughEmbeddingsPartII 1.3, and EllipticCurveEnvironmentsPartIII 2.9. 3.12 needs §§1.1, 3.7, 3.9, 3.10 and 3.11, LocalDifferentsThroughEmbeddings §3.8 and LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.3; its clause (c) needs the definition of Input in §3.13(a), and its clause (d) does not. 3.13 needs §§1.1, 2.4 and 3.6, LocalDifferentsThroughEmbeddings §§1.2, 2.3 and 2.4, EllipticCurveEnvironmentsPartII 2.7, and the Conventions of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII.

## Layer 4: classes, frames and the Tate–Shafarevich group

Classes of twists live in the group of all maps AutC → T² modulo boundaries. This layer states classes and periods with shifts and scalings; frames of a Weierstrass curve over ℚ on a metrized theta model, the comparison of the height with Tau Ceti's canonical height, and the twists of Mathlib's complex points of the curve, which frames match with the twists of the model; the map of H¹(ℚ, W(ℚ̄)) into classes, which carries Ш_loc(W/ℚ) onto the classes of twists; and the finiteness of classes of bounded period, with the two reductions of the finiteness of Ш_loc(W/ℚ) to statements about twists. The last clauses of 4.16 and 4.17 restate the headlines for the twists of Mathlib's points.

### 4.14 Classes and periods

(a) The boundary ∂P is the map g ↦ g·P − P on AutC; Class(E) = Cl is the group of all maps AutC → T² modulo boundaries; class(T) = cl(T) = [c_T] is the class of a twist T, and its *period* is the additive order of class(T), 0 when it is infinite.

(b) If some P has a finite orbit {g∗P : g ∈ AutC} with n elements, the period of T divides n. The period is at least 1. If r ≤ period(T), T is r-hard.

(c) *Shift.* For an algebraic P, the *shift* T − P of T by P has cocycle c − ∂P and centres ctr(e) + P, and P_∞ + P is a real point of it for every real point P_∞ of T; it is a twist of E, class(T − P) = class(T), and Q ∈ T(K) if and only if Q + P ∈ (T − P)(K).

(d) If m ≥ 1 and m·class(T) = 0, some twist U with class(U) = class(T) is killed by m.

(e) *Scaling.* For n ∈ ℤ, the *scaling* n·T has cocycle n·c and centres n·ctr(e), and n·P_∞ is a real point of it for every real point P_∞ of T; it is a twist of E; class(n·T) = n·class(T); n·T is killed by m when T is; and if n ≠ 0, period(T) ≤ |n|·period(n·T).

Route (T1). (a) Definitions. Class(E) is all maps modulo boundaries, not cocycles modulo boundaries; boundaries are cocycles, so the order of [c] is the same in both groups: m·[c] = 0 exactly when m·c = ∂Q for some Q. (b) Let O be the orbit, with n elements, and s = Σ_(y∈O) y. Each g∗ permutes O, ∗ being an action (3.6(b)), so s = Σ_(y∈O) g∗y = g·s + n·c(g); that is, n·c = ∂(−s), and n·class(T) = 0. The orbit of 0 is finite: g∗0 = c(g), and c(gh) = c(g) + g·c(h) = c(g) for h fixing K_T, so c(g) depends only on g|_(K_T), which takes [K_T : ℚ] values (LocalDifferentsThroughEmbeddings §1.2(b)–(c)); so the period divides a positive integer and is at least 1. If a finite S contains every g∗P, the orbit of P is finite and the period divides its size, so period(T) ≤ #S; hence r ≤ period(T) gives r ≤ #S. (c), (e) The laws of a twist. For the shift: ∂P is a cocycle (Conventions) with algebraic values, vanishing on the g fixing a number field L with P ∈ E(L) (2.2(a)), so c − ∂P vanishes on the g fixing the number field K_T ⊔ L (LocalDifferentsThroughEmbeddings §1.2(a)); g·(ctr(e∘g) + P) + c(g) − ∂P(g) = g·ctr(e∘g) + c(g) + P = ctr(e) + P, and the second law likewise; the classes agree, the cocycles differing by a boundary. The new action is g∗′(Q + P) = g·Q + g·P + c(g) − g·P + P = g∗Q + P, so g∗′(P_∞ + P) = P_∞ + P for g fixing ℝ pointwise, and the same identity gives the equivalence for Q (argued here; the collection's file states the shift and its class). For n·T: n·c is a cocycle with algebraic values vanishing on fixer K_T, and the laws of the centres and of the real point are those of T multiplied by n, P ↦ g·P being additive, as in g·(n·P_∞) + n·c(g) = n·(g∗P_∞); class(n·T) = n·class(T), and m·(n·c) = n·(m·c). If period(n·T) = k ≥ 1, then k·n·class(T) = 0, so period(T) divides k·|n| and period(T) ≤ |n|·k; if period(n·T) = 0, then n·class(T) has infinite order, hence so has class(T), and period(T) = 0. (d) m·c = ∂Q for some Q; Q is fixed by every g fixing alg, as c vanishes there (3.6(b)), hence algebraic (2.2(b)); T² is divisible, so Q = m·P′ for some P′, algebraic as its orbit under the automorphisms fixing alg lies in the finite set of solutions of m·Z = Q (2.2(c)); U = T − P′ has m·c_U = m·c − ∂Q = 0.

*Needs:* §§2.2 and 3.6; EllipticCurveEnvironments §1.1; LocalDifferentsThroughEmbeddings §1.2.

*Remark.* The first clause of (b) says that the period divides the index of the stabiliser of P, on which the class of c restricts to 0; in group cohomology this is Tau Ceti's bound of the order of a class by the index of a subgroup on which it vanishes (`TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero`). Compare SchemeAndStackFoundations §3.6, where the order of Pic¹ of a smooth projective geometrically connected curve divides the index of the curve.

Locators: OAI26lib SF/Descent/Class.lean (boundary, boundary_apply, Class, mkClass, mkClass_eq_zero, mkClass_boundary, toClass, period, card_orbit_pos, period_dvd_orbit, period_pos, hard, shift, toClass_shift, exists_killed, scale, scale_coc, scale_ctr, scale_toClass, Killed.scale, period_le_scale).

*Status:* T1.

**Checks.**

- The trivial twist has class 0 and period 1.
- 0·T is the trivial twist, of period 1, and (e) asks n ≠ 0 for the inequality: with n = 0 it would read period(T) ≤ 0, false for every twist.
- A map f : AutC → T² with f(1) ≠ 0 is no cocycle but has a class in Class(E); the period is computed there, and agrees with the order in H¹ because boundaries are cocycles.

### 4.15 Frames

Let W be a Weierstrass curve over ℚ with nonzero discriminant, and W(Ω) its points over a field Ω ⊇ ℚ (Mathlib `WeierstrassCurve.Affine.Point` of the base change).

(a) A *frame* of W on a theta model E is an additive bijection φ : W(ℂ) → T² with φ(gQ) = g·φ(Q) for all g ∈ AutC, where gQ applies g to the coordinates.

(b) There is a metrized theta model E with a frame of W on it.

(c) *The height is the Néron–Tate height* (added). Let E be a metrized theta model with integers a, b, let W_(a,b) be the curve y² = x³ + ax + b over ℚ, K ∈ Amb a number field, and P ∈ E(K). Then (x(P), y(P)) for P ≠ 0, and the point at infinity for P = 0, is a point Q_P of W_(a,b) over K, and height(P) = ĥ_K(Q_P)/(2[K : ℚ]), where ĥ_K is Tau Ceti's canonical height `WeierstrassCurve.Affine.Point.canonicalHeight` of the base change of W_(a,b) to K, for Mathlib's heights on a number field (`NumberField.instAdmissibleAbsValues`), normalised against the naive height of the x-coordinate (Mathlib `WeierstrassCurve.Affine.Point.naiveHeight`).

(d) *Twists of Mathlib's points, and their transport* (added). The definitions of this clause make sense for every Weierstrass curve W over ℚ, Mathlib's nonsingular points over a field forming a group; the transport uses the standing hypothesis. W(ℂ) is `ComplexPoint` W. For g ∈ AutC, `autAct` W g is the additive map W(ℂ) → W(ℂ) applying g to the coordinates (Mathlib `WeierstrassCurve.Affine.Point.map` along g, a ℚ-algebra map by Mathlib `RingHom.toRatAlgHom`); a point of W(ℂ) is *algebraic* (`IsAlgebraicPoint`) if it is the point at infinity or both its coordinates are algebraic over ℚ. A *twist of W(ℂ)* (`Twist`) is defined as in 3.6(a), with W(ℂ) and `autAct` in place of T² and P ↦ g·P: a cocycle c : AutC → W(ℂ) with c(gh) = c(g) + g·c(h), algebraic values and c(g) = 0 for every g fixing some number field K_T ∈ Amb; for every prime p and every pad e at p a centre ctr(e) ∈ W(ℂ) with g·ctr(e∘g) + c(g) = ctr(e) for all g and g·ctr(e) + c(g) = ctr(e) for every g fixing padQ e; and the condition that some real point P_∞ ∈ W(ℂ) exists, g·P_∞ + c(g) = P_∞ for every g fixing ℝ pointwise. The boundary of Q ∈ W(ℂ) is g ↦ g·Q − Q (`boundary`); Class(W) = `TwistClassGroup` W is the group of all maps AutC → W(ℂ) modulo boundaries; the class of a twist is `Twist.cls`, its *period* the additive order of its class (Mathlib `addOrderOf`, 0 when infinite), and it is *killed by* m ∈ ℕ (`Twist.KilledBy`) if m·c(g) = 0 for every g. Let φ be a frame of W on a metrized theta model E. Then T ↦ φ_*T, with cocycle φ∘c, centres φ(ctr(e)) and real points φ(P_∞), is a bijection from the twists of W(ℂ) onto the twists of E; f ↦ φ∘f induces a group isomorphism Class(W) → Class(E) carrying the class of T to that of φ_*T; and φ_*T is killed by m exactly when T is, and has the same period.

Route.
- (a)–(b) (T1). By EllipticCurveEnvironmentsPartIII §4.17(a), W is carried by a change of variables over ℚ onto a curve W′ over ℤ with a₁ = a₂ = a₃ = 0 and nonzero discriminant, y² = x³ + Ax + B with 4A³ + 27B² ≠ 0. A theta model with the integers A, B exists (EllipticCurveEnvironments §3.10(b)–(c)), and its metric datum by EllipticCurveEnvironmentsPartII §3.13. By EllipticCurveEnvironmentsPartIII §3.10, W′(ℂ) is a curve of type (A, B), and so is T² (EllipticCurveEnvironments §3.10(a)); EllipticCurveEnvironments §3.9(c)–(d), with the identity of ℂ as embedding, gives an injective homomorphism W′(ℂ) → T² preserving coordinates, onto since every point of T² has coordinates in ℂ. It commutes with AutC: g·P and gQ both apply g to coordinates (EllipticCurveEnvironments §3.10(c)–(d)), and a point is determined by its coordinates (§3.9(c) there). The frame is its composite with the change of variables (EllipticCurveEnvironmentsPartIII §§3.11 and 3.13(b)–(c)), which commutes with AutC as its coefficients are rational.
- (c) (T1, argued here). P ↦ Q_P is an isomorphism of E(K) onto W_(a,b)(K) (EllipticCurveEnvironments §§3.9(d) and 3.10(a), with 2.2(a)), so q(Q_P) = 2[K : ℚ]·height(P) is a ℤ-quadratic map on W_(a,b)(K) (2.4(b)). By 2.3(a), |−log green_w(P) − ½·log max(1, |x(P)|_w)| ≤ ½·log s_w at every world, as Z ∈ [1/s_w, s_w]. The function w ↦ log max(1, |x(P)|_w) is field-finite and Over K, induced by v ↦ log⁺|x(P)|_v on the places of K, so its adelic sum is ht(x(P)) = `NumberField.absLogHeight₁` (x(P)) (LocalDifferentsThroughEmbeddings §§3.5(c) and 4.12(a)–(b)); monotonicity of asum gives |height(P) − ½·ht(x(P))| ≤ ½·asum(w ↦ log s_w). Mathlib's naive height of Q_P is the height of x(P) relative to K (`WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁`), which is [K : ℚ]·ht(x(P)) (Tau Ceti `NumberField.absLogHeight₁_eq_div`). So q is at bounded distance from the naive height, and Tau Ceti `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff` gives q = ĥ_K.
- (d) (T1, argued here). φ is an additive bijection with φ(g·Q) = g·φ(Q) (a), so composing with φ and with φ⁻¹ preserves the cocycle law, the two laws of centres and the equation of a real point, maps the boundary of Q to the boundary of φ(Q), and preserves vanishing on the fixer of K_T, being killed by m and the order of a class. Algebraic values match: for Q ≠ 0, g·Q = Q exactly when g fixes x(Q) and y(Q), a point of W(ℂ) being determined by its coordinates, so Q is fixed by every g fixing alg exactly when x(Q), y(Q) ∈ alg (LocalDifferentsThroughEmbeddings §1.1(d)), that is, when Q is algebraic; and Q is so fixed exactly when φ(Q) is, that is, when φ(Q) ∈ E(alg) (2.2).

*Needs:* §§2.2, 2.3, 2.4, 3.6 and 4.14; EllipticCurveEnvironments §§3.9, 3.10 and 4.11; EllipticCurveEnvironmentsPartII 3.13; EllipticCurveEnvironmentsPartIII 3.10; EllipticCurveEnvironmentsPartIII 3.11; EllipticCurveEnvironmentsPartIII 3.13; EllipticCurveEnvironmentsPartIII 4.17; LocalDifferentsThroughEmbeddings §§1.1, 3.5 and 4.12; Mathlib `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.Point.map`, `RingHom.toRatAlgHom`, `QuotientAddGroup.mk`, `addOrderOf`, `PadicComplex`, `WeierstrassCurve.VariableChange`, `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁`, `NumberField.absLogHeight₁`, `NumberField.instAdmissibleAbsValues`; Tau Ceti `WeierstrassCurve.Affine.Point.canonicalHeight`, `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff`, `NumberField.absLogHeight₁_eq_div`.

Compare: with (c), the laws of 2.4(b) are those of Tau Ceti's canonical height (`WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`, `WeierstrassCurve.Affine.Point.canonicalHeight_nonneg`, `WeierstrassCurve.Affine.Point.canonicalHeight_eq_zero_of_isOfFinAddOrder`, `WeierstrassCurve.Affine.Point.canonicalHeight_zsmul`), and the identification of the Remark of 2.4 with HeightsRationalPointsAndObstructions §0.24, half the canonical height for (O). A canonical height does not change under a change of variables over ℚ, so (c) gives the height through any frame built as in (b).

Locators: OAI26lib SF/Descent/Frame.lean (PointsOf, Frame, exists_frame). Clauses (c) and (d) are written here.

*Status:* T1; (c) and (d) argued here.

**Checks.**

- φ(0) = 0, as φ is additive.
- (c) does not depend on K: for Q ∈ W_(a,b)(ℚ) and a number field K, the height of a rational number relative to K is [K : ℚ] times that relative to ℚ (Tau Ceti `NumberField.absLogHeight₁_eq_div` and `NumberField.absLogHeight₁_ratCast`), so ĥ_K(Q) = [K : ℚ]·ĥ_ℚ(Q); without the division by [K : ℚ] the right side would grow with K while the left side does not.
- For y² = x³ + 1 and the point with coordinates (2, 3), of order 6, both sides of (c) are 0 (2.4(b); Tau Ceti `WeierstrassCurve.Affine.Point.canonicalHeight_eq_zero_of_isOfFinAddOrder`).
- (c) at P = 0: Q_0 is the point at infinity, and both sides are 0 (height(0) = 0 by 2.4(b)). The coordinate pair (x(0), y(0)) = (0, 0) would not do: on y² = x³ + 1 it gives y² = 0 and x³ + 1 = 1, so it is no point of the curve.
- (d) for the trivial twist: c = 0 with all centres 0 is a twist of W(ℂ), 0 being a real point, and φ_* of it is the trivial twist of E; so the classes of twists of W(ℂ) include 0.
- `IsAlgebraicPoint` is not the trivial predicate: on y² = x³ + 1 the point (2, 3) is algebraic, while a point with x-coordinate π (and y a square root of π³ + 1) is not, π being transcendental; through a frame the first lies in E(ℚ) and the second in no E(K) with K a number field.

### 4.16 The Tate–Shafarevich group inside classes of twists

Let W, E and φ be as in 4.15, ℚ̄ Mathlib's algebraic closure of ℚ, and j : ℚ̄ → ℂ a field embedding. H¹(ℚ, W(ℚ̄)) is the group of maps a : Gal(ℚ̄/ℚ) → W(ℚ̄), locally constant for the Krull topology, with a(στ) = a(σ) + σ·a(τ) (σ acting on the coordinates of a point), modulo the coboundaries σ ↦ σQ − Q (Q ∈ W(ℚ̄)). For Ω = ℝ̄ and for Ω = ℚ̄_p at each prime p (Mathlib's algebraic closures of ℝ and of ℚ_p, with base field F = ℝ or ℚ_p), an embedding j_Ω : ℚ̄ → Ω over ℚ is fixed; restriction maps the class of a to that of σ ↦ j_Ω(a(σ|)) in the group H¹(F, W(Ω)) defined in the same way on Gal(Ω/F), σ| being the element of Gal(ℚ̄/ℚ) with j_Ω∘σ| = σ∘j_Ω. Ш_loc(W/ℚ) is the kernel of the product of these restrictions at ℝ and at every ℚ_p, and (LE) is the statement that Ш_loc(W/ℚ) is finite for every Weierstrass curve W over ℚ with nonzero discriminant.

(a) ι_j = φ∘(W(ℚ̄) → W(ℂ) along j) is injective and additive, ι_j(σQ) = g·ι_j(Q) whenever g∘j = j∘σ, and every P ∈ T² fixed by all g fixing j(ℚ̄) is ι_j(Q) for some Q.

(b) Each g ∈ AutC maps j(ℚ̄) onto itself; ρ_j(g) ∈ Gal(ℚ̄/ℚ) with j∘ρ_j(g) = g∘j defines a surjective homomorphism ρ_j : AutC → Gal(ℚ̄/ℚ), and ρ_j(g) = 1 if and only if g fixes j(ℚ̄).

(c) For a cocycle a, g ↦ ι_j(a(ρ_j(g))) is a cocycle on AutC with algebraic values, vanishing on the fixer of a number field; coboundaries go to boundaries, and this induces an additive map λ_j : H¹(ℚ, W(ℚ̄)) → Class(E).

(d) (*Headline.*) For every j, λ_j is injective. Let j₀ be j_ℝ̄ followed by an ℝ-embedding ε : ℝ̄ → ℂ. Every x ∈ Ш_loc(W/ℚ) has λ_(j₀)(x) = class(T) for some twist T of E.

(e) (*Headline.*) Hypothesis: for every metrized theta model E, the set of classes of its twists is finite. Conclusion: (LE).

(f) *The image is exactly the classes of twists* (added). For every j, λ_j is an isomorphism of H¹(ℚ, W(ℚ̄)) onto the subgroup of Class(E) of the classes of cocycles with algebraic values that vanish on the fixer of some number field. λ_(j₀) maps Ш_loc(W/ℚ) onto the set of classes of twists of E; so that set is a subgroup of Class(E), and Ш_loc(W/ℚ) is finite if and only if E has finitely many classes of twists.

(g) *Tau Ceti's Tate–Shafarevich group* (added). Let W be elliptic over ℚ. A ℚ-isomorphism of the separable closure of ℚ onto ℚ̄ induces an isomorphism of Tau Ceti's degree-one Galois cohomology of W (on `TauCeti.AbsoluteGaloisGroup` ℚ, with the discrete module of points) onto H¹(ℚ, W(ℚ̄)), which carries Tau Ceti's Tate–Shafarevich group `WeierstrassCurve.sha` W onto Ш_loc(W/ℚ). In particular `WeierstrassCurve.sha` W is finite if and only if Ш_loc(W/ℚ) is, and under (LE), `WeierstrassCurve.sha` W is finite for every elliptic W over ℚ.

(h) *Independence of the choices* (added). Ш_loc(W/ℚ) does not depend on the family of embeddings (j_Ω), and (d)–(g) hold for every such family and every ℝ-embedding ε : ℝ̄ → ℂ.

(i) *On Mathlib's points* (added). Let W be elliptic over ℚ. There is an injective additive map from Tau Ceti's Tate–Shafarevich group `WeierstrassCurve.sha` W to Class(W) whose image is the set of classes of twists of W(ℂ) (4.15(d)) (`exists_addMonoidHom_sha_twistClasses`). So that set is a subgroup of Class(W), isomorphic as a group to `WeierstrassCurve.sha` W and to Ш_loc(W/ℚ); in particular `WeierstrassCurve.sha` W is finite if and only if W(ℂ) has finitely many classes of twists, and for m ≥ 1 the m-torsion of `WeierstrassCurve.sha` W corresponds to the classes x of twists of W(ℂ) with m·x = 0.

Route.
- (a)–(c) (T1). 2.2(a) and LocalDifferentsThroughEmbeddings §1.1 (an automorphism of j(ℚ̄) extends to ℂ, and fixers of j(ℚ̄)); local constancy gives an open subgroup Gal(ℚ̄/F), F a number field, on which a vanishes, and the cocycle vanishes on the fixer of j(F).
- (d) Injectivity (T1): if the lift of a is ∂P, every g fixing j(ℚ̄) fixes P, so P = ι_j(Q) by (a), and ι_j(a(σ)) = ι_j(σQ − Q) for every σ by surjectivity of ρ_j; injectivity of ι_j gives a = ∂Q. The twist (T1): let x = [a] ∈ Ш_loc(W/ℚ) and c the cocycle of (c) for j₀. Fix a prime p, the embedding i = j_Ω of ℚ̄ into Ω = ℚ̄_p, and Ω inside ℂ_p. By LocalDifferentsThroughEmbeddings §1.2(b) there is a pad e₀ at p with e₀∘j₀ = i. For g fixing padQ e₀, e₀∘g∘e₀⁻¹ restricts to σ ∈ Gal(Ω/ℚ_p), and the restriction of σ to ℚ̄ along i is ρ_(j₀)(g) (Mathlib's restriction to a normal subfield, with i∘ρ_(j₀)(g) = e₀∘g∘j₀). Vanishing at ℚ_p gives Q ∈ W(Ω) with i(a(σ|)) = σQ − Q; let Q′ be the image of Q in T² along e₀⁻¹ and φ. Then c(g) = g·Q′ − Q′, so P₀ = −Q′ has g·P₀ + c(g) = P₀ for every g fixing padQ e₀. For a pad e at p put ctr(e) = h_e∗P₀ with h_e = e⁻¹∘e₀ ∈ AutC. First law: h_(e∘g) = g⁻¹∘h_e, so g∗ctr(e∘g) = ctr(e) (3.6(b)). Second law: if g fixes padQ e, then h_e⁻¹gh_e fixes padQ e₀, so g∗ctr(e) = h_e∗(h_e⁻¹gh_e)∗P₀ = ctr(e). The real point is built in the same way from vanishing at ℝ: ε is an isomorphism, ℂ being algebraic over ℝ, and for g fixing ℝ pointwise σ = ε⁻¹∘g∘ε ∈ Gal(ℝ̄/ℝ) restricts on ℚ̄ to ρ_(j₀)(g), by the definition of j₀; vanishing at ℝ gives Q ∈ W(ℝ̄) whose coboundary at σ is the image of a(ρ_(j₀)(g)); with Q′ the image of Q in T² along ε and φ, c(g) = g·Q′ − Q′, and P_∞ = −Q′ is a real point.
- (e) (T1). 4.15(b) gives E and φ for each W; by (d), λ_(j₀) maps Ш_loc(W/ℚ) injectively into the finite set of classes of twists.
- (f) (T1, argued here). Let c be a cocycle with algebraic values vanishing on fixer K₁, K₁ a number field. j(ℚ̄) = alg, ℚ̄ being algebraically closed and algebraic over ℚ, so K₁ ⊆ j(ℚ̄), and c(g) depends only on g restricted to j(ℚ̄): if g′ = gh with h fixing j(ℚ̄), then c(g′) = c(g) + g·c(h) = c(g). Each c(g) is algebraic, so c(g) = ι_j(a′) for a unique a′ ∈ W(ℚ̄) by (a); a(σ) = ι_j⁻¹(c(g)) for any g with ρ_j(g) = σ (b) is a cocycle by (a), vanishing on the open subgroup of the σ fixing j⁻¹(K₁), and λ_j([a]) = [c]. Twists: c_T is such a cocycle (3.6(b)), so class(T) = λ_(j₀)([a]) for one class [a], and (d) gives the inclusion of λ_(j₀)(Ш_loc(W/ℚ)) in the classes of twists. Conversely the local classes of [a] vanish: at p, with e₀ as in the route of (d), every σ ∈ Gal(Ω/ℚ_p) is the restriction of e₀∘g∘e₀⁻¹ for some g fixing padQ e₀, σ extending to an isometric automorphism of ℂ_p fixing ℚ_p (PadicPeriodRings §1.1); the second law gives c(g) = ∂(−ctr(e₀))(g) for such g, and ctr(e₀) ∈ E(padAlg e₀) (3.6(b)) corresponds along φ and e₀ to a point Q of W(Ω), so the restriction of [a] at ℚ_p is the class of σ ↦ σQ − Q, which is 0; at ℝ the same argument with ε and the real point P_∞. The image is a subgroup and λ_(j₀) is injective (d), which gives the rest.
- (g) (T1, argued here). Continuous cochains with values in a discrete module are the locally constant ones, and transport along the isomorphism of the separable closure of ℚ with ℚ̄ identifies the global groups and modules. At the places of ℚ, Tau Ceti's completions (`TauCeti.GlobalNumberFields.Place.Completion`) are isomorphic over ℚ to ℝ at the infinite place and to ℚ_p at p, as valued fields; their separable closures are algebraic closures, isomorphic to ℝ̄ and ℚ̄_p, and under these isomorphisms Tau Ceti's local restriction (`WeierstrassCurve.pointRes`) becomes the restriction of this section for a suitable family of embeddings. Tau Ceti `WeierstrassCurve.mem_sha_iff` (any family of embeddings of separable closures computes `WeierstrassCurve.sha`) and (h) remove the dependence on the families. The last clause follows from (e).
- (h) (T1, argued here). Two ℚ-embeddings j, j′ of ℚ̄ into Ω have the same image, the algebraic closure of ℚ in Ω, so j′ = j∘τ for some τ ∈ Gal(ℚ̄/ℚ). For σ ∈ Gal(Ω/F) the two restrictions are σ|′ = τ⁻¹σ|τ, and the cocycle law at σ|τ = τ·(τ⁻¹σ|τ) gives τ·a(τ⁻¹σ|τ) = a(σ|) + σ|·a(τ) − a(τ); so j′(a(σ|′)) = j(a(σ|)) + σ(j(a(τ))) − j(a(τ)), and the two restricted cocycles differ by the coboundary of j(a(τ)) ∈ W(Ω). So the kernels agree. The routes of (d) and (f) use only the defining properties of the embeddings.
- (i) (T1, argued here). 4.15(b) gives a metrized theta model E and a frame φ of W on E. By (c), (d) and (f) for j₀, λ_(j₀) restricts to an injective additive map of Ш_loc(W/ℚ) onto the set of classes of twists of E; by 4.15(d), the group isomorphism Class(E) → Class(W) induced by f ↦ φ⁻¹∘f carries that set onto the set of classes of twists of W(ℂ); and the group isomorphism of (g) carries `WeierstrassCurve.sha` W onto Ш_loc(W/ℚ). The composite of the three is the map. An injective additive map f carries the elements y of its source with m·y = 0 onto the elements x of its image with m·x = 0, as m·f(y) = f(m·y).

*Needs:* §§2.2, 3.6, 4.14 and 4.15; LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 2.3; PadicPeriodRings §1.1; Mathlib `AlgebraicClosure`, `IsAlgClosure`, `krullTopology`, `IsLocallyConstant`, `PadicComplex`, `IsAlgClosed.lift`; Tau Ceti `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff`, `WeierstrassCurve.pointRes`, `TauCeti.AbsoluteGaloisGroup`, `TauCeti.GlobalNumberFields.Place.Completion`.

Compare: TateShafarevichFiniteness §3.1 writes Ш(W/K) for Tau Ceti's `WeierstrassCurve.sha`. A Check of that section concerns the group of the collection's statement file (lean/ComparatorChallenges/ShaFiniteness.lean), built in Mathlib's continuous cohomology with one module of coefficients, W(ℚ̄), at every place; it identifies that group with Ш(W/ℚ) and reads that file's theorem as the conclusion of (b) of that section for K = ℚ. The collection maps that group injectively into Ш_loc(W/ℚ) and so derives that theorem from (LE) (OAI26lib SF/Comparator.lean, toSha and finite_tateShafarevich, located only). (g) states the identification with Tau Ceti's group directly.

Locators: OAI26lib SF/Statement.lean (Qbar, Points, act, cocycles, coboundary, H1, resG, resG_spec, incl, resZ, res, embedding, LocalH1, localization, Sha, MainStatement); SF/Descent/Eval.lean (evalZ, mkH, mkH_eq_zero, local_zero, sha_real, sha_pad); SF/Descent/Lift.lean (inclPt, inclPt_injective, inclPt_act, inclPt_cov, exists_inclPt, restrict, restrict_spec, restrict_surjective, restrict_eq_one, liftZ, liftZ_alg, liftZ_smooth, liftZ_coboundary, liftH, liftH_injective); SF/Descent/Local.lean (liftZ_local, liftZ_pad, liftZ_ctr, base, liftZ_real, liftH_twist, reduceToTwists). The collection fixes the local embeddings by choice (embedding, through `IsAlgClosed.lift`) and the embedding base; (h) quantifies over them. Clauses (f)–(i) are written here.

*Status:* (a)–(e) T1; (f)–(i) argued here.

**Checks.**

- The class 0 lifts to the class of the trivial twist.
- (h) on a coboundary: for a = ∂Q, the two restrictions are the coboundaries of j(Q) and of j′(Q) = j(τQ), and they differ by the coboundary of j(τQ − Q) = j(a(τ)), as computed in the route.
- At the infinite place the condition is a real point: for the trivial twist, P_∞ = 0; the class of the curve y² = −(x⁴ + 1), which has no real point, in H¹(ℚ, W) for its Jacobian W (TateShafarevichFiniteness §3.1, Checks) is nonzero at ℝ, so by (d) and (f) its image under λ_(j₀) is the class of no twist.
- In (i) the class 0 of `WeierstrassCurve.sha` W goes to 0, the class of the trivial twist of W(ℂ), as an additive map requires; so the set of classes of twists of W(ℂ) is never empty.
- (i) says more than a bijection of sets: on y² = x³ − x over ℚ, Ш(W/ℚ)[2] = 0 (TateShafarevichFiniteness §3.1, Checks), so no twist of W(ℂ) has period 2, the classes x of twists with 2·x = 0 being the image of the 2-torsion of `WeierstrassCurve.sha` W. A bijection of sets alone says nothing about periods: for a Tate–Shafarevich group of type (ℤ/2)² it allows four classes of twists forming a cyclic group of order 4, which no injective additive map from (ℤ/2)² has as image.

### 4.17 Bounded periods

(a) For d ∈ ℕ and r ∈ ℝ, the number fields K ∈ Amb with [K : ℚ] ≤ d and R_K ≤ r are finitely many.

(b) For a number field K and m ≥ 1, the classes of twists T killed by m with 0 ∈ T(K) are finitely many.

(c) (*Headline.*) For every metrized theta model E and every m ≥ 1, the classes x of twists of E with m·x = 0 are finitely many.

(d) (*Headline.*) Hypothesis: for every metrized theta model E there is N such that for every m ≥ N no twist of E of period m is killed by m. Conclusion: (LE) (4.16).

(e) *On Mathlib's points* (added). Let W be elliptic over ℚ. For every m ≥ 1 the classes x of twists of W(ℂ) (4.15(d)) with m·x = 0 are finitely many (`finite_twistClasses_nsmul_eq_zero`). If there is N such that for every m ≥ N no twist of W(ℂ) of period m is killed by m, then `WeierstrassCurve.sha` W is finite (`finite_sha_of_not_killedBy_period`). Under the hypothesis of (d), the hypothesis of the second statement holds for every elliptic W over ℚ, through the frame of 4.15(b) and 4.15(d).

Route (T1). (a) log|disc K| = [K : ℚ]·R_K ≤ d·|r|; Mathlib `NumberField.finite_of_discr_bdd` (finitely many finite-dimensional intermediate fields of ℂ over ℚ with |disc| ≤ N). (b) c vanishes on fixer K, so c(g) depends only on g|_K and lies in G_m; the restrictions are the [K : ℚ] embeddings of K (LocalDifferentsThroughEmbeddings §1.2(b)), so c is coded by a map from a finite set to the finite G_m. (c) Let S be the finite set of bad primes (2.4(a)). By 4.14(d) each such class is class(U) with U killed by m, and 0 ∈ U(split_U(m)), a number field of degree at most m⁶ with R ≤ Σ_(p∈S) log p + 7 log m (3.12(b)); by (a) these fields are finitely many; apply (b) to each. (d) By 4.16(e) it suffices that each E has finitely many classes of twists. Every twist T has period < N: if period(T) = m ≥ N, 4.14(d) gives U with the same class, killed by m and of period m, against the hypothesis. So the period divides N!, every class is killed by N!, and (c) with m = N! applies. (e) (argued here) Let φ be a frame of W on a metrized theta model E (4.15(b)). The first statement is (c) for E, through the isomorphism Class(W) → Class(E) of 4.15(d), which matches the classes of twists. For the second, by 4.15(d) no twist of E of period m ≥ N is killed by m; as in the route of (d), every twist of E then has period less than N (4.14(d)), so every class of a twist of E is killed by N!, and these classes are finitely many by (c) with m = N!; 4.16(d) maps Ш_loc(W/ℚ) injectively into them, and 4.16(g) carries `WeierstrassCurve.sha` W onto Ш_loc(W/ℚ). For the last sentence, given W take E and φ by 4.15(b); a twist of W(ℂ) of period m killed by m gives one of E by 4.15(d).

*Needs:* §§2.4, 3.6, 3.12, 4.14, 4.15 and 4.16; EllipticCurveEnvironments §1.1; LocalDifferentsThroughEmbeddings §1.2; Mathlib `NumberField.finite_of_discr_bdd`; Tau Ceti `WeierstrassCurve.sha`.

*Remark.* On the classes that come from Ш_loc(W/ℚ) by 4.16(d), (c) is the finiteness of the m-torsion of the Tate–Shafarevich group, which EllipticCurves §7.1 has for m ≥ 2 as the image of the finite Selmer group Sel_m in the m-descent sequence, and Tau Ceti as `WeierstrassCurve.finite_torsionBy_sha`. The collection reaches (c) for all classes of twists without Selmer groups, by the route above, and does not identify classes of twists with the classes of that section; 4.16(f)–(g) do.

Locators: OAI26lib SF/Descent/Bounded.lean (finite_bounded_rdLog, finite_fixed, Twist.finite_period, reduceToUnbounded), with the class of laws of local differents as instance argument of (c) and (d). Clause (e) is written here.

*Status:* T1; (e) argued here.

**Checks.**

- m = 1 in (c): x = 0 is the only class with 1·x = 0.
- (a) with d = 2 and r = (log 13)/2: the fields are ℚ and the quadratic fields with |disc K| ≤ 13, of discriminants −3, −4, −7, −8, −11, 5, 8, 12 and 13, ten in all; ℚ(√17), of discriminant 17 and R_K = (log 17)/2, is excluded. The bound on R_K is needed: the quadratic fields ℚ(√q), q a prime with q ≡ 1 mod 4, all have degree 2 and R_K = (log q)/2, unbounded as q grows.
- (e) at N ≤ 1: the hypothesis fails, as the trivial twist of W(ℂ) has period 1 and is killed by 1; so the hypothesis says something only through N ≥ 2, where every period is at most N − 1 and divides N!.

### Examples

The trivial twist and its scalings (4.14); the frame of a short curve given by coordinates, the height of its torsion points, and the trivial twist of W(ℂ) with an algebraic and a transcendental point of y² = x³ + 1 (4.15); the coboundaries under a change of embeddings (4.16); the quadratic fields of bounded root discriminant (4.17).

### Dependencies

4.14 needs §§2.2 and 3.6, EllipticCurveEnvironments §1.1 and LocalDifferentsThroughEmbeddings §1.2. 4.15 needs §§2.2, 2.3, 2.4, 3.6 and 4.14, EllipticCurveEnvironments §§3.9, 3.10 and 4.11, EllipticCurveEnvironmentsPartII 3.13, EllipticCurveEnvironmentsPartIII 3.10, EllipticCurveEnvironmentsPartIII 3.11, EllipticCurveEnvironmentsPartIII 3.13, EllipticCurveEnvironmentsPartIII 4.17, LocalDifferentsThroughEmbeddings §§1.1, 3.5 and 4.12, and the Mathlib and Tau Ceti heights and points; its clauses (a)–(b) rest on the EllipticCurveEnvironments sections and those of its Parts II and III, its clause (c) on §§2.2–2.4, LocalDifferentsThroughEmbeddings §§3.5 and 4.12, and the heights, and its clause (d) on §§2.2, 3.6 and 4.14, LocalDifferentsThroughEmbeddings §1.1 and Mathlib's points. 4.16 needs §§2.2, 3.6, 4.14 and 4.15, LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 2.3, PadicPeriodRings §1.1 (for clause (f)), and Tau Ceti's Tate–Shafarevich group (for clauses (g) and (i)). 4.17 needs §§2.4, 3.6, 3.12, 4.14, 4.15 and 4.16, EllipticCurveEnvironments §1.1, LocalDifferentsThroughEmbeddings §1.2, Mathlib, and Tau Ceti's Tate–Shafarevich group (for clause (e)).

## Relation to the manuscript

The manuscript OAI26TSF states its descent and its points for a geometrically simple principally polarised abelian variety of dimension g ≥ 1 over a number field (§§1.2 and 2); this roadmap, as the collection's Lean, for an elliptic curve over ℚ. The differences:

1. *Finiteness of Ш[n].* The manuscript uses the Kummer sequence (1.1) with Selmer groups (Definition 1.2, p. 2); 4.17 uses one splitting field and Hermite's theorem.
2. *Prescribed reductions.* The manuscript's Definition 2.2 (p. 17) asks that the primes p outside S split completely in a field F; 3.13 asks only p ∉ S, P ≤ log p ≤ 2P, p ≤ M and log M ≤ P^103.
3. *The scale D.* The manuscript's Proposition 2.4 (p. 18) takes 1 ≤ D ≤ P^B with B arbitrary; 1.1 fixes D = P^B with B = 2·10^8.
4. *Ordinary height.* The manuscript bounds ĥ(z − t) ≪ P/D² for the point t of the torsor given in its hypothesis (M(σt − t) = 0 for every Galois element σ), with probability at least 1 − P^(−200); 3.13 bounds the height of the point itself by P²/D², with the same fraction.
5. *Period.* The manuscript asks a period above C·D^(2g)·l^g with l = ⌈P^300⌉ for switches; 3.13 asks P^(10B)-hardness for both kinds of points.
6. *Switch height.* The manuscript has ≪ 1 + P·f^(1+1/g) with f = P^(−2/5) (P^(1/5) for g = 1); 3.13 has height at most X^20·√X = P^0.205 and frequency X^(−40) = f.
7. *Degree.* The manuscript has log[L_z : ℚ] ≪ P^103 with bounds on discriminants and breaks; 3.13 has log[K : ℚ] ≤ P^110, R_K ≤ P^900 and localDiff ≤ L√L on S.
8. *Probability.* The manuscript conditions on embeddings of a field F′; 3.13 counts a fraction of all embeddings of K into ℂ_p.

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- EllipticCurveTorsorPointsPartIII: sections of theta bundles as functions on points and the total height of their zeros; it uses 2.2, 2.3(b)–(e), 2.4(a)–(b), 2.5(a), 3.6(a)–(b), 3.7(b) and 4.16(d).
- EllipticCurveTorsorPointsPartIV: two prescribed reductions, the proof of the approximation property of 3.13; it uses 1.1, 2.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8(c), 3.9(b), 3.10, 3.11(b) and (d), 3.12(c)–(d) and 3.13.
- EllipticCurveTorsorPointsPartV: one Galois field for all requests and the reduction of finite Tate–Shafarevich groups over ℚ to seeds; it uses 1.1, 2.4(a)–(b), 3.6(a)–(b), 3.7(c), 3.9(b), 3.10(c), 3.11(b), 3.13(d), 4.14(e), 4.16 and 4.17(d).
- AbelianTorsorPointsPartV: the parameters of the abelian case, built on the base parameter of 1.1(a), with horizontal sums, edges and tags on its own group by the formulas of 1.1(c); it uses 1.1(a), 1.1(c) and 3.13(c).
- AmbientAbelianVarietiesPartV: twists of ambient abelian varieties over number fields, their classes and periods, and the passage from locally trivial classes to classes of twists, of which 3.6, 4.14 and 4.16(d) are the case of the torus; it compares 3.6, 3.10, 3.12 and 4.14 with its own statements and uses the finiteness of 4.17(a).

## Scope and ownership

This roadmap owns: the base parameter of the construction, its sizes, and horizontal sums, edges and tags on (ℤ/D)² (1.1); points of a metrized theta model over subfields of ℂ and algebraic points (2.2); the Green function, the chord, the exact quasi-parallelogram law, rigidity of bounded quadratic functions and transport (2.3); the height of a metrized theta model with its laws (2.4); clearing the slack and a point of given depth (2.5); twists of a metrized theta model, with centres and admitting a real point, and their calculus (3.6); their fields of definition, orbits and hardness, with moving finite sets apart for any group action (3.7–3.8); grid fields with their degree, inertia and ramification (3.9–3.11); the splitting field of a killed cocycle with its cost (3.12); Input, Fine, the fraction of embeddings Often and the approximation property as definitions (3.13); classes, periods, shift and scaling of twists (4.14); frames, the identification of the height with Tau Ceti's canonical height, and twists of Mathlib's complex points of a Weierstrass curve over ℚ with their transport along frames (4.15); the map of H¹(ℚ, W(ℚ̄)) into classes, Ш_loc(W/ℚ), its identification with the classes of twists and with Tau Ceti's Tate–Shafarevich group, also through the twists of W(ℂ) (4.16); bounded periods and the two reductions of (LE), also through the twists of W(ℂ) (4.17).

Stated by other roadmaps and cited: theta models, metrized theta models, places of ℂ, grids and good primes (EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.9, 3.10 and 4.11); the disc function, quadratic functions, the transport ratio, the existence of a metric datum and the slack (EllipticCurveEnvironmentsPartII §§2.7, 2.8, 3.11, 3.13 and 4.14); the separation of torsion, subgroups of finite index, Mathlib's short curve, changes of variables, transport and short models (EllipticCurveEnvironmentsPartIII §§1.1, 2.9, 3.10, 3.11, 3.13 and 4.17); subfields of ℂ, fixers, hull, actions of fixers with fields of definition and orbits, pads, density, inertia, local differents, worlds, field-finite functions and the adelic sum (LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 4.10, 4.11 and 4.12); the class of laws of local differents and statements 7 and 8 of the class of place data without that class (LocalDifferentsThroughEmbeddingsPartII §§1.1, 1.2 and 1.3); R_K and finite places (PressureLawsAndTaggedPackets, Conventions); Unram and diffLog (PressureLawsAndTaggedPacketsPartIII, Conventions); the extension of automorphisms of ℚ̄_p to ℂ_p (PadicPeriodRings §1.1). The Cauchy–Schwarz inequality for nonnegative quadratic functions on an abelian group is stated by HeightsRationalPointsAndObstructions §0.36 and cited in 2.4(c).

Already in the library and cited, not restated: Hermite's finiteness theorem for number fields of bounded discriminant, the covering of a group by finitely many cosets, the orbit–stabiliser index, Cauchy–Schwarz for finite sums, Mathlib's naive height of a point of a Weierstrass curve and the absolute height of an algebraic number; Tau Ceti's quadratic maps from the parallelogram law, canonical height with its characterisation by bounded distance from the naive height, Tate–Shafarevich group of an elliptic curve over a number field with its independence of the embeddings, inertia at good reduction, division fields and the bound of the order of a cohomology class by an index.

Compared, not used as prerequisites: the Néron–Tate heights, their pairing, canonical point metrics and local Néron functions, and torsion specialisation (HeightsRationalPointsAndObstructions §§0.19–0.21, 0.24 and 1.18); the reduction filtration, Néron–Ogg–Shafarevich, the Selmer group and Ш, torsion and the Galois representation on E[m] (EllipticCurves Layer 2 and §§4.2, 4.3 and 7.1); Serre's bound for relative discriminants (ExplicitNumberFields §0.7); Picard torsors of a curve (SchemeAndStackFoundations §3.6); the Tate–Shafarevich group of a Weierstrass curve and the collection's statement file (TateShafarevichFiniteness §3.1).

This roadmap does not treat: the proof of the approximation property, which EllipticCurveTorsorPointsPartIV gives; sections of theta bundles and their zeros (EllipticCurveTorsorPointsPartIII); the reduction to seeds (EllipticCurveTorsorPointsPartV); the reduction of finiteness to a period bound for abelian varieties, with the native Tate–Shafarevich group, Selmer groups and descent at prime powers (TateShafarevichFiniteness); twists of ambient abelian varieties (AmbientAbelianVarietiesPartV); the parameters of the abelian case (AbelianTorsorPointsPartV).

## Exact supplier contracts

### From Mathlib

- `IntermediateField.fixingSubgroup`, `IntermediateField.adjoin` (Conventions, 3.9): the subgroup of automorphisms fixing a subfield, and the subfield generated by a set.
- `ZMod`, `Filter.comap`, `Filter.atTop`, `Real.tendsto_log_atTop`, `Filter.tendsto_pow_atTop` (1.1): the group Γ, the filter of large parameters, and the limits of log and of powers.
- `Real.log` (Conventions): log 0 = 0.
- `Finset.sum_mul_sq_le_sq_mul_sq` (Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean) (2.4): (Σ f_i g_i)² ≤ (Σ f_i²)(Σ g_i²).
- `Subgroup.exists_index_le_card_of_leftCoset_cover` (Mathlib/GroupTheory/CosetCover.lean) (3.8): if finitely many left cosets of subgroups H_i, i ∈ s, cover a group, some H_i has finite index at most #s.
- `MulAction.index_stabilizer` (Mathlib/GroupTheory/Index.lean) (3.8): the index of the stabiliser of x is the cardinality of its orbit.
- `Matrix.GeneralLinearGroup`, `Subgroup.index` (3.9): GL₂(ℤ/m) and indices.
- `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.VariableChange` (4.15, 4.16): points of a Weierstrass curve over a field, and changes of variables.
- `WeierstrassCurve.Affine.Point.map`, `RingHom.toRatAlgHom`, `QuotientAddGroup.mk`, `addOrderOf` (Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Point.lean, Mathlib/Algebra/Algebra/Hom/Rat.lean) (4.15(d)): the additive map on points along an algebra map, which applies it to the coordinates; a ring map between ℚ-algebras as a ℚ-algebra map; the projection onto a quotient group; the additive order, 0 for an element of infinite order.
- `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁` (Mathlib/NumberTheory/Height/EllipticCurve.lean), `NumberField.absLogHeight₁` (Mathlib/NumberTheory/Height/NumberField.lean), `NumberField.instAdmissibleAbsValues` (4.15(c)): the naive height of an affine point is the height of its x-coordinate relative to the field; the absolute logarithmic height; the admissible absolute values of a number field.
- `AlgebraicClosure`, `IsAlgClosure`, `krullTopology`, `IsLocallyConstant`, `PadicComplex`, `IsAlgClosed.lift` (4.16): ℚ̄, ℝ̄ and ℚ̄_p, Galois groups with the Krull topology, locally constant cocycles, ℂ_p, and embeddings into algebraically closed fields.
- `NumberField.finite_of_discr_bdd` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean) (4.17): for every N, the finite-dimensional intermediate fields of ℂ over ℚ with |disc| ≤ N are finitely many.

### From Tau Ceti

- `TauCeti.QuadraticMap.map_nsmul_of_parallelogram` (TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean) (2.3(d)): a function with the parallelogram law and f(0) = 0 has f(n·x) = n²f(x) for n ∈ ℕ.
- `WeierstrassCurve.Affine.Point.reductionHom_map_of_mem_inertiaSubgroup`, `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`, `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup` (TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean) (3.10, compared): inertia does not change reductions at good reduction, fixes P when it fixes nP with n outside the prime, and acts trivially on N-torsion for N outside the prime.
- `WeierstrassCurve.divisionField`, `WeierstrassCurve.isGalois_divisionField` (TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/DivisionField.lean) (3.9, compared): the division field over a field inside a separable closure, and that it is Galois.
- `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero` (TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean) (4.14, compared): a class whose restriction to a subgroup S vanishes is killed by [G : S].
- `WeierstrassCurve.Affine.Point.canonicalHeight`, `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`, `WeierstrassCurve.Affine.Point.canonicalHeight_nonneg`, `WeierstrassCurve.Affine.Point.canonicalHeight_eq_zero_of_isOfFinAddOrder`, `WeierstrassCurve.Affine.Point.canonicalHeight_zsmul` (TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean), `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff` (CanonicalHeight/Limit.lean) (4.15(c)): the canonical height lim h(2ⁿP)/4ⁿ for the naive height of x, its laws, and the characterisation of the canonical height as the only ℤ-quadratic map at bounded distance from the naive height.
- `NumberField.absLogHeight₁_eq_div`, `NumberField.absLogHeight₁_ratCast` (TauCeti/NumberTheory/Height/NumberField.lean) (4.15(c)): the absolute height of x ∈ K is its height relative to K divided by [K : ℚ], and the absolute height of a rational number is its height over ℚ.
- `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff` (TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), `WeierstrassCurve.pointRes`, `TauCeti.AbsoluteGaloisGroup`, `TauCeti.GlobalNumberFields.Place.Completion` (4.16(g)): the Tate–Shafarevich group of a Weierstrass curve over a number field, the classes in H¹ of the absolute Galois group of the separable closure trivial at the completion at every place, membership being local triviality at every place for any family of embeddings of separable closures; `WeierstrassCurve.sha` is also the group of 4.16(i) and 4.17(e).
- `WeierstrassCurve.finite_torsionBy_sha` (Selmer/NumberField.lean) (4.17, compared): Ш(E/K)[m] is finite for m ≠ 0.

### From TauCetiRoadmap.EllipticCurveEnvironments

- Conventions (the lifts P̃), §1.1(b)–(c) (the grids G_n ≅ (ℤ/n)², #G_n = n²; T² is divisible) (2.2, 2.3, 3.9, 4.14, 4.17).
- §§2.5 and 2.6 (lead, σ, ε, μ and the period law lead(l + x) = μ(l, x)lead(x); ε is even; lead has no zero) (2.3).
- §3.9(c)–(d) (curves given by coordinates: points determined by coordinates, x(P) = x(Q) iff P = ±Q, transport along ring maps) (2.5, 4.15).
- §3.10(a)–(d) (theta models: the coordinate isomorphism of T² onto the complex points of y² = x³ + ax + b, theta data with trivial gauge for every (a, b) with 4a³ + 27b² ≠ 0, the action of AutC through coordinates with g·P = h·P when g, h agree on x(P), y(P)) (2.2, 2.5, 4.15).
- §4.11(a)–(d) (places of ℂ, good primes, metrized theta models with δ_w, N_w, C_geo and their laws, N_w(0) = 0) (Conventions, 2.3).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

- §2.7(a)–(d) (the disc function: ρ_g(P) = |g·P| at archimedean g; ρ_w(P) = max(1, |x(P)|_w)^(−1/2) for P ≠ 0 over a prime; the ultrametric law; integrality when ρ_w(P) = 1; √|Δ|_w·ρ_w(P − Q) ≤ max(|x(P) − x(Q)|_w, |y(P) − y(Q)|_w) when ρ_w(P) = ρ_w(Q) = 1; every complex number is x(P) for some P ≠ 0; |Δ|_w = 1 over a good prime) (2.3, 2.5, 3.10).
- §2.8(a) (quadratic functions on an abelian group and their laws, through Tau Ceti's `TauCeti.QuadraticMap.ofParallelogram`) (2.3, 2.4).
- §3.11(a)–(b) (the transport ratio r with g(lead(u)) = r·lead(u′) on matched pairs and r(x + y)r(x − y) = r(x)²r(y)²) (2.3).
- §3.13 (every theta model carries a metric datum) (4.15).
- §4.14(b)–(d) (the slack, Z ∈ [1/s_w, s_w] for P ≠ 0, δ(P)²δ(Q)²|x(P) − x(Q)| = δ(P + Q)δ(P − Q)) (2.3, 2.4, 2.5).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII

- §1.1(e) (a nonzero point of G_n has ρ_w = 1 at a world over a prime when |n|_w = 1) (3.10).
- §2.9(d) (a multiplicative map from a subgroup H of AutC to a group A is trivial on a subgroup whose index divides [AutC : H]·#A) (3.11).
- §§3.10, 3.11 and 3.13(b)–(c) (the short curve W_(a,b), Tau Ceti's `WeierstrassCurve.shortCurve` with Mathlib's points, as a curve given by coordinates; changes of variables and their naturality) (4.15).
- §4.17(a) (every elliptic curve over ℚ has a short model over ℤ through a change of variables over ℚ) (4.15).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

- §1.1(d)–(e) (z ∈ K iff every g fixing K fixes z; fixing a generated field; conjugates of fixers; elements fixed by all of AutC are rational) (2.2, 2.3, 3.6, 3.9, 4.16).
- §1.2(a)–(h) (number fields in ℂ, finite orbits under fixer alg; every ring map of an algebraic field into ℂ or ℂ_p is a restriction of an automorphism or a pad; the index of fixer K is [K : ℚ]; hull K; actions of fixers on sets with fld_K, orb_K, Stab and the degree formula) (2.2, 3.6, 3.7, 3.8, 3.9, 3.13, 4.14, 4.16, 4.17).
- §2.3(a), (d)–(f) (padQ e, padAlg e; pads with one absolute value; automorphisms fixing padQ e preserve |e(·)| on padAlg e; density) (2.5, 3.6, 3.10).
- §2.4(a)–(b) (localDiff(K, e); ur e and inertia e, whose elements fix padQ e) (3.10, 3.13).
- §3.5(c) and (e) (ht = `NumberField.absLogHeight₁` = psum of log⁺; comparison with the place normalisation) (2.4, 4.15); §3.6(c) (grouping embeddings by places; compared in 2.4).
- §3.8(a)–(b) (adelicCost; statements 7 and 8 of the class of place data) (3.11, 3.12).
- §4.10(a) (absolute values of integers at worlds) (2.5, 3.10).
- §4.11(a)–(c) (w·g, place_K, Over, field-finite functions, averages) (2.3, 2.4).
- §4.12(a)–(c) (asum, its monotonicity and invariance on field-finite functions, and asum(log|x|) = 0 for algebraic x ≠ 0, with |x|_w = 1 over almost all primes) (2.4, 4.15).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartII

- §1.1(a) laws 2 and 9 (inertia moves integral elements of padAlg e within the residue disc; localDiff(K, e) = diffLog(K, p) for K Galois) (3.10, 3.11).
- §1.1(c), with §1.3 (Unram(K, p) iff inertia e fixes K for every pad e at p, the class holding) (3.10, 3.12).
- §1.2(e) and (e′) (the sharp extension bound, and its consequence: statement 7 of LocalDifferentsThroughEmbeddings §3.8(b) without the class of place data, statement 8 following from it) (3.11).
- §1.3 (the class of laws holds) (Conventions).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions (R_K = log|disc K|/[K : ℚ]; finite places (p, ι : K → ℂ_p)) (Conventions, 3.13).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- Conventions (Unram(K, p) ⟺ p ∤ disc K; diffLog(K, p) = −log‖disc K‖_p/[K : ℚ]) (Conventions, 3.13).

### From TauCetiRoadmap.PadicPeriodRings

- §1.1 (an automorphism of an algebraic closure of ℚ_p over ℚ_p extends to an isometric automorphism of ℂ_p) (4.16(f)).

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §0.36, at the end of its Layer 0 (*Cauchy–Schwarz for nonnegative quadratic functions*: for an abelian group G and q : G → ℝ with q(x + y) + q(x − y) = 2q(x) + 2q(y) for all x, y and q ≥ 0, b(x, y) = q(x + y) − q(x) − q(y) satisfies b(x, y)² ≤ 4q(x)q(y), and √q(x + y) ≤ √q(x) + √q(y)) (2.4(c)). Mathlib's inequality for a positive semidefinite symmetric bilinear form, `LinearMap.BilinForm.apply_sq_le_of_symm`, asks a form over an ordered ring R on an R-module with values in R; the polar b of q is ℤ-bilinear on G with values in ℝ, so it does not apply.
- §§0.19–0.21, 0.24 and 1.18 (compared in 2.3, 2.4 and 3.10).

### From TauCetiRoadmap.EllipticCurves

- Layer 2 and §§4.2, 4.3 and 7.1 (compared in 3.10, 3.11 and 4.17).

### From TauCetiRoadmap.ExplicitNumberFields

- §0.7 (Serre's bound for relative discriminants; compared in 3.11).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §3.6 (the period of a Picard torsor divides the index; compared in 4.14).

### From TauCetiRoadmap.TateShafarevichFiniteness

- §3.1 and its Checks (Ш(W/K) is Tau Ceti's `WeierstrassCurve.sha`; the collection's statement file; compared in 4.16; Ш(W/ℚ)[2] = 0 for y² = x³ − x, used in a Check of 4.16).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, file paper.pdf); machine-written, not refereed. Cited by printed number and page: §§1.2 and 2; the sequence (1.1) and Definition 1.2 (p. 2); Definition 2.2 (p. 17); Proposition 2.4 (p. 18).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name: NumberTheory/ShaFiniteness (Base; Green/Base, Green/Defined, Green/Local, Green/Height, Green/Clear; Pad/Sample, Pad/Dense; Twist/Defs, Twist/Basic, Twist/Field, Twist/Hull, Twist/Hard, Twist/Grid, Twist/Inertia, Twist/GridBounds, Twist/Zero, Twist/ZeroCost, Twist/Approx; Descent/Class, Descent/Frame, Descent/Eval, Descent/Lift, Descent/Local, Descent/Bounded; Statement); located only: ShaFiniteness/Seed/Approx (approx), ShaFiniteness/Comparator (toSha, finite_tateShafarevich) and RankCircuits/Place/Wild.
