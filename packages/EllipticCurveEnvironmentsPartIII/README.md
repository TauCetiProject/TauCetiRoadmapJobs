# Roadmap: elliptic curve environments, part III

**Summary.** This roadmap serves three results that a machine-written source collection (two manuscripts and their formal library) reaches from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The collection's proofs of all three pass through its presentation of an elliptic curve on the real torus, which EllipticCurveEnvironments and its Parts II and III state, the third of them also through the torsor-point roadmaps (EllipticCurveTorsorPoints and its Parts III–V); this third part adds what those proofs draw from that presentation at each place of ℂ, the constants and fields of a job, Mathlib's Weierstrass curves with their reduction and local factors, and the passage from environments for short integral equations to environments for every elliptic curve over ℚ.

The standing data are a theta model of y² = x³ + ax + b with a, b ∈ ℤ, its metrized form at the places of ℂ (automorphisms of ℂ and isomorphisms ℂ ≅ ℂ_p), the disc function ρ_w and the slack s_w; every statement holds for every Hamel projection. The headline theorems:

- *The local parameter.* At a place w over a prime p, |x(P)/y(P)|_w = ρ_w(P) whenever ρ_w(P) < 1, and ρ_w(nP) = |n|_w·ρ_w(P) whenever ρ_w(P)⁴ < |n|_w; so nonzero torsion points have ρ_w(P)⁴ ≥ 1/p. The same laws hold on y² = x³ + ax + b over every field with a nonarchimedean absolute value and |a|, |b| ≤ 1, where nonzero torsion points have ρ(P)⁴ ≥ |p| for every prime p with |p| < 1.
- *Sampling.* If f is a theta section of degree d, L ≥ 1, and more than max(d, 0) points X_i, pairwise at disc distance at least 1/L, have |f(X_i)|_w at most R times the weight, then |f(x)|_w ≤ R·(s_w³L)^max(d, 0) times the weight at every x.
- *Coefficients.* At every place w of ℂ, if Σ_i c_i z^(p_i), with distinct exponents, is bounded by A on the circle |z|_w = |x|_w, then |c_i x^(p_i)|_w ≤ A for every i.
- *Environments for every elliptic curve over ℚ.* If environments exist at a Hamel projection, then every elliptic curve E over ℚ and every r ∈ ℕ at most the rank of E(ℚ) have an environment e, with r = 0 or e untwisted of rank r, such that for all but finitely many primes p the Euler factor of E at p is (1 − 2√p·cos α_p·p^(−s) + p^(1−2s))^(−1), α_p being the angle of e, and 2√p·cos α_p is an integer.

How it sits in Tau Ceti. EllipticCurveEnvironments gives theta models, places, bases, environments, jobs and the existence statement taken here as a hypothesis; EllipticCurveEnvironmentsPartII the disc function, the slack and the weights of theta sections; LocalDifferentsThroughEmbeddings absolute values of integers at places and fixed fields of automorphisms of ℂ; Mathlib and Tau Ceti Weierstrass curves, minimal models, local polynomials and Frobenius angles; RankAndOrderOfVanishing the local polynomial and the rank by name.

## How to read the build

Below, Layer 1 treats one place at a time: the local parameter and torsion, sampling, a Schwarz lemma on discs and coefficient bounds. Layer 2 treats the constants of a job, heights of seed points, the field of coefficients of a job and subfields of ℂ fixed by subgroups of finite index. Layer 3 states what the collection uses of Mathlib's Weierstrass curves: the short curve, changes of variables, chords, transport, reduction and point counts. Layer 4 states local factors and environments for every elliptic curve over ℚ.

## Conventions

- **Numbering.** The other parts of this family and the roadmaps that use this one cite its sections as §1–§17 with their clause letters. Section n of that numbering is section k.n here, k being its layer, and every clause letter is kept, so that "§n(x)" is clause (x) of the section whose minor id is n.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | the local parameter and torsion; sampling; the rim and a Schwarz lemma; coefficients |
  | §§5–9 | 2.5–2.9 | relief and allowances; coins; heights of seed points; the field of coefficients of a job; fixed fields |
  | §§10–14 | 3.10–3.14 | the short curve; changes of variables; points and chords; transport; reduction and point counts |
  | §§15–17 | 4.15–4.17 | arithmetic notions and the local factor; local factors; short models and environments |

  The family's §18, a comparison with the manuscripts, is the section "Relation to the manuscripts" after Layer 4. Four statements have no counterpart in that numbering: 1.1a, the local parameter over a nonarchimedean field; 3.14(f), reduction without inverting 2 and 3; 4.16(c), local factors on Re s > 1/2 and at the Frobenius angle; and 4.17(d), the local polynomial at every prime not dividing the discriminant.
- **Citations of the family's suppliers.** EllipticCurveEnvironments is cited at the ids of its README: 1.1–1.3, 2.4–2.7, 3.8–3.10 and 4.11–4.14, the family's §n being its section with minor id n. EllipticCurveEnvironmentsPartII is cited at the ids of its sections, the family's §n again being the section with minor id n: 1.1–1.6, 2.7, 2.8, 3.9–3.13 and 4.14–4.15, together with 2.7a, the ultrametric law of the disc function over every nonarchimedean valued field. LocalDifferentsThroughEmbeddings is cited the same way: 1.1–1.2, 2.3–2.4, 3.5–3.9 and 4.10–4.12. The *Needs:* line of a section that uses EllipticCurveEnvironmentsPartII or LocalDifferentsThroughEmbeddings names them, and the Dependencies paragraph of its layer lists the sections of them that it uses.
- **Points, places and the metric.** T² is the real torus and [z] the class of z ∈ ℝ²; G_n is the grid of n-torsion (EllipticCurveEnvironments §1.1(b)). For a metrized theta model E (EllipticCurveEnvironments §4.11(c)) and a place w of ℂ (EllipticCurveEnvironments §4.11(a)): |·|_w is the absolute value of w, nonarchimedean (Mathlib `IsNonarchimedean`) exactly when w lies over a prime (LocalDifferentsThroughEmbeddings §4.10(a)); δ_w and N_w are the model's functions; ρ_w is the disc function, ρ_g(P) = |g·P| at an archimedean place g and ρ_w(P) = max(1, |x(P)|_w)^(−1/2) for P ≠ 0, ρ_w(0) = 0, over a prime (EllipticCurveEnvironmentsPartII §2.7(a)); s_w is the slack, 1 at a place over a good prime and max(2, C_geo) elsewhere (EllipticCurveEnvironmentsPartII §4.14(b)); W_w(d, z, x) = exp(d·N_w([x]) + N_w([x] + [z]) − N_w([x]) − N_w([z])) is the weight (EllipticCurveEnvironmentsPartII §4.15(b)); S(d, z) is the space of theta sections of degree d and label z (EllipticCurveEnvironments §2.5); r(u, u′) is the transport ratio of a matched pair (EllipticCurveEnvironmentsPartII §3.11(a)). A place is *standard* if it lies over a good prime (EllipticCurveEnvironments §4.11(b)); exactly then s_w = 1. loss_w(t) = t at an archimedean place and 1 at a place over a prime, so that |Σ_(i∈s) f_i|_w ≤ loss_w(#s)·r when every |f_i|_w ≤ r and r ≥ 0, 1/n ≤ |n|_w ≤ n for n ≥ 1, and |n|_w = 1 at a place over p if and only if p ∤ n (LocalDifferentsThroughEmbeddings §4.10). For an integer d, d⁺ = max(d, 0).
- **The Hamel projection is a parameter.** Every statement holds for every Hamel projection β (EllipticCurveEnvironments §1.3(a)); the routes use only its defining properties. The existence statement of EllipticCurveEnvironments §4.14(d) is a proposition attached to β, and 4.17(c) reads: for every β, the existence statement at β implies the conclusion at β. No definition chooses an object.
- **Words with other meanings.** W_w(d, z, x) is the weight, and W, W_(a,b) are Weierstrass curves in Layers 3–4. ρ_w is the disc function and ρ the radicand of a base (EllipticCurveEnvironments §4.12). t is the local parameter in 1.1, a level in A_w(t) in Layer 2, and a coordinate of a change of variables (u, r, s, t) in Layers 3–4. r is a radius in Layer 1, r(u, u′) the transport ratio, a coordinate of a change of variables, and a rank (r_e the rank of an environment) in 4.17. s_w is the slack, s a finite index set in 1.4(a), s the complex variable in Layer 4, and a coordinate of a change of variables. N is the full level 32d^32 of a job and N_w the model's quadratic function; no conductor appears. m(P, Q) is the slope (EllipticCurveEnvironments §3.8(d)) and m_(d,i) a monomial section. d is a degree in Layer 1 and d = ℓ^k for a job. G is the group of automorphisms of ℂ in 2.9 and G_n a grid; K is a subgroup in 2.9, a field in Layer 3 and an index set in 1.2(a); A is an allowance A_w, a bound in 1.4, a group in 2.9(d) and a curve over ℚ in 3.13(c); S is the field S_k of an environment, the space S(d, z) and a subfield in 2.9. The *angle* α_p of a base (EllipticCurveEnvironments §4.14(a)), Tau Ceti's Frobenius angle θ_p(E) and the θ of "nice at p with angle θ" are three things. The *local factor* L_p(s) of 4.15 is a complex number, not Mathlib's local Euler factor, an arithmetic function. *Minimal* is Mathlib's minimal model over a discrete valuation ring; Tau Ceti's minimal-pair model over ℤ is another object. A place of ℂ is what LocalDifferentsThroughEmbeddings calls a world. Coin, relief, allowance, clear, two-way clear, rim, flat, filled and nice are names of the collection's own objects, defined where they first appear.
- **Sources and statuses.** OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with EC = lean/OAI/NumberTheory/RankCircuits/EC, HW = lean/OAI/NumberTheory/RankCircuits/Analytic/HW and Reef = lean/OAI/NumberTheory/RankCircuits/XL/Reef; these are the library's names, not Lean names of this roadmap. OAI26BSD and OAI26TSF are its manuscripts, cited by printed number and page, and serve only the comparison after Layer 4. All three are machine-written and unrefereed. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections, every inequality written with its constants; each theorem of 1.1–4.17 with status T1 restates a declaration of the collection's files at its locator, proved there by a closed term, except 4.17(c), which takes the existence statement as a hypothesis, and the clauses marked *argued here*, which are proved by the route written here and have no counterpart in the collection's Lean. No class argument other than "the absolute value of w is nonarchimedean", true exactly at the places over primes, occurs in Layers 1–2; Layers 3–4 take Mathlib's class `WeierstrassCurve.IsElliptic` where stated.
- **Conventions with witnesses.**
  - *The parameter is x/y.* On y² = x³ − 2 the point Q = (3, 5) has 2Q = (129/100, −383/1000), so at a place over 2 and at a place over 5, ρ_w(2Q) = |129/100|_w^(−1/2) = 1/2 and 1/5, and |t(2Q)|_w = |−1290/383|_w = 1/2 and 1/5, as 1.1(a) asks; 4Q has x-coordinate of 2-adic valuation −4 and 5-adic valuation −2, so ρ_w(4Q) = 1/4 = |2|_w·ρ_w(2Q) over 2 and 1/5 = |2|_w·ρ_w(2Q) over 5, as 1.1(d) asks. The parameter −x/y of the formal group has the same absolute value and changes only the sign of the defect of 1.1(b).
  - *The local factor is the reciprocal of the local polynomial at p^(−s).* For y² = x³ + 1 at p = 5 the reduction has 6 points, so lp(5) = 1 + 5X² and L_5(1) = (1 + 5·5^(−2))^(−1) = 5/6; the variant 1 + p^(−2s), without the factor p, would give 25/26.
  - *Weights at torsion points are 1.* W_w(d, z, x) = 1 when [x] has finite order (EllipticCurveEnvironmentsPartII §4.15(b)), so on a grid the bounds of 1.2 and 2.6 are bounds on |f|_w itself.

## Layer 1: local analysis at a place

At one place of ℂ, the collection's arguments use the function x/y near the origin, bounds for theta sections from their values at well-spaced points, a Schwarz lemma on discs, and bounds for the coefficients of a polynomial from its values on a circle. This layer states them with explicit constants and no formal group.

### 1.1 The local parameter and the separation of torsion

Let E be a theta model (EllipticCurveEnvironments §3.10(c)) with integers a, b, and let t(P) = x(P)/y(P) on T², the *local parameter*, with t(0) = 0 since x(0) = y(0) = 0; t is odd. At a place w over a prime, so that |·|_w is nonarchimedean:

(a) if ρ_w(P) < 1, then |t(P)|_w = ρ_w(P);

(b) if ρ_w(P) ≤ r and ρ_w(Q) ≤ r with r < 1, then |t(P) + t(Q) − t(P + Q)|_w ≤ r⁵;

(c) if ρ_w(P) < 1, then |n·t(P) − t(nP)|_w ≤ ρ_w(P)⁵ for every n ∈ ℕ;

(d) for n ∈ ℕ, if ρ_w(P)⁴ < |n|_w then ρ_w(nP) = |n|_w·ρ_w(P); and if ρ_w(P) < 1 and |n|_w = 1, then ρ_w(nP) = ρ_w(P);

(e) if |n|_w = 1, then ρ_w(P) = 1 for every nonzero P ∈ G_n;

(f) at a place g over p, if ρ_g(P)⁴ < 1/p then ρ_g(nP) = |n|_g·ρ_g(P) for every n ∈ ℕ; and 1/p ≤ ρ_g(P)⁴ for every nonzero P of finite order.

(g) At every place w, archimedean included, n ≥ 1 and a nonzero P ∈ G_n give n·ρ_w(P) ≥ 1.

Route. (a)–(f) are 1.1a for the field ℂ with the absolute value |·|_w and the curve y² = x³ + ax + b, whose coefficients are integers, so |a|_w, |b|_w ≤ 1; they are read on T² through the group isomorphism of EllipticCurveEnvironments §3.10(a), which keeps x and y. Under it ρ_w is the disc function of 1.1a (EllipticCurveEnvironmentsPartII §2.7(a)), P ∈ G_n means nP = 0, and at a place over p, |p|_w = 1/p < 1 (LocalDifferentsThroughEmbeddings §4.10(a)), so 1.1a(f) applies with |p| = 1/p. (g) At an archimedean place g, ρ_g(P) = |g·P| (EllipticCurveEnvironmentsPartII §2.7(a)) with g·P ∈ G_n nonzero, the action of g being an additive bijection of T² (EllipticCurveEnvironments §3.10(c)), and n|g·P| ≥ 1 by EllipticCurveEnvironments §1.1(b). Over a prime: if n·ρ_w(P) < 1, then ρ_w(P)⁴ ≤ ρ_w(P) < 1/n ≤ |n|_w, so (d) gives 0 = ρ_w(nP) = |n|_w·ρ_w(P), and P = 0.

*Needs:* §1.1a; EllipticCurveEnvironments §§1.1 and 3.10; and the sections of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Compare: (e) and (f) are the metric forms of the injectivity of reduction on torsion prime to p and of the absence of small torsion in the kernel of reduction, HeightsRationalPointsAndObstructions §§1.16 and 1.18 and EllipticCurves §§1.10 and 4.2, where the formal group is taken in the parameter −x/y; the route here uses no formal group, and (a)–(d) hold for all integers a, b, with no hypothesis of good reduction.

Locators: OAI26lib EC/Parameter.lean (param, param_zero, param_neg, v_param, param_add, param_nsmul, rho_exact, rho_unit, rho_grid_unit, rho_grid, rho_exact_deep, rho_tors).

*Status:* T1.

**Checks.**

- On y² = x³ + 17 the points P = (−2, 3) and Q = (−1, 4) have chord slope m = 1, τ = y(P) − m·x(P) = 5 and P + Q = (4, −9); both sides of the key identity of 1.1a are −51, and t(P) + t(Q) − t(P + Q) = −2/3 − 1/4 + 4/9 = −17/36 = −(2amτ − 3bm²)/(y(P)y(Q)y(P + Q)).
- The witnesses of the Conventions on y² = x³ − 2: |t(2Q)|_w = ρ_w(2Q) = 1/2 over 2, and ρ_w(4Q) = 1/4 over 2. The plausible wrong scalings ρ_w(nP) = ρ_w(P) and ρ_w(nP) = n·ρ_w(P) would give 1/2 and 1, not 1/4.
- At an archimedean place (a) fails: for the same point 2Q under the identity automorphism, |x| = 1.29 and |t| = 1290/383 ≈ 3.37, while max(1, |x|)^(−1/2) ≈ 0.88. Clauses (a)–(f) need a place over a prime.

### 1.1a The local parameter over a nonarchimedean field

Let K be a field with a nonarchimedean absolute value |·| (Mathlib `AbsoluteValue` with `IsNonarchimedean`), let a, b ∈ K with |a|, |b| ≤ 1, and let W be the curve y² = x³ + ax + b over K (Tau Ceti `WeierstrassCurve.shortCurve` a b) with Mathlib's group of points W(K) (`WeierstrassCurve.Affine.Point`), with x(0) = y(0) = 0. No condition on the discriminant is imposed. Let ρ (`discRadius`) be the disc function of EllipticCurveEnvironmentsPartII §2.7a, ρ(0) = 0 and ρ(P) = max(1, |x(P)|)^(−1/2) for P ≠ 0, and t(P) = x(P)/y(P) (`localParam`), read as 0 where y(P) = 0 (at 0, and at the nonzero points with y(P) = 0, where |x(P)| ≤ 1, since |x| > 1 would give |x³| > max(|ax|, |b|) against x³ + ax + b = 0, so that ρ(P) = 1 and no clause below reads that value; in characteristic 2 these need not be the points of order 2). Then (a)–(e) of 1.1 hold verbatim on W(K), with |n| = |n·1_K| and "nP = 0" in place of "P ∈ G_n"; and

(f) if p is a prime with |p| < 1, then ρ(P)⁴ < |p| gives ρ(nP) = |n|·ρ(P) for every n ∈ ℕ, and |p| ≤ ρ(P)⁴ for every nonzero P of finite order.

Clause (a), clause (b), the first claim of (d) and the second claim of (f) are the headline theorems `abs_localParam_eq_discRadius`, `abs_localParam_add_sub_le`, `discRadius_nsmul_eq` and `abs_prime_le_discRadius_pow_four`.

Route. *Key identity.* For nonzero P = (x, y), Q = (u, v) with P + Q = (X, Y) ≠ 0, Mathlib's sum has X = m² − x − u and Y = m(x − X) − y with Mathlib's slope m (`WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Affine.slope`), a chord slope in the sense of EllipticCurveEnvironments §3.9(b) and (f). Put τ = y − mx; then v = mu + τ and Y = −(mX + τ), and the chord identities x + u + X = m², xu + uX + Xx = a − 2mτ and xuX = τ² − b give −(xvY + uyY − Xyv) = 2amτ − 3bm²: after substituting y, v and Y, the difference of the two sides is 3m²·(xuX − τ² + b) + 2mτ·(xu + uX + Xx − a + 2mτ) + τ²·(x + u + X − m²). Hence, when y, v and Y are all nonzero, t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY). By EllipticCurveEnvironmentsPartII §2.7a, ρ(P + Q) ≤ max(ρ(P), ρ(Q)), ρ(nP) ≤ ρ(P), and for P ≠ 0, ρ(P)²max(1, |x(P)|) = 1 and ρ(P)³max(1, |y(P)|) = 1. (a) For P ≠ 0 with ρ(P) < 1, ρ²|x| = 1 and ρ³|y| = 1, so |x/y| = ρ⁻²/ρ⁻³ = ρ. (b) Trivial if P, Q or P + Q is 0 (t is odd, t(0) = 0 and r⁵ ≥ 0). Otherwise ρ(P + Q) ≤ r, so each of |x|, |u|, |X| is at least r⁻² > 1, and |y|² = |x|³, |v|² = |u|³, |Y|² = |X|³, the terms ax + b being smaller than x³; so y, v and Y are nonzero and the quotient form of the key identity applies. As |xuX| ≥ r⁻⁶ > 1 ≥ |b|, |τ|² = |x||u||X| ≥ r⁻⁶, so 1 ≤ r³|τ| and |yvY| = |τ|³; |m|² = |x + u + X| ≤ max(|x|, |u|, |X|) ≤ r⁴|x||u||X| = r⁴|τ|², so |m| ≤ r²|τ|. Since |2a|, |3b| ≤ 1, |2amτ − 3bm²| ≤ max(|m||τ|, |m|²) ≤ r²|τ|², and the quotient is at most r²/|τ| ≤ r⁵. (c) Induction on n with Q = nP: ρ(nP) ≤ ρ(P), (b) with r = ρ(P), and the ultrametric inequality. (d) If P = 0 both sides are 0. Otherwise |n| ≤ 1 gives ρ(P) < 1 and ρ(nP) ≤ ρ(P) < 1; by (a) and (c), |n·t(P)| = |n|ρ(P) > ρ(P)⁵ ≥ |n·t(P) − t(nP)|, so |t(nP)| = |n|ρ(P), and |t(nP)| = ρ(nP) by (a). The second claim is the case |n| = 1 > ρ⁴. (e) If ρ(P) < 1, (d) gives ρ(P) = ρ(nP) = ρ(0) = 0, so P = 0. (f) If n is prime to p, write 1 = αn + βp with α, β ∈ ℤ; then 1 ≤ max(|n|, |p|) and |p| < 1 give |n| = 1. For n = 0 both sides are 0; strong induction on n ≥ 1: if p | n, write n = pm with m < n, so ρ(mP) = |m|ρ(P) ≤ ρ(P), ρ(mP)⁴ < |p|, and (d) gives ρ(p·mP) = |p||m|ρ(P); if p ∤ n, |n| = 1 > ρ⁴ and (d) applies. If P has finite order k ≥ 1 and ρ(P)⁴ < |p|, then |p| > 0, so |k| = |p|^e·|k/p^e| > 0 for p^e the exact power of p in k, and 0 = ρ(kP) = |k|ρ(P) gives P = 0.

*Needs:* EllipticCurveEnvironments §3.9; Mathlib `AbsoluteValue`, `IsNonarchimedean`, `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Affine.slope`; Tau Ceti `WeierstrassCurve.shortCurve`; and the sections of EllipticCurveEnvironmentsPartII that the Dependencies of this layer list for this section.

Compare: for a curve with integral coefficients over the completion of the fraction field of a Dedekind domain at a height-one prime, Tau Ceti `WeierstrassCurve.formalPointFiltration` with `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` describes the levels of the formal group, the subgroups {ρ ≤ |π|^k}, by the valuation of x; 1.1a gives, for every radius and every nonarchimedean absolute value, the parameter, its defect and the exact scaling.

Locators: the route of OAI26lib EC/Parameter.lean (param_key, param_bound, param_add, param_nsmul, rho_exact, rho_exact_deep, rho_tors), which uses only the chord identities, the curve equation and the ultrametric inequality, read over K; the statement is written here.

*Status:* T1, argued here.

**Checks.**

- *The coefficients must be small.* Over ℚ_p with p odd, on y² = x³ + p^(−6) the point with x = 1/p has y² = p^(−6)(1 + p³), a square, so |y| = p³ and |t| = p/p³ = p^(−2), while ρ = p^(−1/2): (a) fails when |b| > 1.
- *Characteristic p.* If K has characteristic p, then |p| = 0, the first clause of (f) is vacuous and the second reads 0 ≤ ρ(P)⁴; over ℚ_p with the p-adic absolute value, |p| = 1/p and (f) is 1.1(f).
- *Points with y = 0.* At a nonzero P = (x₀, 0), x₀³ + ax₀ + b = 0 forces |x₀| ≤ 1, so ρ(P) = 1, and the junk value t(P) = 0 is not read by (a)–(c).
- *Order 2 in characteristic 2.* Over K = 𝔽₂((u)) with |u| = 1/2, on y² = x³ the point P = (u⁻², u⁻³) is nonsingular (the x-derivative 3x² = u⁻⁴ is nonzero) and is its own negative, since −y = y; so 2P = 0, yet y(P) = u⁻³ ≠ 0, ρ(P) = 1/2 and |t(P)| = |u| = 1/2, as (a) says. The plausible reading "the points of order 2 are those with y = 0, of radius 1" fails here, while (f) with p = 2 reads 0 ≤ 1/16.
- *The quotient form needs nonzero y-coordinates.* Over ℚ₅ on y² = x³ + 3x (discriminant −1728), P = (0, 0) and Q = (1, 2) have m = 2, τ = 0 and P + Q = (3, −6); both sides of the key identity are 0, but t(P) + t(Q) − t(P + Q) = 0 + 1/2 + 1/2 = 1 while yvY = 0. All three points have ρ = 1, so (b) does not apply.

### 1.2 Sampling

Let E be a metrized theta model, w a place, and f ∈ S(d, z).

(a) *Avoidance.* For finite families X_i (i ∈ I) and P_k (k ∈ K) of points of T² with #K < #I, L ≥ 1 and 1 ≤ ρ_w(X_i − X_j)·L for i ≠ j, some i has 1 ≤ δ_w(X_i − P_k)·s_w²·L for every k.

(b) *Sampling bound.* For a finite family X_i ∈ ℝ² (i ∈ I) with L ≥ 1, 1 ≤ ρ_w([X_i] − [X_j])·L for i ≠ j, d⁺ < #I and |f(X_i)|_w/W_w(d, z, X_i) ≤ R for every i, put B = R·(s_w³L)^(d⁺). Then |f(x)|_w/W_w(d, z, x) ≤ B for every x, and |f(x)|_w/W_w(d, z, x) ≤ B·ρ_w([x] − [y]) for every x and every y with f(y) = 0.

(c) *The grid.* At a standard place w (so s_w = 1) with |n|_w = 1, if d < n² and |f(u)|_w ≤ R for one lift u of each point of G_n, then |f(x)|_w/W_w(d, z, x) ≤ R for every x.

(d) *Packing.* For n ∈ ℕ there is k with n < k² and 1 ≤ ρ_w(P − Q)·loss_w(n + 1) for distinct P, Q ∈ G_k. Hence for finitely many points P_i (i ∈ I) of T² some Q ∈ T² has 1 ≤ δ_w(Q − P_i)·s_w²·loss_w(#I + 1) for every i; and if |f(x)|_w/W_w(d, z, x) ≤ R for every x and f(y) = 0, then |f(x)|_w/W_w(d, z, x) ≤ R·(s_w³·loss_w(d⁺ + 1))^(d⁺)·ρ_w([x] − [y]) for every x.

(e) *Flat sections that fill.* f is *flat* for (d, z) at w if f ∈ S(d, z) and |f(x)|_w ≤ W_w(d, z, x) for every x; a family X_i (i ∈ I) of points of ℝ² is *filled* for (d, z) if some flat f has |f(X_i)|_w = W_w(d, z, X_i) for every i. Filled for (d, z) and for (d′, z′) implies filled for (d + d′, z + z′). At a standard place: for finitely many P_i ∈ T² and z ∈ ℝ² there are a, b ∈ ℝ² with a + b = z and δ_w([a]) = δ_w([b]) = 1 = δ_w(P_i + [a]) = δ_w(P_i + [b]) for every i; and every finite family is filled for (d, z) whenever d ≥ 2.

Route. (a) Otherwise choose k(i) with δ_w(X_i − P_(k(i)))·s_w²L < 1 for each i; as #K < #I, k(i) = k(j) = k for some i ≠ j, and then, with ρ_w ≤ s_w·δ_w and loss_w(2) ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(b)–(c)) and the quasi-ultrametric law of ρ_w (EllipticCurveEnvironmentsPartII §2.7(a)), 1 ≤ ρ_w(X_i − X_j)L ≤ L·loss_w(2)·max(ρ_w(X_i − P_k), ρ_w(X_j − P_k)) ≤ s_w²L·max(δ_w(X_i − P_k), δ_w(X_j − P_k)) < 1. (b) Write |f(x)|_w/W_w(d, z, x) = c·∏_(k<d⁺) δ_w([x] − P_k) with c ≥ 0 (EllipticCurveEnvironmentsPartII §4.15(d)). Take i from (a), d⁺ < #I, and put H_k = δ_w([X_i] − P_k)·s_w³L ≥ s_w. The hypothesis at X_i gives c·∏H_k ≤ R·(s_w³L)^(d⁺) = B. At x each factor δ_w([x] − P_k) is at most s_w ≤ H_k (EllipticCurveEnvironmentsPartII §4.14(c)), so the value is at most B. If f(y) = 0 and c ≠ 0, some P_k = [y]; that factor is δ_w([x] − [y]) ≤ s_w·ρ_w([x] − [y]) ≤ H_k·ρ_w([x] − [y]), and the others are at most their H_j. (c) Distinct points of G_n differ by a nonzero point of G_n, which has ρ_w = 1 by 1.1(e); W_w = 1 at torsion points (EllipticCurveEnvironmentsPartII §4.15(b)); #G_n = n² > d⁺, n ≥ 1 since |0|_w = 0; apply (b) with L = 1 and s_w = 1. (d) At an archimedean place take k = n + 1 and use 1.1(g). Over p, a prime q > max(n, p) has |q|_w = 1 and n < q ≤ q², and ρ_w = 1 on G_q ∖ 0 by 1.1(e), while loss_w = 1. Then (a) with the points of G_k gives Q, and (b) with L = loss_w(d⁺ + 1) gives the last bound. (e) Sums: fg is flat since W_w(d + d′, z + z′) = W_w(d, z)·W_w(d′, z′) (EllipticCurveEnvironmentsPartII §4.15(b)) and fg ∈ S(d + d′, z + z′) (EllipticCurveEnvironments §2.6(b)). Pairs: apply (d) to the points −P_i, P_i + [z] and 0, [z]; with s_w = 1 and loss_w = 1, some Q has δ_w(Q − S) ≥ 1 for each of these points S, and δ_w ≤ s_w = 1, so δ_w(Q − S) = 1; take a a lift of Q and b = z − a. Filling: if δ_w([a]) = 1 and δ_w([X_i] + [a]) = 1, then f = ψ_a/σ(a) ∈ S(1, a) has |f(x)|_w/W_w(1, a, x) = δ_w([x] + [a])/δ_w([a]) ≤ 1 (EllipticCurveEnvironmentsPartII §4.15(c)), with equality at the X_i; for d = 2 multiply two such sections with a + b = z, and induct on d with one more factor.

*Needs:* §1.1; EllipticCurveEnvironments §§1.1, 2.5, 2.6 and 2.7; and the sections of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/Sampling.lean (avoidance, sample_bound, grid_sep, grid_max, packing, avoid_points, vanish_bound, pair_unit, Flat, Fills, fills_add, fills).

*Status:* T1.

**Checks.**

- In (c), G₁ = {0} and d < 1 force d ≤ 0, where a nonzero section has [z] = 0 and is f(0)·φ(z, ·)² (EllipticCurveEnvironments §2.7(b)), of constant absolute value |f(0)|_w at a place, while W_w(0, z, x) = 1: the bound R from the single sample is attained.
- In (a) the strict inequality #K < #I cannot be relaxed: with K = I and P_i = X_i, every i has δ_w(X_i − P_i) = 0.
- In (b) with d ≤ 0, B = R and one sample suffices, as for the sections f(0)·φ(z, ·)² of degree 0.

### 1.3 The rim and a Schwarz lemma

In (b) and (c), E is a metrized theta model, w a standard place, and 0 < r ≤ 1.

(a) *Values between two bounds.* At every place w of ℂ, archimedean or over a prime, and for reals 0 < a < b, some z ∈ ℂ has a < |z|_w < b. Hence, for a theta model, a place w over a prime and reals a < b with 0 < b ≤ 1, some point P has a < ρ_w(P) < b. Neither statement uses the metric or the slack. The *rim* at r is the filter on ℝ² of the sets containing {x : a < ρ_w([x]) < r} for some a < r, the preimage under x ↦ ρ_w([x]) of the filter of left neighbourhoods of r (Mathlib `Filter.comap` of `nhdsWithin` r (Set.Iio r)); by the second statement it is proper for 0 < r ≤ 1.

(b) *Schwarz lemma.* Let f be regular for (d, z) on D = {x : ρ_w([x]) < r} (EllipticCurveEnvironments §2.5), with f(0) = 0 and |f(x)|_w/W_w(d, z, x) ≤ B for x eventually along the rim. Then |f(x)|_w/W_w(d, z, x) ≤ B·ρ_w([x])/r for every x ∈ D.

(c) For g elliptic on the disc {P : ρ_w(P) < r} (EllipticCurveEnvironmentsPartII §1.3(b)) with |g(P)|_w ≤ B there: if g(0) = 0 then |g(P)|_w ≤ B·ρ_w(P)/r on the disc; and |g(P) − g(Q)|_w ≤ B·ρ_w(P − Q)/r for P, Q in the disc.

Route. (a) ℂ and ℂ_p are densely normed fields (Mathlib's instance for ℂ; Tau Ceti `PadicComplex.denselyNormedField`), so Mathlib `NormedField.exists_lt_norm_lt` gives an element of each with norm strictly between a and b; at an archimedean place g, apply g⁻¹ to such an element of ℂ, and at a place g over p, apply g⁻¹ to such an element of ℂ_p. For the second statement, pick z with b⁻² < |z|_w < a⁻² (any z with |z|_w > b⁻² if a ≤ 0); z = x(P) for some P ≠ 0 (EllipticCurveEnvironmentsPartII §2.7(d)), and ρ_w(P) = |z|_w^(−1/2) ∈ (a, b) as |z|_w > 1 (EllipticCurveEnvironmentsPartII §2.7(a)). (b) At a standard place δ_w = ρ_w everywhere (EllipticCurveEnvironmentsPartII §4.14(c)). (i) If ρ_w(P) < r, then eventually along the rim δ_w(P − Q) ≤ δ_w([y] − Q): if ρ_w(Q) < r, eventually ρ_w([y]) > max(ρ_w(P), ρ_w(Q)), so ρ_w([y] − Q) = ρ_w([y]) > ρ_w(P − Q); if ρ_w(Q) ≥ r > ρ_w([y]), ρ_w(P), both sides equal ρ_w(Q), by the ultrametric law (EllipticCurveEnvironmentsPartII §2.7(b)). (ii) For f ∈ S(d, z) and ρ_w([x]) < r, the factorisation |f|_w/W_w = c·∏δ_w(· − P_i) (EllipticCurveEnvironmentsPartII §4.15(d)) and (i) give |f(x)|_w/W_w(d, z, x) ≤ |f(y)|_w/W_w(d, z, y) eventually along the rim; if f has no zero on D, every P_i has ρ_w(P_i) ≥ r and |f|_w/W_w is constant on D. (iii) For f = g₁/h on D with g₁ ∈ S(d + k, z + t) and h ∈ S(k, t) without zero on D, (ii) for g₁ and h gives |f(x)|_w/W_w(d, z, x) ≤ |f(y)|_w/W_w(d, z, y) eventually along the rim, as W_w(d + k, z + t) = W_w(d, z)·W_w(k, t). (iv) f = σ·g on D with g regular for (d − 1, z) on D: divide the numerator by ψ₀ = σ, which vanishes simply exactly over 0 (EllipticCurveEnvironments §2.7(a)). On D, |f(y)|_w/W_w(d, z, y) = ρ_w([y])·v(y) with v = |g|_w/W_w(d − 1, z, ·), since |σ(y)|_w = δ_w([y])·exp(N_w([y])) and W_w(d, z)/W_w(d − 1, z) = exp(N_w). By (iii) for g, r·v(x) = lim ρ_w([y])·v(x) ≤ limsup ρ_w([y])·v(y) ≤ B along the rim, which is proper. (c) Apply (b) to g composed with the projection, and to h(X) = g(X + Q) − g(Q), elliptic on the disc (translation, EllipticCurveEnvironmentsPartII §1.3(b)) and bounded there by max(B, B) = B, at P − Q, which has ρ_w(P − Q) < r.

*Needs:* §1.2; EllipticCurveEnvironments §§2.5 and 2.7; Mathlib `NormedField.exists_lt_norm_lt`, `Filter.comap`, `nhdsWithin`, `Filter.NeBot`; Tau Ceti `PadicComplex.denselyNormedField`; and the sections of EllipticCurveEnvironmentsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/DiskMax.lean (World.exists_between, Model.exists_between, rim, rim_lim, rim_lt, rim_gt, rim_neBot, rim_delta, rim_sec, cost_constant, rim_regular, Theta.Regular.divide_sigma, schwarz, ell_schwarz, ell_lipschitz).

*Status:* T1.

**Checks.**

- For f = σ (d = 1, z = 0), |σ|_w/W_w = δ_w = ρ_w on D, so (b) holds with B = r and is attained.
- The first statement of (a) by rational powers of an element of absolute value greater than 1: for c with |c|_w > 1 (2 at an archimedean place, 1/p over p), the n-th roots of c^m (m ∈ ℤ, n ≥ 1) have absolute value |c|_w^(m/n), and these values are dense in (0, ∞).
- *The radius is at most 1.* At r = 1 the rim is proper: its sets contain points with ρ_w arbitrarily close to 1 from below, which exist because x takes every complex value. At r > 1, ρ_w ≤ 1 makes {x : a < ρ_w([x]) < r} empty for 1 ≤ a < r, so the rim is the trivial filter, every B satisfies the hypothesis of (b), and its conclusion would fail; hence 0 < r ≤ 1.

### 1.4 Coefficients

(a) Let w be a place of ℂ, s a finite set, p : s → ℕ injective, c_i ∈ ℂ for i ∈ s and x ∈ ℂ, and suppose |Σ_(i∈s) c_i z^(p_i)|_w ≤ A for every z with |z|_w = |x|_w. Then |c_i x^(p_i)|_w ≤ A for every i ∈ s. At an archimedean place, an automorphism g of ℂ with |z|_w = |g(z)|, this is the headline theorem `norm_coeff_mul_pow_le_of_complexAut`; at a place over a prime p, a field isomorphism g : ℂ → ℂ_p with |z|_w = ‖g(z)‖ (EllipticCurveEnvironments §4.11(a)), it is `norm_coeff_mul_pow_le_of_padicComplex`.

(b) Let E be a metrized theta model, w a place, d ∈ ℕ, and c : I_d → ℂ on the set I_d = {0, …, d} ∖ {1} of the weights of d, with the monomial sections m_(d,i) = σ^(d−i)X^(a(i))Y^(b(i)) of the Weierstrass basis of S(d, 0) (EllipticCurveEnvironmentsPartII §1.6; b(i) = i mod 2 and 2a(i) + 3b(i) = i). If |Σ_i c_i m_(d,i)(x)|_w/W_w(d, 0, x) ≤ A for every x, then |c_i|_w ≤ s_w^(4d+2)·A for every i. Also |m_(d,i)(x)|_w ≤ s_w^(2d)·W_w(d, 0, x) for i ∈ I_d.

Route. (a) Take n > max_i p_i with |n|_w = loss_w(n) (any such n at an archimedean place; a prime q ≠ p over p) and a primitive n-th root of unity ζ (Mathlib `Complex.isPrimitiveRoot_exp`), |ζ|_w = 1. Then Σ_(k<n) ζ^(−k·p_i)·Σ_j c_j(ζ^k x)^(p_j) = n·c_i x^(p_i), the other exponents giving geometric sums of n-th roots of unity different from 1, p being injective with values below n. Each inner sum has absolute value at most A, so |n|_w·|c_i x^(p_i)|_w ≤ loss_w(n)·A = |n|_w·A. (b) Write U(P) = Σ_i c_i x(P)^(a(i))y(P)^(b(i)); for [x] ≠ 0, Σ_i c_i m_(d,i)(x) = σ(x)^d·U([x]) (EllipticCurveEnvironmentsPartII §1.6(a)), so the hypothesis reads |U(P)|_w·δ_w(P)^d ≤ A for P ≠ 0, since |σ(x)|_w = δ_w·exp(N_w) and W_w(d, 0) = exp(d·N_w) (EllipticCurveEnvironmentsPartII §§4.14(d) and 4.15(b)). Write U = U₀(x) + U₁(x)·y with U_k(Z) = Σ_(b(i)=k) c_i Z^(a(i)), a polynomial with distinct exponents. Fix R > s_w⁴ and x ∈ ℂ with s_w⁴ < |x|_w < R (1.3(a)). For P with |x(P)|_w = |x|_w: δ_w(P)²|x|_w ≥ 1/s_w (EllipticCurveEnvironmentsPartII §4.14(c), δ_w²·max(1, |x|_w) ∈ [1/s_w, s_w]), so δ_w(P)·R ≥ 1 as R ≥ s_w, and |U(P)|_w ≤ A·R^d. From U(P) ± U(−P) = 2U₀(x(P)), 2U₁(x(P))y(P), with loss_w(2) ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(b)) and 1 ≤ |2|_w·s_w (|2|_w ≥ 1 unless w lies over 2, which is not good, EllipticCurveEnvironments §4.11(b); there |2|_w = 1/2 and s_w ≥ 2): |U₀|_w ≤ s_w²AR^d, and since |y(P)|_w ≥ 1, |U₁|_w ≤ s_w²AR^d. (|y|_w ≥ 1 when |x|_w > s_w⁴: from x³ = y² − b − ax and |a|_w, |b|_w ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(e)), if |y|_w < 1 then at an archimedean place |x|³ < 1 + s_w + s_w|x| ≤ 3s_w|x| ≤ s_w⁸|x| < |x|³, and over a prime |x|³ ≤ max(1, s_w, s_w|x|) = s_w|x| < |x|³.) Every z with |z|_w = |x|_w is x(P) for some P ≠ 0 (EllipticCurveEnvironmentsPartII §2.7(d)), so by (a), |c_i|_w·|x|_w^(a(i)) ≤ s_w²AR^d, and |x|_w ≥ 1, so |c_i|_w ≤ s_w²AR^d; let R decrease to s_w⁴. The bound for m_(d,i): with β = s_w²·exp(N_w([x])), |σ(x)|_w = δ_w·exp(N_w) ≤ β, |X(x)|_w ≤ s_w·exp(2N_w) ≤ β² and |Y(x)|_w ≤ s_w⁵·exp(3N_w) ≤ β³ (EllipticCurveEnvironmentsPartII §4.14(c), (f)), so |m_(d,i)(x)|_w ≤ β^(d−i+2a(i)+3b(i)) = β^d = s_w^(2d)·W_w(d, 0, x).

*Needs:* §1.3; EllipticCurveEnvironments §4.11; Mathlib `Complex.isPrimitiveRoot_exp`, `IsPrimitiveRoot`; and the sections of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Compare: over a prime, (a) is a case of RestrictedPowerSeries §§1.2 and 2.4, for polynomials in one variable, read through the isomorphism ℂ ≅ ℂ_p of the place, which is isometric for |·|_w into a complete ultrametric field: for x ≠ 0 the substitution of xX for X is an isometry from the Gauss norm of radius |x| to that of radius 1 (RestrictedPowerSeries §1.2), so g(X) = f(xX), with f = Σ_i c_i X^(p_i), has Gauss norm max_i |c_i||x|^(p_i); that norm is attained at a power ζ^k of a primitive n-th root of unity for any n with |n| = 1 larger than the exponents (RestrictedPowerSeries §2.4; Tau Ceti `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm`), and g(ζ^k) = f(ζ^k x) with |ζ^k x| = |x|; for x = 0 the claim is |f(0)| ≤ A. At an archimedean place g, apply g to the coefficients and to x; the bound is then Cauchy's inequality |coefficient|·ρ^k ≤ M on a disc of radius ρ < R on which |f| ≤ M, with M the maximum on the circle by Mathlib's maximum modulus principle `Complex.norm_le_of_forall_mem_frontier_norm_le`, letting ρ increase to R. Tau Ceti `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` makes the same averaging over ℂ in several variables. The route of (a) above is the direct argument, the same at both kinds of place.

Locators: OAI26lib EC/Coefficient.lean (World.exists_count, World.cauchy, v_two, y_big, probeSum, part, probe_decomp, part_bound, cauchy_delta, coeff_bound, mon_bound).

*Status:* T1.

**Checks.**

- f = 1 + X and x = 1 over ℂ: the maximum of |1 + z| on |z| = 1 is 2, at least |c₀| = |c₁| = 1.
- *The whole circle is needed.* For f = 1 + X and x = −1 at any place, f(x) = 0, while |c₀x⁰| = 1: a bound at the single point z = x does not bound the coefficients.
- *Injectivity is needed.* With s = {0, 1}, p₀ = p₁ = 0 and c = (1, −1), the sum vanishes for every z while |c₀|_w = 1.
- *The field must contain the roots of unity.* Over ℚ_p itself, with the circle |z| = 1 read in ℚ_p, f = X^p − X has |f(z)| ≤ 1/p at every z with |z| = 1, since z^p ≡ z modulo p, while its coefficients have absolute value 1 > 1/p. At a place over p the circle is read in ℂ_p, which contains the n-th roots of unity that the averaging uses, and there a unit u of ℂ_p whose residue ū lies outside 𝔽_p has |f(u)| = 1, as ū^p ≠ ū.
- In (b) with d = 0, I₀ = {0}, m_(0,0) = 1 and W_w(0, 0, x) = 1, so the hypothesis is |c₀|_w ≤ A and the conclusion |c₀|_w ≤ s_w²A, weaker by the factor s_w².

### Examples

The point 2Q = (129/100, −383/1000) of y² = x³ − 2, with |x/y|_w = ρ_w at the places over 2 and 5, and 4Q, which shows the scaling ρ_w(nP) = |n|_w·ρ_w(P) (1.1, 1.1a); the section σ, which attains the Schwarz bound (1.3); the averaging over cube roots of unity at a place over 2, where |3|_w = 1 (1.4(a)).

### Dependencies

1.1 needs §1.1a, EllipticCurveEnvironments §§1.1 and 3.10, EllipticCurveEnvironmentsPartII §2.7 and LocalDifferentsThroughEmbeddings §4.10. 1.1a needs EllipticCurveEnvironments §3.9, EllipticCurveEnvironmentsPartII §2.7a and Mathlib. 1.2 needs §1.1, EllipticCurveEnvironments §§1.1, 2.5, 2.6 and 2.7, EllipticCurveEnvironmentsPartII §§2.7, 4.14 and 4.15 and LocalDifferentsThroughEmbeddings §4.10. 1.3 needs §1.2, EllipticCurveEnvironments §§2.5 and 2.7, EllipticCurveEnvironmentsPartII §§1.3, 2.7, 4.14 and 4.15, Mathlib and Tau Ceti. 1.4 needs §1.3, EllipticCurveEnvironments §4.11, EllipticCurveEnvironmentsPartII §§1.1, 1.6, 2.7, 4.14 and 4.15, LocalDifferentsThroughEmbeddings §4.10 and Mathlib.

## Layer 2: jobs, heights and fields

A job fixes a large parameter k and a full grid; the collection bounds every quantity it reads on that grid by one number, the coin, and keeps the values it uses inside one number field. This layer states the allowances and coins, heights of seed points with a seed of small height, the field of coefficients of a job, and subfields of ℂ fixed by subgroups of finite index of its automorphisms.

### 2.5 Relief and allowances

For a base E (EllipticCurveEnvironments §4.12) with bad primes 𝔅 and a place w, the *relief* is 1 at archimedean places and at places over primes of 𝔅, and 0 at places over other primes; the *allowance* is A_w(t) = exp(relief_w·t). A complex number x is *clear* at level t if |x|_w ≤ A_w(t) at every place w; it is *two-way clear* at level t if x ≠ 0 and x and x⁻¹ are clear at level t. Then A_w(t) > 0, A_w(0) = 1, A_w(s + t) = A_w(s)·A_w(t), A_w is nondecreasing, 1 ≤ A_w(t) for t ≥ 0, and loss_w(r) ≤ A_w(t) whenever t ≥ 0 and r ≤ exp(t).

Route. relief ∈ {0, 1}; for the last law, relief 1 gives loss_w(r) ≤ max(r, 1) ≤ e^t, and relief 0 occurs only over a prime, where loss_w = 1 = A_w(t).

*Needs:* EllipticCurveEnvironments §4.12; and the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/Relief.lean (relief, allow, Clear, TwoWay, relief_inf, relief_fin, allow_pos, allow_zero, allow_add, allow_mono, one_le_allow, loss_le_allow).

*Status:* T1.

**Checks.**

- Every prime outside 𝔅 is at least 11 (EllipticCurveEnvironments §4.12), so 2, 3, 5 and 7 lie in 𝔅 and have relief 1: 1/2 is clear at every level t ≥ log 2.
- For a prime p ∉ 𝔅, A_w(t) = 1 at the places over p and |1/p|_w = p, so 1/p is clear at no level: clear numbers are integral at the primes outside 𝔅.

### 2.6 Coins and the full grid

Let J be a job of an environment (EllipticCurveEnvironments §4.13(c)), with k, d = ℓ^k and full level N = 32d^32. The *coin* at w is coin_w = A_w(k³). Then: d ≤ exp(k²); N ≤ exp(k³); |N|_w = 1 at the places over primes outside 𝔅; coin_w^100 ≤ A_w(k⁴); 1 ≤ coin_w; N ≤ coin_w where the relief is 1; s_w ≤ coin_w; loss_w(N) ≤ coin_w and loss_w(d) ≤ coin_w; |N|_w ≤ coin_w and 1 ≤ |N|_w·coin_w. For P, Q ∈ G_N: if P ≠ 0, then 1 ≤ ρ_w(P)·coin_w and 1 ≤ δ_w(P)·coin_w²; |m(P, Q)|_w ≤ coin_w⁴ (m the slope, EllipticCurveEnvironments §3.8(d)); |ζ(P)|_w ≤ coin_w⁶; |x(P)|_w ≤ coin_w⁵ and |y(P)|_w ≤ coin_w¹¹. For u, z ∈ ℝ² with [u] + [z] ∈ G_N: |ψ_z(u)|_w ≤ coin_w, and if [u] + [z] ≠ 0, then 1 ≤ |ψ_z(u)|_w·coin_w². Hence ζ(P) (P ∈ G_N) and ψ_z(u) are clear at level k⁴, and ψ_z(u) is two-way clear at level k⁴ when [u] + [z] ≠ 0, as is σ(z) when [z] ∈ G_N ∖ 0.

Route. EllipticCurveEnvironments §4.13(d) gives k ≥ 100, ℓ ≤ k < d, C_geo ≤ C ≤ k, d ≥ 100 and N prime to every p ∉ 𝔅. d = ℓ^k ≤ (e^k)^k as ℓ ≤ k ≤ e^k. N = 32d^32 ≤ exp(k²)·exp(32k²) ≤ exp(k³) as 32 ≤ d and k ≥ 33. coin_w^100 = exp(relief·100k³) ≤ exp(relief·k⁴) as 100 ≤ k. Where the relief is 1: s_w ≤ max(2, C_geo) ≤ C ≤ k < d ≤ N ≤ exp(k³) = coin_w, loss_w(N) ≤ N, |N|_w ≤ N and |N|_w ≥ 1/N (LocalDifferentsThroughEmbeddings §4.10(a)); elsewhere, over a good prime outside 𝔅, s_w = 1 ≤ coin_w = 1, loss_w = 1 and |N|_w = 1. Grid: where the relief is 1, 1 ≤ N·ρ_w(P) ≤ coin_w·ρ_w(P) by 1.1(g); elsewhere ρ_w(P) = 1 by 1.1(e); then ρ_w ≤ s_w·δ_w ≤ coin_w·δ_w (EllipticCurveEnvironmentsPartII §4.14(c)). Slope: trivial if P, Q or P + Q is 0 (then m = 0); otherwise apply the bound |m(P, Q)|_w·r ≤ s_w² of EllipticCurveEnvironmentsPartII §4.14(e) for r = coin_w⁻² ≤ δ_w(P), δ_w(Q), δ_w(P + Q), all three points lying in G_N. ζ: Σ_(i<N) m(iP, P) = ζ(NP) − N·ζ(P) = −N·ζ(P) (definition of m, ζ(0) = 0), so |N|_w·|ζ(P)|_w ≤ loss_w(N)·coin_w⁴ ≤ coin_w⁵ and |ζ(P)|_w ≤ coin_w⁶. x, y: δ_w²|x|_w ≤ s_w and δ_w³|y|_w ≤ s_w⁵ (EllipticCurveEnvironmentsPartII §4.14(e)) with δ_w ≥ coin_w⁻². ψ: |ψ_z(u)|_w = δ_w([u] + [z])·exp(N_w([u] + [z])) (EllipticCurveEnvironmentsPartII §4.14(d)) with N_w = 0 on torsion (EllipticCurveEnvironmentsPartII §4.14(a)), δ_w ≤ s_w ≤ coin_w and δ_w ≥ coin_w⁻² off 0; clear: coin_w⁶ ≤ coin_w^100 ≤ A_w(k⁴); σ = ψ₀ at u = z.

*Needs:* §§1.1 and 2.5; EllipticCurveEnvironments §§3.8, 4.12 and 4.13; and the sections of EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/Coin.lean (d_exp, full_exp, clean_unit, coin, coin_pow, one_le_coin, coin_big, d_le_full, slack_le, loss_full, loss_d, coin_slack, two_v_full, rho_grid, delta_grid, slope_grid, zeta_grid, xy_grid, psi_grid, psi_lower, zeta_clear, psi_clear, psi_twoWay, sigma_twoWay).

*Status:* T1.

**Checks.**

- For ℓ = 11 and k = 100: log d = 100·log 11 ≈ 239.8 ≤ k² = 10⁴, and log N = log 32 + 32·log d ≈ 7676.7 ≤ k³ = 10⁶.
- *The exponent 100 needs k ≥ 100.* At a place of relief 1, coin_w^100 ≤ A_w(k⁴) reads 100k³ ≤ k⁴, true for k = 100 and false for k = 99; a job has k ≥ C ≥ 100.
- At a place over a prime outside 𝔅 every coin is 1, and the bounds read |x(P)|_w ≤ 1 and ρ_w(P) = 1 on G_N ∖ 0: the points of the full grid are integral there.

### 2.7 Heights of seed points

For a base E with seed group Γ, Euclidean map ν and constant C (EllipticCurveEnvironments §4.12), the height h(P) = |ν(P)|² of that section satisfies the parallelogram law, h ≥ 0, h(0) = 0, h(−P) = h(P), h(nP) = n²h(P) for n ∈ ℤ, h = 0 on points of finite order, h(P + Q) = h(P) for Q of finite order, and h(P ± Q) ≤ 2(h(P) + h(Q)). For n ≥ 1 and P in the level Γ_n: h(g·P) = h(P) for every automorphism g of ℂ; N_g(P) = h(P) at every archimedean place g and N_w(P) = 0 at every place w over a prime; so exp(N_w(P)) = loss_w(exp(h(P))) at every place. Some seed point P has 0 < h(P) ≤ (3C)², the multiples of a seed point of positive height are pairwise distinct, and Γ is infinite.

Route. The parallelogram law of the Euclidean norm, ν being additive; the laws of quadratic functions (EllipticCurveEnvironmentsPartII §2.8(a)). Levels: nP ∈ Γ, so n²·N_w(P) = N_w(nP), which is |ν(nP)|² = n²h(P) at an archimedean place and 0 over a prime (EllipticCurveEnvironments §4.12), N_w being quadratic (EllipticCurveEnvironments §4.11(c)–(d)); ν(g·P) = ν(P) (EllipticCurveEnvironments §4.13(d)). Small seed: v = 2C·e₁ ∈ ℝ^r (r ≥ 1) has a seed point P with |ν(P) − v| ≤ C (EllipticCurveEnvironments §4.12), so C ≤ |ν(P)| ≤ 3C and 0 < C² ≤ h(P) ≤ 9C². If mP = nP with m ≠ n, then (m − n)P = 0 has height (m − n)²h(P) > 0, a contradiction.

*Needs:* EllipticCurveEnvironments §§4.11, 4.12 and 4.13; and the sections of EllipticCurveEnvironmentsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/Height.lean (height_nonneg, height_quad, height_zero, height_neg, height_nsmul, height_zsmul, height_tors, height_add_tors, height_add_le, height_sub_le, height_auto, logN_inf, logN_fin, logN_level) and EC/SmallSeed.lean (small_seed, zsmul_ne_of_height, infinite_of_seeds).

*Status:* T1.

**Checks.**

- *The centre 2C is chosen to exclude 0.* The point v = C·e₁ would give only |ν(P)| ≤ 2C, which allows ν(P) = 0 and h(P) = 0; v = 2C·e₁ forces |ν(P)| ≥ C > 0.
- *The levels need n ≥ 1.* Γ₀ = T² (EllipticCurveEnvironments §4.12), and nothing ties N_g(P) to ν(P) at a point P lying in no level Γ_n with n ≥ 1, so the clause on levels is stated for n ≥ 1 only.

### 2.8 The field of coefficients of a job

Let J be a job of an environment with field S = S_k and full group full = Γ_N (EllipticCurveEnvironments §4.13(c)). For [z] ∈ full: X(z), Y(z) ∈ S, and m_(d,i)(z) ∈ S for all d, i (X, Y as in EllipticCurveEnvironmentsPartII §1.1(b)). If d ∈ ℕ, c : I_d → ℂ and Σ_i c_i m_(d,i)(z) ∈ S for every z with [z] ∈ full, then every c_i ∈ S. In every theta model, not only that of an environment, for an automorphism g of ℂ and a matched pair (u, u′) with transport ratio r = r(u, u′) (EllipticCurveEnvironmentsPartII §3.11), g(m_(d,i)(u)) = r^d·m_(d,i)(u′) for d ∈ ℕ and i ∈ I_d.

Route. For [z] = 0, X(z) = 1 and Y(z) = −ε(z) with ε(z)² = 1; otherwise X = σ²x and Y = σ³y with σ(z), x([z]), y([z]) ∈ S (EllipticCurveEnvironments §4.13(d)). Let g fix S pointwise and c′ = g∘c. Γ is infinite (2.7): choose d + 1 distinct seed points, all in full (EllipticCurveEnvironments §4.13(d)); at a lift z of each, Σ_i c′_i m_(d,i)(z) = g(Σ_i c_i m_(d,i)(z)) = Σ_i c_i m_(d,i)(z), the monomials and the sum lying in S. Two members of S(d, 0) that agree over d + 1 points are equal (EllipticCurveEnvironments §2.7(b)), and c ↦ Σ_i c_i m_(d,i) is injective (EllipticCurveEnvironmentsPartII §1.6(b)), so c′ = c; and z ∈ S whenever every automorphism fixing S fixes z (EllipticCurveEnvironments §4.13(d)). The ratio law: g(σ(u)) = r·σ(u′), g(X(u)) = r²X(u′) and g(Y(u)) = r³Y(u′) (EllipticCurveEnvironmentsPartII §3.11(b)), and (d − i) + 2a(i) + 3b(i) = d.

*Needs:* §2.7; EllipticCurveEnvironments §§2.7 and 4.13; and the sections of EllipticCurveEnvironmentsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/CoeffField.lean (Model.mon_ratio, X_mem, Y_mem, mon_mem, coeff_mem).

*Status:* T1.

**Checks.**

- *The exponent is d, not i.* For i = 0, m_(d,0) = σ^d and g(σ(u)^d) = r^d·σ(u′)^d; for d = 5 the weights 0, 2, 3, 4, 5 give (d − i) + 2a(i) + 3b(i) = 5 + 0, 3 + 2, 2 + 3, 1 + 4 and 0 + 5, all equal to 5, so the variant r^i would be wrong at every i < d.
- d + 1 sample points are needed and suffice: a member of S(d, 0) vanishing over d + 1 points is 0, while σ^d ∈ S(d, 0) vanishes only over 0, a single point.

### 2.9 Fields fixed by subgroups of finite index

Let G be the group of automorphisms of ℂ and, for a subfield S ⊆ ℂ, Fix(S) = {g : g(x) = x for x ∈ S}, the fixing subgroup of S (Mathlib `IntermediateField.fixingSubgroup` for S as an intermediate field of ℂ over ℚ; the fixing subgroup of LocalDifferentsThroughEmbeddings §1.2(b), of index [S : ℚ] when S is a number field by LocalDifferentsThroughEmbeddings §1.2(c)). S is *stable* if g(S) ⊆ S for every g ∈ G.

(a) If S is stable and Fix(S) has finite index, then S is a number field, Galois over ℚ, of degree [S : ℚ] = [G : Fix(S)].

(b) The subfield generated by a set s with g(s) ⊆ closure(s) for every g is stable; g fixing s fixes its closure (LocalDifferentsThroughEmbeddings §1.1(e)).

(c) If s is finite and stable under G, some subgroup of finite index fixes s pointwise.

(d) For a subgroup H, a group A and a multiplicative map f : H → A, some K ≤ H with [G : K] dividing [G : H]·#A has f = 1 on K.

(e) Let H fix every n-th root of unity (n ≥ 1), and let x_i (i ∈ I, I finite) be complex numbers with (g(x_i)/x_i)^n = 1 for every g ∈ H and every i. Then some K ≤ H with [G : K] dividing [G : H]·n^(#I) fixes every x_i.

In (d) and (e) an infinite index or cardinality is read as 0, as in Mathlib (`Subgroup.index`, `Nat.card`), so that the divisibility then holds for every K.

Route. (a) Restriction G → Gal(S/ℚ) is a homomorphism with kernel Fix(S), so its image R has [G : Fix(S)] elements (Mathlib `Subgroup.index_ker`); the fixed field of R in S is ℚ, since an element of S fixed by R is fixed by G, hence rational: Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` over ℚ, which is LocalDifferentsThroughEmbeddings §1.1(d)–(e) and the fixed-field clause (vii) of DeligneWeightsAndPurity §0.20, which GlobalAndLocalRegisters places beside DeligneWeightsAndPurity §0.5. Mathlib `FixedPoints.finrank_eq_card` gives [S : ℚ] = #R, and `IsGalois.of_fixed_field` gives that S is Galois over ℚ. (b) Direct. (c) The action on s is a homomorphism G → Perm(s), whose kernel has finite index. (d) The kernel of f has index in H dividing #A (Mathlib `Subgroup.index_ker`, `Subgroup.card_subgroup_dvd_card`), and indices multiply (Mathlib `Subgroup.relIndex_mul_index`). (e) The x_i are nonzero (take g = 1); g ↦ (g(x_i)/x_i)_i is multiplicative into (μ_n)^I, using that H fixes the n-th roots of unity, and #μ_n = n in ℂ (Mathlib `Complex.card_rootsOfUnity`); apply (d).

*Needs:* Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`; Mathlib `IntermediateField.fixingSubgroup`, `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`, `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`, `Subgroup.card_subgroup_dvd_card`, `Complex.card_rootsOfUnity`; and the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib EC/Fix.lean (Aut.G, fixes, Stable, Stable.restrict, Stable.index, Stable.fixedField, Stable.arithmetic, stable_closure, fixes_closure, fixes_finite, kill, radicals).

*Status:* T1.

**Checks.**

- S = ℚ(i) is stable and Fix(S) has index 2: S is Galois of degree 2, as (a) says.
- *Stability is needed for Galois.* S = ℚ(2^(1/3)) has Fix(S) of index 3, but an automorphism sending 2^(1/3) to e(1/3)·2^(1/3) moves S, and S is not Galois over ℚ.
- In (e) with H = G, n = 2 and the single number x = √2: (g(√2)/√2)² = 1 for every g, and K = Fix(ℚ(√2)) has index 2, which divides 1·2¹ = 2.
- In (d) with [G : H] infinite, [G : H]·#A reads 0 and every index divides 0, so the divisibility is no constraint; the trivial subgroup, of index read as 0, is then a witness.

### Examples

The coin at a place of relief 1 for ℓ = 11 and k = 100, and the integrality of the full grid at the primes outside 𝔅 (2.6); the seed point of height between C² and 9C² (2.7); the field ℚ(i) as a stable subfield whose fixing subgroup has index 2 (2.9).

### Dependencies

2.5 needs EllipticCurveEnvironments §4.12 and LocalDifferentsThroughEmbeddings §4.10. 2.6 needs §§1.1 and 2.5, EllipticCurveEnvironments §§3.8, 4.12 and 4.13, EllipticCurveEnvironmentsPartII §4.14 and LocalDifferentsThroughEmbeddings §4.10. 2.7 needs EllipticCurveEnvironments §§4.11, 4.12 and 4.13 and EllipticCurveEnvironmentsPartII §2.8. 2.8 needs §2.7, EllipticCurveEnvironments §§2.7 and 4.13 and EllipticCurveEnvironmentsPartII §§1.1, 1.6 and 3.11. 2.9 needs Tau Ceti, Mathlib and LocalDifferentsThroughEmbeddings §§1.1 and 1.2.

## Layer 3: Weierstrass curves in Mathlib's sense

The collection's passage from short integral equations to every elliptic curve over ℚ runs through Mathlib's Weierstrass curves. Most of what it uses is in Mathlib and Tau Ceti; this layer states the collection's forms, each with the declarations it follows from, and adds the chord predicate, the elementary point count and reduction without inverting 2 and 3.

### 3.10 The short curve

For a, b ∈ ℤ and a field F, let W_(a,b) be Tau Ceti's short curve `WeierstrassCurve.shortCurve` a b, with a₁ = a₂ = a₃ = 0, a₄ = a and a₆ = b, and W_(a,b)(F) Mathlib's points of its base change to F, the point 0 included. (a) Δ(W_(a,b)) = −16(4a³ + 27b²). If (a, b) is smooth over F (EllipticCurveEnvironments §3.9(a)): (b) a pair (x, y) ∈ F² is a nonsingular point if and only if y² = x³ + ax + b; (c) W_(a,b)(F), with π the identity, is a curve of type (a, b) over F (EllipticCurveEnvironments §3.9(c)), and its coordinates, with x(0) = y(0) = 0, satisfy the conditions listed there. (d) Over a finite field F, every group carrying a curve of type (a, b) over F is finite.

Route. (a) Mathlib `WeierstrassCurve.Δ_of_isShortNF`, with Tau Ceti's instance `WeierstrassCurve.instIsShortNFShortCurve`. (b) and (c) are EllipticCurveEnvironments §3.9(e) for G = W_(a,b)(F) and π the identity, read from the group isomorphism to the coordinates; the nonsingular points are the solutions by Mathlib `WeierstrassCurve.Affine.equation_iff_nonsingular_of_Δ_ne_zero`, since smoothness is Δ ≠ 0 in F. (d) π is a bijection onto Mathlib's points, which form a finite set over a finite field (Tau Ceti `WeierstrassCurve.Affine.finite_point`); the collection's route makes P ↦ (P = 0, x(P), y(P)) injective.

*Needs:* EllipticCurveEnvironments §3.9; Mathlib `WeierstrassCurve.Δ_of_isShortNF`, `WeierstrassCurve.Affine.equation_iff_nonsingular_of_Δ_ne_zero`, `WeierstrassCurve.baseChange`; Tau Ceti `WeierstrassCurve.shortCurve`, `WeierstrassCurve.instIsShortNFShortCurve`, `WeierstrassCurve.Affine.finite_point`.

Locators: OAI26lib EC/Standard.lean (standard, Points, shortCurve_delta, standard.nonsingular, standard.neg_y, standard.x, standard.y, standard.slope, standard.curve, Curve.finite).

*Status:* T1, as a corollary of the cited section and declarations.

**Checks.**

- y² = x³ + 1 has Δ = −16·27 = −432; over 𝔽₅, where (0, 1) is smooth, it has the six points 0, (0, ±1), (2, ±3) and (4, 0).
- Over 𝔽₃ the pair (0, 1) is not smooth, Δ = −432 being divisible by 3, and (b) does not apply: the solution (2, 0) of y² = x³ + 1 is singular, the right side being (x + 1)³ there, so the nonsingular points are fewer than the solutions.

### 3.11 Changes of variables

For a field F, a Weierstrass curve E over F and a change of variables c = (u, r, s, t) (Mathlib `WeierstrassCurve.VariableChange`, u a unit), the map (x, y) ↦ (u²x + r, u³y + su²x + t) carries solutions of the equation of c·E to solutions of that of E, and, when E is elliptic, nonsingular points to nonsingular points; with 0 ↦ 0 it is an additive bijection from the points of c·E to those of E.

Route. The library has all of this for every Weierstrass curve, with no hypothesis that E is elliptic: over a commutative ring, (x, y) is a solution, or a nonsingular point, of c·E exactly when its image is one of E (Tau Ceti `WeierstrassCurve.Affine.variableChange_equation`, `WeierstrassCurve.Affine.variableChange_nonsingular`), and the map is a bijection of nonsingular points with the given coordinate formula, additive over a field (Tau Ceti `WeierstrassCurve.Affine.Point.equivVariableChange`, `WeierstrassCurve.Affine.Point.equivVariableChange_some`, `WeierstrassCurve.Affine.Point.addEquivVariableChange`).

*Needs:* Mathlib `WeierstrassCurve.VariableChange`; Tau Ceti `WeierstrassCurve.Affine.variableChange_equation`, `WeierstrassCurve.Affine.variableChange_nonsingular`, `WeierstrassCurve.Affine.Point.equivVariableChange`, `WeierstrassCurve.Affine.Point.equivVariableChange_some`, `WeierstrassCurve.Affine.Point.addEquivVariableChange`.

Locators: OAI26lib HW/Variable.lean (VC.X, VC.Y, VC.negY_Y, VC.equation, VC.X_bij, VC.Y_bij, VC.dy, VC.dx, VC.slope_Y, VC.addX_X, VC.addY_Y, VC.ns, VC.point, VC.bij_point, VC.point_add, VC.equiv).

*Status:* T1, as a corollary of the cited declarations.

**Checks.**

- For E: y² = x³ − 16x + 16 over ℚ and c = (2, 0, 0, 0), c·E has a₄ = 2⁻⁴·(−16) = −1 and a₆ = 2⁻⁶·16 = 1/4; its point (0, 1/2) goes to (2²·0, 2³·1/2) = (0, 4), a point of E. The reversed formula (u⁻²x, u⁻³y) would give (0, 1/16), which is not on E: the map goes from c·E to E.

### 3.12 Points and chords on a Weierstrass curve

Let E be a Weierstrass curve over a field F and E(F) Mathlib's points, with x(0) = y(0) = 0. Put ∂_x(P) = 3x² + 2a₂x + a₄ − a₁y and ∂_y(P) = 2y + a₁x + a₃ at P = (x, y); for P ≠ 0 one of them is nonzero, and ∂_y(P) = 0 if and only if 2P = 0. A *chord of slope m* through nonzero P, Q means m(x(P) − x(Q)) = y(P) − y(Q) and m(y(P) + y(Q) + a₁x(P) + a₃) = x(P)² + x(P)x(Q) + x(Q)² + a₂(x(P) + x(Q)) + a₄ − a₁y(Q). Then: if x(P) ≠ x(Q), the first equation implies the second; a chord through P, P is m·∂_y(P) = ∂_x(P); a chord forces x(P) = x(Q) ⇒ P = Q, and P + Q ≠ 0; slopes are unique and symmetric; for P, Q, P + Q ≠ 0 Mathlib's slope is a chord slope; and for a chord of slope m: x(P + Q) = m² + a₁m − a₂ − x(P) − x(Q), y(P + Q) = −(m(x(P + Q) − x(P)) + y(P)) − a₁x(P + Q) − a₃, y(−(P + Q)) = m(x(P + Q) − x(P)) + y(P), and (x(P) − x(Q))(x(P) − x(P + Q)) = ∂_x(P) − m·∂_y(P). E(F) is finite when F is.

Route. These are the coordinate form of Mathlib's group of points of a Weierstrass curve over a field (`WeierstrassCurve.Affine.Point` with `WeierstrassCurve.Affine.Point.neg_some`, `WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Affine.Point.add_of_X_ne`, `WeierstrassCurve.Affine.Point.add_of_Y_ne`, and `WeierstrassCurve.Affine.negY`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addY`, `WeierstrassCurve.Affine.Y_eq_of_X_eq`, `WeierstrassCurve.Affine.slope_of_X_ne`). The gradient clause is Mathlib's nonsingularity; ∂_y(P) = y(P) − y(−P). The second chord equation follows from the first by subtracting the two curve equations and dividing by x(P) − x(Q). The tangent case: the second equation at Q = P is m·∂_y(P) = ∂_x(P). If x(P) = x(Q), the first equation gives y(P) = y(Q), so P = Q, a point being determined by its coordinates; and then P + Q = 0 would give 2P = 0, so ∂_y(P) = 0, and the tangent equation m·∂_y(P) = ∂_x(P) would give ∂_x(P) = 0, against the gradient clause. Uniqueness: the first equation fixes m when x(P) ≠ x(Q); otherwise P = Q with ∂_y(P) ≠ 0, as 2P = P + Q ≠ 0, and the tangent equation fixes m. Symmetry: the second equation for (Q, P) is that for (P, Q) minus a₁ times the first. The formulas for P + Q are Mathlib's addX and addY at its slope, equal to m by uniqueness. The last identity is the second chord equation minus (m + a₁) times the first, with the formula for x(P + Q). Finiteness: Tau Ceti's instance `WeierstrassCurve.Affine.finite_point`, through Mathlib's equivalence of points with the nonsingular pairs and a point at infinity.

*Needs:* Mathlib `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.Point.neg_some`, `WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Affine.Point.add_of_X_ne`, `WeierstrassCurve.Affine.Point.add_of_Y_ne`, `WeierstrassCurve.Affine.negY`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addY`, `WeierstrassCurve.Affine.Y_eq_of_X_eq`, `WeierstrassCurve.Affine.slope_of_X_ne`; Tau Ceti `WeierstrassCurve.Affine.finite_point`.

Locators: OAI26lib Reef/Pt.lean (Pt, Pt.x, Pt.y, Pt.ofNS, Pt.ns, Pt.eqn, Pt.mk, Pt.eq_of_xy, Pt.ext, Pt.x_eq_iff, Pt.x_neg, Pt.y_neg, Pt.add_eq_zero_iff, Pt.dx, Pt.dy, Pt.gradient, Pt.dy_eq_sub, Pt.dy_eq_zero_iff, Pt.Chord, Chord.secant, Chord.tangent_iff, Chord.tangent, Chord.tangent_eq, Chord.eq_of_x, Chord.ne, Chord.unique, Chord.symm, Pt.slope, Pt.chord, Pt.exists_chord, Chord.eq_slope, Chord.x_add, Chord.y_add, Chord.third, Chord.derivative, and the instance that Pt is finite over a finite field).

*Status:* T1; the chord predicate is defined here and the other statements follow from the cited declarations.

**Checks.**

- On y² = x³ + 17, P = (−2, 3) and Q = (−1, 4) have the chord of slope 1: 1·(−2 + 1) = 3 − 4, and 1·(3 + 4) = 4 + 2 + 1 = 7; then x(P + Q) = 1 + 2 + 1 = 4, y(P + Q) = −(1·6 + 3) = −9, and (x(P) − x(Q))(x(P) − x(P + Q)) = (−1)(−6) = 6 = ∂_x(P) − 1·∂_y(P) = 12 − 6.
- At Q = P with x(P) = x(Q) the first equation reads 0 = 0, and the second fixes the tangent slope: a definition by the first equation alone would admit every m at P = Q.

### 3.13 Transport

(a) For a ring homomorphism f : F → K of fields and a Weierstrass curve E over F with base change B = E_K along f, the base change of points E(F) → B(K) is an injective homomorphism mapping x, y and ∂_y by f; a point of B(K) with coordinates in f(F) is in its image, and the map is surjective if f is. Transport along F → K → L is the transport along the composite.

(b) For E elliptic and c·E = E′, the inverse of the map of 3.11 is an additive bijection E(F) → E′(F), P ↦ ((x − r)/u², (y − s(x − r) − t)/u³) for P ≠ 0; it commutes with the transport of (a) along f when the change and the curves are mapped by f.

(c) For a Weierstrass curve A over ℚ and a field F of characteristic 0, A_F is A along the unique ring map ℚ → F; for f : F → K the transport A_F(F) → A_K(K) of (a) is injective, preserves coordinates, is the identity for f the identity and composes; and, for A elliptic and a change of variables c over ℚ with c·A = A′, the induced bijection A_F(F) → A′_F(F) commutes with the transport.

Route. (a) is Tau Ceti `WeierstrassCurve.Affine.Point.mapAlong` with `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.Affine.Point.mapAlongHom_injective`, `WeierstrassCurve.Affine.Point.mapAlong_id`, `WeierstrassCurve.Affine.Point.mapAlong_mapAlong` and `WeierstrassCurve.Affine.Point.mapAlong_surjective`; for the image, nonsingularity is invariant under the injective f (Mathlib `WeierstrassCurve.Affine.map_nonsingular`), so a pair of F whose image is a point of B(K) is a point of E(F). (b) and (c) are Tau Ceti `WeierstrassCurve.pointEquivVariableChange` with `WeierstrassCurve.map_pointEquivVariableChange` and `WeierstrassCurve.map_pointEquivVariableChange_symm`, the naturality in the field of the bijection of a change of variables over a base ring, here F for (b) and ℚ for (c); the coordinate formula of (b) is `WeierstrassCurve.Affine.Point.equivVariableChange_symm_some`, the inverse change being (u⁻¹, −ru⁻², −su⁻¹, (rs − t)u⁻³). Ellipticity is not needed for these declarations.

*Needs:* §3.11; Mathlib `WeierstrassCurve.map`, `WeierstrassCurve.Affine.map_nonsingular`, `WeierstrassCurve.map_variableChange`; Tau Ceti `WeierstrassCurve.Affine.Point.mapAlong`, `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.Affine.Point.mapAlongHom_injective`, `WeierstrassCurve.Affine.Point.mapAlong_id`, `WeierstrassCurve.Affine.Point.mapAlong_mapAlong`, `WeierstrassCurve.Affine.Point.mapAlong_surjective`, `WeierstrassCurve.Affine.Point.equivVariableChange_symm_some`, `WeierstrassCurve.pointEquivVariableChange`, `WeierstrassCurve.map_pointEquivVariableChange`, `WeierstrassCurve.map_pointEquivVariableChange_symm`.

Locators: OAI26lib Reef/Transport.lean (Pt.map, map_injective, map_eq_zero, map_ne_zero, map_inj, x_map, y_map, dy_map, exists_map, map_surjective, map_map, change, x_change_symm, y_change_symm, x_change, y_change, map_change, spread, spread_map, act, act_eq_zero, x_act, y_act, act_id, act_act, act_injective, act_inj, exists_act, spreadChange, spreadChange_act).

*Status:* T1, as a corollary of the cited declarations.

**Checks.**

- For the inclusion f : ℚ → ℂ and y² = x³ + 1, (2, 3) goes to (2, 3), and the complex point (−2^(1/3), i) is not in the image, its coordinates not being rational, as the image clause of (a) says; for complex conjugation, transport sends (−2^(1/3), i) to (−2^(1/3), −i), its negative.
- For c = (2, 0, 0, 0) and the curves of the Check of 3.11, the inverse map sends (0, 4) on E to ((0 − 0)/4, (4 − 0 − 0)/8) = (0, 1/2) on c·E.

### 3.14 Reduction and point counts

Let R be a discrete valuation ring with fraction field K and residue field k, and use Mathlib's integral, minimal, good-reduction and reduction notions (`WeierstrassCurve.IsIntegral`, `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.minimal`, `WeierstrassCurve.HasGoodReduction`, `WeierstrassCurve.reduction`; EllipticCurves §4.1).

(a) If W over R is elliptic (its discriminant a unit of R), E over K is minimal, and c·E = W_K for a change of variables c over K, then E has good reduction.

(b) If 2 and 3 are units of R, V and W over R are elliptic and c·V_K = W_K for a change of variables c over K, then C·V = W for some change of variables C over R.

(c) If 2 and 3 are units of R, W over R is elliptic and c·E = W_K, then the minimal model of E (Mathlib's `WeierstrassCurve.minimal`) has good reduction, and its reduction has as many points over k as W_k.

(d) Isomorphic fields have equally many points on corresponding curves: for a ring isomorphism e : K ≅ L and W over K, #W(K) = #W_L(L).

(e) For a finite field K and every Weierstrass curve W over K, 0 < #W(K) ≤ 2·#K + 1.

(f) *Without 2 and 3* (argued here). (b) and (c) hold for every discrete valuation ring R, in every residue characteristic.

Route. (a)–(c) and (f): the Tau Ceti library compares the minimal equations of a curve over every discrete valuation ring R, in every residue characteristic (TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean). An integral equation with v(Δ) < 12 is minimal (`WeierstrassCurve.isMinimal_of_exp_neg_twelve_lt_valuation_Δ`), in particular one over R whose discriminant is a unit (`WeierstrassCurve.isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`). Two minimal equations related by a change of variables over K have the same v(Δ) (`WeierstrassCurve.valuation_Δ_eq_of_isMinimal_smul`). If they are elliptic, that change is the base change of one over R carrying one integral model to the other (`WeierstrassCurve.VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, through Mathlib `WeierstrassCurve.variableChange_integral_of_u_integral`), and the two reductions are related by a change of variables over k (`WeierstrassCurve.exists_smul_reduction_eq_of_isMinimal_smul`). Specialisation: V_K and W_K have unit discriminants, so they are minimal, with integral models V and W. (a) E and W_K are minimal, so v(Δ(E)) = v(Δ(W_K)) = 0. (b) c is the base change of some C over R with C·V = W. (c) E.minimal R and W_K are minimal equations related by a change of variables over K (`WeierstrassCurve.exists_smul_eq_minimal`), so the first has good reduction by (a), and its reduction is related to W_k by a change over k; 3.11 gives the bijection of points (Tau Ceti `WeierstrassCurve.variableChange_pointCount` gives the equality of point counts for every curve). None of this divides by 2 or 3, which is (f); clauses (b) and (c) keep that hypothesis, which the collection's route uses. (d) Tau Ceti `WeierstrassCurve.Affine.Point.mapAlongAddEquiv`. (e) The points are 0 and the nonsingular pairs (x, y); for each x there are at most two y, since two solutions y ≠ y′ have y′ = −y − a₁x − a₃ (Mathlib `WeierstrassCurve.Affine.Y_eq_of_X_eq`), so the map sending (x, y) to (whether y is a chosen solution at x, x) into {0, 1} × K is injective, and 0 is a point.

*Needs:* §3.11; EllipticCurves §4.1; Mathlib `WeierstrassCurve.IsIntegral`, `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.exists_isMinimal`, `WeierstrassCurve.minimal`, `WeierstrassCurve.HasGoodReduction`, `WeierstrassCurve.reduction`, `WeierstrassCurve.integralModel`, `WeierstrassCurve.variableChange_integral_of_u_integral`, `WeierstrassCurve.variableChange_Δ`, `WeierstrassCurve.map_variableChange`, `WeierstrassCurve.Affine.Y_eq_of_X_eq`; Tau Ceti `WeierstrassCurve.isMinimal_of_exp_neg_twelve_lt_valuation_Δ`, `WeierstrassCurve.isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `WeierstrassCurve.valuation_Δ_eq_of_isMinimal_smul`, `WeierstrassCurve.VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, `WeierstrassCurve.exists_smul_reduction_eq_of_isMinimal_smul`, `WeierstrassCurve.exists_smul_eq_minimal`, `WeierstrassCurve.variableChange_pointCount`, `WeierstrassCurve.Affine.Point.mapAlongAddEquiv`, `WeierstrassCurve.Affine.finite_point`.

Compare: EllipticCurves §4.1 has the independence of the minimal discriminant from the minimal equation; HyperellipticCurves §3.3 states, for its models of genus one and its larger group of coordinate changes, that two minimal models differ by an integral change; EllipticCurveModularity Layer R29.4 compares the reduction type and the point count of a transported minimal equation with Mathlib's chosen one. When W is elliptic, the Hasse bound (EllipticCurves Layer 3; Tau Ceti `WeierstrassCurve.hasse_bound`) is sharper than (e); (e) holds for every W and suffices for 4.16.

Locators: OAI26lib HW/Reduction.lean (VC.good_of_iso, VC.iso_lift, VC.reduction_card, VC.point_card_congr, VC.point_card_bound). Clause (f) is written here.

*Status:* (a)–(d) T1, as corollaries of the cited declarations (given Mathlib's definitions); (e) T1; (f) T1, argued here.

**Checks.**

- The change with u = ϖ⁻¹ (ϖ a uniformiser) and r = s = t = 0 multiplies each aᵢ by ϖ^i and Δ by ϖ^12, as Δ(c·V) = u⁻¹²Δ(V) (Mathlib `WeierstrassCurve.variableChange_Δ`); so from an equation with v(Δ) < 12 it reaches one with v(Δ) ≥ 12, which is not minimal, the original equation having smaller v(Δ). y² = x³ + p over ℤ_p with p ≥ 5 has v(Δ) = 2, so it is minimal, with additive reduction (EllipticCurves §4.1).
- (e) is attained for #K = 2 and 3: y² + y = x³ + x over 𝔽₂ has the five points 0, (0, 0), (0, 1), (1, 0), (1, 1), and y² = x³ + 2x + 1 over 𝔽₃ has seven, both curves being elliptic. Over 𝔽₅ no curve reaches 11; the largest count over all 5⁵ curves is 10.
- (e) counts nonsingular points: y² = x³ over 𝔽₅ has six solutions with the point 0, but (0, 0) is singular, and Mathlib's points number five.

### Examples

The short curve y² = x³ + 1 over 𝔽₅ with its six points (3.10); the change of variables of scale 2 between y² = x³ − x + 1/4 and y² = x³ − 16x + 16 (3.11, 3.13); the chord of slope 1 through (−2, 3) and (−1, 4) on y² = x³ + 17 (3.12); the curves attaining 2·#K + 1 over 𝔽₂ and 𝔽₃ (3.14(e)).

### Dependencies

3.10 needs EllipticCurveEnvironments §3.9 and the Mathlib and Tau Ceti declarations named there. 3.11 needs Mathlib and Tau Ceti. 3.12 needs Mathlib and Tau Ceti. 3.13 needs §3.11, Mathlib and Tau Ceti. 3.14 needs §3.11, EllipticCurves §4.1, Mathlib and Tau Ceti.

## Layer 4: local factors and environments for every elliptic curve over ℚ

The collection reads the L-function of an elliptic curve over ℚ through Mathlib's local polynomials. This layer names the arithmetic notions with their owners, defines the local factor, proves that local factors do not vanish where the collection reads them, and passes from the existence statement for admissible short equations to environments for every elliptic curve over ℚ.

### 4.15 Arithmetic notions and the local factor

Let E be a Weierstrass curve over ℚ.

(a) The *point rank* rk(E) is Mathlib's `Module.rank` ℤ E(ℚ) of the group of points E(ℚ) (`WeierstrassCurve.Affine.Point`, the point at infinity included), a cardinal: the rank rk(E) of RankAndOrderOfVanishing, with its conventions.

(b) lp_E(p), for a prime p, is Mathlib's local polynomial `WeierstrassCurve.localPolynomial` of the base change of E to ℚ_p over ℤ_p, the polynomial P_p(E, T) of RankAndOrderOfVanishing §2.1 (ZerosOfEllipticLFunctions §1.3 uses the same polynomial): with M Mathlib's minimal equation of that base change and M̃ its reduction over the residue field of ℤ_p, which is 𝔽_p (Mathlib `PadicInt.residueField`), it is 1 − aX + pX² with a = p + 1 − #M̃(𝔽_p) if M has good reduction, 1 − X if M has split multiplicative reduction, 1 + X if M has multiplicative reduction that is not split, and 1 otherwise.

(c) The *local factor* is L_p(s) = 1/lp_E(p)(p^(−s)) ∈ ℂ, with Mathlib's 1/0 = 0.

(d) The other arithmetic notions of the collection are those of RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, which state them for elliptic E. An *Euler function* is a function with the Euler product of E (RankAndOrderOfVanishing, Conventions), and the *L-functions* of E are those of RankAndOrderOfVanishing §2.2. A *completion* of E is a pair (L, Λ) that is a completion of some level and some sign in the sense of ZerosOfEllipticLFunctions §2.1, with its clause on L read as "L is an L-function of E" (for elliptic E this is that section's clause, by the characterisation of RankAndOrderOfVanishing §2.2). The rank bound RB(E) and the radial statement Rad(E) are those of RankAndOrderOfVanishing §5.1, and the elliptic Riemann hypothesis is that of ZerosOfEllipticLFunctions §2.2, which for a curve with a completion is equivalent to the zero-free statement ZF(E) of RankAndOrderOfVanishing §5.1 (ZerosOfEllipticLFunctions §2.2 and RankAndOrderOfVanishing §5.2). The *arithmetic statement* is that the three hold for every elliptic E over ℚ: the conclusion of the arithmetic joint statement of RankAndOrderOfVanishing §5.3, with the elliptic Riemann hypothesis where that section has ZF(E). *Completion existence* is the existence clause of ZerosOfEllipticLFunctions §2.1, for every elliptic E over ℚ. Mathlib's L-series, local polynomials and points being defined for every Weierstrass curve over ℚ, the same words define the same predicates for every Weierstrass curve over ℚ, as 4.16(a) takes lp_E and L_p; no section of this roadmap uses the predicates of this clause, and this roadmap proves none of them.

*Needs:* Mathlib `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.baseChange`, `WeierstrassCurve.minimal`, `WeierstrassCurve.reduction`, `Module.rank`, `Padic`, `PadicInt`, `PadicInt.residueField`; RankAndOrderOfVanishing §§2.1, 2.2, 5.1, 5.2 and 5.3; ZerosOfEllipticLFunctions §§1.3, 2.1 and 2.2.

Locators: OAI26lib lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean (HW.pointRank, HW.localFactor; the other names of that file, HW.Euler, HW.IsLFunction, HW.IsCompletion, HW.RankBound, HW.EllipticRH, HW.Radial, Arithmetic and CompletionExistence, are the notions of (d), whose Lean names are those of their owners).

*Status:* definitions; (a), (b) and (d) by citation.

**Checks.**

- For y² = x³ + 1 at p = 5: #M̃(𝔽₅) = 6, a = 0 and lp(5) = 1 + 5X²; at p = 7: #M̃(𝔽₇) = 12, a = −4 and lp(7) = 1 + 4X + 7X², so L_7(1) = (1 + 4/7 + 7/49)^(−1) = 7/12.
- The junk value 1/0 = 0 is never read where 4.16 applies: there lp_E(p)(p^(−s)) ≠ 0.

### 4.16 Local factors

For a Weierstrass curve E over ℚ and a prime p put den_E(p, s) = lp_E(p)(p^(−s)).

(a) If Re s ≥ 1, then den_E(p, s) ≠ 0, and the local factor L_p is analytic at s and nonzero there.

(b) For θ ∈ ℝ, E is *nice at p with angle θ* if den_E(p, s) = 1 − (2√p·cos θ)p^(−s) + p·p^(−2s) for every s ∈ ℂ.

(c) *The half-plane Re s > 1/2 and the Frobenius angle* (argued here). If Re s > 1/2, then den_E(p, s) ≠ 0 and L_p is analytic at s and nonzero there. At every prime p of good reduction of E (Tau Ceti `WeierstrassCurve.HasGoodReductionAt`), E is nice at p with angle θ_p(E), Tau Ceti's Frobenius angle `WeierstrassCurve.frobeniusAngle`.

Route. |p^(−s)| = p^(−Re s). (a) For Re s ≥ 1, |p^(−s)| ≤ 1/p < 1. Good reduction: by 3.14(e) over 𝔽_p, 0 < #M̃(𝔽_p) ≤ 2p + 1, so |a| = |p + 1 − #M̃(𝔽_p)| ≤ p. Then 1 − az + pz² ≠ 0 for |z| ≤ 1/p: if z = x is real, 1 − ax + px² ≥ px² ≥ 0 as |ax| ≤ 1, with equality only for x = 0, where the value is 1; if Im z = y ≠ 0, the imaginary part gives a = 2px, and the real part then 1 = p(x² + y²) = p|z|², while p|z|² ≤ |z| < 1. The other cases: 1 ∓ z ≠ 0 as |z| < 1, and 1 ≠ 0. Analyticity: p^(−s) = exp(−s·log p), so den_E(p, ·) is entire, and the inverse of an analytic function is analytic where it does not vanish. (c) At bad reduction lp_E(p) ∈ {1 − X, 1 + X, 1} (Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`, the trace of a singular reduction being 1, −1 or 0), and |p^(−s)| < 1. At good reduction Tau Ceti `WeierstrassCurve.map_localPolynomial_eq_mul` factors lp_E(p) over ℂ as (1 − αX)(1 − ᾱX) with α = √p·exp(iθ_p(E)) and θ_p(E) real, so |α| = √p, the Hasse bound (EllipticCurves Layer 3; Tau Ceti `WeierstrassCurve.hasse_bound`) being what makes 2√p·cos θ_p(E) the trace; and |α·p^(−s)| = p^(1/2 − Re s) < 1. Niceness: at good reduction lp_E(p) = 1 − aX + pX² with a the trace of the reduction (Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`, the residue field having p elements), and 2√p·cos θ_p(E) = a (Tau Ceti `WeierstrassCurve.cos_frobeniusAngle`). Analyticity as in (a). Clause (a) keeps its elementary route through 3.14(e).

*Needs:* §§3.14 and 4.15; EllipticCurves Layer 3; Mathlib `Complex.cpow`, `Complex.exp`, `AnalyticAt`, `Polynomial.eval₂`; Tau Ceti `WeierstrassCurve.HasGoodReductionAt`, `WeierstrassCurve.frobeniusAngle`, `WeierstrassCurve.cos_frobeniusAngle`, `WeierstrassCurve.map_localPolynomial_eq_mul`, `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`, `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`, `WeierstrassCurve.hasse_bound`.

Compare: RankAndOrderOfVanishing §2.1 has the nonvanishing of P_p(E, p^(−s)) on Re s > 3/2 for elliptic E, inside its Euler product; EllipticCurvePeriodsAndModularParametrizations §3.2 uses the bound of (c) inside the route of its Euler product without stating it.

Locators: OAI26lib HW/Local.lean (HW.lp, HW.basePow, HW.den, HW.res_card, HW.den_ne, HW.basePow_eq, HW.localFactor_reg, HW.Nice). Clause (c) is written here.

*Status:* (a), (b) T1; (c) T1, argued here.

**Checks.**

- *1/2 cannot be lowered.* For y² = x³ + 1 at p = 5, den(5, s) = 1 + 5·5^(−2s) vanishes at s = 1/2 + iπ/(2·log 5), on the line Re s = 1/2.
- y² = x³ + 1 is nice at 5 with angle π/2 = θ₅(E), since a = 0 = 2√5·cos(π/2); at 7, cos θ₇(E) = −4/(2√7) = −2/√7. The variant 1 − (2√p·cos θ)p^(−s) + p^(−2s), without the factor p, would give 26/25 at p = 5, s = 1, while den(5, 1) = 6/5.
- At the additive prime 3 of y² = x³ + 1, lp(3) = 1 and den(3, s) = 1 for every s, while 1 − (2√3·cos θ)·3^(−s) + 3·3^(−2s) is not constant in s for any θ: E is nice at 3 with no angle, and 4.17(c) needs its exceptional finite set.

### 4.17 Short models and the existence of environments

(a) Every elliptic curve E over ℚ has an admissible W over ℤ (EllipticCurveEnvironments §4.14(c)) and a change of variables c over ℚ with c·E = W_ℚ.

(b) If W over ℤ has Δ(W) ≠ 0 and c·E = W_ℚ, then for all but finitely many primes p, lp_E(p) = 1 − tr_W(p)X + pX², with tr_W of EllipticCurveEnvironments §4.11(b).

(c) *Existence of environments.* Hypothesis: the existence statement of EllipticCurveEnvironments §4.14(d), at the Hamel projection β. Let E be an elliptic curve over ℚ and r ∈ ℕ with r ≤ rk(E) as cardinals. Conclusion: there is an environment e (EllipticCurveEnvironments §4.13(c)), at β, such that r = 0 or (r = r_e and e is untwisted), and for all but finitely many primes p, E is nice at p with the angle α_p of e (EllipticCurveEnvironments §4.14(a)) and 2√p·cos α_p is an integer.

(d) *Every prime not dividing Δ(W)* (argued here). In (b), the identity holds at every prime p ∤ Δ(W), and E has good reduction at every such p.

Route. (a) The existence of a minimal-pair model (EllipticCurves Layer 8; Tau Ceti `WeierstrassCurve.exists_minimalPairModel`): a W over ℤ with a₁ = a₂ = a₃ = 0, in which moreover no prime q has q⁴ | a₄ and q⁶ | a₆, and a change of variables C over ℚ with C·W_ℚ = E. Take c = C⁻¹; Δ(W) ≠ 0, as Δ(W_ℚ) is the discriminant of an elliptic curve. (b) For p > max(|Δ(W)|, 3), Δ(W), 2 and 3 are units of ℤ_p; 3.14(c) with W over ℤ_p and E over ℚ_p gives good reduction of the minimal model and #M̃(𝔽_p) = #W_p, with 3.14(d) for the residue field of ℤ_p and ℤ/p (Mathlib `PadicInt.residueField`), so a = p + 1 − #W_p = tr_W(p). (c) Take W and c from (a). The bijection of 3.11 is ℤ-linear, so the point rank of W_ℚ equals that of E, and ℤ-independent points P_1, …, P_r of W_ℚ exist (Mathlib `Module.le_rank_iff`). The hypothesis gives an environment e matching W with r (EllipticCurveEnvironments §4.14(b)): r = 0 or (r = r_e and e untwisted), and 2√p·cos α_p = tr_W(p) for p ∉ 𝔅. For p outside 𝔅 and outside the finite set of (b), den_E(p, s) = 1 − tr_W(p)p^(−s) + p·p^(−2s), so E is nice at p with angle α_p, and 2√p·cos α_p = tr_W(p) ∈ ℤ. (d) For p ∤ Δ(W), W_(ℚ_p) has unit discriminant at p, so it is minimal with good reduction (Tau Ceti `WeierstrassCurve.isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `WeierstrassCurve.hasGoodReductionAt_baseChange_of_not_dvd`), and E has good reduction at p (Tau Ceti `WeierstrassCurve.hasGoodReductionAt_smul`). The minimal model of E over ℚ_p and W_(ℚ_p) are related by a change of variables over ℚ_p, so their reductions are related over the residue field (3.14(f)) and have equally many points, which 3.14(d) carries to ℤ/p; Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` then gives a = tr_W(p). So in the route of (c) the exceptional set can be taken to be 𝔅 together with the primes dividing Δ(W), for the W of (a).

*Needs:* §§3.11, 3.14, 4.15 and 4.16; EllipticCurveEnvironments §§4.11, 4.13 and 4.14; EllipticCurves Layer 8; Mathlib `Module.le_rank_iff`, `PadicInt.residueField`, `WeierstrassCurve.VariableChange`; Tau Ceti `WeierstrassCurve.exists_minimalPairModel`, `WeierstrassCurve.isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `WeierstrassCurve.hasGoodReductionAt_baseChange_of_not_dvd`, `WeierstrassCurve.hasGoodReductionAt_smul`, `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`.

The hypothesis of (c) is the existence statement of EllipticCurveEnvironments §4.14(d), whose status there is T3 (no route). What (c) adds to it: environments for every elliptic curve over ℚ, not only for admissible equations, with r bounded by the point rank, and local factors nice at almost all primes.

Locators: OAI26lib HW/Model.lean (HW.exists_short, HW.eventually_large, HW.eventually_lp, HW.exists_env). Clause (d) is written here.

*Status:* (a), (b) T1; (c) T1 given the existence statement; (d) T1, argued here.

**Checks.**

- *The exceptional set is needed in (b).* For E = W: y² = x³ + 1 and c the identity, Δ(W) = −432; at p = 5, lp(5) = 1 + 5X² = 1 − tr_W(5)X + 5X², while at p = 3, lp(3) = 1 and tr_W(3) = 1 (EllipticCurveEnvironments §4.11(b)), so 1 − X + 3X² ≠ lp(3). By (d) only the primes 2 and 3 can fail.
- For r = 0 the hypothesis r ≤ rk(E) always holds, and (c) asks for no untwistedness; for r ≥ 1 it forces r = r_e and ρ = 1, the base's own curve then having rank at least r (EllipticCurveEnvironments §4.12(a)).
- The integrality of 2√p·cos α_p is not automatic: 2√p·cos θ for an arbitrary θ is any real number in [−2√p, 2√p], and (c) obtains it from the matching, 2√p·cos α_p = tr_W(p).

### Examples

The local polynomials 1 + 5X² and 1 + 4X + 7X² of y² = x³ + 1 at 5 and 7, with L_7(1) = 7/12 (4.15); the zero of den(5, s) on Re s = 1/2 (4.16(c)); the primes 2 and 3 as the only exceptions for y² = x³ + 1 in 4.17(b), by 4.17(d).

### Dependencies

4.15 needs Mathlib, RankAndOrderOfVanishing §§2.1, 2.2, 5.1, 5.2 and 5.3 and ZerosOfEllipticLFunctions §§1.3, 2.1 and 2.2. 4.16 needs §§3.14 and 4.15, EllipticCurves Layer 3, Mathlib and Tau Ceti. 4.17 needs §§3.11, 3.14, 4.15 and 4.16, EllipticCurveEnvironments §§4.11, 4.13 and 4.14, EllipticCurves Layer 8, Mathlib and Tau Ceti.

## Relation to the manuscripts

OAI26BSD §3.2, "Evaluating sections on a translated torsion grid" (p. 24), with Theorem 3.7, "Elliptic transfer" (p. 25), and its proof in §§3.2.2–3.2.4 (pp. 26–28), uses the objects of 1.1–1.4; OAI26TSF Definition 2.9 (p. 22) describes the canonical metric and height. The differences, one each:

1. OAI26BSD §3.2.2 (p. 26) states that the norm of the canonical section equals the absolute value of the parameter on the formal open unit disc at the good places; here |x/y|_w = ρ_w where ρ_w < 1, at every place over a prime (1.1(a)).
2. OAI26BSD §3.2.2 (p. 26) bounds below, at the archimedean place, the distance to the origin of a nonzero n-torsion point by a fixed multiple of 1/n; here n·ρ_w(P) ≥ 1 on G_n ∖ 0 at every place, with constant 1 (1.1(g)).
3. OAI26BSD §3.2.2 (p. 26) integrates the invariant differential to a formal logarithm and obtains a torsion-free small disc; here 1/p ≤ ρ_g(P)⁴ for nonzero torsion and ρ_g(nP) = |n|_g·ρ_g(P) below that radius, with no logarithm (1.1(f)).
4. OAI26BSD §3.2.2 (p. 26) states that the kernel of reduction has no nontrivial torsion prime to p; here ρ_w = 1 on G_n ∖ 0 when |n|_w = 1 (1.1(e)).
5. OAI26BSD §3.2.2 (p. 27) applies Cauchy's estimates on Tate algebras through the Tate Nullstellensatz; here the coefficients of polynomials are bounded by averaging over roots of unity (1.4).
6. OAI26BSD §3.2.4 (p. 28) recovers a section from its jets by residues and applies the maximum principle; here values are bounded by factorisation and sampling (1.2) and by a Schwarz lemma on discs (1.3), for values only, the jet order being 1.
7. OAI26BSD Theorem 3.7(ii) (p. 25) bounds sections away from the grid by |d^(2j)B^j|⁻¹ at finite places and exp(O(j·log(2d·ord b))) at infinity; 1.2(b) has R·(s_w³L)^(d⁺) for values on a separated family.
8. OAI26TSF Definition 2.9 (p. 22) states that the weighted sum of the log norms of a nonzero algebraic vector of Θ(y) is −ĥ(y); here, on the levels of a base, N_w is the height |ν|² at the archimedean places and 0 over primes (2.7), with no product formula.

OAI26TSF Definition 2.7 and §2.2 (p. 20), the log root discriminant and Minkowski's theorem, have no counterpart in this roadmap.

## Downstream consumers

The family and its neighbours cite this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- EllipticCurveTorsorPoints plans to use 1.1(e), 2.9(d), 3.10, 3.11, 3.13(b)–(c) and 4.17(a); its Part III (EllipticCurveTorsorPointsPartIII) plans to use 1.1(a), (d), (e), (g), 1.2(a), (d), 1.4(b) and 2.8; its Part IV (EllipticCurveTorsorPointsPartIV) plans to use 1.1(a), (d), (e) and 1.2(d); its Part V (EllipticCurveTorsorPointsPartV) plans to use 1.1(e).
- ArcsAndDiscsOnAmbientAbelianVarieties plans to use 1.3(a) and 1.4(a), the one-variable estimate at every place on which its several-variable estimate rests.
- EllipticCurveEnvironmentsPartIV plans to use 1.1(d), 1.3(a) and 3.10.
- EllipticJetMatrixKits plans to use 1.1(d) and (e).
- The collection's arguments on ranks, zeros and Tate–Shafarevich groups, through the roadmaps that restate them.

## Scope and ownership

This roadmap owns: the local parameter x/y of a theta model at a place over a prime, its additivity defect, the exact scaling of the disc function and the separation of torsion (1.1), with their form over every nonarchimedean valued field (1.1a); avoidance, the sampling bound, packing, flat sections and filled families (1.2); values of absolute values between two bounds, the rim, the Schwarz lemma for regular functions and its forms for elliptic functions (1.3); the coefficient bound at every place of ℂ and coefficient bounds in the Weierstrass basis (1.4); relief, allowances and clear numbers (2.5); coins and the bounds of a job on its full grid (2.6); the laws of the height of seed points and a seed of small height (2.7); the field of coefficients of a job and the ratio law of monomial sections (2.8); stable subfields of ℂ whose fixing subgroup has finite index, and killing a multiplicative map or radicals on a subgroup of controlled index (2.9); the chord predicate on Weierstrass curves (3.12); the bound 0 < #W(K) ≤ 2·#K + 1 (3.14(e)); the local factor L_p (4.15(c)); the nonvanishing of local factors and niceness at a prime (4.16); the local polynomial of a short integral model at almost all primes and at every prime not dividing its discriminant, and environments for every elliptic curve over ℚ given the existence statement (4.17).

Stated by other roadmaps and cited: theta models, places, metrized theta models, bases, levels, environments, jobs, angles, matching, admissibility and the existence statement (EllipticCurveEnvironments §§3.10, 4.11, 4.12, 4.13 and 4.14), with the torus, theta sections, their factorisation and division and curves of type (a, b) (EllipticCurveEnvironments §§1.1, 2.5, 2.6, 2.7 and 3.9); the sections X and Y, regular and elliptic functions on sets, the Weierstrass basis, the disc function with its ultrametric law, quadratic functions, the transport ratio, the slack, the estimates of a metrized theta model, the weights and the factorisation of |f|_w/W_w (EllipticCurveEnvironmentsPartII §§1.1, 1.3, 1.6, 2.7, 2.7a, 2.8, 3.11, 4.14 and 4.15); the absolute values of integers at places, the loss factor and fixed fields of automorphisms of ℂ over a subfield (LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 4.10); the reduction predicates (EllipticCurves §4.1); minimal-pair models (EllipticCurves Layer 8); the Hasse bound (EllipticCurves Layer 3); the local polynomial and the rank as named objects, L-functions, the rank bound, the zero-free and radial statements and the arithmetic joint statement (RankAndOrderOfVanishing §§2.1, 2.2, 5.1, 5.2 and 5.3); completions, the elliptic Riemann hypothesis and completion existence (ZerosOfEllipticLFunctions §§1.3, 2.1 and 2.2); the fixed-field clause of DeligneWeightsAndPurity §0.20, which GlobalAndLocalRegisters adds beside DeligneWeightsAndPurity §0.5.

Already in the library and cited, not restated: Mathlib's densely normed fields, primitive roots of unity and the n-th roots of unity of ℂ, fixing subgroups, Artin's theorem on fixed fields and Galois extensions of fixed fields, indices of kernels and their multiplicativity, Weierstrass curves with their point group, base change, discriminant of a short normal form, slope, addition and negation formulas, changes of variables, integral and minimal models over a discrete valuation ring, good reduction, reduction and local polynomials, the rank of a module and its characterisation by independent families, and the residue field of ℤ_p; Tau Ceti's densely normed ℂ_p, its fixed fields of automorphism groups of an algebraically closed field over a perfect subfield, the short curve, the finiteness of points over a finite ring, the bijection and group isomorphism of points under a change of variables with its naturality in the field, the transport of points along ring homomorphisms, the comparison of minimal models over a discrete valuation ring and of their reductions, the invariance of point counts under changes of variables, minimal-pair models, good reduction at a prime of a curve over ℚ, the local polynomial at good and bad reduction, the Frobenius angle and the factorisation of the local polynomial through it, and the Hasse bound. The short curve's discriminant (3.10(a)), changes of variables on points (3.11), transport (3.13), and reduction and point counts under isomorphisms of fields (3.14(a)–(d), (f)) are stated as the collection's forms of these declarations.

Compared, not used as prerequisites: the formal group and the reduction filtration (EllipticCurves §§1.10 and 4.2) and torsion specialisation (HeightsRationalPointsAndObstructions §§1.16 and 1.18), compared in 1.1; Tau Ceti's formal point filtration, compared in 1.1a; the rescaling of radii and the Gauss norm attained at roots of unity (RestrictedPowerSeries §§1.2 and 2.4), Cauchy's inequalities over ℂ through Mathlib's maximum modulus principle, and Tau Ceti's averaging over ℂ in several variables, compared in 1.4; the uniqueness of minimal models (HyperellipticCurves §3.3) and the transported minimal equation (EllipticCurveModularity Layer R29.4), compared in 3.14; the Euler products of RankAndOrderOfVanishing §2.1 and EllipticCurvePeriodsAndModularParametrizations §3.2, compared in 4.16.

This roadmap does not treat: the proof of the existence statement of EllipticCurveEnvironments §4.14(d); the uses of these estimates in the arguments on ranks, zeros and Tate–Shafarevich groups; the log root discriminant and the discriminant and height estimates for points on a torsor.

## Exact supplier contracts

### From Mathlib

- `AbsoluteValue`, `IsNonarchimedean` (1.1a, Conventions): absolute values, and the ultrametric inequality f(a + b) ≤ max(f(a), f(b)).
- `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.Point.neg_some`, `WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Affine.Point.add_of_X_ne`, `WeierstrassCurve.Affine.Point.add_of_Y_ne`, `WeierstrassCurve.Affine.negY`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addY`, `WeierstrassCurve.Affine.Y_eq_of_X_eq`, `WeierstrassCurve.Affine.slope_of_X_ne`, `WeierstrassCurve.Affine.equation_iff_nonsingular_of_Δ_ne_zero` (1.1a, 3.10, 3.12, 3.14(e)): the group of points of a Weierstrass curve over a field, the point at infinity included, its negation and addition formulas through the slope, the two y over one x, and nonsingularity of the solutions when Δ ≠ 0.
- `NormedField.exists_lt_norm_lt`, `Filter.comap`, `nhdsWithin`, `Filter.NeBot` (1.3): in a densely normed field, norms strictly between any 0 ≤ r₁ < r₂; filters.
- `Complex.isPrimitiveRoot_exp`, `IsPrimitiveRoot` (1.4): exp(2πi/n) is a primitive n-th root of unity for n ≠ 0.
- `Complex.norm_le_of_forall_mem_frontier_norm_le` (compared in 1.4): the maximum modulus principle on a bounded set.
- `IntermediateField.fixingSubgroup`, `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`, `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`, `Subgroup.card_subgroup_dvd_card`, `Complex.card_rootsOfUnity`, `Subgroup.index`, `Nat.card` (2.9): the fixing subgroup; the degree of a field over the fixed field of a finite faithful group is the order of the group, and the extension is Galois; the index of a kernel is the order of the image; indices multiply in a tower; the order of a subgroup divides that of the group; ℂ has exactly n n-th roots of unity for n ≥ 1; infinite indices and cardinalities read as 0.
- `WeierstrassCurve.Δ_of_isShortNF`, `WeierstrassCurve.baseChange`, `WeierstrassCurve.map`, `WeierstrassCurve.VariableChange`, `WeierstrassCurve.map_variableChange`, `WeierstrassCurve.variableChange_Δ`, `WeierstrassCurve.Affine.map_nonsingular` (3.10, 3.11, 3.13, 3.14): Δ = −16(4a₄³ + 27a₆²) in short normal form; base change; changes of variables, their compatibility with ring maps, and Δ(c·W) = u⁻¹²Δ(W); nonsingularity is preserved and reflected by an injective ring map.
- `WeierstrassCurve.IsIntegral`, `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.exists_isMinimal`, `WeierstrassCurve.minimal`, `WeierstrassCurve.HasGoodReduction`, `WeierstrassCurve.reduction`, `WeierstrassCurve.integralModel`, `WeierstrassCurve.variableChange_integral_of_u_integral` (3.14): integral and minimal models over a discrete valuation ring, the chosen minimal model, good reduction, the reduction of a minimal model, and descent of a change of variables with integral u.
- `WeierstrassCurve.localPolynomial`, `Module.rank`, `Module.le_rank_iff`, `Padic`, `PadicInt`, `PadicInt.residueField` (4.15, 4.17): the local polynomial of a Weierstrass curve over the fraction field of a discrete valuation ring (1 − aT + qT² at good reduction with q the order of the residue field, 1 − T, 1 + T, 1 otherwise); the rank of a module, n ≤ rank exactly when n independent elements exist; ℚ_p, ℤ_p and its residue field ℤ/p.
- `Complex.cpow`, `Complex.exp`, `AnalyticAt`, `Polynomial.eval₂` (4.16): complex powers, p^(−s) = exp(−s·log p) for p > 0, analyticity, evaluation of an integral polynomial in ℂ.

### From Tau Ceti

- `TauCeti/NumberTheory/Padics/Complex/Basic.lean`: `PadicComplex.denselyNormedField` (1.3(a)): ℂ_p is a densely normed field.
- `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`: `WeierstrassCurve.formalPointFiltration`, `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` (compared in 1.1a): the levels of the formal group in the points over the completion at a height-one prime of a Dedekind domain, a point lying in level k ≥ 1 exactly when it is 0 or its x-coordinate has a pole of order at least 2k.
- `TauCeti/Analysis/Complex/PowerSeries/MultiIndex.lean`: `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` (compared in 1.4): the coefficient bound by averaging on a polycircle over ℂ.
- `TauCeti/RingTheory/MvPowerSeries/TateAlgebra/MaximumModulus.lean`: `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm` (compared in 1.4): over a complete ultrametric field, a restricted series attains its Gauss norm at unit radii at a point whose coordinates are powers of a primitive m-th root of unity, for m with ‖m‖ = 1 larger than the relevant exponents.
- `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`: `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (2.9(a)): for an algebraically closed field Ω over a perfect field K, the elements fixed by every K-automorphism of Ω are those of K.
- `TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean`: `WeierstrassCurve.shortCurve`, `WeierstrassCurve.instIsShortNFShortCurve` (3.10): the curve y² = x³ + Ax + B and its short normal form.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FinitePoint.lean`: `WeierstrassCurve.Affine.finite_point` (3.10, 3.12, 3.14): the points of a Weierstrass curve over a finite commutative ring form a finite type.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Formula/VariableChange.lean`: `WeierstrassCurve.Affine.variableChange_equation`, `WeierstrassCurve.Affine.variableChange_nonsingular` (3.11): over a commutative ring, (u²x + r, u³y + u²sx + t) is a solution, resp. a nonsingular point, of W exactly when (x, y) is one of C·W.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean`: `WeierstrassCurve.Affine.Point.equivVariableChange`, `WeierstrassCurve.Affine.Point.equivVariableChange_some`, `WeierstrassCurve.Affine.Point.equivVariableChange_symm_some`, `WeierstrassCurve.Affine.Point.addEquivVariableChange`, `WeierstrassCurve.pointEquivVariableChange`, `WeierstrassCurve.map_pointEquivVariableChange`, `WeierstrassCurve.map_pointEquivVariableChange_symm` (3.11, 3.13): the bijection (C·W).Point ≃ W.Point of nonsingular points, with its coordinate formulas, over a commutative ring with no ellipticity; additive over a field; and, for W and C over a ring R and a field L over R, the group isomorphism of the points over L, natural along R-algebra maps of fields.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/MapAlong.lean`: `WeierstrassCurve.Affine.Point.mapAlong`, `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.Affine.Point.mapAlongHom_injective`, `WeierstrassCurve.Affine.Point.mapAlong_id`, `WeierstrassCurve.Affine.Point.mapAlong_mapAlong`, `WeierstrassCurve.Affine.Point.mapAlong_surjective`, `WeierstrassCurve.Affine.Point.mapAlongAddEquiv` (3.13, 3.14(d)): transport of points along an injective ring homomorphism to the mapped curve, a homomorphism over fields, injective, functorial, surjective for a surjective map, and an isomorphism for a bijective one.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean`: `WeierstrassCurve.isMinimal_of_exp_neg_twelve_lt_valuation_Δ`, `WeierstrassCurve.isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `WeierstrassCurve.valuation_Δ_eq_of_isMinimal_smul`, `WeierstrassCurve.VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, `WeierstrassCurve.exists_smul_reduction_eq_of_isMinimal_smul`, `WeierstrassCurve.exists_smul_eq_minimal` (3.14, 4.17(d)): an integral equation with v(Δ) < 12, in particular one over R with unit discriminant or c₄, is minimal; two minimal equations related by a change over K have the same v(Δ); for elliptic minimal equations that change is defined over R and carries one integral model to the other, and the reductions are related by a change over the residue field; Mathlib's chosen minimal equation is obtained by a change of variables.
- `TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`: `WeierstrassCurve.variableChange_pointCount` (3.14): point counts over a finite field are invariant under changes of variables, singular curves included.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `WeierstrassCurve.exists_minimalPairModel` (4.17(a)): every elliptic curve over ℚ has an integral short model with no prime q such that q⁴ | a₄ and q⁶ | a₆, and a change of variables over ℚ carrying its base change to the curve.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.lean`: `WeierstrassCurve.HasGoodReductionAt`, `WeierstrassCurve.hasGoodReductionAt_smul`, `WeierstrassCurve.hasGoodReductionAt_baseChange_of_not_dvd` (4.16(c), 4.17(d)): good reduction at p of a curve over ℚ, read on the minimal equation over ℚ_p; invariant under changes of variables over ℚ; true at every p ∤ Δ for an integral equation.
- `TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean`: `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`, `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction` (4.16(c), 4.17(d)): the local polynomial is 1 − aT + qT² at good reduction, with a the Frobenius trace of the reduction, and 1 − aT at bad reduction.
- `TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean`: `WeierstrassCurve.frobeniusAngle`, `WeierstrassCurve.cos_frobeniusAngle`, `WeierstrassCurve.map_localPolynomial_eq_mul` (4.16(c)): θ_p ∈ [0, π] with 2√p·cos θ_p = a_p at good reduction, and the local polynomial is (1 − √p·e^(iθ_p)T)(1 − √p·e^(−iθ_p)T) over ℂ there.
- `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`: `WeierstrassCurve.hasse_bound` (4.16(c), compared in 3.14): (#E(𝔽_q) − (q + 1))² ≤ 4q for an elliptic curve over a field with q elements.

### From TauCetiRoadmap.EllipticCurveEnvironments

- §1.1 (1.1(g), 1.2): the grids G_n (n ∈ ℕ), and, for n ≥ 1, #G_n = n² and n·|P| ≥ 1 for nonzero P ∈ G_n.
- §1.3(a) (Conventions, 4.17(c)): Hamel projections, of which every statement here is independent.
- §§2.5, 2.6 and 2.7 (1.2, 1.3, 2.8): theta data, σ, ψ_z, S(d, z), regularity on a set, the calculus of theta sections, division by ψ_a, factorisation, and the equality of two members of S(d, z) agreeing over more than d points.
- §3.8 (2.6): the coordinates x, y, the periodic zeta function and the slope m(P, Q).
- §3.9 (1.1a, 3.10): smoothness of (a, b), chords and their identities over a field, with general coefficients, curves of type (a, b), and their comparison with Mathlib's point group.
- §3.10 (1.1): theta models, the isomorphism of T² onto the complex points keeping x and y, and the action of the automorphisms of ℂ.
- §4.11 (1.4, 2.7, 4.17): places of ℂ with their absolute values, traces tr_W(p), good primes, metrized theta models and the quadratic law of N_w.
- §§4.12 and 4.13 (2.5–2.8, 1.1(g)): bases with seed points, ν, ℓ, 𝔅 and C, levels, environments and jobs with their numbers, fields S_k and the laws of 4.13(d).
- §4.14 (4.17): angles, matching, admissibility and the existence statement, a proposition at each Hamel projection with no route.

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

- §1.1 (2.8, 1.4): the sections X = σ²x and Y = σ³y, with X(0) = 1 and Y(0) = −ε.
- §1.3 (1.3(c)): regular and elliptic functions on subsets of ℝ² and T², with translation.
- §1.6 (1.4(b), 2.8): the Weierstrass basis m_(d,i) of S(d, 0), with m_(d,i)(u) = σ(u)^d·x^(a(i))y^(b(i)) off 0, and the injectivity of c ↦ Σ_i c_i m_(d,i).
- §2.7 (1.1–1.4): the disc function ρ_w at every place, ρ_w ≤ 1, its quasi-ultrametric law with loss_w(2), at places over primes the identities ρ(P)²max(1, |x(P)|) = 1 and ρ(P)³max(1, |y(P)|) = 1 for P ≠ 0 and the ultrametric law, and that x takes every complex value.
- §2.7a (1.1a): the same identities, for P ≠ 0, and the ultrametric law ρ(P + Q) ≤ max(ρ(P), ρ(Q)), ρ(nP) ≤ ρ(P), on Mathlib's points of y² = x³ + ax + b over every field with a nonarchimedean absolute value and |a|, |b| ≤ 1.
- §2.8 (2.7): quadratic functions on abelian groups and their laws.
- §3.11 (2.8): matched pairs, the transport ratio r(u, u′) and g(σ(u)) = r·σ(u′), g(X(u)) = r²X(u′), g(Y(u)) = r³Y(u′).
- §4.14 (1.2–1.4, 2.6): on a metrized theta model, N_w quadratic, the slack s_w with loss_w(2) ≤ s_w, δ_w against ρ_w and max(1, |x|_w), |ψ_z(u)|_w = δ_w([u] + [z])·exp(N_w([u] + [z])), the bounds for a, b, x, y and the slope, and the bounds for X, Y and σ against exp(N_w).
- §4.15 (1.2–1.4): the weight W_w(d, z, x) with its laws, |ψ_z(x)|_w/W_w(1, z, x), and the factorisation |f(x)|_w/W_w(d, z, x) = c·∏_(i<d⁺) δ_w([x] − P_i) for f ∈ S(d, z).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

- §1.1(d)–(e) (2.9): a subfield K of ℂ is the set of z fixed by every automorphism of ℂ fixing K, with the calculus of fixing.
- §1.2(b)–(c) (2.9): the fixing subgroup of a subfield and its lattice laws, and its index [K : ℚ] for a number field K.
- §4.10 (1.1, 1.2, 1.4, 2.5, 2.6): absolute values at places of ℂ, |n|_w = 1 over p if and only if p ∤ n, |p|_w = 1/p over p, 1/n ≤ |n|_w ≤ n for n ≥ 1, the loss factor and the sum bound.

### From TauCetiRoadmap.DeligneWeightsAndPurity

- §0.20, clause (vii), as GlobalAndLocalRegisters adds it beside §0.5 (named in the route of 2.9(a)): the fixed field of the automorphisms of an algebraically closed field over a subfield; in characteristic 0 it is the subfield, which is Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, the declaration 2.9 uses.

### From TauCetiRoadmap.EllipticCurves

- §4.1 (3.14): the reduction predicates over a discrete valuation ring and the independence of the minimal discriminant from the minimal equation.
- Layer 3 (4.16(c)): the Hasse bound, implemented by Tau Ceti `WeierstrassCurve.hasse_bound`.
- Layer 8 (4.17(a)): minimal-pair models of elliptic curves over ℚ, implemented by Tau Ceti `WeierstrassCurve.exists_minimalPairModel`.
- §§1.10 and 4.2 (compared in 1.1): the formal group and the reduction filtration.

### From TauCetiRoadmap.RankAndOrderOfVanishing

- §2.1 (4.15): the local polynomial P_p(E, T) of its Conventions, Mathlib's local polynomial of the base change to ℚ_p over ℤ_p, and the rank rk(E) = Module.rank ℤ E(ℚ); the nonvanishing of P_p(E, p^(−s)) on Re s > 3/2 (compared in 4.16).
- §§2.2, 5.1, 5.2 and 5.3 (4.15(d)): L-functions, the rank bound, the zero-free statement, the radial statement and the arithmetic joint statement, named and not restated.

### From TauCetiRoadmap.ZerosOfEllipticLFunctions

- §§1.3, 2.1 and 2.2 (4.15): the ℚ_p factors at rational primes, completions of a given level and sign with their existence, and the elliptic Riemann hypothesis, named and not restated.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions, RestrictedPowerSeries, HyperellipticCurves, EllipticCurveModularity and EllipticCurvePeriodsAndModularParametrizations

- HeightsRationalPointsAndObstructions §§1.16 and 1.18 (compared in 1.1): the formal logarithm radius and torsion specialisation.
- RestrictedPowerSeries §§1.2 and 2.4 (compared in 1.4): the rescaling of radii and the maximum principle with the Gauss norm attained at roots of unity.
- HyperellipticCurves §3.3 (compared in 3.14): uniqueness of minimal models of genus one up to integral changes.
- EllipticCurveModularity Layer R29.4 (compared in 3.14): the reduction type and point count of a transported minimal equation.
- EllipticCurvePeriodsAndModularParametrizations §3.2 (compared in 4.16): the Euler product and its nonvanishing on Re s > 3/2.

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, file paper.pdf); machine-written, not refereed. Cited by printed number and page: §3.2 (p. 24); Theorem 3.7 (p. 25); §3.2.2 (pp. 26–27); §3.2.4 (p. 28).
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, same repository (folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, file paper.pdf); machine-written, not refereed. Cited by printed number and page: §2.2 and Definition 2.7 (p. 20); Definition 2.9 (p. 22).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name: NumberTheory/RankCircuits/EC (Parameter, Sampling, DiskMax, Coefficient, Relief, Coin, Height, SmallSeed, CoeffField, Fix, Standard), NumberTheory/RankCircuits/Analytic/HW (Variable, Reduction, Local, Model), NumberTheory/RankCircuits/XL/Reef (Pt, Transport) and NumberTheory/RankCircuits/Arithmetic.lean.
