# Roadmap: elliptic curve torsor points, part III: sections of theta bundles on the curve, the total height of their zeros, small spanning sections and root discriminants

**Summary.** This roadmap serves the finiteness of Tate–Shafarevich groups of abelian varieties over number fields (TateShafarevichFiniteness), in the form a machine-written source collection reaches it from named inputs. For elliptic curves over ℚ, the collection's formal proof composes the two headlines of this family, two prescribed reductions on the curve (EllipticCurveTorsorPointsPartIV) and the reduction of finite Tate–Shafarevich groups to seeds (EllipticCurveTorsorPointsPartV), with one named input, and both of those parts apply the statements made here.

Everything happens on a *metrized theta model* E: an elliptic curve y² = x³ + ax + b with integers a, b, presented on the real torus T² = (ℝ/ℤ)², with the action P ↦ g·P of the automorphisms of ℂ and local heights −log δ_w at every *world* w (every place of ℂ). For m ≥ 1 and d ∈ ℕ, a *section of level m and degree d* is a function f on T² whose lift x ↦ f([x])·lead(mx)^d is a theta section of degree m²d; they form a space Sects(m, d) of dimension m²d when d ≥ 1 (the constants when d = 0), and the *canonical value* of f at P and w is fee_w f(P) = |f(P)|_w·green_w(mP)^d, green_w being 1 at 0 and δ_w elsewhere. At level 1 these spaces are the Riemann–Roch spaces L(d·O) of the curve.

The headline theorems:

- *The total height of the zeros.* If a nonzero f ∈ Sects(m, d) vanishes at m²d distinct points R_i, commutes with the automorphisms of ℂ fixing the algebraic numbers, and B is a field-finite function on worlds with fee_w f(P) ≤ exp B(w) for every w and P, then Σ_i height(R_i) ≤ asum B, with no error term.
- *Small spanning sections.* For an explicit constant C, every twist T of E killed by m ≥ 1 and every number field K containing the coordinates of the m-torsion and over which the zero of T is defined, the sections in Sects(m, 1) that are twist-equivariant over ℚ and have fee ≤ 1 at finite worlds and fee ≤ e^H at archimedean ones span Sects(m, 1) when H ≥ log[K : ℚ] + adelicCost K + C + 2·log m.
- *Root discriminants from sections.* If an algebraic point X has orbit of at most m²d points, 3 ≤ m²d, and field of definition F over a number field K for the twisted action of a twist T, φ : T² → T² is injective with φ(X) algebraic, and a spanning set of Sects(m, d) has f(φ(twist_g X)) = g(f(φ(X))) for the g fixing K and fee at φ(X) at most 1 at finite worlds and e^H at archimedean ones, then log|disc F|/[F : ℚ] ≤ 2(2(H + m²d·height(φ(X))) + adelicCost K + 1 + log[F : ℚ]).

EllipticCurveEnvironments and its Parts II and III supply theta sections, theta models, metrics, weights and the pencil trick; EllipticCurveTorsorPoints supplies the Green function, the canonical height and twists; LocalDifferentsThroughEmbeddings and its Part III supply worlds, adelic sums, equivariant functions with their traces and root discriminants from spanning families; SmallSectionsOnAmbientAbelianVarietiesPartIII supplies the field of a point under any action; HeightsRationalPointsAndObstructions receives the general forms of the total-height bound for Néron functions and heights of cycles.

Below, Layer 2 states the spaces of sections and their canonical values, factorisation and prescribed zeros, the distribution relation and the total height of zeros, eigen-sections and monomials, the pencil, roots near approximate roots, traces, small spanning sections and root discriminants; Layer 3 states Green scaling, grids at a pad and isometries between pads. The family numbers these layers 2 and 3; there is no Layer 1.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§12 with their clause letters. Here the minor id is that number: §§1–10 are 2.1–2.10 (Layer 2) and §11 is 3.11 (Layer 3), so that "§n(x)" in the family's numbering is clause (x) of the section whose minor id is n (§4(c) is 2.4(c), §11(e) is 3.11(e)). The clause this roadmap adds is 2.1(d). The family's §12 is the section "Relation to the manuscript" after Layer 3.
- **The suppliers' numbering.** The other parts of the family are cited the same way, by section ids whose minor id is the family's § number:

  | Roadmap | Family's §§ | Section ids |
  | --- | --- | --- |
  | EllipticCurveEnvironments | 1–3, 4–7, 8–10, 11–14 | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
  | EllipticCurveEnvironmentsPartII | 1–6, 7–8, 9–13, 14–15 | 1.1–1.6, 2.7–2.8, 3.9–3.13, 4.14–4.15 |
  | EllipticCurveEnvironmentsPartIII | 1–4, 5–9, 10–14, 15–17 | 1.1–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
  | EllipticCurveTorsorPoints | 1, 2–5, 6–13, 14–17 | 1.1, 2.2–2.5, 3.6–3.13, 4.14–4.17 |
  | LocalDifferentsThroughEmbeddings | 1–2, 3–4, 5–9, 10–12 | 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12 |
  | LocalDifferentsThroughEmbeddingsPartIII | 1–7, 8–9, 10–12 | 1.1–1.7, 2.8–2.9, 3.10–3.12 |
  | SmallSectionsOnAmbientAbelianVarietiesPartIII | 1–4, 5–6, 7–9 | 1.1–1.4, 2.5–2.6, 3.7–3.9 |

  So EllipticCurveEnvironmentsPartII §4.15(d) is the family's "EllipticCurveEnvironmentsPartII §15(d)", and SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a) its "§8(a)".
- **The metrized theta model.** E is a metrized theta model (EllipticCurveEnvironments §4.11(c)): a theta model of y² = x³ + ax + b with a, b ∈ ℤ and 4a³ + 27b² ≠ 0 (§3.10(c) there), with the additive bijections P ↦ g·P of T² for g ∈ AutC, the coordinates x, y with x(0) = y(0) = 0, the theta function σ, its translates ψ_z, the multiplier μ, the function lead (ε on ℤ², σ elsewhere) and the spaces S(d, z) of theta sections of degree d and label z (§§2.5–2.7 there); the grids G_n, with #G_n = n² for n ≥ 1, and the Weil pairing χ_n of G_n, which the family also calls the Fourier pairing (§§1.1 and 1.3 there); the class [z] ∈ T² of z ∈ ℝ² and the lift P̃ ∈ [−1/2, 1/2)² of P (its Conventions); and the functions δ_w, N_w of every world w with the constant C_geo. A prime is *good* if p ≥ 5 and p ∤ 4a³ + 27b² (§4.11(b) there). P, Q, R, X are points of T².
- **Worlds and adelic sums.** A world w is a place of ℂ: an automorphism of ℂ (archimedean) or a field isomorphism ℂ → ℂ_p, a *pad* at p (finite) (LocalDifferentsThroughEmbeddings §§2.3 and 4.10), with absolute value |·|_w and loss_w(r) = r at archimedean worlds, 1 at finite ones (§4.10 there); w·g is the world z ↦ w(g(z)); field-finite functions, the adelic sum asum and winf r (r at archimedean worlds, 0 at finite ones) are those of §§4.11–4.12 there. For a pad e we write |·|_e, δ_e, green_e and ρ_e. Amb, AutC, alg, "g fixes K", Arch K (the ring maps K → ℂ), adelicCost K = 100(1 + log[K : ℚ])² + rdLog K and the class of place data are those of LocalDifferentsThroughEmbeddings §§1.1–1.2, its Conventions and §3.8; rdLog K = log|disc K|/[K : ℚ] is the R_K of the Conventions of PressureLawsAndTaggedPackets.
- **Objects of the other parts.** From EllipticCurveEnvironmentsPartII: the theta sections X and Y (§1.1), the weights of d (the i ∈ {0, …, d} with i ≠ 1), a(i), b(i) with 2a(i) + 3b(i) = i and the monomial sections m_(d,i) of the Weierstrass basis (§1.6), the disc function ρ_w (§2.7), the transport ratio r (§3.11), the slack s_w (§4.14(b)) and the weight W_w(d, z, x) (§4.15). From EllipticCurveEnvironmentsPartIII: the local parameter and the separation of torsion (§1.1), avoidance and packing (§1.2), the bounds on coefficients (§1.4) and the transport of monomial sections (§2.8). From EllipticCurveTorsorPoints: the points E(K) defined over K ∈ Amb (x(P), y(P) ∈ K) and the algebraic points (§2.2); green_w (1 at 0, δ_w elsewhere) and the chord c(P, A), with green_w(P + A)·green_w(P − A) = |c(P, A)|_w·green_w(P)²·green_w(A)² (§2.3); height(P) = −asum(w ↦ log green_w(P)) with its laws (§2.4); the integer a_E ≥ 1 with |a_E|_w·s_w ≤ 1 at every finite world (§2.5(a)); twists T of E with cocycle coc, the twisted action twist_g(P) = g·P + coc(g), "T-defined over K" and "killed by m" (§3.6); and, for algebraic X, the field T.field(K, X) of definition of X over K and the orbit O(K, X) of X under the twisted action of the automorphisms fixing K, finite with [T.field(K, X) : ℚ] = #O(K, X)·[K : ℚ] for a number field K (§3.7). From LocalDifferentsThroughEmbeddingsPartIII: representative pads over K and the isometries PadIso(e, d, g) between pads (§1.1(a), (d)), equivariance over K for any map act : AutC → (X → X), f(act_g x) = g(f(x)) for every g fixing K, with the conjugates conj_g f(x) = g(f(act_(g⁻¹) x)) (§1.5(a)), and the traces tr_x f with descent by traces (§1.5(d)–(e)). "Equivariant" with no action named is for P ↦ g·P; "twist-equivariant" is for P ↦ twist_g(P).
- **The canonical value depends on the level and degree.** fee_w f(P) is taken at the level m and degree d of the space Sects(m, d) in which f is considered; where several spaces occur, the text says which.
- **Words with other meanings.** σ is the theta function of EllipticCurveEnvironments §2.5; σ_E is the section of 2.3(a) (0 at 0, 1 elsewhere); in traces σ runs over Arch K. A *trace* tr_x f (2.8(c)) is not a field trace, nor the Frobenius trace tr(p) of EllipticCurveEnvironments §4.11(b). A *split section* (2.2(b)) is not a split field or a split torus; the *split field* in the title of 2.9 is a number field containing the coordinates of G_m over which the zero of the twist is defined. A *small section* (2.9(a)) is not the manuscript's small sections of Lemma 2.16, which are lattice vectors of small log house. The *pencil* is the pencil trick of EllipticCurveEnvironmentsPartII §1.5, not a Lefschetz pencil. The canonical value fee is not the canonical metric of OAI26TSF Definition 2.9 or HeightsRationalPointsAndObstructions §0.23, although at level 1 it is the norm of a section of O(d·(0)) for the latter (2.1, Compare). c(P, A) is the chord; c_w in 2.2(a) is a positive constant. Sects, raise, lower, fee, split, eigen-section and small section are names of the collection's objects, defined where they first appear; where the manuscript has a name (log house, height of a cycle), it leads.
- **Sources and statuses.** OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness and S = SF/Section; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript, cited by printed number and page, and serves only the Remarks and the comparison after Layer 3. Both are machine-written and unrefereed. Each section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections, with every inequality written out; outside clause 2.1(d), *argued here*, a T1 statement restates a declaration of the files its Locators line names that the collection's Lean development proves. *Class arguments and deep terms.* No declaration restated here takes the class of laws of local differents of LocalDifferentsThroughEmbeddingsPartII §1 or the class of place data as an argument; their class arguments are the standard ones (a field is a number field, m ≠ 0, a finite world is ultrametric, index sets are finite), and the one that is a hypothesis of a headline, that the field of 2.10(b) is a number field, holds for algebraic X by EllipticCurveTorsorPoints §3.7(b). One deep term occurs: the instance of the class of place data, which the collection proves by a closed term (OAI26lib RankCircuits/Place/Complete.lean, placeAPI, through its field approx) and which LocalDifferentsThroughEmbeddings §3.8(g) proves; this roadmap does not state its proof. The routes of 2.9(c) and 2.10(b), and the collection's route of 3.11(b), pass through it, and of the class they use the approximation statement alone, through LocalDifferentsThroughEmbeddingsPartIII §1.2(b). A statement only the manuscript makes is introduced by "the manuscript states" and has no status.
- **Conventions with witnesses.**
  - *The canonical value of σ_E.* At m = d = 1, fee_w σ_E(P) = 1·green_w(P) = δ_w(P) for P ≠ 0, and fee_w σ_E(0) = 0·green_w(0) = 0 = δ_w(0).
  - *Normalisation at a good prime.* At a pad e over a good prime p and P with |x(P)|_e = p², ρ_e(P) = p⁻¹ = δ_e(P), so fee_e x_E(P) = δ_e(P)²·|x(P)|_e = p⁻²·p² = 1 (2.3(b)).
  - *Direction of the twisted action.* twist_g(P) = g·P + coc(g), so twist_g(0) = coc(g): "twist_g(0) = 0 for every g fixing K" says that the zero of T is T-defined over K, and for the trivial twist (coc = 0) the twisted action is P ↦ g·P.
  - *Sign of the distribution relation.* With λ_w = −log δ_w off 0, 2.4(b) reads λ_w(kP) = Σ_(t∈G_k) λ_w(P − t) − D_w. At a pad over a good prime p ≠ 2, k = 2 and P ≠ 0 with ρ(P) < 1: ρ(2P) = ρ(P) and ρ(P − t) = 1 for the three nonzero t ∈ G₂ (EllipticCurveEnvironmentsPartIII §1.1(d)–(e) and the ultrametric law of EllipticCurveEnvironmentsPartII §2.7(b)), and δ = ρ there, so both sides of 2.4(b) are ρ(P) and D = 0 at that pad.

## Layer 2: sections of theta bundles on the curve

The theta sections of EllipticCurveEnvironments live on ℝ² and carry multipliers; dividing by a power of lead(mx) turns those of label 0 into functions on the points of the curve. This layer states those functions with their canonical values, factorisation through zeros and sections with prescribed zeros, two elementary sections and paired translation, the distribution relation and the bound of the total height of the zeros of a section, eigen-sections for translation by the m-torsion and the lowered Weierstrass monomials, avoidance, the pencil and the evaluation of products, roots near approximate roots at a finite world, twisted conjugation and descent by traces, small spanning sections over a field containing the m-torsion, and the root discriminant of the field of a point bounded by the values of one spanning family of sections.

### 2.1 Sections as functions on points

Let m ≥ 1 and d ∈ ℕ. For f : T² → ℂ, *raise* f : ℝ² → ℂ is x ↦ f([x])·lead(mx)^d; for F : ℝ² → ℂ, *lower* F : T² → ℂ is P ↦ F(P̃)/lead(mP̃)^d, lead having no zero (EllipticCurveEnvironments §2.6(c)).

(a) Sects(m, d) is the space of the f : T² → ℂ with raise f ∈ S(m²d, 0). raise is a ℂ-linear bijection Sects(m, d) → S(m²d, 0) with inverse lower; Sects(m, d) is finite-dimensional, and dim Sects(m, d) = m²d when m²d > 0.

(b) 1 ∈ Sects(m, 0); f·f′ ∈ Sects(m, d + d′) for f ∈ Sects(m, d) and f′ ∈ Sects(m, d′); f^k ∈ Sects(m, kd) for k ∈ ℕ; and P ↦ f(nP) lies in Sects(mn, d) for n ≥ 1.

(c) The *canonical value* of a function f : T² → ℂ at P and the world w, at level m and degree d, is fee_w f(P) = |f(P)|_w·green_w(mP)^d. For all functions f, f′, f_i : T² → ℂ:

- *Weight form.* fee_w f([x]) = |raise f(x)|_w/W_w(m²d, 0, x) for every x ∈ ℝ².
- *Zeros.* fee_w f(P) ≥ 0, with equality if and only if f(P) = 0.
- *Products, powers, scalars.* fee_w(f·f′)(P) = fee_w f(P)·fee_w f′(P), the left side at degree d + d′ and the factors at degrees d and d′; fee_w(f^k) = (fee_w f)^k, the left side at degree kd; fee_w(cf) = |c|_w·fee_w f for c ∈ ℂ.
- *Pull-back.* For n ≥ 1, the canonical value of P ↦ f(nP) at level mn and degree d, at P, is fee_w f(nP).
- *Sums.* If r ≥ 0, s is a finite set and fee_w f_i(P) ≤ r for every i ∈ s, then fee_w(Σ_(i∈s) f_i)(P) ≤ loss_w(#s)·r; at a finite world, fee_w(f + f′)(P) ≤ max(fee_w f(P), fee_w f′(P)).

(d) *Level one: the Riemann–Roch spaces* (argued here). A function f : T² → ℂ lies in Sects(1, d) if and only if there are polynomials p, q ∈ ℂ[X] with 2·deg p ≤ d and either q = 0 or 2·deg q + 3 ≤ d, such that f(P) = p(x(P)) + q(x(P))·y(P) for every P ≠ 0 and f(0) = (−1)^(b(d))·c_d, where c_d is the coefficient of the monomial of weight d: that of X^(d/2) in p if d is even, that of X^((d−3)/2) in q if d ≥ 3 is odd, and 0 if d = 1. The pair (p, q) is unique, and through the isomorphism of T² with the complex points of y² = x³ + ax + b (EllipticCurveEnvironments §3.10(a)), f ↦ p + q·y is a ℂ-linear bijection from Sects(1, d) onto the Riemann–Roch space L(d·O) of that curve over ℂ.

Route. (a) lead(mx)^d has no zero and has a multiplier of degree m²d in x (EllipticCurveEnvironments §2.6(a), (c)), so lower∘raise is the identity on functions of T², and raise∘lower is the identity on S(m²d, 0) because F and lead(m·)^d have the same multiplier of degree m²d, which moves P̃ to any lift (μ(ml, mx) = μ(l, x)^(m²), §2.6(a) there); the dimension of S(m²d, 0) is m²d for m²d ≥ 1 (EllipticCurveEnvironmentsPartII §1.4(c)). (b) raise(f·f′) = raise f·raise f′ and S(m²d, 0)·S(m²d′, 0) ⊆ S(m²(d + d′), 0) (EllipticCurveEnvironments §2.6(b)); raise 1 = lead(m·)^0 = 1 ∈ S(0, 0); for the pull-back, raise at level mn of P ↦ f(nP) is x ↦ raise f(nx), and x ↦ F(nx) lies in S(n²m²d, 0) for F ∈ S(m²d, 0) (§2.6(b) there). (c) |lead(z)|_w = green_w([z])·exp(N_w([z])) for every z ∈ ℝ²: for [z] ≠ 0, lead(z) = σ(z) and green_w([z]) = δ_w([z]), and this is the first law of EllipticCurveEnvironments §4.11(c); for [z] = 0, lead(z) = ε(z) = ±1 (§2.5 there), green_w(0) = 1 and N_w(0) = 0 (§4.11(d) there). N_w(mP) = m²N_w(P) (EllipticCurveEnvironmentsPartII §4.14(a)) and W_w(m²d, 0, x) = exp(m²d·N_w([x])) (§4.15(b) there), so |raise f(x)|_w = fee_w f([x])·W_w(m²d, 0, x). The other laws are those of |·|_w; the sum bound is LocalDifferentsThroughEmbeddings §4.10(b) after dividing by green_w(mP)^d > 0, and the ultrametric law holds at finite worlds. (d) For [u] ≠ 0, raise f(u) = f([u])·σ(u)^d, and m_(d,i)(u) = σ(u)^d·x([u])^(a(i))·y([u])^(b(i)) (EllipticCurveEnvironmentsPartII §1.6(a)). By the Weierstrass basis (§1.6(b) there), raise f ∈ S(d, 0) if and only if raise f = Σ_i c_i·m_(d,i) over the weights i of d; off the lattice this is f(P) = Σ_i c_i·x(P)^(a(i))·y(P)^(b(i)), and on ℤ² both sides have the multiplier of degree d, so the condition at l ∈ ℤ² is f(0) = Σ_i c_i·m_(d,i)(0) = (−1)^(b(d))·c_d (§1.6(a) there: m_(d,d)(0) = (−1)^(b(d)), m_(d,i)(0) = 0 for i < d, and d = 1 is no weight). The monomials x^(a(i))·y^(b(i)) over the weights of d are the xʲ with 2j ≤ d and the xʲ·y with 2j + 3 ≤ d, which by Tau Ceti `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` span L(d·O); an element p + q·y of the coordinate ring that vanishes at every affine complex point is 0, the points being Zariski dense, which gives uniqueness and injectivity; the dimensions agree, d for d ≥ 1 (2.1(a) and Tau Ceti `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`) and 1 for d = 0.

*Needs:* EllipticCurveEnvironments §§2.5, 2.6, 2.7 and 4.11; EllipticCurveEnvironmentsPartII §§1.4, 4.14 and 4.15; EllipticCurveTorsorPoints §2.3; LocalDifferentsThroughEmbeddings §4.10; and, for clause (d) only, EllipticCurveEnvironments §3.10, EllipticCurveEnvironmentsPartII §§1.1 and 1.6, Tau Ceti `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`.

Compare: with −log δ_w the elliptic Néron function of the divisor (0) (the Remark of EllipticCurveTorsorPoints §2.3), fee_w f(P) = |p(x(P)) + q(x(P))·y(P)|_w·δ_w(P)^d for f ∈ Sects(1, d) and P ≠ 0 is the norm, in the canonical metric of HeightsRationalPointsAndObstructions §§0.23–0.24, of the section of O(d·(0)) that p + q·y defines.

Locators: OAI26lib S/Basic.lean (raiseS, Sects, mem_Sects, lowerS, lowerS_raiseS, raiseS_lowerS, sectsEquiv, finrank_Sects, raiseS_mul, Sects.one, Sects.mul, Sects.pow, Sects.pull, feeS, feeS_pr, feeS_le_iff, feeS_eq_zero, feeS_mul, feeS_pow, feeS_pull, feeS_smul, feeS_sum, feeS_ultra). Clause (d) is written here.

*Status:* T1; (d) argued here.

**Checks.**

- *Degree 0.* Sects(m, 0) is the constants, since raise f = f([·]) must lie in S(0, 0), the constants (EllipticCurveEnvironments §2.7(b)); its dimension is 1 although m²·0 = 0, so the dimension formula needs m²d > 0.
- *Level 1, degree 1.* Sects(1, 1) = ℂ·σ_E, with σ_E the function equal to 0 at 0 and to 1 elsewhere: S(1, 0) = ℂ·σ (EllipticCurveEnvironments §2.7(b)), and lower σ(P) = σ(P̃)/lead(P̃) is 1 off 0 and 0 at 0. By (d), d = 1 has the single weight 0, so p is constant, q = 0 and f(0) = 0.
- *The value at the origin is the leading coefficient.* Sects(1, 2) is spanned by σ_E² and x_E (1 at 0, x(P) elsewhere) and has dimension 2. The function equal to x(P) off 0 and to 0 at 0, the value Mathlib's ℘ gives at the lattice, is not in Sects(1, 2): it would be c₀·σ_E² + c₂·x_E off 0, forcing c₀ = 0 and c₂ = 1, and then its value at 0 would be 1.
- *The weight form at the origin.* For f ∈ Sects(m, d), fee_w f(0) = |f(0)|_w, and |raise f(0)|_w/W_w(m²d, 0, 0) = |f(0)·lead(0)^d|_w/1 = |f(0)|_w, since lead(0) = 1 and W_w = 1 at torsion points.

### 2.2 Factorisation and prescribed zeros

(a) If f ∈ Sects(m, d) and f ≠ 0, then for each world w there are R_1, …, R_(m²d) ∈ T² (the family may depend on w) and c_w > 0 such that f(P) = 0 if and only if P is some R_i, and fee_w f(P) = c_w·∏_i δ_w(P − R_i) for every P. f has finitely many zeros.

(b) A *split section* with zeros R, an injective family R_1, …, R_(m²d) of points of T², is an f ∈ Sects(m, d) with f ≠ 0 and f(R_i) = 0 for every i; by (a) it vanishes nowhere else. Then at every world w some c_w > 0 has fee_w f(P) = c_w·∏_i δ_w(P − R_i) for every P; c·f is split with zeros R for c ≠ 0; if f is split with zeros R and with zeros R′, R′ is a reindexing of R; if g ∈ Sects(m, d) vanishes at every R_i and g(P) = f(P) ≠ 0 at some P, then g = f; and every g ∈ Sects(m, d) vanishing at every R_i is a multiple of f.

(c) For every family R_1, …, R_(m²d) of points of T² with R_1 + ⋯ + R_(m²d) = 0, some f ∈ Sects(m, d) with f ≠ 0 vanishes exactly at the R_i. If R is injective, f is split with zeros R, and if P is none of the R_i, f can be taken with f(P) = 1.

Route. (a) The factorisation of the weight, EllipticCurveEnvironmentsPartII §4.15(d), applied to raise f ∈ S(m²d, 0) with the weight form of 2.1(c): fee_w f([x]) = |raise f(x)|_w/W_w(m²d, 0, x) = c_w·∏_i δ_w([x] − R_i) with c_w > 0 as f ≠ 0; δ_w(Q) = 0 exactly when Q = 0. (b) The zeros are those of (a), so the family of (a) is R up to order at every world. Uniqueness: if g vanishes at every R_i, g(P) = f(P) ≠ 0 and g ≠ f, then g − f is a split section with zeros R that also vanishes at P, against (a) for g − f. Proportionality: if g ≠ 0, some P has g(P) ≠ 0, hence P is no R_i and f(P) ≠ 0; apply uniqueness to (g(P)/f(P))·f and g. (c) Put z_i = −R̃_i; Σ_i z_i = l ∈ ℤ². ψ_(z_i) ∈ S(1, z_i) vanishes exactly over [−z_i] = R_i (EllipticCurveEnvironments §2.6(c)), so F = φ(−l, ·)²·∏_i ψ_(z_i) lies in S(m²d, 0) (§2.6(b) there, φ(−l, ·)² ∈ S(0, −l)) and vanishes exactly over the R_i, φ having no zero (§1.3(b) there); lower F ∈ Sects(m, d) (2.1(a)) vanishes exactly at the R_i, lead having no zero. For m²d = 0 take f = 1. If P is no R_i, divide by the value at P.

*Needs:* §2.1; EllipticCurveEnvironments §§1.3, 2.5, 2.6 and 2.7; EllipticCurveEnvironmentsPartII §4.15.

Compare: Abel's theorem (EllipticFunctionsLiouvilleTheory §3.2): for the divisor Σ_i (R_i) − m²d·(0), its sufficiency proof matches lifted sums by a lattice shift and takes a quotient of products of Weierstrass sigma functions; here the phase corrects the sum and lowering divides by lead, which has no zero, also on G_m.

Locators: OAI26lib S/Split.lean (zero_of_factor, Sects.factor, Sects.factor_one, Sects.finite_zeros, SplitS with SplitS.factor, SplitS.eq_zero, SplitS.smul, SplitS.unique, SplitS.proportional, exists_of_sum, exists_split, exists_normalized).

*Status:* T1.

**Checks.**

- *Abel's condition is needed.* For m = d = 1 and R_1 = R ≠ 0, no nonzero f ∈ Sects(1, 1) = ℂ·σ_E vanishes exactly at R, each vanishing exactly at 0; for R_1 = 0, f = σ_E, with c_w = 1 in (a): fee_w σ_E(P) = δ_w(P − 0).
- *Two zeros.* For m = 1, d = 2 and R_1 = R, R_2 = −R with 2R ≠ 0, f = x_E − x(R)·σ_E² vanishes exactly at ±R (x(P) = x(R) if and only if P = ±R for P ≠ 0, and f(0) = 1), so it is split with zeros (R, −R); for P ∉ {R, −R, 0}, f/(x(P) − x(R)) is the section normalised at P.

### 2.3 Elementary sections

(a) σ_E (0 at 0, 1 elsewhere) lies in Sects(1, 1), is equivariant over every K ∈ Amb (LocalDifferentsThroughEmbeddingsPartIII §1.5(a), for P ↦ g·P), and fee_w σ_E = δ_w; σ_E^d ∈ Sects(1, d), with canonical value δ_w^d.

(b) x_E (1 at 0, x(P) elsewhere) lies in Sects(1, 2), is equivariant over every K ∈ Amb, has fee_w x_E ≤ s_w at every world, and fee_w x_E(P) = 1 at a finite world w whenever ρ_w(P) < 1.

(c) For even d and every K ∈ Amb some f ∈ Sects(1, d), equivariant over K, has fee_e f ≤ 1 at every pad e over a good prime, with fee_e f(P) = 1 there wherever δ_e(P) < 1; f = x_E^(d/2) does.

(d) *Paired translation.* For A ∈ T² and f, g ∈ Sects(1, d), the function pair(f, g)(P) = f(P + A)·g(P − A)·c(P, A)^d lies in Sects(1, 2d), and fee_w pair(f, g)(P)·green_w(A)^(2d) = fee_w f(P + A)·fee_w g(P − A) for every world w and point P (canonical values at level 1, degrees 2d and d). If f and g are equivariant over K and A ∈ E(K), pair(f, g) is equivariant over K.

Route. (a), (b) raise σ_E = σ ∈ S(1, 0) and raise x_E = X ∈ S(2, 0) (EllipticCurveEnvironments §2.6(c); EllipticCurveEnvironmentsPartII §1.1(b), (d)), since lead = σ off ℤ² and lead(l)² = ε(l)² = 1 on ℤ². Equivariance: g·P = 0 if and only if P = 0, and x(g·P) = g(x(P)) (EllipticCurveEnvironments §3.10(d)). With m = 1, fee_w σ_E = δ_w (Conventions), fee_w x_E(0) = 1 ≤ s_w, and for P ≠ 0, fee_w x_E(P) = δ_w(P)²·|x(P)|_w ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(e)); at a finite world with ρ_w(P) < 1 and P ≠ 0, δ_w(P) = ρ_w(P) and ρ_w(P)²·|x(P)|_w = 1 (§§4.14(c) and 2.7(b) there). (c) At a pad over a good prime, s_e = 1 and δ_e = ρ_e (EllipticCurveEnvironmentsPartII §4.14(b)–(c)); apply (b) and 2.1(c) for powers. (d) For a lift a of A, raise pair(f, g)(x) = raise f(x + a)·raise g(x − a)/lead(a)^(2d), by the chord at lifts (EllipticCurveTorsorPoints §2.3(b)); for F, G ∈ S(d, 0), x ↦ F(x + a)·φ(da, x) lies in S(d, da) and x ↦ G(x − a)·φ(−da, x) in S(d, −da) (EllipticCurveEnvironments §2.6(b)), so their product F(x + a)·G(x − a) lies in S(2d, 0). The identity of canonical values is the exact quasi-parallelogram law green_w(P + A)·green_w(P − A) = |c(P, A)|_w·green_w(P)²·green_w(A)² (EllipticCurveTorsorPoints §2.3(c)); equivariance is the transport g(c(P, A)) = c(g·P, g·A) (§2.3(b) there) with g·A = A for g fixing K (§2.2 there).

*Needs:* §2.1; EllipticCurveTorsorPoints §§2.2 and 2.3; EllipticCurveEnvironments §§2.6 and 3.10; EllipticCurveEnvironmentsPartII §§1.1, 2.7 and 4.14; LocalDifferentsThroughEmbeddingsPartIII §1.5.

Locators: OAI26lib S/Operations.lean (sigmaS, Sects_sigmaS, covariant_sigmaS, Sects_sigmaS_pow, feeS_sigmaS_pow, xS, Sects_xS, covariant_xS, feeS_xS, feeS_xS_unit, exists_xS_even, pairS, feeS_pairS, Sects.pairS, covariant_pairS).

*Status:* T1.

**Checks.**

- *Paired translation by 0.* For A = 0, c(P, 0) = 1 (the Check of EllipticCurveTorsorPoints §2.3) and green_w(0) = 1, so pair(f, g) = f·g and the identity of (d) is the product law of 2.1(c).
- *The bound of (b) is attained at the origin only up to the slack.* fee_w x_E(0) = 1, while at an archimedean world fee_w x_E(P) = δ_w(P)²·|x(P)|_w, which lies in [1/s_w, s_w] for P ≠ 0 with |x(P)|_w ≥ 1 (EllipticCurveEnvironmentsPartII §4.14(c)); at a pad over a good prime with |x(P)|_e = p², fee_e x_E(P) = 1 (Conventions).

### 2.4 Balance, the distribution relation and the total height of zeros

Let f be a split section with zeros R_1, …, R_(m²d) (2.2(b)), equivariant over alg (LocalDifferentsThroughEmbeddingsPartIII §1.5(a), for P ↦ g·P); the R_i are then algebraic.

(a) *Balance.* There is a field-finite C with asum C = Σ_i height(R_i) and fee_w f(P) = exp(C(w))·∏_i δ_w(P − R_i) for every world w and every P.

(b) *Distribution relation.* For k ≥ 1 there is a field-finite D with asum D = 0 and δ_w(kP) = exp(D(w))·∏_(t∈G_k) δ_w(P − t) for every world w and every P.

(c) *The total height of the zeros* (headline). If B is field-finite and fee_w f(P) ≤ exp B(w) for every world w and every P, then Σ_i height(R_i) ≤ asum B.

(d) If f is equivariant over a number field K, fee_w f ≤ 1 at every finite world and fee_w f ≤ e^H at every archimedean world, then Σ_i height(R_i) ≤ H.

Route.
- *Algebraic zeros.* For g fixing alg, f(g·R_i) = g(f(R_i)) = 0, so g permutes the finitely many zeros (2.2(a)), and each R_i has a finite orbit under the automorphisms fixing alg, hence is algebraic (EllipticCurveTorsorPoints §2.2(b)).
- (a) Choose a torsion point Q that is not a zero (G_n has n² points and f has finitely many zeros); Q is algebraic (EllipticCurveTorsorPoints §2.2(c)), so g·Q = Q for g fixing alg and g(f(Q)) = f(Q): f(Q) ∈ alg (LocalDifferentsThroughEmbeddings §1.1(d)), and f(Q) ≠ 0. Put C(w) = log|f(Q)|_w + d·log green_w(mQ) − Σ_i log green_w(Q − R_i). By 2.2(b) at P = Q (where δ_w(Q − R_i) = green_w(Q − R_i)), exp C(w) is the constant c_w, which gives the identity. C is field-finite (LocalDifferentsThroughEmbeddings §4.12(c) for log|f(Q)|_w, EllipticCurveTorsorPoints §2.4(a) for log green at algebraic points), and asum C = 0 − d·height(mQ) + Σ_i height(Q − R_i) = Σ_i height(R_i), by the product formula for f(Q) (LocalDifferentsThroughEmbeddings §4.12(c)), height(mQ) = 0 and height(Q − R_i) = height(R_i) (EllipticCurveTorsorPoints §2.4(b): height vanishes on torsion, is unchanged by torsion translation and is even).
- (b) P ↦ σ_E(kP) lies in Sects(k, 1) (2.1(b), 2.3(a)), is equivariant over every K, and is split with zeros G_k, an injective family of k² points; its canonical value at level k and degree 1 is fee_w σ_E(kP) = δ_w(kP) (2.1(c), 2.3(a)). Apply (a): D = C, and asum D = Σ_(t∈G_k) height(t) = 0.
- (c) Put L(w) = 2·log s_w + winf(log(#ι + 1))(w), with ι the index set of the zeros (#ι = m²d), so exp L(w) = s_w²·loss_w(#ι + 1); L is field-finite (EllipticCurveTorsorPoints §2.4(a) for log s_w). Fix k ≥ 1 and D as in (b). At each world w, the packing statement of EllipticCurveEnvironmentsPartIII §1.2(d) gives a point X with δ_w(X − kR_i) ≥ exp(−L(w)) for every i; choose P with kP = X (T² is divisible). By (b) at P − R_i, ∏_(t∈G_k) δ_w(P − t − R_i) = exp(−D(w))·δ_w(X − kR_i) ≥ exp(−(L(w) + D(w))). The hypothesis at the k² points P − t, multiplied, with (a): k²·C(w) + Σ_i Σ_t log δ_w(P − t − R_i) ≤ k²·B(w), so k²·C(w) ≤ k²·B(w) + #ι·(L(w) + D(w)). asum is monotone and linear on field-finite functions (LocalDifferentsThroughEmbeddings §4.12(b)): k²·Σ_i height(R_i) ≤ k²·asum B + #ι·asum L. Divide by k² and let k → ∞.
- (d) Apply (c) to B = winf H, field-finite with asum B = H (LocalDifferentsThroughEmbeddings §4.12(c)); equivariance over K gives equivariance over alg ⊇ K.

*Needs:* §§2.1, 2.2 and 2.3; EllipticCurveEnvironments §1.1; EllipticCurveEnvironmentsPartIII §1.2; EllipticCurveTorsorPoints §§2.2, 2.3 and 2.4; LocalDifferentsThroughEmbeddings §§1.1 and 4.12; LocalDifferentsThroughEmbeddingsPartIII §1.5; and, for the Check at a good prime only, EllipticCurveEnvironmentsPartIII §1.1.

Compare: the general forms are the two sections this roadmap adds to HeightsRationalPointsAndObstructions, at the ends of its Layer 0 and its Layer 5 (Exact supplier contracts, below): the translation law of Néron functions on an abelian variety over a number field with, on an elliptic curve, the translate form of the metric of a section of O(N·(0)) and the distribution relation, which record (a) and (b) for Néron functions; and the bound of the height of the divisor of a section of an ample line bundle with a semipositive adelic metric by its sup norms, whose case of an elliptic curve is (c) for Néron functions. The routes above do not use them.

Remark. The manuscript states, in the bound after its Definition 2.10 (OAI26TSF, p. 22), for a cycle cut out by a section, an upper bound of its height by the logarithms of the sup norms of the section, through the divisor formula; (c) is that bound for one section on an elliptic curve, likewise without an error term, proved by the distribution relation.

Locators: OAI26lib S/Balance.lean (Covariant.mem_of_defined, Sects.algebraic_zero, exists_tors_avoiding, SplitS.algebraic, SplitS.balance, split_sigmaS, delta_distribution); S/Height.lean (SplitS.sum_height_le, SplitS.sum_height_le_arch).

*Status:* T1.

**Checks.**

- *k = 1.* G₁ = {0}, so (b) reads δ_w(P) = exp(D(w))·δ_w(P), and D = 0.
- *A good prime.* At a pad over a good prime p ≠ 2, k = 2 and P ≠ 0 with ρ(P) < 1, both sides of (b) equal ρ(P) (Conventions), so D vanishes there; D is concentrated at the archimedean worlds and the pads over the primes that are not good.
- *A section with two zeros.* Let c ∈ ℚ with c³ + ac + b ≠ 0 and R ≠ 0 a point with x(R) = c, so y(R) ≠ 0 and 2R ≠ 0. f = x_E − c·σ_E² is split with zeros (R, −R) (2.2, Checks) and equivariant over ℚ. For P ≠ 0, fee_w f(P) = |x(P) − c|_w·δ_w(P)² ≤ loss_w(2)·max(s_w, |c|_w·s_w²) ≤ loss_w(2)·s_w²·max(1, |c|_w), by δ_w(P)²·|x(P)|_w ≤ s_w and δ_w ≤ s_w (EllipticCurveEnvironmentsPartII §4.14(c), (e)); at P = 0 it is 1. So B(w) = log loss_w(2) + 2·log s_w + log max(1, |c|_w) works, with asum B = log 2 + 2(1 + N)·log max(2, C_geo) + ht(c), where N is the number of primes that are not good (log s_w is log max(2, C_geo) at archimedean worlds and over those primes, 0 elsewhere) and ht(c) is the absolute logarithmic height of c. (c) gives 2·height(R) ≤ log 2 + 2(1 + N)·log max(2, C_geo) + ht(c): half the height of x(R) up to a constant of E, the shape of the comparison between the canonical height for (0) and the height of the x-coordinate.

### 2.5 Eigen-sections and Weierstrass monomials

Let m ≥ 1.

(a) For t ∈ G_m, the *eigen-section* eig_t is the lowering at level m and degree 1 of x ↦ ψ_(mx)(t̃)/lead(t̃) (label mx, argument t̃): eig_t([x]) = σ(mx + t̃)·φ(mx, t̃)/(lead(t̃)·lead(mx)). Then eig_t ∈ Sects(m, 1); eig_t(P) = 0 if and only if t + mP = 0; and eig_t(P + s) = χ_m(t, s)·eig_t(P) for s ∈ G_m.

(b) If g ∈ AutC and g·t = s, then g(eig_t(P)) = eig_s(g·P) for every P.

(c) The eig_t, t ∈ G_m, are linearly independent and span Sects(m, 1); Sects(m, 1) is stable under translation by G_m.

(d) fee_w eig_t(P) = δ_w(mP + t)/green_w(t); |m|_w ≤ loss_w(m²)·s_w·green_w(t); and fee_w(m·eig_t) ≤ loss_w(m²)·s_w².

(e) For a weight i of m²d, the lowered Weierstrass monomial mon_i is the lowering at level m and degree d of m_(m²d,i). The mon_i lie in Sects(m, d), are equivariant over every K ∈ Amb (LocalDifferentsThroughEmbeddingsPartIII §1.5(a)), span Sects(m, d) and have fee_w mon_i ≤ s_w^(2m²d); the conjugates conj_g f (for P ↦ g·P) of every f ∈ Sects(m, d) lie in Sects(m, d).

(f) There is C ≥ 0 such that for every d the f ∈ Sects(1, d) equivariant over ℚ with fee_w f ≤ 1 at every finite world and fee_w f ≤ e^(Cd) at every archimedean world span Sects(1, d); C = 2·log(a_E·max(2, C_geo)) works.

Route.
- (a) x ↦ ψ_(t̃)(mx) lies in S(m², m·t̃) with m·t̃ ∈ ℤ², so its product with φ(−m·t̃, x)² lies in S(m², 0) (EllipticCurveEnvironments §2.6(b)); φ being an alternating bicharacter, that product is ψ_(t̃)(mx)·φ(mx, t̃)² = ψ_(mx)(t̃) (§2.6(c) there), and lower (2.1(a)) gives eig_t ∈ Sects(m, 1). Zeros: ψ_z(x) = 0 if and only if [x] + [z] = 0 (§2.6(c) there). Translation: for a lift s̃ of s, l = m·s̃ ∈ ℤ², ψ_(l+mx)(t̃) = μ(l, mx)·ψ_(mx)(t̃)·φ(l, t̃)² and lead(l + mx) = μ(l, mx)·lead(mx) (§2.6(c) there), so eig_t(P + s) = φ(s̃, t̃)^(2m)·eig_t(P) = χ_m(t, s)·eig_t(P) (§1.3(c) there).
- (b) Let u, u′ be lifts of P and g·P, so x = (u, u′), z = (t̃, s̃) and mx + z are matched pairs (EllipticCurveEnvironmentsPartII §3.11(a)). With the transport ratio r, g(σ(mu + t̃)) = r(mx + z)·σ(mu′ + s̃), g(lead(t̃)) = r(z)·lead(s̃) and g(lead(mu)) = r(mx)·lead(mu′), so g(eig_t(P)) = Ω_g(mx, z)·g(φ(mu, t̃))·σ(mu′ + s̃)/(lead(s̃)·lead(mu′)) with Ω_g(mx, z) = r(mx + z)/(r(mx)·r(z)) (§3.11(c) there). Ω_g is a bicharacter and P(mz) = 0, so Ω_g(mx, z) = Ω_g(x, mz) = g(φ(m·t̃, u))/φ(m·s̃, u′) (period law, §3.11(b) there); as φ(m·t̃, u)·φ(mu, t̃) = 1, Ω_g(mx, z)·g(φ(mu, t̃)) = 1/φ(m·s̃, u′) = φ(mu′, s̃). Hence g(eig_t(P)) = ψ_(mu′)(s̃)/(lead(s̃)·lead(mu′)) = eig_s(g·P).
- (c) By (a) the eig_t are eigenvectors of translation by G_m with distinct characters χ_m(t, ·), the pairing being perfect (EllipticCurveEnvironments §1.3(c)), hence independent; there are m² of them in a space of dimension m² (2.1(a)).
- (d) First: by 2.1(c), fee_w eig_t([x]) = |ψ_(mx)(t̃)|_w/(|lead(t̃)|_w·W_w(m², 0, x)); |ψ_(mx)(t̃)|_w = δ_w(mP + t)·exp(N_w(mP + t)) (EllipticCurveEnvironmentsPartII §4.14(d)), N_w(mP + t) = N_w(mP) = log W_w(m², 0, x) (§§4.14(a) and 4.15(b) there), and |lead(t̃)|_w = green_w(t): for t ≠ 0 by the first law of EllipticCurveEnvironments §4.11(c), N_w vanishing on torsion (EllipticCurveEnvironmentsPartII §4.14(a)), and lead(0) = 1 = green_w(0). Second: if t = 0, |m|_w ≤ loss_w(m²) (LocalDifferentsThroughEmbeddings §4.10(a)) and 1 ≤ s_w. If t ≠ 0, ρ_w(t) ≤ s_w·δ_w(t) (EllipticCurveEnvironmentsPartII §4.14(c)); at an archimedean world m·ρ_w(t) ≥ 1 (EllipticCurveEnvironmentsPartIII §1.1(g)), so m ≤ m²·ρ_w(t) ≤ m²·s_w·δ_w(t); at a finite world ρ_w(t) ≥ |m|_w, since otherwise ρ_w(t)⁴ ≤ ρ_w(t) < |m|_w and EllipticCurveEnvironmentsPartIII §1.1(d) gives 0 = ρ_w(mt) = |m|_w·ρ_w(t), so t = 0. Third: multiply, with δ_w ≤ s_w.
- (e) For a matched pair (u, u′), g(m_(m²d,i)(u)) = r(u)^(m²d)·m_(m²d,i)(u′) (EllipticCurveEnvironmentsPartIII §2.8), and g(lead(mu)) = r(mu)·lead(mu′) with r(mu) = r(u)^(m²) (EllipticCurveEnvironmentsPartII §3.11(a), (c)); so g(mon_i(P)) = g(m_(m²d,i)(u))/g(lead(mu))^d = mon_i(g·P), the factors r(u)^(m²d) cancelling: mon_i is equivariant over ℚ, hence over every K. Span: the m_(m²d,i) are a basis of S(m²d, 0) (EllipticCurveEnvironmentsPartII §1.6(b)) and raise is a bijection (2.1(a)). Conjugates: expand f in the mon_i and use LocalDifferentsThroughEmbeddingsPartIII §1.5(a) (conj_g of a finite sum, conj_g(c·mon_i) = g(c)·mon_i). Bound: by 2.1(c), fee_w mon_i([u]) = |m_(m²d,i)(u)|_w/W_w(m²d, 0, u) ≤ s_w^(2m²d) (EllipticCurveEnvironmentsPartIII §1.4(b)).
- (f) m = 1 in (e) and a_E^(2d)·mon_i: fee ≤ (|a_E|_w·s_w)^(2d) ≤ 1 at finite worlds (EllipticCurveTorsorPoints §2.5(a)); at archimedean ones s_w ≤ max(2, C_geo) (EllipticCurveEnvironmentsPartII §4.14(b)), so fee ≤ (a_E·max(2, C_geo))^(2d) = e^(Cd).

*Needs:* §§2.1 and 2.2; EllipticCurveEnvironments §§1.3, 2.5, 2.6, 3.10 and 4.11; EllipticCurveEnvironmentsPartII §§1.6, 3.11, 4.14 and 4.15; EllipticCurveEnvironmentsPartIII §§1.1, 1.4 and 2.8; EllipticCurveTorsorPoints §§2.3 and 2.5; LocalDifferentsThroughEmbeddings §4.10; LocalDifferentsThroughEmbeddingsPartIII §1.5.

Locators: OAI26lib S/Eigen.lean (eigCover, eigS, eigCover_sec, Sects_eigS, eigS_pr, eigS_zero, eigS_add, map_psi_lead, map_eigS, eigS_independent, span_eigS, Sects.add_grid, feeS_eigS, green_grid_bound, feeS_eigS_bound); S/Monomials.lean (monS, Sects_monS, covariant_monS, feeS_monS, Sects.expansion, Sects.conj, span_monS, cheap_span_Sects). The collection's EC/CoeffField.lean has the transport of monomial sections that EllipticCurveEnvironmentsPartIII §2.8 states.

*Status:* T1.

**Checks.**

- *Level 1.* G₁ = {0} and eig_0([x]) = σ(x)·φ(x, 0)/(lead(0)·lead(x)) = σ(x)/lead(x), which is 1 off ℤ² and 0 on it: eig_0 = σ_E, and (d) gives fee_w σ_E = δ_w(P)/green_w(0) = δ_w, as 2.3(a) says.
- *Level 2.* The four eig_t, t ∈ G₂, span Sects(2, 1) of dimension 4; eig_0 vanishes exactly on G₂ (the P with 2P = 0), four points, as m²d = 4 asks; the characters χ₂(t, ·) take the values ±1 and are distinct for distinct t.
- *Degree 0 in (f).* Sects(1, 0) is the constants, and the constant 1 is equivariant over ℚ with canonical value 1 ≤ e^(C·0) everywhere.

### 2.6 Avoidance, the pencil and products

(a) If P ∉ s, s ⊆ T² finite and #s + 2 ≤ m²d, some f ∈ Sects(m, d) has f(P) ≠ 0 and vanishes on s. If 2 ≤ m²d, every P has such an f with s empty, and every subset spanning Sects(m, d) has a member not vanishing at P.

(b) If P ∉ s, s finite, 2 ≤ m²d and #s + 4 ≤ 2m²d, there are f, g ∈ Sects(m, d) with f(P)·g(P) = 1 and f·g = 0 on s.

(c) *The pencil.* If V is a subspace of Sects(m, d) containing, for every P, an element not vanishing at P, 0 < m²d and d < n, then the products f·g (f ∈ V, g ∈ Sects(m, n)) span Sects(m, d + n).

(d) If S spans Sects(m, d), 2 ≤ m²d, the points P_i (i ∈ ι) are distinct and #ι + 3 ≤ 2m²d, then the vectors (f(P_i)·g(P_i))_(i∈ι), for f, g ∈ S, span ℂ^ι.

Route. (a) 2.2(c) with zeros: the points of s, further copies of a point X ≠ P, a point A and −Y − A, where Y is the sum of the others (so the sum is 0), with A chosen so that A ≠ P and −Y − A ≠ P; there are m²d − #s ≥ 2 places for X, A and −Y − A. For a spanning set: evaluation at P is a linear form, nonzero on Sects(m, d) by the case s empty, so nonzero at some member of the set. (b) Split s into two parts of at most m²d − 2 points, apply (a) to each and divide by the values at P. (c) Choose f ∈ V with f ≠ 0 (V ≠ 0 by the hypothesis); for each of its finitely many zeros (2.2(a)) evaluation there is nonzero on V, so some g ∈ V vanishes at none of them (Mathlib `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists`); raise f and raise g have no common zero, and the pencil trick (EllipticCurveEnvironmentsPartII §1.5, with degrees m²d < m²n and labels 0) gives raise f·S(m²n, 0) + raise g·S(m²n, 0) = S(m²(d + n), 0); lower. (d) For each i, (b) with s = {P_j : j ≠ i}, where #ι − 1 + 4 ≤ 2m²d, gives f, g with f·g equal to 1 at P_i and 0 at the other P_j; expand f and g in S.

*Needs:* §§2.1 and 2.2; EllipticCurveEnvironmentsPartII §1.5; Mathlib `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists`.

Locators: OAI26lib S/Pencil.lean (avoid, free, avoid_two, pencil_pair, pencil, pencil_span, free_of_span); S/Eval.lean (eval_pairs_span).

*Status:* T1.

**Checks.**

- *The count in (a) is sharp.* For m = 1, d = 2, s = {Q} with 2Q ≠ 0 and P = −Q, #s + 2 = 3 > 2, and indeed every f = c₀·σ_E² + c₂·x_E ∈ Sects(1, 2) has f(Q) = f(−Q), x being even, so none vanishes at Q but not at P.
- *The pencil needs d < n.* V = Sects(1, 2) has no base point (σ_E² ≠ 0 off 0 and x_E(0) = 1). For n = 2 the products span only σ_E⁴, σ_E²·x_E and x_E², of dimension 3 < 4 = dim Sects(1, 4): by 2.1(d) the product of two elements of Sects(1, 2) corresponds to a polynomial in x alone, and the lowering of σ·Y, which corresponds to y, is missing. For n = 3 > 2, (c) gives all of Sects(1, 5).

### 2.7 Roots near approximate roots

Let w be a finite world.

(a) If ρ_w(Q) < ρ_w(P), then δ_w(P)² = δ_w(P + Q)·δ_w(P − Q). If ρ_w(Q) ≤ ρ_w(P) and ρ_w(Q) < 1, then δ_w(P + Q) ≤ δ_w(P).

(b) Let f ∈ Sects(m, d), f ≠ 0. If ρ_w(Q − P) < 1 and fee_w f(P) < fee_w f(Q), f has a zero R with ρ_w(R − P) < ρ_w(Q − P).

(c) Let f ∈ Sects(m, d), f ≠ 0, and R_i (i ∈ ι, #ι = m²d, ι nonempty) points with ρ_w(R_i − R_j) ≥ r for i ≠ j, where r < 1, and suppose that for each i some probe P has ρ_w(P − R_i) ≤ r and fee_w f(R_i) < fee_w f(P). Then f is split with zeros S_i satisfying ρ_w(S_i − R_i) < r, and S_i is the only zero X with ρ_w(X − R_i) < r.

Route. Write δ, ρ, |·| for δ_w, ρ_w, |·|_w. (a) First identity: trivial for Q = 0. Otherwise P ≠ 0, and for P, Q ≠ 0, δ(P + Q)·δ(P − Q) = δ(P)²·δ(Q)²·|x(P) − x(Q)| (EllipticCurveEnvironmentsPartII §4.14(d)). As ρ(Q) < ρ(P) ≤ 1, δ(Q) = ρ(Q) (§4.14(c) there) and |x(Q)| = ρ(Q)⁻² > |x(P)| (§2.7(b) there: |x(P)| ≤ 1 if ρ(P) = 1, = ρ(P)⁻² otherwise), so |x(P) − x(Q)| = |x(Q)| and δ(Q)²·|x(P) − x(Q)| = 1. Second: let M be the supremum of δ(P + X) over the X with ρ(X) < ρ(P), finite as δ ≤ s_w (§4.14(c) there). For such X, ρ(P + X) = ρ(P) and ρ(2X) ≤ ρ(X) (ultrametric law, §2.7(b) there), so the first identity at the point P + X with Q = X gives δ(P + X)² = δ(P + 2X)·δ(P) ≤ M·δ(P). Hence M² ≤ M·δ(P), so M ≤ δ(P), and δ(P + Q) ≤ M when ρ(Q) < ρ(P). If ρ(Q) = ρ(P) < 1, then δ = ρ at P and at P + Q (ρ(P + Q) ≤ ρ(P) < 1), and ρ(P + Q) ≤ ρ(P). (b) Otherwise every zero R_i has ρ(Q − P) ≤ ρ(P − R_i), so δ(Q − R_i) ≤ δ(P − R_i) by (a) (at the point P − R_i, moved by Q − P), and 2.2(a) gives fee_w f(Q) ≤ fee_w f(P). (c) (b) at each R_i, with P = R_i and Q its probe, gives a zero S_i with ρ(S_i − R_i) < ρ(Q − R_i) ≤ r; the separation and the ultrametric law make the S_i distinct and unique within r; there are m²d of them, so they are all the zeros (2.2(a)).

*Needs:* §2.2; EllipticCurveEnvironmentsPartII §§2.7 and 4.14.

Locators: OAI26lib S/Perturb.lean (delta_mid, delta_add_lt, delta_add_le, ne_of_probe, Sects.root_near, Sects.split_near; probe_of_approx is not restated).

*Status:* T1.

**Checks.**

- *Strictness in the first identity.* For Q = P ≠ 0 with ρ(P) < 1, ρ(Q) < ρ(P) fails and so does the identity: δ(P)² > 0 while δ(2P)·δ(0) = 0.
- *Units at a good prime.* At a pad over a good prime, with ρ(Q) < 1 = ρ(P): δ = ρ ≤ 1 there, and δ(P + Q)·δ(P − Q) = δ(P)² = 1 forces δ(P ± Q) = 1, consistently with the second inequality.

### 2.8 Twisted sections and descent by traces

Let T be a twist of E.

(a) If T is killed by m, then m·twist_g(P) = g·(mP) for every g ∈ AutC and every P, and Sects(m, 1) is stable under the twisted conjugation f ↦ (P ↦ g(f(twist_(g⁻¹)P))).

(b) If twist_g(0) = 0 for every g fixing K ∈ Amb, equivariance over K for P ↦ g·P (LocalDifferentsThroughEmbeddingsPartIII §1.5(a)) is equivalent to equivariance over K for the twisted action. Twist-equivariance over ℚ implies equivariance over alg for P ↦ g·P, and f(P) ∈ K when f is twist-equivariant over ℚ and P is T-defined over K. Let T be killed by m, canonical values taken in Sects(m, 1): for every f : T² → ℂ, g ∈ AutC and world w, the canonical value at w of the twisted conjugate P ↦ g(f(twist_(g⁻¹)P)) at twist_g P equals the canonical value of f at P at the world w·g. If moreover f is twist-equivariant over ℚ and |g(z)|_(w′) = |z|_w for every z ∈ ℂ, then fee_(w′) f(twist_g P) = fee_w f(P).

(c) *Traces.* For f twist-equivariant over a number field K and x ∈ K, the trace tr_x f is that of LocalDifferentsThroughEmbeddingsPartIII §1.5(d) with F = ℚ and act = twist; it is twist-equivariant over ℚ, the twisted action being an action of AutC (EllipticCurveTorsorPoints §3.6).

(d) *Descent.* By LocalDifferentsThroughEmbeddingsPartIII §1.5(e), to put such an f in a ℂ-subspace V of functions T² → ℂ it suffices to put tr_x f in V for every x in a subset U of K spanning K over ℚ.

Route. (a) coc(g) ∈ G_m for T killed by m (EllipticCurveTorsorPoints §3.6), so m·twist_g(P) = g·(mP) + m·coc(g) = g·(mP). The twisted conjugate of f is P ↦ g(f(g⁻¹·P + coc(g⁻¹))), the conjugate for P ↦ g·P of the translate of f by coc(g⁻¹) ∈ G_m; that translate lies in Sects(m, 1) (2.5(c)), and so does its conjugate (2.5(e)). (b) twist_g = g· for g fixing K, since coc(g) = twist_g(0) = 0; for g fixing alg, coc(g) = 0 because 0 is T-defined over alg (EllipticCurveTorsorPoints §3.6(b)); for g fixing K and P T-defined over K, f(P) = f(twist_g P) = g(f(P)), so f(P) ∈ K (LocalDifferentsThroughEmbeddings §1.1(d)). The identities of canonical values: m·twist_g(P) = g·(mP) by (a); |g(z)|_w is |z| at w·g; and green at w·g of mP is green_w(g·(mP)) (EllipticCurveTorsorPoints §2.3(e)), with 2.1(c). For the last clause, f(twist_g P) = g(f(P)) and green_(w′)(g·(mP)) = green_w(mP), by EllipticCurveTorsorPoints §2.3(e) with K = ℂ, as |g(z)|_(w′) = |z|_w for every z ∈ ℂ. (c), (d) The cited statements, for the twisted action.

*Needs:* LocalDifferentsThroughEmbeddingsPartIII §1.5; §§2.1 and 2.5; EllipticCurveTorsorPoints §§2.3 and 3.6; LocalDifferentsThroughEmbeddings §1.1.

Locators: OAI26lib S/Twist.lean (Twist.Killed.nsmul_twist, Sects.conj_twist, covariant_untwist, Covariant.untwist, Covariant.mem_twist, feeS_conj_twist, Covariant.fee_twist); S/Descent.lean (archLift, traceFn, Covariant.conj_eq, Covariant.trace, Covariant.of_trace_mem), whose statements (c) and (d) cite at their owner.

*Status:* T1.

**Checks.**

- *The trivial twist.* For coc = 0 the twisted action is P ↦ g·P, (b)'s equivalence is a tautology, and its identity of canonical values is the transport of green of EllipticCurveTorsorPoints §2.3(e) applied to mP.
- *A twist killed by 2.* If coc takes values in G₂ and coc(g) ≠ 0, the twisted action moves 0 to coc(g), and twist_g(P) − g·P = coc(g) is killed by 2: 2·twist_g(P) = g·(2P), as (a) says for m = 2.

### 2.9 Small spanning sections over a split field

(a) For a twist T, m ≥ 1 and H ∈ ℝ, a *small section* is an f ∈ Sects(m, 1) that is twist-equivariant over ℚ (LocalDifferentsThroughEmbeddingsPartIII §1.5(a)) with fee_w f(P) ≤ exp(winf H(w)) for every world w and every P: fee ≤ 1 at finite worlds and ≤ e^H at archimedean ones. SmallSpan(T, m, H) says that the small sections span Sects(m, 1).

(b) The constant is C = 1 + 2·log a_E + 2·log max(2, C_geo).

(c) *Small spanning sections* (headline). There is C such that for every twist T and every m ≥ 1 with T killed by m, every number field K ∈ Amb with twist_g(0) = 0 for every g fixing K and G_m ⊆ E(K), and every H ≥ log[K : ℚ] + adelicCost K + C + 2·log m, SmallSpan(T, m, H) holds; the C of (b) works.

Route. The a_E²·m·eig_t (t ∈ G_m) span Sects(m, 1) (2.5(c)) and are equivariant over K for P ↦ g·P (2.5(b), each t being defined over K), hence twist-equivariant over K (2.8(b)). By 2.5(d), their canonical values are at most |a_E|_w²·s_w² ≤ 1 at finite worlds (EllipticCurveTorsorPoints §2.5(a)) and at most a_E²·m²·max(2, C_geo)² = exp(C − 1 + 2·log m) at archimedean ones (EllipticCurveEnvironmentsPartII §4.14(b)). Take U, the algebraic integers y ∈ K with |σ(y)| ≤ exp(adelicCost K + 1) for every σ ∈ Arch K, which span K over ℚ (LocalDifferentsThroughEmbeddingsPartIII §1.2(b), whose route passes through the instance of the class of place data). For x ∈ U, the trace tr_x of each of these sections is a sum of n = [K : ℚ] terms σ(x)·conj_(σ̂) f; at finite worlds each term has canonical value at most 1 (σ(x) is integral and the twisted conjugate keeps the bound, 2.8(b)) and the ultrametric law applies; at archimedean ones each term is at most e^(adelicCost K + 1)·exp(C − 1 + 2·log m) and loss_w(n) = n (LocalDifferentsThroughEmbeddings §4.10(b)), so the trace has canonical value at most exp(log n + adelicCost K + C + 2·log m) ≤ e^H. The traces are small (2.8(a), (c)), and 2.8(d) puts each of the spanning sections in their span.

*Needs:* LocalDifferentsThroughEmbeddingsPartIII §§1.2 and 1.5; §§2.5 and 2.8; EllipticCurveTorsorPoints §2.5; EllipticCurveEnvironmentsPartII §4.14; LocalDifferentsThroughEmbeddings §§3.8, 4.10 and 4.12.

Remark. The manuscript's Lemma 2.16, "Spanning by sections of small height" (OAI26TSF §2.6, p. 34), states that a lattice of sections contains vectors of log house O(lH*) spanning the space of sections, through Minkowski's theorem and addition laws; (c) has an explicit constant and is proved through eigen-sections and traces.

Locators: OAI26lib S/Small.lean (SmallS, SmallSpan, SmallS.fin, SmallS.arch, mem_span_smallS_of_trace, smallSpan_of_split_field).

*Status:* T1. Its route uses the instance of the class of place data (Conventions), through LocalDifferentsThroughEmbeddingsPartIII §1.2(b); the collection proves that instance by a closed term and LocalDifferentsThroughEmbeddings §3.8(g) proves it; of the class the route uses the approximation statement alone.

**Checks.**

- *The rationals and level 1.* For m = 1, K = ℚ and the trivial twist, the hypotheses hold (G₁ = {0} ⊆ E(ℚ), coc = 0) and adelicCost ℚ = 100(1 + 0)² + 0 = 100, so SmallSpan(T, 1, H) holds for H ≥ 100 + C; Sects(1, 1) = ℂ·σ_E, and a_E²·σ_E is small for such H: its canonical value is a_E²·δ_w, at most (|a_E|_w·s_w)² ≤ 1 at finite worlds and a_E²·max(2, C_geo) ≤ e^C at archimedean ones.
- *The cost of the eigen-sections.* With m = 3 and t ≠ 0 at an archimedean world, 2.5(d) bounds fee_w(3·eig_t) by 9·s_w², and the route's exp(C − 1 + 2·log 3) = 9·a_E²·max(2, C_geo)² dominates it.

### 2.10 Relative span and the root discriminant from sections

Let K ∈ Amb be a number field, T a twist of E and X an algebraic point, with orbit O = O(K, X) and field F = T.field(K, X) for the twisted action (EllipticCurveTorsorPoints §3.7).

(a) *Relative span.* If the restrictions to O of the functions of a set S of functions T² → ℂ span the functions O → ℂ, f(twist_g X) = g(f(X)) for every f ∈ S and every g fixing K, and U ⊆ K spans K over ℚ, then the products f(X)·x (f ∈ S, x ∈ U) lie in F and span F over ℚ. This is SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a) for the twisted action of T, an action of AutC = Aut(ℂ/ℚ) for which X is smooth (EllipticCurveTorsorPoints §3.6(b)).

(b) *The root discriminant from sections* (headline). Assume that F is a number field, φ : T² → T² is injective with φ(X) algebraic, S spans Sects(m, d), 3 ≤ m²d, #O ≤ m²d, f(φ(twist_g X)) = g(f(φ(X))) for every f ∈ S and every g fixing K, and fee_w f(φ(X)) ≤ exp(winf H(w)) for every f ∈ S and every world w. Then rdLog F ≤ 2(2(H + m²d·height(φ(X))) + adelicCost K + 1 + log[F : ℚ]).

Route. (a) The cited statement with F = ℚ in its notation, the action being the twisted action and the point X. (b) The products f·g (f, g ∈ S) restricted to φ(O) span the functions φ(O) → ℂ by 2.6(d), as #O + 3 ≤ 2m²d, and φ is injective, so the functions P ↦ (f·g)(φ(P)) restricted to O span the functions O → ℂ; they satisfy the equivariance at X. Put B(w) = winf H(w) − d·log green_w(mφ(X)), field-finite (EllipticCurveTorsorPoints §2.4(a), mφ(X) being algebraic); |f(φ(X))|_w ≤ exp B(w) for f ∈ S by the definition of fee (2.1(c)), so |(f·g)(φ(X))|_w ≤ exp(2B(w)), and asum B = H + d·height(mφ(X)) = H + m²d·height(φ(X)) (LocalDifferentsThroughEmbeddings §4.12(c), EllipticCurveTorsorPoints §2.4(b)). SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(b), applied as in (a) to these functions with the bound 2B, gives rdLog F ≤ 2(asum(2B) + adelicCost K + 1 + log[F : ℚ]); its route passes through LocalDifferentsThroughEmbeddingsPartIII §§1.2(b) and 1.4(b) and so through the instance of the class of place data.

*Needs:* LocalDifferentsThroughEmbeddingsPartIII §§1.2 and 1.4; SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8; §§2.1 and 2.6; EllipticCurveTorsorPoints §§2.4, 3.6 and 3.7; LocalDifferentsThroughEmbeddings §§3.8 and 4.12.

Remark. The manuscript bounds root discriminants (its Definition 2.7, OAI26TSF §2.2, p. 20) through local differents, and its Lemma 2.13, "An origin of small height" (§2.4, p. 28), bounds the different of the field of an auxiliary origin through the Jacobian of g small sections vanishing at it; (b) bounds the root discriminant from the values of one spanning family of sections, with no local differents.

Locators: OAI26lib S/Relative.lean (orbit_span), whose statement (a) cites at its owner (OAI26lib ShaAV/Seed/Ram/Orbit.lean, orbit_span); S/Discriminant.lean (orbit_discr_eval, section_discr).

*Status:* T1. Its route uses the instance of the class of place data, as in 2.9: the collection proves it by a closed term and LocalDifferentsThroughEmbeddings §3.8(g) proves it; of the class the route uses the approximation statement alone, through LocalDifferentsThroughEmbeddingsPartIII §1.2(b).

**Checks.**

- *A point defined over K.* For the trivial twist and X = 0, O = {0} and F = K. Take φ the identity, m = 1, d = 3 and S spanning Sects(1, 3); some f ∈ S has f(0) ≠ 0 (2.6(a)), f(0) ∈ K by the equivariance, and the product formula with fee_w f(0) = |f(0)|_w ≤ exp(winf H(w)) forces H ≥ 0. Then (b) reads rdLog K ≤ 2(2H + adelicCost K + 1 + log[K : ℚ]), which rdLog K ≤ adelicCost K already implies: the degenerate case is consistent.
- *The count.* #O + 3 ≤ 2m²d is what 2.6(d) needs; it follows from #O ≤ m²d and 3 ≤ m²d, and for m²d = 2 and #O = 2 it fails (2 + 3 > 4).

### Examples

The sections σ_E and x_E with fee_w σ_E = δ_w and fee_e x_E = 1 near 0 at a good prime (2.3); the split section x_E − c·σ_E² with zeros ±R and the bound 2·height(R) ≤ log 2 + 2(1 + N)·log max(2, C_geo) + ht(c) (2.4); the eigen-sections of level 2, a basis of Sects(2, 1) with characters ±1 (2.5); the failure of the pencil for d = n = 2 (2.6).

### Dependencies

2.1 needs EllipticCurveEnvironments §§2.5–2.7 and 4.11, EllipticCurveEnvironmentsPartII §§1.4, 4.14 and 4.15, EllipticCurveTorsorPoints §2.3 and LocalDifferentsThroughEmbeddings §4.10; its clause (d) also needs EllipticCurveEnvironments §3.10, EllipticCurveEnvironmentsPartII §§1.1 and 1.6 and Tau Ceti's Riemann–Roch spaces at infinity. 2.2 needs 2.1, EllipticCurveEnvironments §§1.3 and 2.5–2.7 and EllipticCurveEnvironmentsPartII §4.15. 2.3 needs 2.1, EllipticCurveTorsorPoints §§2.2 and 2.3, EllipticCurveEnvironments §§2.6 and 3.10, EllipticCurveEnvironmentsPartII §§1.1, 2.7 and 4.14 and LocalDifferentsThroughEmbeddingsPartIII §1.5. 2.4 needs 2.1–2.3, EllipticCurveEnvironments §1.1, EllipticCurveEnvironmentsPartIII §1.2, EllipticCurveTorsorPoints §§2.2–2.4, LocalDifferentsThroughEmbeddings §§1.1 and 4.12 and LocalDifferentsThroughEmbeddingsPartIII §1.5; its Check at a good prime also needs EllipticCurveEnvironmentsPartIII §1.1. 2.5 needs 2.1 and 2.2, EllipticCurveEnvironments §§1.3, 2.5, 2.6, 3.10 and 4.11, EllipticCurveEnvironmentsPartII §§1.6, 3.11, 4.14 and 4.15, EllipticCurveEnvironmentsPartIII §§1.1, 1.4 and 2.8, EllipticCurveTorsorPoints §§2.3 and 2.5, LocalDifferentsThroughEmbeddings §4.10 and LocalDifferentsThroughEmbeddingsPartIII §1.5. 2.6 needs 2.1 and 2.2, EllipticCurveEnvironmentsPartII §1.5 and Mathlib. 2.7 needs 2.2 and EllipticCurveEnvironmentsPartII §§2.7 and 4.14. 2.8 needs 2.1 and 2.5, LocalDifferentsThroughEmbeddingsPartIII §1.5, EllipticCurveTorsorPoints §§2.3 and 3.6 and LocalDifferentsThroughEmbeddings §1.1. 2.9 needs 2.5 and 2.8, LocalDifferentsThroughEmbeddingsPartIII §§1.2 and 1.5, EllipticCurveTorsorPoints §2.5, EllipticCurveEnvironmentsPartII §4.14 and LocalDifferentsThroughEmbeddings §§3.8, 4.10 and 4.12. 2.10 needs 2.1 and 2.6, LocalDifferentsThroughEmbeddingsPartIII §§1.2 and 1.4, SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8, EllipticCurveTorsorPoints §§2.4, 3.6 and 3.7 and LocalDifferentsThroughEmbeddings §§3.8 and 4.12.

## Layer 3: Green functions, grids at a pad and isometries of worlds

The construction of points in the later parts of the family works at finitely many pads and scales by elements of a number field. This layer states that the Green function at a pad over a good prime is the absolute value of an element of the field of definition, the scaling of a power of the Green function by one element, the position of grid points relative to a point at a pad over a good prime, and the transport of the Green function and the disc function along isometries between pads.

### 3.11 Green scaling, grids at a pad and isometries of worlds

Let K ∈ Amb be a number field.

(a) At a pad e over a good prime, for every K ∈ Amb and every P ∈ E(K), green_e(P) = |e(z)| for some z ∈ K: z = x(P)/y(P) if P ≠ 0 and ρ_e(P) < 1, and z = 1 otherwise.

(b) *Green scaling.* For a finite set S of primes containing those that are not good, P ∈ E(K) and n ∈ ℕ, some z ∈ K with z ≠ 0 has |z|_w ≤ exp(winf(adelicCost K + n·height(P) + Σ_(p∈S) log p)(w))·green_w(P)^n at every world w. The collection's route passes through the instance of the class of place data (LocalDifferentsThroughEmbeddingsPartIII §1.6), and the route below needs no class.

(c) At a pad e over a good prime, if ρ_e(nP) < 1 then some τ ∈ G_n has ρ_e(P − τ) < 1.

(d) At a pad e over a good prime with |n|_e = 1, if #ι < n², then for points P_i (i ∈ ι) some Q ∈ G_n has ρ_e(Q − P_i) = 1 for every i.

(e) *Isometries of worlds.* For PadIso(e, d, g) at p (pads e, d at p and g ∈ AutC with |d(g(z))| = |e(z)| for every z ∈ ℂ) as in LocalDifferentsThroughEmbeddingsPartIII §1.1(d), including the transport to a representative pad over K by some g fixing K that it gives, green_d(g·P) = green_e(P) and ρ_d(g·P) = ρ_e(P) for every P.

Route. (a) At a good prime δ_e = ρ_e (EllipticCurveEnvironmentsPartII §4.14(c)); for P ≠ 0 with ρ_e(P) < 1, |x(P)/y(P)|_e = ρ_e(P) (EllipticCurveEnvironmentsPartIII §1.1(a)) with x(P)/y(P) ∈ K; otherwise green_e(P) = 1 (P = 0, or ρ_e(P) = 1). (b) LocalDifferentsThroughEmbeddingsPartIII §1.6 with f(w) = −n·log green_w(P): f is field-finite (EllipticCurveTorsorPoints §2.4(a)), equal at worlds inducing one absolute value on K (§2.3(e) there), asum f = n·height(P), and realised outside S by z⁻ⁿ with z of (a); its route through §1.3(b) there uses no class. (c) For n = 0, τ = P (G₀ = T²). For n ≥ 1: δ_e = ρ_e at a good prime, so 2.4(b) at e reads ρ_e(nX) = exp(D(e))·∏_(t∈G_n) ρ_e(X − t). Take Q ≠ 0 with x(Q) = 0 (EllipticCurveEnvironmentsPartII §2.7(d)); then ρ_e(Q) = 1 (§2.7(b) there), and at X with nX = Q, as every ρ_e ≤ 1 (§2.7(a) there), 1 ≤ exp(D(e)). If ρ_e(P − τ) = 1 for every τ ∈ G_n, then ρ_e(nP) = exp(D(e)) ≥ 1, against ρ_e(nP) < 1. (d) As |n|_e = 1, n ≥ 1 and G_n has n² points, pairwise at ρ_e = 1 (EllipticCurveEnvironmentsPartIII §1.1(e): two distinct ones differ by a nonzero point of G_n); s_e = 1 at a pad over a good prime (EllipticCurveEnvironmentsPartII §4.14(b)). Avoidance (EllipticCurveEnvironmentsPartIII §1.2(a)), for the n² points of G_n with L = 1 against the #ι < n² points P_i, gives Q ∈ G_n with δ_e(Q − P_i) ≥ 1 for every i, and δ_e = ρ_e ≤ 1 at a good prime (EllipticCurveEnvironmentsPartII §§2.7(a) and 4.14(c)), so ρ_e(Q − P_i) = 1. (e) EllipticCurveTorsorPoints §2.3(e) with K = ℂ, and its clause on ρ at finite worlds; the transport to a representative pad is LocalDifferentsThroughEmbeddingsPartIII §1.1(d).

*Needs:* LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 1.6; §2.4; EllipticCurveTorsorPoints §§2.3 and 2.4; EllipticCurveEnvironments §1.1; EllipticCurveEnvironmentsPartII §§2.7 and 4.14; EllipticCurveEnvironmentsPartIII §§1.1 and 1.2; LocalDifferentsThroughEmbeddings §§3.8 and 4.12.

Locators: OAI26lib SF/Green/Scale.lean (green_realize, green_scale); SF/Pad/Grid.lean (near_grid, grid_far); SF/Pad/Iso.lean (PadIso, PadIso.inv, PadIso.padMap, PadIso.map_padQ, Fixes.map_eq, PadIso.map_local, PadIso.green, PadIso.rho, toRep), whose isometry laws and transport to a representative pad (e) cites at their owner.

*Status:* T1.

**Checks.**

- *The origin in (a).* P = 0 gives green_e(0) = 1 = |e(1)|; for P ≠ 0 with |x(P)|_e = p², x(P)/y(P) has absolute value p²/p³ = p⁻¹ = ρ_e(P) (EllipticCurveEnvironmentsPartII §2.7(b): ρ³·|y| = 1).
- *The count in (d) is sharp.* For the n² points P_i = Q_i of G_n itself, every Q ∈ G_n has ρ_e(Q − Q) = ρ_e(0) = 0 for the index with Q_i = Q, so #ι < n² cannot be relaxed to #ι ≤ n²; for n = 1 and ι empty, Q = 0 serves.
- *n = 1 in (c).* G₁ = {0} and ρ_e(1·P) < 1 gives τ = 0.

### Examples

The Green function at a pad over a good prime as the absolute value of x(P)/y(P) (3.11(a)); the grid G_n at a pad over a good prime prime to n, whose points are pairwise at disc distance 1 (3.11(d)).

### Dependencies

3.11 needs 2.4, LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 1.6, EllipticCurveTorsorPoints §§2.3 and 2.4, EllipticCurveEnvironments §1.1, EllipticCurveEnvironmentsPartII §§2.7 and 4.14, EllipticCurveEnvironmentsPartIII §§1.1 and 1.2, and LocalDifferentsThroughEmbeddings §§3.8 and 4.12.

## Relation to the manuscript

OAI26TSF §2.2, "Discriminant and height estimates for points on a torsor" (p. 20), works with an abelian variety of dimension g ≥ 1; this roadmap, like the collection's Lean, works with an elliptic curve over ℚ presented as a quotient of ℂ. The differences, one each:

1. The manuscript states the bound after its Definition 2.10, "Height of a cycle" (p. 22), for cycles cut out by sections, through the divisor formula; 2.4(c) is the case of one section on an elliptic curve, proved by the distribution relation. Neither has an error term.
2. The manuscript bounds root discriminants (Definition 2.7, "Log root discriminant", p. 20) through local differents; 2.10 here, like LocalDifferentsThroughEmbeddingsPartIII §1.4, bounds them from a spanning family.
3. The manuscript's Lemma 2.16 (§2.6, pp. 33–34) obtains spanning sections of small log house by Minkowski's theorem; 2.9(c) obtains them with an explicit constant through eigen-sections and traces.
4. The manuscript's Lemma 2.13 (§2.4, p. 28) bounds the different of the field of an auxiliary origin through a Jacobian of sections; 2.10(b) uses the values of one spanning family and no local differents.

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- EllipticCurveTorsorPointsPartIV, two prescribed reductions on an elliptic curve over ℚ: it uses 2.1–3.11 throughout, among them 2.1(a), (c), 2.2(a)–(c), 2.3(c)–(d), 2.4(b)–(d), 2.5(e), 2.6(a), (c), 2.7(b)–(c), 2.8(a)–(b), 2.9(c), 2.10(b) and 3.11(a)–(e).
- EllipticCurveTorsorPointsPartV, the reduction of finite Tate–Shafarevich groups over ℚ to seeds: it uses 2.4(c) and 3.11, in particular 3.11(e).
- SmallSectionsOnAmbientAbelianVarietiesPartIV: it uses 2.8(d) (the trace basis, for an action with F = ℚ) and 3.11(e).
- EllipticCurveEnvironmentsPartIV: it uses 2.7(a), δ_w under small translations.

## Scope and ownership

This roadmap owns the sections of theta bundles of level m and degree d read as functions on the points of a metrized theta model, their canonical values and every statement of Layers 2 and 3 above, with the comparison 2.1(d).

It leaves to named roadmaps:

- the theta sections S(d, z), their calculus, division and factorisation, the theta model with its action and metrized theta models: EllipticCurveEnvironments §§2.5–2.7, 3.10 and 4.11;
- the dimension of S(d, z) and the pencil trick: EllipticCurveEnvironmentsPartII §§1.4 and 1.5, the second with its addition to CanonicalModelsAndGonality §3.7; the Weierstrass basis, discs, the transport ratio, the slack and weights: EllipticCurveEnvironmentsPartII §§1.6, 2.7, 3.11, 4.14 and 4.15;
- the local parameter and the separation of torsion, sampling and packing, coefficients and the transport of monomials: EllipticCurveEnvironmentsPartIII §§1.1, 1.2, 1.4 and 2.8; the kernel of reduction and prime-to-p torsion behind them are HeightsRationalPointsAndObstructions §1.18 and EllipticCurves §4.2;
- the Green function, the chord with its exact quasi-parallelogram law, the rigidity of bounded quadratic functions, the canonical height with its laws, the integer a_E, twists and their fields of definition and orbits: EllipticCurveTorsorPoints §§2.2–2.5, 3.6 and 3.7;
- Abel's theorem: EllipticFunctionsLiouvilleTheory §3.2 (compared in 2.2);
- local Néron functions and heights of cycles for adelic metrics: HeightsRationalPointsAndObstructions §§0.23, 0.24, 5.17a, 5.17b and 5.17g, with the two sections this roadmap adds there (Exact supplier contracts);
- worlds, adelic sums, the adelic cost and the class of place data with its instance: LocalDifferentsThroughEmbeddings §§3.8, 4.10–4.12;
- representative pads and isometries of pads, small integers spanning a field, the root discriminant from a covered spanning family, equivariant functions with their conjugates and traces, descent by traces and scaling in world form: LocalDifferentsThroughEmbeddingsPartIII §§1.1, 1.2, 1.4, 1.5 and 1.6; 2.8(c)–(d) are its trace and descent for the twisted action;
- the span and the root discriminant of the field of a point under any action of a fixing subgroup: SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8; 2.10(a) is its case for the twisted action, and 2.10(b) applies it;
- the statements of the manuscript for abelian varieties of any dimension (its Lemmas 2.13 and 2.16): this roadmap does not treat them.

Already in the library: the linear algebra of 2.6(c) (Mathlib `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists`), finite-dimensional linear algebra, and the Riemann–Roch spaces L(n·O) of a Weierstrass curve at infinity with their dimension (Tau Ceti), which 2.1(d) compares with Sects(1, d).

## Exact supplier contracts

### From Mathlib

- `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists` (Mathlib/Algebra/Module/Submodule/Union.lean): over an infinite field, for a subspace p and a finite family of linear forms each nonzero somewhere on p, some vector of p is outside all their kernels; used in 2.6(c), over ℂ, for the evaluations at the zeros of one section.
- Finite-dimensional linear algebra (`Module.finrank`, `Submodule.span`, `LinearEquiv`), used throughout Layer 2.

### From Tau Ceti

- `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity` (TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean): for an elliptic Weierstrass curve over a field and n ∈ ℕ, an element of the function field lies in L(n·O) exactly when it is p + q·y with 2·deg p ≤ n and q = 0 or 2·deg q + 3 ≤ n, and ℓ(n·O) = n for n ≥ 1; used in 2.1(d) over ℂ.

### From TauCetiRoadmap.EllipticCurveEnvironments

§1.1 (the torus, grids G_n with #G_n = n², divisibility), §1.3 (the phase φ, the Weil pairing χ_n, perfect), §2.5 (theta data, σ, ψ_z, μ, lead, S(d, z)), §2.6 (the calculus of theta sections: products, translates, pull-backs, the laws of σ, ψ_z and lead), §2.7 (factorisation; S(0, 0) the constants, S(1, 0) = ℂ·σ), §3.10 (theta models: the isomorphism of T² with the complex points of y² = x³ + ax + b and the action P ↦ g·P with x(g·P) = g(x(P))), §4.11 (worlds as places of ℂ, good primes, metrized theta models with δ_w, N_w, C_geo, the law |σ(z)|_w = δ_w([z])·exp(N_w([z])) and N_w(0) = 0).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

§1.1 (X ∈ S(2, 0), Y ∈ S(3, 0)), §1.4 (dim S(d, z) = d for d ≥ 1), §1.5 (the pencil trick: s, t ∈ S(d, z) without common zero, 0 < d ≤ e, [w] ≠ [z] if e = d, give S(d + e, z + w) = s·S(e, w) + t·S(e, w)), §1.6 (the Weierstrass basis m_(d,i) of S(d, 0), with m_(d,i)(u) = σ(u)^d·x^(a(i))·y^(b(i)) off the lattice and its values at 0), §2.7 (the disc function: 0 ≤ ρ_w ≤ 1, the ultrametric law at finite worlds, ρ²·max(1, |x|) = 1 and ρ³·max(1, |y|) = 1, every complex number a value of x), §3.11 (matched pairs and the transport ratio r with its bicharacter Ω_g and period law), §4.14 (N_w quadratic; the slack, 1 ≤ s_w ≤ max(2, C_geo), s_w = 1 over good primes; δ ≤ s·ρ, ρ ≤ s·δ, δ ≤ s, δ = ρ over good primes and where ρ < 1; the identity δ(P)²δ(Q)²|x(P) − x(Q)| = δ(P + Q)δ(P − Q); |ψ_z(u)|_w = δ_w([u] + [z])·exp(N_w([u] + [z])); δ²|x| ≤ s), §4.15 (the weight W_w(d, z, x) = exp(d·N_w([x]) + ⟨[x], [z]⟩) and the factorisation of |f|/W for f ∈ S(d, z)).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII

§1.1 (at a finite world: |x(P)/y(P)|_w = ρ_w(P) when ρ_w(P) < 1; ρ_w(nP) = |n|_w·ρ_w(P) when ρ_w(P)⁴ < |n|_w; ρ_w = 1 on nonzero points of G_n when |n|_w = 1; at every world n·ρ_w(P) ≥ 1 for nonzero P ∈ G_n), §1.2 (avoidance: for finite families X_i (i ∈ I) and P_k (k ∈ K) with #K < #I, L ≥ 1 and 1 ≤ ρ_w(X_i − X_j)·L for i ≠ j, some i has 1 ≤ δ_w(X_i − P_k)·s_w²·L for every k; packing: for finitely many P_i some Q has 1 ≤ δ_w(Q − P_i)·s_w²·loss_w(#I + 1)), §1.4 (|m_(d,i)(x)|_w ≤ s_w^(2d)·W_w(d, 0, x)), §2.8 (g(m_(d,i)(u)) = r^d·m_(d,i)(u′) on matched pairs).

### From TauCetiRoadmap.EllipticCurveTorsorPoints

§2.2 (E(K), algebraic points; finite orbits under the automorphisms fixing alg give algebraic points; torsion points are algebraic), §2.3 (green_w, 0 < green_w ≤ s_w; the chord c(P, A) at lifts, nonzero, transported by g; the exact quasi-parallelogram law; the transport of green, δ and ρ along g with |g(z)|_(w′) = |z|_w on K, and green at w·g), §2.4 (height = −asum log green, field-finite logarithms at algebraic points and of the slack; height quadratic, nonnegative, even, zero on torsion, unchanged by torsion translation, height(nP) = n²·height(P)), §2.5(a) (a_E), §3.6 (twists, the twisted action, coc(g) ∈ G_m when T is killed by m, 0 T-defined over alg, algebraic points smooth for the twisted action), §3.7 (T.field(K, X) and O(K, X), with [T.field(K, X) : ℚ] = #O(K, X)·[K : ℚ]; a number field when K is).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

§1.1(d) (z ∈ K if and only if every automorphism of ℂ fixing K fixes z), §3.8 (adelicCost; the class of place data, and (g): the class holds), §4.10 (worlds, |·|_w, loss_w and its sum bound, |n|_w ≥ |n|⁻¹), §4.11 (w·g, Over, field-finite functions), §4.12 (asum linear, monotone and invariant on field-finite functions; the product formula asum(w ↦ log|x|_w) = 0 for algebraic x; asum(winf r) = r and the sums of wbase). Its Conventions give Amb, AutC, alg, Arch K and rdLog K, the last as the R_K of PressureLawsAndTaggedPackets (Conventions).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartIII

§1.1(a) (representative pads over K), §1.1(d) (PadIso(e, d, g), its inverse, the transport of padQ, and some g fixing K relating every pad to a representative pad over K), §1.2(b) (the algebraic integers with every |σ(y)| ≤ exp(adelicCost K + 1) span K over ℚ, through the instance of the class of place data), §1.4(b) (rdLog K ≤ 2(asum f + log[K : ℚ]) when the elements of K covered by a field-finite f span K over ℚ), §1.5(a) (equivariance over K for any map act, conjugates, their laws), §1.5(d) (traces tr_x f, equivariant over F when act is multiplicative on the automorphisms fixing F), §1.5(e) (descent by traces over a spanning set U of K), §1.6 (scaling in world form, without the class).

### From TauCetiRoadmap.SmallSectionsOnAmbientAbelianVarietiesPartIII

§3.8 (for number fields F ⊆ K, an action of Aut(ℂ/F) on a set, a smooth point x with orbit O over K and field M of definition, and a set S of functions whose restrictions to O span the functions O → ℂ and with f(g·x) = g(f(x)) for g fixing K: (a) the f(x)·u (f ∈ S, u in a ℚ-spanning subset of K) span M over ℚ; (b) if M is a number field and B is field-finite with |f(x)|_w ≤ exp B(w), then rdLog M ≤ 2(asum B + adelicCost K + 1 + log[M : ℚ])), applied with F = ℚ and the twisted action.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§§0.23–0.24 (canonical point metrics with their uniqueness, tensor and pull-back laws; local Weil and Néron functions with their sum, pull-back and principal laws, Néron functions for canonical metrics and the elliptic conventions) and §§5.17a, 5.17b, 5.17g (the arithmetic intersection with the recursion along a section, adelic model limits, canonical heights on abelian varieties) are compared with 2.1 and 2.4. This roadmap adds two sections to it, which 2.4 compares and no route uses:

- *At the end of its Layer 0 (after §0.35): the translation law of Néron functions, with the translate form and the distribution relation on an elliptic curve.* (T) Let A be an abelian variety over a number field L, D a Cartier divisor on A, a ∈ A(L), τ_a(P) = P + a, and v a place of L, with ℂ_v the completion of an algebraic closure of L_v. If λ is a Néron function of D at v on the points over ℂ_v off D, then P ↦ λ(P + a) is a Néron function of τ_a*D. On an elliptic curve E over L, with weights n_v = [L_v : ℚ_v]/[L : ℚ] (statements over L staying true over finite extensions), ĥ the absolute canonical height for the divisor (0) and λ_v the Néron functions of (0) from a canonical adelic metric, so that Σ_v n_v·λ_v(P) = ĥ(P) for nonzero P ∈ E(L), compatibly with finite extensions: let s be a nonzero section of O(N·(0)) over L, N ≥ 1, whose zero divisor is Σ_i (R_i) for N points of E(L) counted with multiplicity (so Σ_i R_i = 0), h its rational function, of divisor Σ_i (R_i) − N·(0), and ‖s(P)‖_v the continuous extension of |h(P)|_v·exp(−N·λ_v(P)) from P ≠ 0. (i) Off the zeros of s, −log‖s(P)‖_v = Σ_i λ_v(P − R_i) − c_v with constants c_v, almost all 0, and Σ_v n_v·c_v = Σ_i ĥ(R_i). (ii) For k ≥ 1 and P off the k-torsion, λ_v(kP) = Σ_t λ_v(P − t) − d_v, t running over the k² points of order dividing k over ℂ_v, with constants d_v, almost all 0, and Σ_v n_v·d_v = 0. Route: by the theorem of the cube, Λ = μ*O(D) ⊗ p₁*O(D)⁻¹ ⊗ p₂*O(D)⁻¹ on A × A (μ the sum) has ([2] × 1)*Λ ≅ Λ²; by the tensor and homomorphism laws of §0.23 the metric of Λ built from the canonical metric of O(D) is canonical, as are its pull-back by [2] × 1 and its square, so that isomorphism is an isometry up to a constant; restricted to A × {a}, τ_a* of the canonical metric times its inverse is a bounded metric on O(τ_a*D − D) for which [2]* is an isometry onto the square up to a constant, hence canonical (§0.23 with q = 2). For (i), by (T) and the laws of §0.24 for sums and principal divisors, both sides are Néron functions of Σ_i (R_i), so they differ by a constant; at a nonzero torsion point Q that is not a zero (over a finite extension, which changes no constant) the product formula for h(Q), ĥ(Q) = 0 and ĥ(Q − R_i) = ĥ(R_i) give the sum. For (ii), the same for [k]*(0) = Σ_t (t) over L(E[k]), with the pull-back law of §0.24 for [k]; the divisor identity over ℂ_v is Tau Ceti `TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint`.
- *At the end of its Layer 5 (after §5.20): the height of the divisor of a section.* Let X be an integral projective variety of dimension d ≥ 1 over a number field L, M an ample line bundle on X with a semipositive adelic metric, and s a nonzero section of M over L; let I be the arithmetic intersection normalised by [L : ℚ] as in §5.17b, n_v = [L_v : ℚ_v]/[L : ℚ], with absolute values extending the usual ones on ℚ. Then I(M^d; div s) ≤ I(M^(d+1); X) + deg_M(X)·Σ_v n_v·log sup‖s‖_v, the suprema over the points over ℂ_v, almost all terms being 0. Route: pass to the normalisation of X, which is finite and surjective, pulling back M, its metric and s; the suprema, the degree and both intersections are unchanged (projection formula, §5.17b). For a rational model metric, replace M and s by M^r and s^r for a common denominator r, which multiplies both sides by r^(d+1). For a model metric given by a normal projective model of X over O_L on which M extends to a relatively nef bundle, with semipositive metrics at the archimedean places, write the divisor of s on the model as H + Σ_C a_C·C, with H the closure of div s and C running over the irreducible components of the closed fibres. Before the normalisation by [L : ℚ], the recursion of §5.17a along s reads I(M^(d+1); X) = I(M^d; H) + Σ_C a_C·deg_M(C)·log N𝔭 − Σ_σ ∫ log‖s‖_σ·c₁(M_σ)^d, σ running over the embeddings of L. At a prime 𝔭 whose fibre is Σ_C m_C·C, put e = min_C a_C/m_C: every deg_M(C) is at least 0, so Σ_C a_C·deg_M(C) ≥ e·Σ_C m_C·deg_M(C) = e·deg_M(X); and ‖s‖ = |ϖ|^e at the points reducing to a general point of a component with a_C/m_C = e, ϖ a uniformiser, so sup‖s‖ ≥ |ϖ|^e at 𝔭. With the absolute value at 𝔭 normalised by |ϖ|_𝔭 = N𝔭⁻¹, this gives −Σ_C a_C·deg_M(C)·log N𝔭 ≤ deg_M(X)·log sup‖s‖_𝔭. At an archimedean place the measure c₁(M_σ)^d is positive of mass deg_M(X), so each integral is at most deg_M(X)·log sup‖s‖_σ. Dividing by [L : ℚ], with log|·|_𝔭 = [L_v : ℚ_p]·log|·|_v, gives the bound for model metrics with the weights n_v; pass to the limit of models (§5.17b), both sides being continuous for its distance. Compare: for semipositive adelic metrics, the divisor formula of Chambert-Loir and Thuillier (Théorème 1.4, with L = M) is the corresponding equality, with the integrals of log‖s‖_v against the local measures c₁(M)^d_v at every place, finite places included, each positive of mass deg_M(X), from which the bound follows as well. Check: on ℙ¹ over ℚ with M = O(1), the metric ‖s‖ = |s|/max(|x₀|, |x₁|) and s = a·x₀ − b·x₁ with a, b coprime integers, the bound reads log max(|a|, |b|) ≤ 0 + log(|a| + |b|). On an abelian variety with M symmetric, ample and canonically metrised (§5.17g), I(M^(d+1); X) = 0; for X = E an elliptic curve and M = O(N·(0)), with s, R_i, ‖·‖_v and n_v as in the first section, deg_M(E) = N and I(M; div s) = N·Σ_i ĥ(R_i), so if log sup_P ‖s(P)‖_v ≤ b_v at every v, with b_v = 0 for almost all v, then Σ_i ĥ(R_i) ≤ Σ_v n_v·b_v.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed (repository openai/math, commit 25d68c0, file paper.pdf): §2.2 and Definition 2.7 (p. 20); Definitions 2.9 and 2.10 and the bound after Definition 2.10 (p. 22); §2.4 and Lemma 2.13 (p. 28); §2.6 (p. 33) and Lemma 2.16 (p. 34).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (repository openai/math, commit 25d68c0, folder lean/OAI/NumberTheory), machine-written and unrefereed: ShaFiniteness/Section (Basic, Split, Operations, Balance, Height, Eigen, Monomials, Pencil, Eval, Perturb, Twist, Descent, Small, Relative, Discriminant), ShaFiniteness/Green/Scale.lean and ShaFiniteness/Pad (Grid, Iso); located and not restated: RankCircuits/Place/Complete.lean (placeAPI) and ShaAV/Seed/Ram/Orbit.lean (orbit_span, orbit_discr_eval).
- [chambertloirthuillier2009] A. Chambert-Loir and A. Thuillier, *Mesures de Mahler et équidistribution logarithmique*, Ann. Inst. Fourier (Grenoble) 59 (2009), 977–1014 (arXiv math/0612556v2): Théorème 1.4, the divisor formula, compared with the section this roadmap adds at the end of HeightsRationalPointsAndObstructions Layer 5.
