# Roadmap: heights of filtered binary forms

**Summary.** Let K be a field and M a finite-mass submodule system over K, with module W, distinguished subspaces Sub(ι) ⊆ W^ι and rank. This roadmap studies binary forms with coefficients in W: a form of degree e − 1 is a vector of W^e, read as Σ_(i<e) f_i·X^i·Y^(e−1−i), and K-valued forms act on such forms by K-matrices. A *saturated family* is a choice of distinguished subspaces 𝔟(e) of these forms, one in each degree, such that f lies in 𝔟(e) exactly when l·f lies in 𝔟(e + 1), for every nonzero linear form l. It has a fibre at every point of P¹(K), a rank, a degree and jets at every point. *Data at k points* fix k distinct points of P¹(K) and, at each of them, a square-integrable filtration of Sub(1) with integer steps. Their *sections* are the forms whose local coefficients at each point lie in the prescribed steps of the filtration there. The least saturated families containing the sections assemble into the *saturated filtration* h_E, whose fibre h_E(p) at a point p is again a filtration of Sub(1).

The headline theorems:

- *Interpolation.* If the points are distinct, the jets of order 2R_v at the points are independent on forms of degree e + 2ΣR − 1. Consequently the sections in that degree have rank e·mass + Σ_v (m(z_v) + R_v·mass), where m is the first moment.
- *The slope inequality for data at points.* Let K be infinite. For every saturated filtration c of forms and every nonzero p, the total jet pairing of c with the data, less the integrated degree of c, is at most ⟨c(p), h_E(p)⟩, with equality for c = h_E. Consequently d(h_E(p), h_(E′)(p)) ≤ Σ_v d(z_v, z′_v) for data with the same points, and for two points h_E(p) = z_0 ⊞ z_1.
- *Frobenius limits.* If K is infinite and perfect of characteristic p, the fibres of placed filtrations at Frobenius-refined grids converge. The limit FL(N, z, s) is defined for arbitrary filtrations z at a finite set N of points, is 1-Lipschitz in Σ_v d(z_v, z′_v) and superadditive for pairings, and is z_a at one point and z_a ⊞ z_b at two.
- *Lower bounds for sections.* Let 𝔄 be an arithmetic Gaussian geometry with an Arakelov degree deg. Take data over ℚ with integer matrices of determinant 1 and entries at most H, and finitely step-generated filtrations. Then deg(S(e)) ≥ −Σ_v D(z_v) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR) for e ≥ max(1, 2ΣR), where D is the filtration height and λ(m) = m·log(2m). The same error bounds the image defects of the jet map at the primes, which control the rank jumps of the sections under reduction.

ContinuousRankLatticesAndFiltrations supplies finite-mass systems, their L² filtrations, the distance d, convolution and the layer-cake identities. ContinuousRankLatticesAndFiltrationsPartII supplies the cone of filtrations, with its pairing ⟨·,·⟩, norm and box sum ⊞ = ∗. For the arithmetic layer, ArithmeticGaussianGeometriesPartII supplies arithmetic Gaussian geometries with their residue systems and reductions. ArakelovDegreesOnArithmeticGaussianGeometries supplies Arakelov degrees, and its Part II supplies filtration heights, changes of integral structure and the lower bound for the degree of a preimage. Mathlib supplies polynomials in two variables, perfect fields and the cofinite filter.

## How to read the build

The layers below are in build order.

- Layer 1 builds the forms: the K-matrices of multiplication, substitution and evaluation, an exactness lemma that moves kernel and image statements from K-valued to W-valued forms, local coefficients and jets, and interpolation at distinct points.
- Layers 2 and 3 treat saturated families: fibres, rank, degree, jets, saturations, Frobenius pullbacks and saturated filtrations of forms (Layer 2), and meets and saturated joins over an infinite field (Layer 3).
- Layer 4 defines data at points and their sections. Layer 5 builds the hull families and the saturated filtration h_E, with its fibres, its dependence on the data, monotonicity and equivariance.
- Layer 6 defines jet pairings, the generic pairing and the defect of a family, and proves the slope inequality for data at points with its consequences.
- Layer 7 constructs Frobenius limits of placed filtrations.
- Layer 8 bounds the Arakelov degrees of sections over an arithmetic Gaussian geometry.

Layers 1–7 hold over a field K and a finite-mass system of any mass. Layer 8 uses Layers 1 and 4, and Layer 5 for the fibres of the saturated filtration.

## Conventions

- **Systems.** K is a field and M a finite-mass system over K (ContinuousRankLatticesAndFiltrations §10.1), with module W, distinguished subspaces Sub(ι) = Sub_M(ι), rank and mass. Matrices over K act on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions): tA is an image, t⁻¹B a preimage and ker t = t⁻¹(0). Each Sub(ι) is a continuous rank lattice of total rank card(ι)·mass, whose finite joins are sums (ContinuousRankLatticesAndFiltrations §10.3). Rank satisfies rank–nullity, rank(A) = rank(tA) + rank(A ∩ ker t) (ContinuousRankLatticesAndFiltrations §10.2). A product ∏_(i<q) U_i of one-coordinate subspaces U_i ∈ Sub(1) is distinguished in Sub(q), of rank Σ_i rank U_i (ContinuousRankLatticesAndFiltrations §§9.2 and 10.2). Morphisms, rank-preserving morphisms and lax morphisms are those of ContinuousRankLatticesAndFiltrations §§9.3, 12.1 and 12.4(a). The *field system* of a field K has W = K, every subspace of every K^ι distinguished and rank the dimension, so mass 1. The system of all subspaces of the powers of K² with rank the dimension has mass 2.
- **Forms.** For e ∈ ℕ, Form_e = W^e, indexed by {0, …, e − 1}. Its vector f is read as the W-valued binary form Σ_(i<e) f_i·X^i·Y^(e−1−i) of degree e − 1, and Form_0 = 0. For W = K these are the binary forms of degree e − 1, the homogenisations of the polynomials of degree less than e (Mathlib `Polynomial.homogenize`).
  - *Multiplication.* A K-valued form u of degree m acts by a K-matrix Form_e → Form_(e+m), written f ↦ u·f. Witness: X·(f_0, f_1) = (0, f_0, f_1) and Y·(f_0, f_1) = (f_0, f_1, 0).
  - *Substitution.* For a 2 × 2 matrix γ over K, (f∘γ)(X, Y) = f(γ₀₀X + γ₀₁Y, γ₁₀X + γ₁₁Y). It is a K-matrix on Form_e, with (f∘γ)∘δ = f∘(γδ), invertible when γ is. For W = K it is Tau Ceti `Polynomial.homogSubst` in the dehomogenised coordinates (`Polynomial.homogSubst_mul_matrix`). Witness: for e = 2 and γ = [[1, 1], [0, 1]], (f_0, f_1)∘γ = (f_0 + f_1, f_1).
  - *Evaluation.* For p = (p₁, p₂) ∈ K², ev_p(f) = Σ_i f_i·p₁^i·p₂^(e−1−i) ∈ W, a K-matrix with one row. Then ev_p(f∘γ) = ev_(γp)(f), with γp = (γ₀₀p₁ + γ₀₁p₂, γ₁₀p₁ + γ₁₁p₂). Witness: for e = 2, ev_p(f) = f_0·p₂ + f_1·p₁, and with γ as above both sides of the rule equal (f_0 + f_1)·p₂ + f_1·p₁.
  - l_p = p₂X − p₁Y is the linear form vanishing at p. A linear form is αX + βY with α, β ∈ K.
- **Points.** P¹(K) is Mathlib `OnePoint K`. The point s ∈ K has homogeneous representative (s, 1), and ∞ has (1, 0). Nonzero p and c·p (c ≠ 0) are the same point. Every statement below about a nonzero p ∈ K² depends only on its point (2.2(e)).
- **Local coefficients.** For an invertible 2 × 2 matrix g over K, λ_g = g₀₀X + g₀₁Y and λ′_g = g₁₀X + g₁₁Y. P_g = (−g₀₁, g₀₀) is the zero of λ_g, and λ′_g(P_g) = det g ≠ 0. The local coefficients c^g_j(f) ∈ W of f ∈ Form_e are defined by f = Σ_(j<e) c^g_j(f)·λ_g^j·λ′_g^(e−1−j), with c^g_j(f) = 0 for j ≥ e. The map f ↦ (c^g_j(f))_j is the matrix of f ↦ f∘g⁻¹. The q-jet is jet^g_q(f) = (c^g_0(f), …, c^g_(q−1)(f)) ∈ W^q. Witnesses: at g = 1, λ = X, P_g = (0, 1) is the point 0 and c^g_j(f) = f_j; at g = [[1, −a], [0, 1]], λ = X − aY, P_g = (a, 1) is the point a, and the c^g_j(f) are the Taylor coefficients of f(x, 1) at x = a.
- **Filtrations.** A filtration is an L² filtration of the continuous rank lattice Sub(1) (ContinuousRankLatticesAndFiltrations §3.1), with top W and bottom 0. The notation is that of the cited roadmaps:
  - y_a is the value at a, μ_y the rank measure, m(y) the first moment and M(y, z) the mixed moment (ContinuousRankLatticesAndFiltrations §§4.2 and 4.3);
  - ⟨y, z⟩ = M(y, z) is the pairing and ‖y‖ = ⟨y, y⟩^(1/2) the norm of the cone of filtrations, d is the L² distance, and y ⊞ z = y ∗ z is the convolution (ContinuousRankLatticesAndFiltrations §§5.1 and 7.1, ContinuousRankLatticesAndFiltrationsPartII §7.2);
  - const_c, 1_S and shift_c are those of ContinuousRankLatticesAndFiltrations §3.2. The zero filtration is written 0 = const_0. The dilation c·y, the truncation trunc_A(y) at A ≥ 0 and the discretisation disc_(δ,θ)(y) with mesh δ > 0 and offset θ, of value y_(θ + δ⌈(a − θ)/δ⌉) at a, are those of ContinuousRankLatticesAndFiltrations §3.3;
  - ψ∘y = (a ↦ ψ(y_a)) for a rank-preserving or lax morphism ψ, an L² filtration by ContinuousRankLatticesAndFiltrations §3.4.

  For R ∈ ℕ, y has *integer steps within R* if y_a = y_⌈a⌉ for every a, y_(−R) = W and y_(R+1) = 0, as in ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions). Then y is finite-step and m(y) = Σ_(−R<i≤R) rank y_i − R·mass. Witnesses: 1_S has integer steps within 1, with m(1_S) = rank W + rank S − mass = rank S; 0 has integer steps within 0; const_(1/2) has integer steps within no R, since its value at 1/2 is W and at 1 it is 0.
- **Names.** The *degree* of a saturated family, written degree(𝔟), is never written deg: deg is the Arakelov degree of Layer 8. The slope inequality of 6.7 is the slope inequality for data at points, not Bost's slope inequality for hermitian vector bundles. The Frobenius limits of Layer 7 are Frobenius limits of placed filtrations, not the inverse Frobenius limits of perfectoid rings. A saturated filtration of forms (2.6) is a filtration by saturated families of forms, not a saturated filtration of a lattice in p-adic Hodge theory.
- **Partial objects.** The saturation, the jet pairing at a general filtration, the generic pairing and the Frobenius limit are given by existence statements: a join, three limits. The degree of a saturated family is used only where it is finite. A formalisation may give junk values elsewhere, and no statement depends on them.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections, except 7.1(a), whose route is outlined and names the step that carries the difficulty. Layer 8 cites ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1, whose routes use LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5, which are outlined in their own roadmap.
- **Generality.** The definitions of Layers 1, 2 and 4 hold over every field. Statements that need infinitely many points are made for infinite K: Layer 3, the hull families and the saturated filtration (Layer 5), and Layer 6. Pullbacks (2.5) hold for every q ≥ 1 with (αX + βY)^q = α^q·X^q + β^q·Y^q on K. Frobenius limits (7.3–7.5) are made for K infinite and perfect of characteristic p. Layer 8 works over ℚ, at mass 1, and over the residue fields F̄_P. No statement is restricted to good primes.
- **Sources.** AAC26 locates statements and routes. In its folder projects/11-abc-roth-subspace-class-groups/src/P/:
  - SF = Framework/BinaryFormFiltrations/SaturatedFamilies and LC = Framework/BinaryFormFiltrations/LocalConditionsAtPoints;
  - PLC = Framework/PointHyperplaneModels/ProjectiveLineConfigurations;
  - BSF, FH and MDD are BoundedStepFiltrations, FiltrationHeights and MapDegreeDefects in Framework/ArakelovDegreeBounds;
  - LDP = LocalDegreesAtPrimes/PrimeWeightedDegrees.

  The terms saturated family, saturated filtration, data, sections and Frobenius limit are the source's. None of its machine-made identifiers is used, and the statements here are self-contained.
- **Formal statements.** The file Suggested.lean of this folder states the headline theorems: interpolation 1.4 (its first sentence) and the rank of the sections 4.3(b); the slope inequality 6.7(a) and its equality case 6.7(c); the distance bound 6.8(a) for the fibres and the two-point case of 6.8(c); the existence of Frobenius limits 7.3(1), the Lipschitz bound of 7.3(4), superadditivity 7.4(5) and the values at one and two points 7.4(8); and the master inequality at the trivial change 8.2(c), the bounds 8.3(A) at the trivial change and 8.3(B), and the reduction of sections 8.4. It defines only what these need: the matrices of forms (1.1, 1.2, 1.4), saturated families with their rank, degree and fibres (2.1, 2.2), saturated filtrations of forms with their integrated degree and fibres (2.6), data, sections and generated sections (4.1, 4.5), hull families and the saturated filtration (5.1, 5.4), jet pairings (6.2, 6.4, 6.5), the standard matrices and the Frobenius approximants (Layer 7), and integral and reduced data with their stacked jet map, jet levels and image defects (8.1, 8.2). The forms of 8.2 and 8.3(A) for a nontrivial change of integral structure are not stated there: the changed degree of a subspace is built from local heights at the places, which have no carrier at the pins. The other targets are steps of the routes or first consequences and are stated in this README only. The definitions of the supplier roadmaps that the statements use are restated there with the bodies they have in the suppliers' companion files. In the formal statements:
  - Sub(1) is carried by a complete lattice with an order isomorphism onto the distinguished one-coordinate subspaces, so that a join in Sub(1) is a supremum there;
  - Form_e is W^e, and a K-valued form is written through its dehomogenisation, its degree being given separately;
  - the local coefficients at g are the coordinates of f∘g⁻¹, and for integral data the same integer matrix is f ↦ f∘adj(m_v);
  - jet pairings are taken in their integer-step forms 6.2(b) and 6.4(a), with the ranks of 2.3(f), and the pairing is ⟨x, y⟩ = (‖x‖² + ‖y‖² − d(x, y)²)/2 (ContinuousRankLatticesAndFiltrationsPartII §7.2);
  - the Frobenius limit is not named: 7.3 and 7.4 are stated as the convergence of the approximants in the distance d and as properties of the limits;
  - P¹(K) is Mathlib `OnePoint`, with the standard matrices of Layer 7 and the representatives (a, 1) and (1, 0).

## Layer 1: Binary forms with coefficients in a submodule system

Throughout, K is a field and M a finite-mass system over K with module W (Conventions). Every operation on forms in this layer is a K-matrix, so it maps distinguished subspaces to distinguished subspaces by images and preimages.

### 1.1 Forms and their matrices

Define Form_e, multiplication by K-valued forms, substitution f ↦ f∘γ and evaluation ev_p as in the Conventions. Prove, for K-valued forms u, v, 2 × 2 matrices γ, δ over K, p ∈ K² and c ∈ K:

- (a) u·(v·f) = (uv)·f and 1·f = f. Multiplication by a nonzero u has a left inverse K-matrix (exact division by u), so it is injective on Form_e and rank(u·A) = rank(A) for every distinguished A.
- (b) (f∘γ)∘δ = f∘(γδ), f∘1 = f and (u·f)∘γ = (u∘γ)·(f∘γ). For invertible γ the substitution is an invertible matrix with inverse f ↦ f∘γ⁻¹.
- (c) ev_p(u·f) = u(p)·ev_p(f), ev_(cp)(f) = c^(e−1)·ev_p(f) on Form_e for e ≥ 1, and ev_p(f∘γ) = ev_(γp)(f).
- (d) *Agreement with the library.* For W = K, f ↦ Σ_i f_i·X^i·Y^(e−1−i) identifies Form_e with the homogeneous polynomials of degree e − 1 in two variables (Mathlib `MvPolynomial.IsHomogeneous`, `Polynomial.homogenize`). Under it, multiplication is the product of polynomials and f ↦ f∘γ is Tau Ceti `MvPolynomial.linearSubst` of γ, which sends X to γ₀₀X + γ₀₁Y and Y to γ₁₀X + γ₁₁Y.

Route: every identity is one of polynomials, and it holds coefficientwise because each operation is a K-linear combination of coordinates. For (a), division by u is a K-linear map on the K-valued forms divisible by u; extend it to a left inverse matrix, and use that a K-matrix identity L·m_u = 1 holds on W^e. Rank is preserved by rank–nullity, as the kernel is 0 (ContinuousRankLatticesAndFiltrations §10.2).

*Needs:* ContinuousRankLatticesAndFiltrations §10.2 and its Conventions (the matrix action); Mathlib `MvPolynomial.IsHomogeneous`, `Polynomial.homogenize`; Tau Ceti `MvPolynomial.linearSubst`, `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix`.

**Checks.**

- *Order of composition.* For e = 2, f = X, γ = [[1, 1], [0, 1]] and δ = [[1, 0], [1, 1]]: f∘γ = X + Y and (f∘γ)∘δ = X + (X + Y) = 2X + Y. This equals f∘(γδ) with γδ = [[2, 1], [1, 1]], and differs from f∘(δγ) = X + Y. So substitution is a right action, f∘(γδ) = (f∘γ)∘δ.
- *Evaluation is not invariant under scaling.* ev_(2p)(f) = 2^(e−1)·ev_p(f). So ev_p(A) and ev_(2p)(A) are the same subspace of W, but the matrices differ for e ≥ 2.

(AAC26, SF/Frobenius.lean for the matrices of multiplication, substitution and evaluation, SF/TendstoCofinite.lean for (c).) Lean: `formMul`, `formSubst` and `formEval` are the matrices of multiplication, substitution and evaluation.

### 1.2 Local coefficients and jets

Define the local coefficients c^g_j and the jets jet^g_q at an invertible g as in the Conventions. For an increasing sequence X = (X_j)_(j∈ℕ) in Sub(1), the *local-condition subspace* is LC_g(X)(e) = {f ∈ Form_e : c^g_j(f) ∈ X_j for every j < e}. It is the image of ∏_(j<e) X_j under the invertible matrix c ↦ Σ_j c_j·λ_g^j·λ′_g^(e−1−j), so it is distinguished, of rank Σ_(j<e) rank X_j. Prove, for invertible g:

- (a) ev_(P_g)(f) = (det g)^(e−1)·c^g_0(f) on Form_e, e ≥ 1.
- (b) c^g_j(f) = 0 for all j < m exactly when f ∈ λ_g^m·Form_(e−m). Moreover c^g_j(λ_g·f) = c^g_(j−1)(f) for j ≥ 1 with c^g_0(λ_g·f) = 0, and c^g_j(λ′_g·f) = c^g_j(f) for every j.
- (c) *Second rows.* If g and g′ have proportional first rows, then LC_g(X) = LC_(g′)(X) for every increasing X.
- (d) *Closure and division at one point.* For every linear form l, l·LC_g(X)(e) ⊆ LC_g(X)(e + 1). If l(P_g) ≠ 0, then {f ∈ Form_e : l·f ∈ LC_g(X)(e + 1)} = LC_g(X)(e).
- (e) *Raising the order.* If X′_0 = 0 and X′_(j+1) = X_j for every j, then LC_g(X′)(e + 1) = λ_g·LC_g(X)(e).
- (f) jet^g_q is the composite of the local-coefficient matrix with the truncation to the first q coordinates, so jet^g_q(f) depends only on f and the first q local coefficients, and the truncation of jet^g_(q′) to q ≤ q′ coordinates is jet^g_q.

Route:

- (a), (b) Substitute λ_g = 0, λ′_g(P_g) = det g into the expansion. For (b), the substitution by g is an algebra automorphism of the forms sending X to λ_g and Y to λ′_g, and the forms with vanishing first m coefficients are X^m·Form_(e−m).
- (c) g′ = u·g with u₀₁ = 0, because the first rows are proportional. Then c^(g′)(f) = c^g(f)∘u⁻¹, and u⁻¹ again has a zero entry at (0, 1). A substitution w with w₀₁ = 0 sends X^j·Y^(e−1−j) into the span of the X^i·Y^(e−1−i) with i ≥ j. So the new coefficient at index i is a K-combination of old coefficients at indices j ≤ i, which lie in X_j ⊆ X_i. This gives one inclusion, and exchanging g and g′ gives the other.
- (d) Write l = α·λ_g + β·λ′_g. Multiplication by λ_g raises indices by one and multiplication by λ′_g keeps them (b), and X is increasing, which gives closure. If l(P_g) ≠ 0, then β ≠ 0, and by (c) one may replace the second row of g so that λ′_g = l. Then l·f has the local coefficients of f at the same indices, and 0 at index e.
- (e) (b).
- (f) Definition.

*Needs:* 1.1; ContinuousRankLatticesAndFiltrations §§9.2 and 10.2; Mathlib `Matrix.det_fin_two`.

**Checks.**

- *Increasing levels are needed in (c).* Take W = K, X_0 = K, X_j = 0 for j ≥ 1, e = 2, g = 1 and g′ = [[1, 0], [1, 1]]. At g the condition c_1 = 0 gives K·Y. At g′, f = c_0·(X + Y) + c_1·X, and the condition gives K·(X + Y) ≠ K·Y.
- *l(P_g) ≠ 0 is needed in (d).* For l = λ_g, X_0 = 0 and X_j = W for j ≥ 1: λ_g·1 ∈ LC_g(X)(2), but the constant 1 does not lie in LC_g(X)(1), whose only condition is c_0 = 0.
- *Two points of view on one jet.* At g = 1 the local coefficients are the coefficients f_j of X^j·Y^(e−1−j). At g = [[1, −a], [0, 1]] they are the Taylor coefficients at x = a, and for f = X² (e = 3) they are a², 2a, 1.

(AAC26, SF/FreeAlgebraLePow2.lean for (c)–(e), SF/Frobenius.lean for the local-coefficient matrix and for (f).) Lean: `jetMatrix` is the matrix of the first q local coefficients, taken at g⁻¹.

### 1.3 Division by linear forms and exactness

Prove:

- (a) *Exactness.* Let a, b, J, s be K-matrices with b·a = 1, J·s = 1, J·a = 0 and a·b + s·J = 1. Then, on powers of W, the image of a is the kernel of J and J is onto. Every exact sequence 0 → K^m → K^n → K^r → 0 of K-matrices has such splittings. So a statement about kernels or images of K-matrices that holds for K-valued forms by such a sequence holds for W-valued forms.
- (b) For nonzero p ∈ K², the kernel of ev_p on Form_(e+1) is l_p·Form_e, and multiplication by l_p is injective.
- (c) For non-proportional nonzero linear forms l, l′, the pairs (u, v) ∈ Form_e × Form_e with l·u = l′·v are exactly the pairs (l′·h, l·h) with h ∈ Form_(e−1) (none but (0, 0) for e = 0).
- (d) For distinguished A ⊆ Form_(e+1) and nonzero p, rank A = rank ev_p(A) + rank{f ∈ Form_e : l_p·f ∈ A}.

Route:

- (a) J·a = 0 gives one inclusion. For x with J·x = 0, x = a·(b·x) + s·(J·x) = a·(b·x). J·(s·y) = y. For an exact sequence choose a left inverse b of a that vanishes on the image of a right inverse s of J.
- (b) Choose g with λ_g = l_p (so P_g = p) and use 1.2(a), (b) with m = 1, and 1.1(a).
- (c) Evaluate at the zero P of l′: l(P)·ev_P(u) = 0 and l(P) ≠ 0, so u = l′·h by (b). Then l′·(l·h − v) = 0, and v = l·h by 1.1(a).
- (d) Rank–nullity for ev_p on A (ContinuousRankLatticesAndFiltrations §10.2), whose kernel is A ∩ l_p·Form_e by (b), of the same rank as its preimage under the injective matrix l_p·(·).

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §10.2.

**Checks.**

- *A split sequence.* a = (1, 1)ᵀ, J = (1 −1), b = (1 0) and s = (0, −1)ᵀ satisfy b·a = 1, J·s = 1, J·a = 0 and a·b + s·J = [[1, 0], [1, 0]] + [[0, 0], [−1, 1]] = 1. On W² the image of a is the diagonal, which is the kernel of J.
- *p ≠ 0 is needed in (b).* ev_0 vanishes on Form_(e+1) for e ≥ 1, while l_0 = 0 and l_0·Form_e = 0.

(AAC26, SF/TendstoCofinite.lean for (b) and (d); the exactness lemma (a) is this roadmap's.)

### 1.4 Interpolation at distinct points

Let g_v (v < k) be invertible 2 × 2 matrices over K whose first rows are pairwise non-proportional, so that the points P_v = P_(g_v) are distinct. Let q_v ∈ ℕ, Q = Σ_v q_v and V_q = ∏_v λ_(g_v)^(q_v), a K-valued form of degree Q. For every e, the stacked jet map

    J : Form_(e+Q) → ∏_v W^(q_v),   f ↦ (jet^(g_v)_(q_v)(f))_v,

is onto, with kernel V_q·Form_e. Consequently, for Λ_v ∈ Sub(q_v), rank J⁻¹(∏_v Λ_v) = e·mass + Σ_v rank Λ_v.

Route:

- *Kernel.* V_q·h is a multiple of λ_(g_v)^(q_v) for every v, so it lies in the kernel by 1.2(b). Conversely, induct on k. A form f in the kernel has c^(g_0)_j(f) = 0 for j < q_0, so f = λ_(g_0)^(q_0)·f′ by 1.2(b). For v ≥ 1, λ_(g_0)(P_v) ≠ 0 because the first rows are not proportional, so 1.2(d) at g_v, with the levels 0 below q_v and W from q_v on, divides the vanishing conditions at P_v by λ_(g_0)^(q_0). So f′ lies in the kernel for the points v ≥ 1, and induction applies.
- *Ranks.* The kernel has rank e·mass by 1.1(a), so the image has rank (e + Q)·mass − e·mass = Q·mass, the rank of ∏_v W^(q_v). A distinguished subspace of full rank is everything (ContinuousRankLatticesAndFiltrations §10.2). The last formula is rank–nullity for J on J⁻¹(∏_v Λ_v), whose image is ∏_v Λ_v.

No unique factorisation is needed: the division at one point (1.2(d)) carries the induction.

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§9.2 and 10.2.

**Checks.**

- *One point.* For k = 1 and g = 1, J is the truncation to the first q coordinates, onto with kernel X^q·Form_e.
- *Two points at multiplicity 1.* For the points 0 and ∞ (g_0 = 1, g_1 = [[0, 1], [−1, 0]]) and q = (1, 1), J(f) = (f_0, (−1)^(e+1)·f_(e+1)), and the kernel is X·Y·Form_e.
- *Distinct points are needed.* For g_0 = g_1 = 1 and q = (1, 1), J(f) = (f_0, f_0) is not onto W², and its kernel X·Form_(e+1) has rank (e + 1)·mass, not e·mass.

- *Agreement with the library.* For W = K, points a_v of K and g_v = [[1, −a_v], [0, 1]], the local coefficients at g_v are the Taylor coefficients of f(x, 1) at a_v, which are its Hasse derivatives there. So 1.4 says that the Hasse jet map at distinct nodes is onto on the polynomials of degree below e + Q, with kernel the multiples of ∏_v (x − a_v)^(q_v) there: Tau Ceti `Polynomial.hasseJet_surjective` and `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub`, which realise ArithmeticInterpolationDeterminants §§1.1 and 1.2. 1.4 differs by admitting the point ∞ and coefficients in W.

(AAC26, SF/ConstSubSub.lean and SF/SaturatedHull.lean, where the kernel and image of the stacked jet map enter; the induction through 1.2(d) is this roadmap's.) Lean: `stackedJetMatrix` is the stacked jet map, and `range_stackedJetMatrix_eq_top_and_ker_eq` states the first sentence.

### Examples

The coefficient vectors of X^j·Y^(e−1−j); the Taylor coefficients at x = a as local coefficients; the split sequence K → K² → K; Hermite interpolation at 0 and ∞.

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §10.2 and its Conventions, and Tau Ceti's homogeneous substitution. 1.2 uses 1.1 and ContinuousRankLatticesAndFiltrations §§9.2 and 10.2. 1.3 uses 1.1 and 1.2 and ContinuousRankLatticesAndFiltrations §10.2. 1.4 uses 1.1 and 1.2 and ContinuousRankLatticesAndFiltrations §§9.2 and 10.2.

## Layer 2: Saturated families of forms

Throughout, K is a field and M a finite-mass system over K. Points p are nonzero vectors of K², read as points of P¹(K).

### 2.1 Graded and saturated families

A *graded family* 𝔟 is a family 𝔟(e) ∈ Sub(e), e ∈ ℕ, of distinguished subspaces of Form_e. It is *closed under linear forms* if l·𝔟(e) ⊆ 𝔟(e + 1) for every linear form l. It is *saturated* if {f ∈ Form_e : l·f ∈ 𝔟(e + 1)} = 𝔟(e) for every e and every nonzero linear form l. Saturated families are ordered degreewise. Define the operations:

- const S, for S ∈ Sub(1), with const S(e) = S^e;
- the meet 𝔟 ∧ 𝔟′, degreewise intersection;
- the image φ(𝔟), with φ(𝔟)(e) = φ(𝔟(e)), for a morphism φ from M to a finite-mass system over K (ContinuousRankLatticesAndFiltrations §9.3);
- the translate γ·𝔟 = {f∘γ : f ∈ 𝔟(e)} in degree e, for γ ∈ GL₂(K).

Prove, for saturated 𝔟, 𝔟′:

- (a) 𝔟 is closed under linear forms, and {f : l_1⋯l_m·f ∈ 𝔟(e + m)} = 𝔟(e) for all nonzero linear forms l_1, …, l_m.
- (b) const S, 𝔟 ∧ 𝔟′, φ(𝔟) and γ·𝔟 are saturated. const 0 ≤ 𝔟 ≤ const W, and const S ≤ const T exactly when S ⊆ T.
- (c) δ·(γ·𝔟) = (γδ)·𝔟 and 1·𝔟 = 𝔟, so 𝔟 ↦ γ·𝔟 is an order isomorphism of saturated families with inverse 𝔟 ↦ γ⁻¹·𝔟.

Route:

- (a) The inclusion ⊇ in the definition gives closure; induct on m.
- (b) Multiplication by a nonzero l is a matrix m_l. Preimages under m_l commute with intersections. A morphism commutes with preimages under matrices (ContinuousRankLatticesAndFiltrations §9.3). f ↦ f∘γ is a ring automorphism of the forms preserving degrees, and it conjugates m_l to m_(l∘γ⁻¹) (1.1(b)). For const S, m_l has a left inverse K-matrix (1.1(a)), and every K-matrix maps S^(e+1) into S^e. The bounds hold because every distinguished subspace lies between 0 and W^e.
- (c) 1.1(b).

*Needs:* 1.1; ContinuousRankLatticesAndFiltrations §§9.2 and 9.3.

**Checks.**

- *A family that is closed but not saturated.* For p ≠ 0, the family 𝔞(e) = l_p·Form_(e−1) (with 𝔞(0) = 0) is closed under linear forms. The constant form 1 has l_p·1 ∈ 𝔞(2) but does not lie in 𝔞(1) = 0.
- *Only K-rational linear forms are tested.* In the field system of ℝ, 𝔟(e) = (X² + Y²)·Form_(e−2) is saturated, since X² + Y² is irreducible over ℝ. In the field system of ℂ the same family is not, because (X + iY)·(X − iY) ∈ 𝔟(3) while X − iY ∉ 𝔟(2) = 0.

(AAC26, SF/GradedFamily.lean for the definitions, SF/SaturatedFamily.lean for (a) and (b).) Lean: `IsSaturatedFamily`.

### 2.2 Fibres, rank and degree

For saturated 𝔟 and p ∈ K² define:

- the fibre fibre_p(𝔟) = ⋁_e ev_p(𝔟(e)) ∈ Sub(1), a join in the continuous rank lattice Sub(1);
- the rank, rank 𝔟 = sup_e (rank 𝔟(e + 1) − rank 𝔟(e));
- 𝔟 has *finite degree* if e·rank 𝔟 − rank 𝔟(e) is bounded above in e, and then degree(𝔟) is its supremum.

Prove, for saturated 𝔟, 𝔟′, nonzero p and c ∈ K ∖ {0}:

- (a) rank ev_p(𝔟(e + 1)) = rank 𝔟(e + 1) − rank 𝔟(e).
- (b) ev_p(𝔟(e)) ⊆ ev_p(𝔟(e + 1)).
- (c) The increments rank 𝔟(e + 1) − rank 𝔟(e) are nondecreasing with limit rank 𝔟, and rank fibre_p(𝔟) = rank 𝔟 ≤ mass.
- (d) e·rank 𝔟 − rank 𝔟(e) is nonnegative and nondecreasing in e. For finite degree, degree(𝔟) ≥ 0 is its limit.
- (e) fibre_(cp)(𝔟) = fibre_p(𝔟), and 𝔟 ≤ 𝔟′ implies fibre_p(𝔟) ⊆ fibre_p(𝔟′).
- (f) const S has fibre S at every p, rank rank S and degree 0.
- (g) If ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e + C for all large e, for reals ϱ and C, then rank 𝔟 = ϱ.
- (h) *Translates.* fibre_p(γ·𝔟) = fibre_(γp)(𝔟). γ·𝔟 has the rank of 𝔟, has finite degree exactly when 𝔟 has, and then has the degree of 𝔟.
- (i) *Images.* For a rank-preserving morphism φ, fibre_p(φ(𝔟)) = φ(fibre_p(𝔟)), and φ(𝔟) has the rank of 𝔟, finite degree exactly when 𝔟 has, and then the degree of 𝔟.

Route:

- (a) By 1.3(b) and saturation, 𝔟(e + 1) ∩ ker ev_p = l_p·𝔟(e), of rank rank 𝔟(e) (1.1(a)). Rank–nullity (ContinuousRankLatticesAndFiltrations §10.2).
- (b) Take l with l(p) ≠ 0: ev_p(l·f) = l(p)·ev_p(f) and l·𝔟(e) ⊆ 𝔟(e + 1).
- (c) By (a) and (b) the increments are the ranks of an increasing sequence in Sub(1), bounded by the mass. The rank of the join of an increasing sequence is the limit of the ranks (ContinuousRankLatticesAndFiltrations §1.3(b)).
- (d) Its increments are rank 𝔟 minus those of (c), and 𝔟(0) = 0.
- (e) ev_(cp) = c^(e−1)·ev_p on Form_e (1.1(c)); monotonicity of joins.
- (f) Some monomial does not vanish at p, so ev_p(S^e) = S for e ≥ 1; rank S^e = e·rank S.
- (g) rank 𝔟(e)/e → rank 𝔟 by (c), as 𝔟(0) = 0, and rank 𝔟(e)/e lies within C/e of ϱ for large e.
- (h) ev_p(f∘γ) = ev_(γp)(f) (1.1(c)), and f ↦ f∘γ is an invertible matrix, which preserves ranks.
- (i) A rank-preserving morphism commutes with images under matrices and with arbitrary joins (ContinuousRankLatticesAndFiltrations §12.1), and preserves rank.

*Needs:* 1.1, 1.3, 2.1; ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1.

**Checks.**

- *Constants.* const S has increments rank S, e·rank S − rank S^e = 0 and fibre S.
- *The tautological line.* In the system of all subspaces of the powers of K² (mass 2), let 𝔟(e) = {(X·u, Y·u) : u a K-valued form of degree e − 2}, with 𝔟(0) = 𝔟(1) = 0. It is saturated: l·(f¹, f²) = (X·u, Y·u) forces Y·f¹ = X·f², so (f¹, f²) = (X·u′, Y·u′). Then rank 𝔟(e) = e − 1 for e ≥ 1, the increments are 0, 1, 1, …, so rank 𝔟 = 1 and degree(𝔟) = 1. The fibre at p is K·p: it has rank 1 at every p and varies with p. In the language of vector bundles on P¹, 𝔟 is the family of sections of the twists of the tautological subbundle O(−1) ⊂ O², whose degree −1 is the negative of degree(𝔟). Nothing below uses this reading.
- *Degree is not seen by rational fibres.* The family of 2.1, Checks, over ℝ has rank 𝔟(e) = max(e − 2, 0), so rank 1 and degree 2, while its fibre at every real point is all of ℝ.
- *Finite degree in mass 1.* In the field system every saturated family has finite degree. If 𝔟 ≠ const 0, some nonzero u lies in some 𝔟(d), and then u·Form_(e−d+1) ⊆ 𝔟(e) by closure under linear forms. So rank 𝔟(e) ≥ e − d + 1, rank 𝔟 = 1 = mass by (g), and e·rank 𝔟 − rank 𝔟(e) ≤ d − 1.

(AAC26, SF/SaturatedFamily.lean for the definitions, SF/SatTendstoAtTopCiSup.lean for (a)–(g), SF/PullEqFam.lean for (h) and (i).) Lean: `familyRank`, `familyDegree` and `fibre`.

### 2.3 Jets of saturated families

For saturated 𝔟, invertible g and q ∈ ℕ define jets^g_q(𝔟) = ⋁_e jet^g_q(𝔟(e)) ∈ Sub(q). Prove:

- (a) rank jets^g_q(𝔟) = q·rank 𝔟.
- (b) jets^g_1(𝔟) = fibre_(P_g)(𝔟), through W^1 = W.
- (c) For q ≤ q′, truncation to the first q coordinates maps jets^g_(q′)(𝔟) onto jets^g_q(𝔟).
- (d) For m ≤ q, jets^g_q(𝔟) ∩ (0^m × W^(q−m)) = 0^m × jets^g_(q−m)(𝔟), of rank (q − m)·rank 𝔟.
- (e) jets^g_q(const S) = S^q. jets^g_q is monotone in 𝔟. jets^(gγ)_q(γ·𝔟) = jets^g_q(𝔟) for γ ∈ GL₂(K). jets^g_q(φ(𝔟)) = φ(jets^g_q(𝔟)) for a rank-preserving morphism φ.
- (f) For every Λ ∈ Sub(q), the ranks rank(jet^g_q(𝔟(e)) ∩ Λ) increase with e, and rank(jets^g_q(𝔟) ∩ Λ) is their supremum.

Route:

- *Monotone in e.* Multiplication by λ′_g keeps local indices (1.2(b)), so jet^g_q(𝔟(e)) increases with e, and jets^g_q(𝔟) is the join of an increasing sequence.
- (d) For a single degree, a form of 𝔟(e) whose first m local coefficients vanish lies in λ_g^m·Form_(e−m) (1.2(b)), hence in λ_g^m·𝔟(e − m) by saturation, and its local coefficients are those of the cofactor shifted by m. Meets distribute over directed joins (ContinuousRankLatticesAndFiltrations §1.3(d)).
- (a) The kernel of the truncation from jet^g_q(𝔟(e)) to jet^g_(q−1)(𝔟(e)) is the set of jets (0, …, 0, c^g_0(f′)) with f′ ∈ 𝔟(e − q + 1), by (d) in degree e. By 1.2(a), c^g_0(f′) = ev_(P_g)(f′)/(det g)^(e−q). So rank jet^g_q(𝔟(e)) = rank jet^g_(q−1)(𝔟(e)) + rank ev_(P_g)(𝔟(e − q + 1)). Let e → ∞: images commute with joins (ContinuousRankLatticesAndFiltrations §10.3), and 2.2(c) gives the limit. Induct on q.
- (b) The case q = 1 of the computation in (a).
- (c) Truncation commutes with joins and with the jet maps (1.2(f)).
- (e) For const S use the local-coefficient matrix of 1.2, which maps S^e onto S^e. Translates: c^(gγ)(f∘γ) = c^g(f). Images: 2.2(i).
- (f) The jet^g_q(𝔟(e)) increase with e (first step). Meets distribute over directed joins (ContinuousRankLatticesAndFiltrations §1.3(d)), and the rank of the join of an increasing sequence is the limit of the ranks (ContinuousRankLatticesAndFiltrations §1.3(b)).

*Needs:* 1.2, 2.1, 2.2; ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1.

**Checks.**

- *The tautological line at the point 0.* At g = 1, f = (X·u, Y·u) has c_0(f) = (0, u_0) and c_1(f) = (u_0, u_1). So jets^1_2(𝔟) = {((0, u_0), (u_0, u_1))}, of rank 2 = 2·rank 𝔟, and jets^1_1(𝔟) = K·(0, 1) = fibre_(0,1)(𝔟).
- *Truncation is onto but not injective.* For the same family, the truncation of jets^1_2(𝔟) to one coordinate has kernel {((0, 0), (0, u_1))} of rank 1 = rank 𝔟, as (d) with m = 1 requires.

(AAC26, SF/SaturatedFamily.lean for the definition, SF/PullEqFam.lean for (a)–(e); the route of (a) through 1.2(a) is this roadmap's.)

### 2.4 Saturation and the saturated join

For a graded family 𝔞 closed under linear forms, its *saturation* sat(𝔞) has, in degree e, the join in Sub(e) of the subspaces {f ∈ Form_e : l_1⋯l_m·f ∈ 𝔞(e + m)}, over m ∈ ℕ and nonzero linear forms l_1, …, l_m. The *saturated join* of saturated 𝔟, 𝔟′ is 𝔟 ∨ 𝔟′ = sat(𝔟 + 𝔟′), where 𝔟 + 𝔟′ is the degreewise sum. Prove:

- (a) The subspaces in the join defining sat(𝔞)(e) form a directed family. sat(𝔞) is saturated, contains 𝔞, and lies below every saturated family that contains 𝔞. So sat(𝔞) = 𝔞 exactly when 𝔞 is saturated.
- (b) 𝔟 ∨ 𝔟′ is the least saturated family above 𝔟 and 𝔟′. With ∧, the saturated families form a lattice with least element const 0 and greatest element const W.

Route:

- *Directed.* By closure under linear forms, {f : u·f ∈ 𝔞(e + m)} ⊆ {f : u·u′·f ∈ 𝔞(e + m + m′)} for products u, u′ of linear forms, so any two members lie below a third.
- *Saturated.* Preimages under a matrix do not increase rank distance (ContinuousRankLatticesAndFiltrations §10.2), so they commute with directed joins, which are rank-distance limits (ContinuousRankLatticesAndFiltrations §1.3(b)). Hence {f : l·f ∈ sat(𝔞)(e + 1)} is the directed join of the {f : l·u·f ∈ 𝔞(e + 1 + m)}, each a member of the family defining sat(𝔞)(e). The reverse inclusion is closure under linear forms.
- *Least.* If 𝔠 is saturated and contains 𝔞, then {f : u·f ∈ 𝔞(e + m)} ⊆ {f : u·f ∈ 𝔠(e + m)} = 𝔠(e) by 2.1(a).
- (b) The degreewise sum of two families closed under linear forms is closed under linear forms; apply (a).

*Needs:* 2.1; ContinuousRankLatticesAndFiltrations §§1.3, 10.2 and 10.3.

**Checks.**

- *The family of forms vanishing at p.* For 𝔞(e) = l_p·Form_(e−1), sat(𝔞) = const W, since l_p·f ∈ 𝔞(e + 1) for every f.
- *The saturated join is not the sum.* In the system of all subspaces of the powers of K², let 𝔟 be the tautological line and 𝔟′ = const(K·(1, 0)). Then (𝔟 + 𝔟′)(e) consists of the (h¹, h²) with h² divisible by Y. This family is not saturated, since Y·(0, X^(e−1)) lies in it while (0, X^(e−1)) does not. Its saturation is const W, of rank 2 and degree 0, while 𝔟 ∧ 𝔟′ = const 0.

- *Agreement with the library.* In the field system the directed join defining sat(𝔞)(e) is the union of its members. So sat(𝔞) is, degree by degree, the saturation of the graded K[X, Y]-submodule ⊕_e 𝔞(e) of K[X, Y] by the submonoid of products of nonzero linear forms, Tau Ceti `Submodule.saturation`. In a general finite-mass system the join is taken in Sub(e) and contains that union.

(AAC26, SF/GradedFamily.lean for the definitions, SF/SaturatedFamily.lean for (a) and (b).)

### 2.5 Frobenius pullbacks

Let q ≥ 1. Say that q is *additive on K* if (αX + βY)^q = α^q·X^q + β^q·Y^q for all α, β ∈ K. Examples: q = 1 on every field, and q = p^n on every field of characteristic p (Mathlib `add_pow_char_pow`). A *Frobenius datum* is a q additive on K for which x ↦ x^q is bijective on K; its inverse is written φ⁻¹, with φ(x) = x^q a field automorphism. Examples: (1, identity), and (p, Mathlib `frobeniusEquiv`) for K perfect of characteristic p (Mathlib `PerfectRing`).

For a graded family 𝔟, the *pullback* pull_q(𝔟) has, in degree e, the forms f such that for every r < q the form (f_(qj+r))_j lies in 𝔟(e_r), where e_r = ⌈(e − r)/q⌉ is the number of indices i < e with i ≡ r mod q. Dehomogenised, f(x, 1) = Σ_(r<q) x^r·F_r(x^q, 1) with every F_r in 𝔟. Prove, for saturated 𝔟 and nonzero p:

- (a) pull_1(𝔟) = 𝔟, and pull_q(const S) = const S. pull_q is monotone.
- (b) If q is additive on K, then pull_q(𝔟) is saturated.
- (c) fibre_p(pull_q(𝔟)) = fibre_((p₁^q, p₂^q))(𝔟), for every q ≥ 1.
- (d) rank pull_q(𝔟)(e) = Σ_(r<q) rank 𝔟(e_r). If q is additive on K, then rank pull_q(𝔟) = rank 𝔟, pull_q(𝔟) has finite degree exactly when 𝔟 has, and then degree(pull_q(𝔟)) = q·degree(𝔟).

Route:

- *Decomposition.* Coefficient subsequences identify Form_e with ∏_(r<q) Form_(e_r), with Σ_r e_r = e, by a permutation of coordinates, and pull_q(𝔟)(e) with ∏_r 𝔟(e_r). Homogeneously, f = Σ_r X^r·Y^(s_r)·F_r(X^q, Y^q) with 0 ≤ s_r < q.
- (a) For q = 1 the decomposition is the identity; for const S every coefficient lies in S on both sides.
- (b) *Closure.* Multiplying f by X moves the component F_r to the index r + 1 for r < q − 1, and replaces F_(q−1) by X·F_(q−1) at the index 0. Multiplying by Y either keeps each component or replaces it by Y·F_r. So pull_q(𝔟) is closed under linear forms. *Saturation.* For l = αX + βY put l^(q) = α^q·X + β^q·Y, which is nonzero when l is. Additivity gives l^q = l^(q)(X^q, Y^q). Multiplication by l^q multiplies every component F_r by l^(q) and keeps the residues. So if l·f ∈ pull_q(𝔟)(e + 1), then l^q·f ∈ pull_q(𝔟)(e + q) by closure, every l^(q)·F_r lies in 𝔟, and every F_r lies in 𝔟 by saturation.
- (c) ev_p(X^r·Y^(s_r)·F(X^q, Y^q)) = p₁^r·p₂^(s_r)·ev_((p₁^q, p₂^q))(F), which gives ⊆. For ⊇, F(X^q, Y^q), with all other components 0, lies in pull_q(𝔟) and evaluates to ev_((p₁^q, p₂^q))(F). Additivity is not needed.
- (d) The rank formula is the decomposition with additivity of rank on products (ContinuousRankLatticesAndFiltrations §10.2). Passing from e to e + 1 raises exactly one e_r, so the increments of pull_q(𝔟) are increments of 𝔟 and tend to rank 𝔟 (2.2(c)). Finally e·rank 𝔟 − rank pull_q(𝔟)(e) = Σ_(r<q) (e_r·rank 𝔟 − rank 𝔟(e_r)), and each term tends to degree(𝔟), or to ∞, by 2.2(d).

*Needs:* 1.1, 2.1, 2.2; ContinuousRankLatticesAndFiltrations §§9.2 and 10.2; Mathlib `add_pow_char_pow`, `frobeniusEquiv`, `PerfectRing`, `Polynomial.expand`.

**Checks.**

- *Degree is multiplied by q.* For the tautological line with q = 2 over a field of characteristic 2, rank pull_2(𝔟)(4) = rank 𝔟(2) + rank 𝔟(2) = 2 and rank pull_2(𝔟)(5) = rank 𝔟(3) + rank 𝔟(2) = 3. So e·1 − rank pull_2(𝔟)(e) = 2 for e = 4 and 5, which is 2·degree(𝔟). The fibre at p is K·(p₁², p₂²).
- *K-valued forms.* For the field system of a field K of characteristic p and 𝔟 = const K, pull_p(𝔟) = const K. Among the forms of degree p·m, that is in Form_(pm+1), where e_0 = m + 1 and s_0 = 0, the forms of pull_p(𝔟) with only the component F_0 are the forms in X^p and Y^p, which is Tau Ceti `TauCeti.SpecialLinear.frobeniusBinaryForms`. In Form_(pm) they are the Y^(p−1)·F_0(X^p, Y^p) instead.

(AAC26, SF/GradedFamily.lean and SF/Frobenius.lean for the definitions, LC/ExpandCondition.lean for (b), SF/PullEqFam.lean for (c) and (d).)

### 2.6 Saturated filtrations of forms

A *saturated filtration* (of forms) c is a decreasing map a ↦ c_a from ℝ to saturated families of finite degree such that:

- it has finitely many values;
- for every a it is constant on some (a − ε, a];
- c_a = const W for some a, and c_a = const 0 for some a.

Its *integrated degree* is ∫degree c = ∫ degree(c_a) da. For nonzero p its *fibre* is c(p) = (a ↦ fibre_p(c_a)). For invertible g and q ∈ ℕ its *jet filtration* is jets^g_q(c) = (a ↦ jets^g_q(c_a)), with values in Sub(q). Prove:

- (a) Let L be a continuous rank lattice and F a monotone map from saturated families to L with F(const W) = ⊤ and F(const 0) = ⊥. Then a ↦ F(c_a) is a finite-step L² filtration of L (ContinuousRankLatticesAndFiltrations §3.2).
- (b) c(p) is a filtration and jets^g_q(c) is an L² filtration of Sub(q). The rank measure of c(p) does not depend on p, and ‖c(p)‖ does not depend on p.
- (c) ∫degree c is finite and nonnegative.
- (d) γ·c = (a ↦ γ·c_a), φ(c) = (a ↦ φ(c_a)) for a rank-preserving φ, and pull_q(c) = (a ↦ pull_q(c_a)) for q additive on K are saturated filtrations, with (γ·c)(p) = c(γp), φ(c)(p) = φ∘c(p) and pull_q(c)(p) = c((p₁^q, p₂^q)). ∫degree is unchanged by γ and φ and multiplied by q by pull_q.
- (e) For a finite-step filtration z, const(z) = (a ↦ const z_a) is a saturated filtration with const(z)(p) = z at every p and ∫degree const(z) = 0.

Route:

- (a) F(c_a) is decreasing, has finitely many values and is left-constant at every a. It is ⊤ below one level and ⊥ above another, so the moment conditions of ContinuousRankLatticesAndFiltrations §3.1 hold.
- (b) Apply (a) to F = fibre_p, which is monotone with fibre_p(const W) = W and fibre_p(const 0) = 0 (2.2(e), (f)), and to F = jets^g_q (2.3(e)). The rank of fibre_p(c_a) is rank c_a for every p (2.2(c)), so the rank functions agree; the norm is determined by the rank measure.
- (c) degree(c_a) ≥ 0 (2.2(d)), finitely many values, and degree 0 for const W and const 0 (2.2(f)).
- (d) 2.1(c), 2.2(h), (i) and 2.5. (e) 2.2(f).

*Needs:* 2.1, 2.2, 2.3, 2.5; ContinuousRankLatticesAndFiltrations §§3.1, 3.2 and 4.2.

**Checks.**

- *Constant families.* For z = 1_S, const(z) is const W for a ≤ 0, const S on (0, 1] and const 0 after. Its fibre at every p is 1_S, and jets^g_q(const(z)) = (a ↦ (z_a)^q).
- *Left-constancy is needed.* a ↦ const W for a < 0 and const 0 for a ≥ 0 is decreasing with finitely many values but is not left-constant at 0. Its fibres a ↦ W for a < 0, 0 for a ≥ 0 are not left-continuous at 0 (ContinuousRankLatticesAndFiltrations §3.1, Checks).

(AAC26, SF/SaturatedFiltration.lean for the definition and (a)–(c), SF/PullEqMul.lean for the rank measures.) Lean: `IsSaturatedFiltration`, `integratedDegree` and `fibreFiltration` (the fibre c(p)).

### Examples

Constant families; the tautological line O(−1) ⊂ O²; the family (X² + Y²)·Form over ℝ, saturated with full fibres and degree 2; the family of forms vanishing at p and its saturation const W; the Frobenius pullback of the tautological line, of degree 2 in characteristic 2.

### Dependencies

2.1 uses 1.1 and ContinuousRankLatticesAndFiltrations §§9.2 and 9.3. 2.2 uses 1.1, 1.3 and 2.1 and ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1. 2.3 uses 1.2, 2.1 and 2.2 and ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1. 2.4 uses 2.1 and ContinuousRankLatticesAndFiltrations §§1.3, 10.2 and 10.3. 2.5 uses 1.1, 2.1 and 2.2 and ContinuousRankLatticesAndFiltrations §§9.2 and 10.2. 2.6 uses 2.1, 2.2, 2.3 and 2.5 and ContinuousRankLatticesAndFiltrations §§3.1, 3.2 and 4.2.

## Layer 3: Meets and saturated joins over an infinite field

Throughout, M is a finite-mass system over a field K. Points of P¹(K) are represented by nonzero vectors, and for a finite set T of points, q_T = ∏_(s∈T) l_s is a K-valued form of degree card T.

### 3.1 Evaluation at finitely many points

Prove:

- (a) For every finite T ⊆ P¹(K) and A ∈ Sub(e + card T), rank A ≤ Σ_(s∈T) rank ev_s(A) + rank{f ∈ Form_e : q_T·f ∈ A}. For e = 0 the last term vanishes.
- (b) Let K be infinite, 𝔞 a graded family closed under linear forms and ϱ ≥ 0 with rank ev_s(𝔞(e)) ≤ ϱ for every point s and every e. Then rank sat(𝔞)(e) ≤ ϱ·e for every e.

Route:

- (a) Induct on T. For s ∈ T put A₁ = {f : l_s·f ∈ A}. Then rank A = rank ev_s(A) + rank A₁ (1.3(d)). For s′ ≠ s, ev_(s′)(A₁) ⊆ ev_(s′)(A), because ev_(s′)(l_s·f) = l_s(s′)·ev_(s′)(f) (1.1(c)) with l_s(s′) ≠ 0. Moreover {f : q_(T∖{s})·f ∈ A₁} = {f : q_T·f ∈ A}.
- (b) Each subspace {f : u·f ∈ 𝔞(e + m)} in the join defining sat(𝔞)(e), with u a product of nonzero linear forms, has ev_s of it inside ev_s(𝔞(e + m)) at every point s where u does not vanish. K is infinite, so there are e such points; (a) with A this subspace and T these e points gives rank ≤ ϱ·e. The join is directed (2.4(a)), and the rank of a directed join is the supremum of the ranks (ContinuousRankLatticesAndFiltrations §1.3(b)).

*Needs:* 1.1, 1.3, 2.4; ContinuousRankLatticesAndFiltrations §§1.3 and 10.2; Mathlib `Infinite.exists_notMem_finset`.

**Checks.**

- *One point.* For T = {s}, (a) is rank–nullity for ev_s and is an equality.
- *Infinitely many points are needed in (b).* Over F_2, in the system of all subspaces of the powers of K², let h = X·Y·(X + Y), which vanishes at the three points of P¹(F_2), and 𝔞(e) = Form_e(K) × h·Form_(e−3)(K), pairs of K-valued forms. It is closed under linear forms, and ev_s(𝔞(e)) ⊆ K × 0 has rank at most ϱ = 1 at every point. But rank 𝔞(e) = 2e − 3 > e for e ≥ 4. Here (a) still holds: for e + card T = 4 it reads 5 ≤ 3 + 2.

(AAC26, SF/TendstoCofinite.lean.)

### 3.2 Ranks and degrees of meets and saturated joins

Let K be infinite and 𝔟, 𝔟′ saturated families of finite degree. Prove:

- (a) 𝔟 ∧ 𝔟′ and 𝔟 ∨ 𝔟′ have finite degree, and rank(𝔟 ∨ 𝔟′) + rank(𝔟 ∧ 𝔟′) = rank 𝔟 + rank 𝔟′.
- (b) For every finite T ⊆ P¹(K),

      degree(𝔟 ∨ 𝔟′) + degree(𝔟 ∧ 𝔟′) + Σ_(s∈T) (rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) − rank(𝔟 ∧ 𝔟′)) ≤ degree(𝔟) + degree(𝔟′),

  and every term of the sum is nonnegative.
- (c) rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) → rank(𝔟 ∧ 𝔟′) along the cofinite filter on the points s of P¹(K).

Route: put ϱ = rank 𝔟 + rank 𝔟′ − rank(𝔟 ∧ 𝔟′).

- *Upper bound.* At every point s, ev_s(𝔟(e) + 𝔟′(e)) ⊆ fibre_s 𝔟 + fibre_s 𝔟′, of rank rank 𝔟 + rank 𝔟′ − rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) by 2.2(c) and modularity. This is at most ϱ, since fibre_s(𝔟 ∧ 𝔟′) ⊆ fibre_s 𝔟 ∩ fibre_s 𝔟′ has rank rank(𝔟 ∧ 𝔟′). So 3.1(b) gives rank(𝔟 ∨ 𝔟′)(e) ≤ ϱ·e.
- *Lower bounds.* Modularity of rank on 𝔟(e), 𝔟′(e) and 2.2(d) for the three families give rank(𝔟(e) + 𝔟′(e)) ≥ ϱ·e − degree(𝔟) − degree(𝔟′). They also give e·rank(𝔟 ∧ 𝔟′) − rank(𝔟(e) ∩ 𝔟′(e)) ≤ degree(𝔟) + degree(𝔟′).
- (a) Both families have finite degree, and rank(𝔟 ∨ 𝔟′) = ϱ by 2.2(g).
- (b) Apply 3.1(a) to A = 𝔟(e + card T) + 𝔟′(e + card T), where {f : q_T·f ∈ A} ⊆ (𝔟 ∨ 𝔟′)(e), and expand both sides with 2.2(d). Let e → ∞. The terms are nonnegative by the inclusion in the upper bound.
- (c) A nonnegative function on the points whose sums over finite sets are bounded, here by degree(𝔟) + degree(𝔟′) using (b) and 2.2(d), tends to 0 along the cofinite filter.

*Needs:* 2.2, 2.4, 3.1; ContinuousRankLatticesAndFiltrations §10.2; Mathlib `Filter.cofinite`, `OnePoint`.

**Checks.**

- *A line and the tautological line.* In the system of all subspaces of the powers of K², let 𝔟 be the tautological line (rank 1, degree 1) and 𝔟′ = const(K·(1, 0)) (rank 1, degree 0). Then 𝔟 ∨ 𝔟′ = const W and 𝔟 ∧ 𝔟′ = const 0 (2.4, Checks), and (a) reads 2 + 0 = 1 + 1. The fibres K·s and K·(1, 0) meet only at s = ∞. So (b) reads 0 + 0 + [∞ ∈ T] ≤ 1, with equality when ∞ ∈ T, and the sequence in (c) is 1 at ∞ and 0 elsewhere.
- *Constants.* For 𝔟 = const S and 𝔟′ = const S′, both sides of (a) are rank S + rank S′ by modularity in Sub(1), and every term of (b) vanishes.

(AAC26, SF/SatTendstoAtTopCiSup.lean and SF/TendstoCofinite.lean.)

### Examples

A family over F_2 that evaluation at the three rational points cannot bound; the tautological line against a constant line, where the degree inequality is an equality exactly when ∞ ∈ T.

### Dependencies

3.1 uses 1.1, 1.3 and 2.4 and ContinuousRankLatticesAndFiltrations §§1.3 and 10.2. 3.2 uses 2.2, 2.4 and 3.1 and ContinuousRankLatticesAndFiltrations §10.2.

## Layer 4: Data at points and their sections

Throughout, K is a field and M a finite-mass system over K.

### 4.1 Data at points and sections

*Data* E at k points consist, for each v < k, of:

- an invertible 2 × 2 matrix g_v over K, the first rows of g_v and g_w being non-proportional for v ≠ w;
- a filtration z_v;
- R_v ∈ ℕ such that z_v has integer steps within R_v.

Write λ_v = λ_(g_v), P_v = P_(g_v) (k distinct points), c^v_j for the local coefficients at g_v, ΣR = Σ_v R_v and V = ∏_v λ_v^(2R_v), a K-valued form of degree 2ΣR. A nonzero p ∈ K² is *off the points* if λ_v(p) ≠ 0 for every v. Define:

- the *sections* S(e) = {f ∈ Form_e : c^v_j(f) ∈ (z_v)_(R_v−j) for every v and every j < e}, the intersection over v of the local-condition subspaces LC_(g_v)(j ↦ (z_v)_(R_v−j))(e) of 1.2, whose levels increase with j;
- the *stacked jet map* co_e : Form_e → W^κ, f ↦ (c^v_j(f))_(v, j<2R_v), with κ = ⊔_v {0, …, 2R_v − 1} of size 2ΣR, and Λ_E = ∏_v ∏_(j<2R_v) (z_v)_(R_v−j) ∈ Sub(κ);
- ρ_0 = 0 and ρ_e = rank S(e) − rank S(e − 1) for e ≥ 1.

Prove:

- (a) S(e) is distinguished, S(e) = co_e⁻¹(Λ_E) for every e, and the conditions with j ≥ 2R_v are empty.
- (b) For k = 0, S(e) = Form_e; S(0) = 0.

Route: (z_v)_(R_v−j) = W for j ≥ 2R_v by integer steps, and c^v_j(f) = 0 ∈ (z_v)_(R_v−j) for j ≥ e. Local-condition subspaces are distinguished (1.2), and so are intersections and preimages.

*Needs:* 1.2; ContinuousRankLatticesAndFiltrations §§3.1 and 9.1.

**Checks.**

- *Trivial filtrations.* If every z_v = 0, with any R_v, the conditions are c^v_j = 0 for j < R_v. So S(e) = ∏_v λ_v^(R_v)·Form_(e−ΣR) for e ≥ ΣR (1.4 with q_v = R_v) and S(e) = 0 for e ≤ ΣR, of rank max(e − ΣR, 0)·mass.
- *One point.* For k = 1, data (g, z, R) and P = P_g, the local coefficients identify S(e) with ∏_(j<e) z_(R−j), of rank Σ_(j<e) rank z_(R−j).
- *Single jumps.* For z_v = const_(c_v) with integers −R_v ≤ c_v ≤ R_v, the condition at P_v is vanishing to order R_v − c_v ∈ [0, 2R_v].

(AAC26, SF/Data.lean for the definitions, FH/TruncTerm.lean for co_e and Λ_E, SF/SaturatedHull.lean for (a).) Lean: `PointData` for data, `PointData.IsValid` for its conditions and `PointData.sections` for S(e).

### 4.2 Closure and division

Prove: l·S(e) ⊆ S(e + 1) for every linear form l, and {f ∈ Form_e : l·f ∈ S(e + 1)} = S(e) if l vanishes at no P_v.

Route: 1.2(d) at each point, since the levels j ↦ (z_v)_(R_v−j) increase.

*Needs:* 1.2, 4.1.

**Checks.**

- *The hypothesis is needed.* For one point with z = 0 and R = 1, the only condition is c_0 = 0, so S(e) = λ_g·Form_(e−1). Then λ_g·1 ∈ S(2) while 1 ∉ S(1) = 0.
- *k = 0.* Every nonzero l vanishes at no P_v, and the statement is {f : l·f ∈ Form_(e+1)} = Form_e.

(AAC26, SF/SaturatedHull.lean.)

### 4.3 Interpolation and the rank of sections

Prove, for every e ∈ ℕ:

- (a) co_(e+2ΣR) : Form_(e+2ΣR) → W^κ is onto, with kernel V·Form_e. So S(e + 2ΣR) = co_(e+2ΣR)⁻¹(Λ_E) contains V·Form_e.
- (b) rank S(e + 2ΣR) = e·mass + Σ_v (m(z_v) + R_v·mass).

Route: (a) is 1.4 with q_v = 2R_v and 4.1(a). (b) is the rank formula of 1.4 with rank Λ_E = Σ_v Σ_(−R_v<i≤R_v) rank (z_v)_i (ContinuousRankLatticesAndFiltrations §10.2) and the formula for m(z_v) in the Conventions.

*Needs:* 1.4, 4.1; ContinuousRankLatticesAndFiltrations §§4.3 and 10.2.

**Checks.**

- *One point.* rank S(e + 2R) = Σ_(j<e+2R) rank z_(R−j) = Σ_(−R<i≤R) rank z_i + e·mass = m(z) + R·mass + e·mass.
- *Trivial filtrations.* rank S(e + 2ΣR) = (e + ΣR)·mass = e·mass + Σ_v (0 + R_v·mass).

(AAC26, SF/SaturatedHull.lean, FH/ExistsIdealMvPolynomial.lean.) Lean: `PointData.rank_sections_add` states (b).

### 4.4 Evaluation off the points and the specialisation

Define the *level index* n(a) = max(ΣR − ⌈a⌉ + 1, 0) for a ∈ ℝ. For p off the points, the *specialisation* spec_p is a ↦ ev_p(S(n(a))); for other p, spec_p = 0. Prove:

- (a) For p off the points and e ≥ 1, S(e) ∩ ker ev_p = l_p·S(e − 1), so rank ev_p(S(e)) = ρ_e.
- (b) For p off the points and e > 2ΣR, ρ_e = mass and ev_p(S(e)) = W.
- (c) For every nonzero p, ev_p(S(e)) ⊆ ev_p(S(e + 1)). So ρ is nondecreasing whenever some point is off the points.
- (d) spec_p is a filtration with integer steps within ΣR.

Route:

- (a) l_p vanishes at no P_v, as p is off the points; 4.2 and 1.3(b) give the kernel, and rank–nullity gives the rank.
- (b) By 4.3(b), ρ_e = mass for e > 2ΣR; a subspace of W of rank mass is W.
- (c) Choose l with l(p) ≠ 0; 4.2 and 1.1(c).
- (d) The values decrease by (c), are W for a ≤ −ΣR by (b), are ev_p(S(0)) = 0 for a > ΣR, and depend on ⌈a⌉ only.

*Needs:* 1.1, 1.3, 4.1, 4.2, 4.3; ContinuousRankLatticesAndFiltrations §§3.1 and 10.2.

**Checks.**

- *One point.* At g = 1, a point p ≠ P = (0, 1) has p₁ ≠ 0, and ev_p(f) = Σ_j f_j·p₁^j·p₂^(e−1−j) with f_j ∈ z_(R−j). The last coefficient p₁^(e−1) is nonzero and the levels increase, so ev_p(S(e)) = z_(R−e+1) and spec_p = z. At P itself ev_P(S(e)) = z_R, smaller: at the points, evaluation of sections does not compute the fibre (5.4, Checks).
- *Trivial filtrations.* ev_p(S(n)) = W exactly when n > ΣR, that is a ≤ 0, so spec_p = 0.
- *Single jumps.* spec_p = const_(Σ_v c_v) off the points.

(AAC26, SF/SaturatedHull.lean, FH/EHp.lean.)

### 4.5 Generated sections

For e ≤ e′, the *generated sections* are G(e, e′) = Σ_μ μ·S(e) ⊆ Form_(e′), over the monomials μ of degree e′ − e. Prove:

- (a) G(e, e) = S(e), G(e, e′) ⊆ S(e′) and G(e₁, e″) ⊆ G(e₂, e″) for e₁ ≤ e₂ ≤ e″.
- (b) ev_p(G(e, e′)) = ev_p(S(e)) for every nonzero p.
- (c) *Kernel lemma.* Let K be infinite, l a nonzero linear form and e ≤ e′. Then {f ∈ S(e′) : l·f ∈ G(e, e′ + 1)} = G(e, e′).
- (d) For K infinite, rank G(e, e + j) = rank S(e) + j·ρ_e, and G(e, e′) = S(e′) for 2ΣR < e ≤ e′.

Route:

- (a) 4.2, applied with the monomials X and Y.
- (b) Some monomial does not vanish at p; ev_p(μ·f) = μ(p)·ev_p(f).
- (c) Induct on e′. For e′ = e both sides are S(e). Let e′ > e. Since K is infinite, choose p off the points with l(p) ≠ 0. Every monomial of degree e′ + 1 − e is a combination of l·μ and l_p·μ with μ of degree e′ − e, so l·f = l·g₁ + l_p·g₂ with g₁, g₂ ∈ G(e, e′). By 1.3(c), g₂ = l·h and f − g₁ = l_p·h. Now f − g₁ ∈ S(e′), so h ∈ S(e′ − 1) by 4.2, and l·h = g₂ ∈ G(e, e′). The case e′ − 1 gives h ∈ G(e, e′ − 1), and f = g₁ + l_p·h ∈ G(e, e′).
- (d) For p off the points, l_p·f ∈ G(e, e′ + 1) forces f ∈ S(e′) by 4.2, so (c) with l = l_p gives G(e, e′ + 1) ∩ ker ev_p = l_p·G(e, e′). The image ev_p(G(e, e′ + 1)) = ev_p(S(e)) has rank ρ_e (4.4(a)). Rank–nullity and induction on j give the formula. For e > 2ΣR, ρ_e = mass, so G(e, e′) ⊆ S(e′) have equal ranks by 4.3(b), and are equal.

*Needs:* 1.1, 1.3, 4.2, 4.3, 4.4; ContinuousRankLatticesAndFiltrations §10.2; Mathlib `Infinite.exists_notMem_finset`.

**Checks.**

- *One point.* G(e, e + j) consists of the forms whose first e local coefficients lie in z_R, …, z_(R−e+1) and whose next j lie in z_(R−e+1). Its rank is rank S(e) + j·rank z_(R−e+1) = rank S(e) + j·ρ_e.
- *Generated sections need not be all sections.* For one point at g = 1 with z = 1_S and R = 1, S(1) = S and S(2) = S × W, while G(1, 2) = X·S + Y·S = S × S. So G(1, 2) ≠ S(2) when S ≠ W, and rank G(1, 2) = 2·rank S = rank S(1) + ρ_1, as (d) requires.

(AAC26, SF/SaturatedHull.lean.) Lean: `PointData.generatedSections`.

### 4.6 Dependence on the data, equivariance and generation

Prove:

- (a) *Dependence.* Let E′ be data at k′ points and ι an injection of the indices of E into those of E′, such that g_v and g′_(ι(v)) have proportional first rows, z′_(ι(v)) = shift_(q_v)(z_v) and R′_(ι(v)) = R_v + q_v for integers q_v, and z′_w = 0 and R′_w = 0 for w outside the image. Then E and E′ have the same sections in every degree.
- (b) *Equivariance.* For γ ∈ GL₂(K), the data (g_v·γ, z_v, R_v) have sections γ·S(e) = {f∘γ : f ∈ S(e)}. For a rank-preserving morphism φ from M to a finite-mass system over K, the data (g_v, φ∘z_v, R_v) have sections φ(S(e)). For a lax morphism ψ, ψ(S(e)) lies in the sections of (g_v, ψ∘z_v, R_v).
- (c) *Generation.* If every value of every z_v lies in the family generated by a set 𝒰 of one-coordinate subspaces (ContinuousRankLatticesAndFiltrations §9.4), then so do every S(e), every G(e, e′) and the values of every spec_p.

Route:

- (a) At ι(v) the levels are (z′)_(R′−j) = (z_v)_(R_v−j), and proportional first rows give the same local-condition subspaces (1.2(c)). At w outside the image the levels 0_(−j) are W.
- (b) The local coefficients at g·γ are c^(gγ)(f) = c^g(f∘γ⁻¹). A rank-preserving morphism commutes with images and preimages under matrices and with intersections (ContinuousRankLatticesAndFiltrations §§9.3 and 12.1). A lax morphism is monotone with t·ψ(A) ⊆ ψ(tA) and ψ(t⁻¹B) ⊆ t⁻¹ψ(B) (ContinuousRankLatticesAndFiltrations §12.4(a)), so it maps an intersection of preimages of products of levels into the corresponding intersection for ψ∘z_v.
- (c) The generated family is closed under intersections, sums, images and preimages under matrices.

*Needs:* 1.2, 4.1, 4.4, 4.5; ContinuousRankLatticesAndFiltrations §§3.2, 3.4, 9.3, 9.4, 12.1 and 12.4.

**Checks.**

- *Raising a radius.* For z = 0 and q = 1, the data (g, 0, 0) and (g, const_1, 1) have the same sections Form_e: at the second, every level (const_1)_(1−j) is W.
- *Second rows.* (g, z, R) and (g′, z, R) with the first row of g′ equal to that of g have the same sections, as (a) with ι the identity and q = 0.

(AAC26, SF/SubSat.lean for (a) and (b), SF/ValueEqZero.lean for the lax case, SF/SaturatedHull.lean for (c).)

### Examples

Trivial filtrations, whose sections are the forms vanishing to order R_v at P_v; one point, where the sections are products of the levels; single jumps; the data with no points, whose sections are all forms.

### Dependencies

4.1 uses 1.2 and ContinuousRankLatticesAndFiltrations §§3.1 and 9.1. 4.2 uses 1.2 and 4.1. 4.3 uses 1.4 and 4.1 and ContinuousRankLatticesAndFiltrations §§4.3 and 10.2. 4.4 uses 1.1, 1.3 and 4.1–4.3 and ContinuousRankLatticesAndFiltrations §§3.1 and 10.2. 4.5 uses 1.1, 1.3 and 4.2–4.4 and ContinuousRankLatticesAndFiltrations §10.2. 4.6 uses 1.2, 4.1, 4.4 and 4.5 and ContinuousRankLatticesAndFiltrations §§3.2, 3.4, 9.3, 9.4, 12.1 and 12.4.

## Layer 5: Hull families and the saturated filtration

Throughout, K is an infinite field, M a finite-mass system over K and E data at k points, with the notation of Layer 4. Since K is infinite, points off the points exist, and points off the points avoiding any further finite set exist.

### 5.1 Hull families

For e ∈ ℕ put ẽ = min(e, 2ΣR + 1). The *hull family* H_e has H_e(0) = 0 and, for e′ ≥ 1,

    H_e(e′) = {f ∈ Form_(e′) : V·f ∈ G(ẽ, e′ + 2ΣR)}.

Prove:

- (a) Every H_e is saturated.
- (b) e ↦ H_e is increasing, H_0 = const 0, and H_e = const W for e > 2ΣR.
- (c) S(e′) ⊆ H_e(e′) for e′ ≤ e, and G(e, e′) ⊆ H_e(e′) for e ≤ e′.

Route:

- (a) *Closure.* V·(l·f) = l·(V·f), and l·G(ẽ, n) ⊆ G(ẽ, n + 1). *Saturation.* Let l ≠ 0 and l·f ∈ H_e(e′ + 1). Then V·f ∈ S(e′ + 2ΣR) by 4.3(a), and l·(V·f) ∈ G(ẽ, e′ + 1 + 2ΣR). The kernel lemma 4.5(c) gives V·f ∈ G(ẽ, e′ + 2ΣR), so f ∈ H_e(e′). The degree e′ = 0 is immediate, as Form_0 = 0.
- (b) G(e₁, n) ⊆ G(e₂, n) for e₁ ≤ e₂ (4.5(a)). S(0) = 0, so G(0, n) = 0 and H_0(e′) = {f : V·f = 0} = 0 (1.1(a)). For e > 2ΣR, ẽ = 2ΣR + 1 and G(ẽ, e′ + 2ΣR) = S(e′ + 2ΣR) ⊇ V·Form_(e′) (4.5(d), 4.3(a)).
- (c) For e′ ≤ 2ΣR + 1, e′ ≤ ẽ, and V·S(e′) ⊆ G(e′, e′ + 2ΣR) ⊆ G(ẽ, e′ + 2ΣR), V being a combination of monomials of degree 2ΣR. For e′ > 2ΣR + 1, H_e = const W by (b). The second claim is the same computation for e ≤ 2ΣR + 1, and (b) otherwise.

*Needs:* 1.1, 4.3, 4.5; 2.1 for the definition of saturation.

**Checks.**

- *k = 0.* ΣR = 0 and V = 1, so H_0 = const 0 and H_e = const W for e ≥ 1.
- *One point.* For k = 1 with data (g, z, R), H_e = const z_(R−e+1) (5.2, Checks).

(AAC26, SF/Data.lean for the definition, SF/SaturatedHull.lean for (a)–(c).) Lean: `PointData.hull`.

### 5.2 Minimality

For every saturated 𝔟, H_e ≤ 𝔟 exactly when S(e) ⊆ 𝔟(e). So H_e is the least saturated family that contains S(e) in degree e, and data with the same sections in degree e, at any points, have the same H_e.

Route: S(e) ⊆ H_e(e) by 5.1(c). Conversely let S(e) ⊆ 𝔟(e) and p off the points. For d ≤ e, l_p^(e−d)·S(d) ⊆ S(e) ⊆ 𝔟(e), so S(d) ⊆ 𝔟(d) by saturation of 𝔟. Hence G(ẽ, n) ⊆ 𝔟(n) by closure, since ẽ ≤ e. If f ∈ H_e(e′), then V·f ∈ 𝔟(e′ + 2ΣR), and f ∈ 𝔟(e′) by 2.1(a), V being a product of linear forms.

*Needs:* 2.1, 4.2, 5.1.

**Checks.**

- *One point.* S(e) contains s·λ_g^(e−1) for s ∈ z_(R−e+1), whose only nonzero local coefficient is the last. So H_e(e) contains it, the constant s lies in H_e(1) by saturation, and const z_(R−e+1) ≤ H_e. Conversely const z_(R−e+1) is saturated and contains S(e) ≅ ∏_(j<e) z_(R−j), since the levels increase. So H_e = const z_(R−e+1).
- *Trivial filtrations.* S(e) = 0 for e ≤ ΣR gives H_e = const 0 for e ≤ ΣR. For e > ΣR, S(e) contains ∏_v λ_v^(R_v)·w for w ∈ W, so H_e = const W.

(AAC26, SF/SaturatedHull.lean, SF/OtherEqOfForallGeIff.lean.)

### 5.3 Rank, degree and fibres of hull families

Prove:

- (a) rank H_e = ρ_e, and H_e has finite degree with degree(H_e) ≤ e·ρ_e − rank S(e).
- (b) fibre_p(H_e) = ev_p(S(e)) for p off the points.
- (c) fibre_p(H_e) = ev_p(H_e(e)) for every nonzero p.

Route:

- (a) For e ≤ 2ΣR + 1 and e′ ≥ e, G(e, e′) ⊆ H_e(e′) and V·H_e(e′) ⊆ G(e, e′ + 2ΣR). By 4.5(d) and 1.1(a), rank S(e) + (e′ − e)·ρ_e ≤ rank H_e(e′) ≤ rank S(e) + (e′ + 2ΣR − e)·ρ_e. These are bounds ρ_e·e′ ± C for e′ ≥ e, so 2.2(g) gives rank H_e = ρ_e, and the lower bound gives e′·ρ_e − rank H_e(e′) ≤ e·ρ_e − rank S(e). For e > 2ΣR + 1, H_e = const W, of degree 0, and ρ_e = mass.
- (b) ev_p(S(e)) ⊆ ev_p(H_e(e)) ⊆ fibre_p(H_e). The outer two have rank ρ_e (4.4(a), 2.2(c)), so they are equal.
- (c) ev_p(H_e(e)) ⊆ fibre_p(H_e), of rank ρ_e. By 2.2(a), rank ev_p(H_e(e)) = rank H_e(e) − rank H_e(e − 1) for e ≥ 1, the same for every nonzero p. At a point p′ off the points it equals ρ_e by (b). So both sides have rank ρ_e and are equal. For e = 0 both are 0.

*Needs:* 1.1, 2.2, 4.4, 4.5, 5.1.

**Checks.**

- *One point.* rank H_e = rank z_(R−e+1) = ρ_e, degree(H_e) = 0 ≤ e·rank z_(R−e+1) − Σ_(j<e) rank z_(R−j), which is nonnegative because the levels increase.
- *At the point itself.* For one point, fibre_P(H_e) = z_(R−e+1), while ev_P(S(e)) = z_R. So (b) needs p off the points, and (c) evaluates the hull, not the sections.

(AAC26, SF/SaturatedHull.lean.)

### 5.4 The saturated filtration of the data

The *saturated filtration* of E is h_E : a ↦ H_(n(a)), with the level index n of 4.4, and its fibres are the h_E(p) (2.6). Prove:

- (a) h_E is a saturated filtration of forms, and h_E(p) = spec_p for p off the points.
- (b) For nonzero p and j ∈ ℕ, h_E(p)_(ΣR−j) = fibre_p(H_(j+1)). h_E(p) has integer steps within ΣR.
- (c) For nonzero p and every e, rank S(e) = Σ_(j<e) rank h_E(p)_(ΣR−j).
- (d) For nonzero p, m(h_E(p)) = Σ_v m(z_v), and

      2·Σ_(1≤e≤2ΣR) rank S(e) = ‖h_E(p)‖² + (2ΣR + 1)·Σ_v m(z_v) + ΣR(ΣR + 1)·mass.

  So the rank measure and the norm of h_E(p) do not depend on p.

Route:

- (a) The values H_(n(a)) are finitely many, decrease by 5.1(b), depend on ⌈a⌉ only, are const W for a ≤ −ΣR and H_0 = const 0 for a > ΣR, and have finite degree by 5.3(a). Off the points, 5.3(b).
- (b) n(ΣR − j) = j + 1. The fibre has rank ρ_(j+1) for every nonzero p (2.2(c), 5.3(a)), and the values depend on ⌈a⌉ only.
- (c) The ranks are ρ_1, …, ρ_e, which sum to rank S(e).
- (d) For integer steps within ΣR, m(y) = Σ_(j<2ΣR) rank y_(ΣR−j) − ΣR·mass, which is rank S(2ΣR) − ΣR·mass by (c), and Σ_v m(z_v) by 4.3(b) at e = 0. The second identity is the second moment of the rank measure, which lives on the integers of [−ΣR, ΣR] with mass rank y_i − rank y_(i+1) at i, rewritten with (c).

*Needs:* 2.2, 2.6, 4.3, 4.4, 5.1, 5.3; ContinuousRankLatticesAndFiltrations §§4.2, 4.3 and 5.1.

**Checks.**

- *Trivial filtrations.* H_e = const 0 for e ≤ ΣR and const W after (5.2, Checks), so h_E(a) = const W for a ≤ 0 and const 0 for a > 0, and h_E(p) = 0 at every nonzero p, the P_v included. The identity in (d) reads 2·mass·(1 + ⋯ + ΣR) = ΣR(ΣR + 1)·mass.
- *One point.* h_E = const(z) (2.6(e)), since H_(n(a)) = const z_⌈a⌉. So h_E(p) = z at every nonzero p, also at P, where ev_P(S(e)) = z_R is smaller.
- *k = 0.* h_E(p) = 0 at every nonzero p.

(AAC26, SF/SaturatedHull.lean for (a), SF/ValueEqZero.lean for (b)–(d).) Lean: `PointData.saturatedFiltration` is h_E, and `fibreFiltration` at p of it is h_E(p).

### 5.5 Radii and shifts

Let E and E′ be as in 4.6(a), except that the radii R′_w of E′ are arbitrary, subject only to E′ being data. Prove, for every real a and nonzero p:

- (a) (h_(E′))_(a + Σ_v q_v) = (h_E)_a and h_(E′)(p) = shift_(Σ_v q_v)(h_E(p)).
- (b) In particular, replacing the radii R_v by any R′_v within which the z_v have integer steps does not change h_E. So the sections depend only on the points, the z_v and the R_v, and h_E only on the points and the z_v; the second rows of the g_v never matter.

Route:

- *Raising one radius.* Raising R_v by 1 replaces S(e) by λ_v·S(e) in degree e + 1: at P_v by 1.2(e), and at the other points by 4.2. It changes n(a) to n(a) + 1, or keeps it 0. A saturated family contains λ_v·S(e) in degree e + 1 exactly when it contains S(e) in degree e, so H′_(e+1) = H_e by 5.2, and H′_0 = H_0 = const 0. Induct, comparing two choices of radii with their maximum.
- *Shifts.* By the statement on radii, take R_v + 2·abs(q_v) as radii of E, and R_v + 2·abs(q_v) + q_v at ι(v) and 0 elsewhere as radii of E′. The z_v and shift_(q_v)(z_v) have integer steps within these. Then the sections agree by 4.6(a), so H′_e = H_e for every e by 5.2. The sums of the radii differ by Σ_v q_v, so n′(a + Σ_v q_v) = n(a). The fibres follow from the definition of the shift.

*Needs:* 1.2, 4.2, 4.6, 5.2, 5.4; ContinuousRankLatticesAndFiltrations §3.2.

**Checks.**

- *One point.* For (g, shift_q(z), R + q), h_(E′)(p) = shift_q(z) = shift_q(h_E(p)).
- *Adding a point with z = 0.* Adding a point w with z_w = 0 and R_w = 0 changes neither the sections nor h_E; with R_w = 1 the sections change (vanishing at P_w) but h_E does not.

(AAC26, SF/SubSat.lean, SF/OtherEqOfForallGeIff.lean.)

### 5.6 Monotonicity

Prove, for nonzero p:

- (a) ⋂_v (z_v)_(a_v) ⊆ h_E(p)_(Σ_v a_v) for all reals a_v.
- (b) If E′ has the points of E and z_v ≤ z′_v levelwise for every v, then (h_E)_a ≤ (h_(E′))_a for every a.

Route:

- (a) If ⌈a_v⌉ > R_v for some v, the left side is 0. Otherwise put j_v = R_v − ⌈a_v⌉ ≥ 0 and e = 1 + Σ_v j_v. For w in the left side, the form w·∏_v λ_v^(j_v) lies in S(e): its local coefficients at P_v vanish below j_v and are multiples of w from there on, and w ∈ (z_v)_(R_v−j_v) ⊆ (z_v)_(R_v−j) for j ≥ j_v. So it lies in H_e(e) (5.1(c)), the constant form w lies in H_e(1) by saturation, and w ∈ fibre_p(H_e) = h_E(p)_(ΣR−Σ_v j_v) by 5.4(b). Finally ΣR − Σ_v j_v = Σ_v ⌈a_v⌉ ≥ Σ_v a_v.
- (b) By 5.5 take the matrices of E′ equal to those of E and, in both, the radii max(R_v, R′_v). Then S(e) ⊆ E′.S(e) ⊆ H′_e(e), so H_e ≤ H′_e by 5.2, and the level index is the same for both.

*Needs:* 1.2, 2.1, 5.1, 5.2, 5.4, 5.5.

**Checks.**

- *Two points.* (a) reads (z_0)_a ∩ (z_1)_b ⊆ h_E(p)_(a+b). With the first moments of 5.4(d) this identifies h_E(p) with the convolution z_0 ⊞ z_1, which is proved below.
- *No points.* The empty intersection is W, and (a) reads W ⊆ h_E(p)_0, true for h_E(p) = 0.

(AAC26, SF/StepBound.lean for (a), SF/SubSat.lean for (b).)

### 5.7 Equivariance and generation

Prove:

- (a) For γ ∈ GL₂(K), the data (g_v·γ, z_v, R_v) have saturated filtration a ↦ γ·(h_E)_a and fibres p ↦ h_E(γp).
- (b) For a rank-preserving morphism φ from M to a finite-mass system over K, the data (g_v, φ∘z_v, R_v) have fibres φ∘h_E(p).
- (c) For a lax morphism ψ from M to a finite-mass system over K, the data (g_v, ψ∘z_v, R_v) have ‖h(p)‖ ≥ ‖h_E(p)‖ at every nonzero p.
- (d) *Generation.* If every value of every z_v lies in the family generated by a set 𝒰 of one-coordinate subspaces, then so does every H_e(e′), and every value of every h_E(p), p ≠ 0.

Route:

- (a) The sections are the γ·S(e) (4.6(b)), and 𝔟 ↦ γ·𝔟 is an order isomorphism of saturated families (2.1(c)), so the least saturated family containing γ·S(e) in degree e is γ·H_e (5.2). The fibres by 2.2(h).
- (b) φ commutes with images and preimages under matrices, sums and intersections, so the S(e), G(e, e′) and H_e(e′) of the new data are the images under φ of those of E (4.6(b)). The fibres are the ev_p(H_e(e)) by 5.3(c), and φ commutes with ev_p.
- (c) ψ maps S(e) into the new sections (4.6(b)) and preserves rank, so the new sections have at least the same ranks. ψ∘z_v has the rank measure of z_v, so the same first moment, and the mass is unchanged. Compare the identities of 5.4(d) for both data.
- (d) 4.6(c), with V·(·) and preimages; for the fibres, 5.3(c), since ev_p is a matrix.

*Needs:* 2.1, 2.2, 4.6, 5.2, 5.3, 5.4; ContinuousRankLatticesAndFiltrations §§3.4, 9.4, 12.1 and 12.4.

**Checks.**

- *A translation of P¹.* For γ = [[1, −a], [0, 1]] and one point at 0 (g = 1), g·γ = γ has its point at a, and h(p) = h_E(γp) = z at every nonzero p.
- *A lax morphism can raise the norm.* In the system of all subspaces of the powers of V = K² (rank the dimension, mass 2), take the points 0 and ∞ with the filtrations 1_(ℓ₁) and 1_(ℓ₂) for distinct lines and radii 1. The sections are {f : f_0 ∈ ℓ₁, f_(e−1) ∈ ℓ₂}, of ranks 0, 2, 4, 6 in degrees 1–4, so ‖h_E(p)‖² = 2·12 − 5·2 − 6·2 = 2 by 5.4(d). For a third line ℓ, the lax morphism S ↦ ((S + ℓ)/ℓ) × (S ∩ ℓ) to the graded system of V ⊇ ℓ ⊇ 0 (ContinuousRankLatticesAndFiltrations §12.4, Checks) sends both lines to U = V/ℓ × 0. The new sections have ranks 1, 2, 4, 6, so the new norm² is 2·13 − 10 − 12 = 4 > 2.

(AAC26, SF/SubSat.lean for (a) and (b), SF/ValueEqZero.lean for (c), SF/SaturatedHull.lean for (d).)

### Examples

Hulls of one point, H_e = const z_(R−e+1), and its saturated filtration const(z); trivial filtrations, whose saturated filtration has fibre 0 everywhere; shifted and translated data; the lax graded map of a two-step chain, which raises the norm of the fibre.

### Dependencies

5.1 uses 1.1, 2.1, 4.3 and 4.5. 5.2 uses 2.1, 4.2 and 5.1. 5.3 uses 1.1, 2.2, 4.4, 4.5 and 5.1. 5.4 uses 2.2, 2.6, 4.3, 4.4, 5.1 and 5.3 and ContinuousRankLatticesAndFiltrations §§4.2, 4.3 and 5.1. 5.5 uses 1.2, 4.2, 4.6, 5.2 and 5.4 and ContinuousRankLatticesAndFiltrations §3.2. 5.6 uses 1.2, 2.1, 5.1, 5.2, 5.4 and 5.5. 5.7 uses 2.1, 2.2, 4.6 and 5.2–5.4 and ContinuousRankLatticesAndFiltrations §§3.4, 9.4, 12.1 and 12.4.

## Layer 6: Jet pairings and the slope inequality

Throughout, M is a finite-mass system over a field K. Sections 6.1, 6.2 and 6.5(a) hold over every field; the rest of the layer takes K infinite. For q ∈ ℕ, Sub(q) is a continuous rank lattice of total rank q·mass, and its L² filtrations form a Hadamard space with a cone structure, pairing ⟨·,·⟩ and box sum ⊞ = ∗ (ContinuousRankLatticesAndFiltrationsPartII §7.2).

### 6.1 Product filtrations

For filtrations y_0, …, y_(q−1) of Sub(1), the *product filtration* is ∏_i y_i : a ↦ ∏_i (y_i)_a ∈ Sub(q). For a filtration z, put Π_q z = ∏_(i<q) shift_i(z), with values ∏_(i<q) z_(a−i), and z^q = ∏_(i<q) z. Prove, for filtrations x_i, y_i, z, z′ and t ≥ 0:

- (a) ∏_i y_i is an L² filtration of Sub(q), with rank function a ↦ Σ_i rank (y_i)_a.
- (b) The joint rank measure of ∏_i x_i and ∏_i y_i is Σ_i ν_(x_i, y_i). So ⟨∏_i x_i, ∏_i y_i⟩ = Σ_i ⟨x_i, y_i⟩, d(∏_i x_i, ∏_i y_i)² = Σ_i d(x_i, y_i)² and m(∏_i x_i) = Σ_i m(x_i).
- (c) ∏_i (x_i ⊞ y_i) = (∏_i x_i) ⊞ (∏_i y_i), ∏_i (t·y_i) = t·∏_i y_i and ∏_i shift_c(y_i) = shift_c(∏_i y_i).
- (d) d(Π_q z, Π_q z′)² = q·d(z, z′)², m(Π_q z) = q·m(z) + mass·q(q − 1)/2, and Π_q(z ⊞ z′) = (Π_q z) ⊞ (z′)^q. The map z ↦ Π_q z sends the geodesic point p_t(z, z′) of ContinuousRankLatticesAndFiltrationsPartII §1.1 to p_t(Π_q z, Π_q z′).

Route:

- (a) Rank is additive on products (ContinuousRankLatticesAndFiltrations §10.2). Products commute with codirected meets and directed joins: the product of the meets lies in the meet of the products, and both have rank equal to the sum of the infima (ContinuousRankLatticesAndFiltrations §1.3(b)), so they are equal by strict monotonicity. The conditions of ContinuousRankLatticesAndFiltrations §3.1 follow by summing.
- (b) A meet of products is the product of the meets, so rank((∏_i x_i)_a ∩ (∏_i y_i)_b) = Σ_i rank((x_i)_a ∩ (y_i)_b). Uniqueness of the joint rank measure (ContinuousRankLatticesAndFiltrations §4.2) and ContinuousRankLatticesAndFiltrations §§4.3 and 5.1.
- (c) For ⊞ apply the criterion ContinuousRankLatticesAndFiltrationsPartII §4.2(f) to w = ∏_i (x_i ⊞ y_i): by (b) and ContinuousRankLatticesAndFiltrationsPartII §4.2(a), ‖w‖² = ‖∏x‖² + ‖∏y‖² + 2⟨∏x, ∏y⟩ = ‖∏x ⊞ ∏y‖² and ⟨w, ∏x⟩ + ⟨w, ∏y⟩ = ‖w‖². Dilations and shifts are computed level by level.
- (d) (b) and (c), with shifts acting by isometries and x ⊞ const_c = shift_c(x) (ContinuousRankLatticesAndFiltrations §7.2(a)). z ↦ Π_q z multiplies all distances by √q, and maps of CAT(0) spaces that preserve distances preserve geodesic points (ContinuousRankLatticesAndFiltrationsPartII §1.1), after rescaling the target metric by 1/√q.

*Needs:* ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1, 7.2, 9.2 and 10.2; ContinuousRankLatticesAndFiltrationsPartII §§1.1, 4.2 and 7.2.

**Checks.**

- *Shifted and unshifted powers differ.* Π_q 0 has rank measure mass·Σ_(i<q) δ_i, while 0^q = const_0 in Sub(q) has rank measure q·mass·δ_0. So m(Π_q 0) = mass·q(q − 1)/2 and m(0^q) = 0.
- *Distance.* d(Π_q const_0, Π_q const_1)² = q·d(const_0, const_1)² = q·mass.

(AAC26, SF/SaturatedFiltration.lean for Π_q z, SF/PullEqMul.lean for (d).) Product filtrations belong with the maps of lattices of ContinuousRankLatticesAndFiltrationsPartII Layer 8, which does not state them; they are stated here, at the generality of every finite-mass system.

### 6.2 Jet pairings of saturated families

For saturated 𝔟, invertible g and z with integer steps within R, put

    j_g(𝔟; z, R) = rank(jets^g_(2R)(𝔟) ∩ ∏_(i<2R) z_(R−i)) − R·rank 𝔟,

whose first term is the supremum over e of rank(jet^g_(2R)(𝔟(e)) ∩ ∏_(i<2R) z_(R−i)) by 2.3(f). For every filtration z, the *jet pairing* of 𝔟 at P_g is

    J_g(𝔟; z) = lim_(q→∞) (1/q)·(⟨1_(jets^g_q(𝔟)), Π_q z⟩ − ⟨1_(jets^g_q(𝔟)), Π_q 0⟩).

Prove, for saturated 𝔟 and invertible g:

- (a) j_g(𝔟; z, R) does not depend on R among the R within which z has integer steps.
- (b) The limit defining J_g(𝔟; z) exists for every filtration z, and J_g(𝔟; z) = j_g(𝔟; z, R) when z has integer steps within R.
- (c) J_g(const S; z) = ⟨1_S, z⟩, J_g(𝔟; 0) = 0 and J_g(𝔟; shift_a(z)) = J_g(𝔟; z) + a·rank 𝔟. J_g(𝔟; z) is monotone in z for the levelwise order, and abs(J_g(𝔟; z) − J_g(𝔟; z′)) ≤ (rank 𝔟)^(1/2)·d(z, z′).
- (d) J_g(𝔟; z) depends on g only through the point P_g. J_(gγ)(γ·𝔟; z) = J_g(𝔟; z) for γ ∈ GL₂(K), and J_g(φ(𝔟); φ∘z) = J_g(𝔟; z) for a rank-preserving morphism φ.
- (e) *Averaging.* J_g(𝔟; z) = ∫_0^1 J_g(𝔟; disc_(1,0)(shift_θ(z))) dθ.
- (f) If z_a = W and z_b = 0 for every b > a + 1, then J_g(𝔟; z) = ⟨1_(fibre_(P_g)(𝔟)), z⟩. In general J_g(𝔟; z) ≤ ⟨1_(fibre_(P_g)(𝔟)), z⟩.

Write t_q(z) for the q-th term of the limit and J_q = jets^g_q(𝔟), of rank q·rank 𝔟 (2.3(a)).

Route:

- *Pairings with one-step filtrations.* For x with integer steps within ρ and n ≥ 2ρ, ⟨1_S, x⟩ + (n − ρ)·rank S = Σ_(i<n) rank(S ∩ x_(ρ−i)), by the layer-cake identity of ContinuousRankLatticesAndFiltrations §8.1(b) on integer steps.
- (a) 2.3(c), (d): the extra conditions at the first R′ − R coordinates are zeros, and the extra last coordinates are free.
- (b) *Integer steps.* For z with integer steps within R and q ≥ 2R, the level of Π_q z on (n − 1, n] is 0^(n−R) × ∏_(j<2R) z_(R−j) × W^(q−n−R) for R ≤ n ≤ q − R. By 2.3(c), (d), the integrand of ⟨1_(J_q), Π_q z⟩ − ⟨1_(J_q), Π_q 0⟩ there is j_g(𝔟; z, R). At the 4R other integer levels it is bounded by 3R·mass. So t_q(z) = j_g(𝔟; z, R) + O(R²·mass/q).
- (b) *Averaging, for each q.* Put w_θ = disc_(1,0)(shift_θ(z)). On (n − 1, n] the level of Π_q(w_θ) is ∏_i z_(n−θ−i), which is the level of Π_q z at n − θ. In the layer cake for ⟨1_(J_q), ·⟩ (ContinuousRankLatticesAndFiltrations §8.1(b)) the correction term [b ≤ 0]·rank J_q is constant on each (n − 1, n], equal to its value at n − θ for 0 ≤ θ < 1. As θ runs over [0, 1) and n over ℤ, n − θ runs over ℝ once, so integrating over θ is integrating over ℝ (Fubini): ⟨1_(J_q), Π_q z⟩ = ∫_0^1 ⟨1_(J_q), Π_q(w_θ)⟩ dθ, and t_q(z) = ∫_0^1 t_q(w_θ) dθ exactly.
- (b) *Shifts and Lipschitz bounds, for each q.* Π_q(shift_a(z)) = shift_a(Π_q z), and ⟨1_S, shift_a(x)⟩ = ⟨1_S, x⟩ + a·rank S (ContinuousRankLatticesAndFiltrationsPartII §8.1(a) with φ = id and ψ(s) = s + a, since shift_a(x) = ψ∘x by ContinuousRankLatticesAndFiltrations §3.3(b) and m(1_S) = rank S), so t_q(shift_a(z)) = t_q(z) + a·rank 𝔟. ⟨w, ·⟩ is ‖w‖-Lipschitz (ContinuousRankLatticesAndFiltrationsPartII §4.1(d)), ‖1_(J_q)‖² = rank J_q, and d(Π_q z, Π_q z′) = √q·d(z, z′) (6.1(d)). So abs(t_q(z) − t_q(z′)) ≤ (rank 𝔟)^(1/2)·d(z, z′), uniformly in q.
- (b) *Existence.* If z is W below −A and 0 above A, then every w_θ (0 ≤ θ < 1) has integer steps within ⌈A⌉ + 1. So t_q(z) converges, by the averaging identity, the integer case and dominated convergence in θ, with abs(t_q(w_θ)) ≤ (rank 𝔟)^(1/2)·d(w_θ, 0) bounded in θ and q, as t_q(0) = 0. Truncations are d-dense (ContinuousRankLatticesAndFiltrationsPartII §8.1(e)), and the t_q are uniformly Lipschitz, so the limit exists for every z. The identities and bounds for each q pass to the limit, which gives (c) except monotonicity, and (e).
- (c) *Constants and monotonicity.* J_q = S^q for const S (2.3(e)), and a direct computation with 6.1(b) gives ⟨1_S, z⟩. Monotonicity: Π_q is monotone, and so is ⟨1_S, ·⟩ (ContinuousRankLatticesAndFiltrations §8.1(d)).
- (d) If g′ has the first row of g up to a scalar, then in each degree the jets at g′ are the images of the jets at g under a lower-triangular invertible matrix, which preserves every product of increasing levels (as in 1.2(c)). The values of Π_q z are such products. Meets distribute over the directed joins defining jets (ContinuousRankLatticesAndFiltrations §1.3(d)). Translates and images: 2.3(e), and rank-preserving morphisms preserve pairings (ContinuousRankLatticesAndFiltrationsPartII §8.2(c)).
- (f) The kernel of the truncation from J_(i+1) to J_i is 0^i × fibre_(P_g)(𝔟) (2.3(b), (d)). So rank(J_(2R) ∩ ∏_(i<2R) z_(R−i)) ≤ Σ_(i<2R) rank(fibre_(P_g)(𝔟) ∩ z_(R−i)), with equality when only the first coordinate is constrained. The first step gives the bound for integer steps, and (c) and (e) extend it to every z.

*Needs:* 1.2, 2.3, 6.1; ContinuousRankLatticesAndFiltrations §§1.3, 3.3, 8.1 and 10.2; ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.1 and 8.2; Mathlib `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *The tautological line at the point 0.* At g = 1 and z = 1_L for a line L ⊆ K², j_1(𝔟; 1_L, 1) = rank(J_2 ∩ (L × W)) − 1 is 1 if L = K·(0, 1) and 0 otherwise, which is rank(fibre_(0,1)(𝔟) ∩ L) = ⟨1_(fibre_(0,1)(𝔟)), 1_L⟩, as (f) requires.
- *The upper bound in (f) can be strict.* For the same family and z = 2·1_L with L = K·(0, 1), which has integer steps within 2, J_4 = {((0, u_0), (u_0, u_1), (u_1, u_2), (u_2, u_3))}. The condition J_4 ∩ (L × L × W × W) forces u_0 = 0, of rank 3, so J = 3 − 2 = 1, while ⟨1_L, 2·1_L⟩ = 2.
- *Shifts.* J_g(𝔟; const_c) = c·rank 𝔟, and for const S this is ⟨1_S, const_c⟩ = c·rank S.
- *Shift before rounding in (e).* disc_(1,0)(shift_θ(const_c)) = const_⌊c+θ⌋, and ∫_0^1 ⌊c + θ⌋ dθ = c for every real c, so (e) agrees with J_g(𝔟; const_c) = c·rank 𝔟. Rounding without the shift fails: for 0 < θ < 1, disc_(1,θ)(0) = const_(θ−1), whose average ∫_0^1 (θ − 1)·rank 𝔟 dθ = −rank 𝔟/2 differs from J_g(𝔟; 0) = 0.

(AAC26, SF/SaturatedFiltration.lean for the definitions, SF/PullEqMul.lean for (b)–(e), SF/LimUnderLeMatrix.lean and SF/SqrtBound.lean for (f) and the constants; the route of (b) through the exact averaging identity is this roadmap's.) Lean: `familyJetPairing` is j_g(𝔟; z, R).

### 6.3 The generic pairing

Let K be infinite. For saturated filtrations c, c′ of forms, the *generic pairing* is gp(c, c′) = lim ⟨c(s), c′(s)⟩ along the cofinite filter on the points s ∈ P¹(K), and gd(c, c′) = (gp(c, c) + gp(c′, c′) − 2·gp(c, c′))^(1/2). For a filtration z put gp(z; c) = lim ⟨z, c(s)⟩ along the same filter. Prove:

- (a) Both limits exist, gp is symmetric, and gp(c, c′) is also the limit along the cofinite filter on s ∈ K of ⟨c(s, 1), c′(s, 1)⟩.
- (b) gp(c, c′) ≤ ⟨c(p), c′(p)⟩ for every nonzero p, and gp(c, c) = ‖c(p)‖².
- (c) gd(c, c′) is defined, and d(c(p), c′(p)) ≤ gd(c, c′) for every nonzero p.
- (d) For invertible g and q ∈ ℕ: ‖jets^g_q(c)‖² = q·gp(c, c), ⟨jets^g_q(c), jets^g_q(c′)⟩ ≥ q·gp(c, c′), and ⟨jets^g_q(c), z^q⟩ ≥ q·gp(z; c).

Route:

- *Layer cake.* ⟨x, y⟩ = ∫ (⟨1_(x_a), y⟩ − [a ≤ 0]·m(y)) da and ⟨1_S, y⟩ = ∫ (rank(S ∩ y_b) − [b ≤ 0]·rank S) db (ContinuousRankLatticesAndFiltrations §8.1(b)). For x = c(s) and y = c′(s) both are finite sums. The only terms that depend on s are the ranks rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) over the finitely many pairs of values, since rank fibre_s 𝔟 = rank 𝔟 (2.2(c)).
- (a) Each rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) converges to rank(𝔟 ∧ 𝔟′) (3.2(c)). For gp(z; c) apply 3.2(c) to the pairs (c_a, const z_b), with dominated convergence in b. The cofinite filter on K is the restriction of that on P¹(K).
- (b) The pairing is increasing in the joint terms, and rank(𝔟 ∧ 𝔟′) ≤ rank(fibre_p 𝔟 ∩ fibre_p 𝔟′) because fibre_p(𝔟 ∧ 𝔟′) lies in both fibres. For c = c′ the values are nested and the two ranks agree.
- (c) By (b), gd(c, c′)² ≥ ‖c(p)‖² + ‖c′(p)‖² − 2⟨c(p), c′(p)⟩ = d(c(p), c′(p))² ≥ 0.
- (d) The same layer cake in Sub(q), with jets^g_q(𝔟) ∩ jets^g_q(𝔟′) ⊇ jets^g_q(𝔟 ∧ 𝔟′) of rank q·rank(𝔟 ∧ 𝔟′) (2.3(a), (e)), equality for nested values, and jets^g_q(𝔟) ∩ U^q ⊇ jets^g_q(𝔟 ∧ const U).

*Needs:* 2.2, 2.3, 2.6, 3.2, 6.1; ContinuousRankLatticesAndFiltrations §§4.3, 5.1 and 8.1; Mathlib `Filter.cofinite`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *Constant families.* For finite-step x, y, gp(const(x), const(y)) = ⟨x, y⟩.
- *Strict inequality at special points.* Let c be const W for a ≤ 0, the tautological line 𝔟 on (0, 1] and const 0 after, so c(p) = 1_(K·p). For a line L, ⟨c(s), 1_L⟩ = rank(K·s ∩ L) is 1 at the one point of L and 0 elsewhere, so gp(const(1_L), c) = 0 = rank(𝔟 ∧ const L), while ⟨c(p), 1_L⟩ = 1 for p ∈ L.

(AAC26, SF/SaturatedFiltration.lean for the definitions, SF/LimUnderLeMatrix.lean for (a)–(d), SF/SqrtBound.lean for symmetry.)

### 6.4 Jet pairings of saturated filtrations

Let K be infinite. For a saturated filtration c of forms, invertible g and a filtration z, the *jet pairing* at P_g is

    J_g(c; z) = ∫ (J_g(c_a; z) − [a < 0]·m(z)) da.

Prove, for saturated filtrations c, c′ and filtrations z, z′:

- (a) The integrand is a step function vanishing outside a bounded interval. J_g(c; z) = lim_q (1/q)·(⟨Π_q z, jets^g_q(c)⟩ − ⟨Π_q 0, jets^g_q(c)⟩). For z with integer steps within R, J_g(c; z) = ∫ (j_g(c_a; z, R) − [a < 0]·m(z)) da.
- (b) gp(z; c) ≤ J_g(c; z) ≤ ⟨z, c(P_g)⟩.
- (c) J_g(c; z) − J_g(c; z′) ≤ d(z, z′)·gp(c, c)^(1/2).
- (d) (J_g(c; z) − J_g(c; z′)) − (J_g(c′; z) − J_g(c′; z′)) ≤ d(z, z′)·gd(c, c′).
- (e) z ↦ J_g(c; z) is geodesically concave on the Hadamard space of filtrations.
- (f) J_g(c; z) + gp(z′; c) ≤ J_g(c; z ⊞ z′).
- (g) J_g(c; 0) = 0, J_g(const(y); z) = ⟨y, z⟩ for finite-step y, J_g(c; z) depends on g only through P_g, and J_(gγ)(γ·c; z) = J_g(c; z).

Route:

- (a) c_a = const W for a far below 0, where J_g(const W; z) = m(z), and c_a = const 0 far above, where it is 0 (6.2(c)). The limit form: layer cake for ⟨Π_q z, jets^g_q(c)⟩ over the finitely many values of c (ContinuousRankLatticesAndFiltrations §8.1(b)), with m(Π_q z) − m(Π_q 0) = q·m(z) (6.1(d)). The integer form: 6.2(b).
- (c) In the q-th term, ⟨·, x⟩ is ‖x‖-Lipschitz (ContinuousRankLatticesAndFiltrationsPartII §4.1(d)), with ‖jets^g_q(c)‖² = q·gp(c, c) (6.3(d)) and d(Π_q z, Π_q z′) = √q·d(z, z′) (6.1(d)).
- (d) Reshetnyak's quadruple inequality (CATZeroSpaces §1.3) in the Hadamard space of filtrations of Sub(q), with the cone point at 0, reads ⟨w, x⟩ − ⟨w′, x⟩ − ⟨w, x′⟩ + ⟨w′, x′⟩ ≤ d(w, w′)·d(x, x′). Take w = Π_q z, w′ = Π_q z′, x = jets^g_q(c) and x′ = jets^g_q(c′), where d(x, x′)² ≤ q·gd(c, c′)² by 6.3(d).
- (e) z ↦ Π_q z preserves geodesic points (6.1(d)), ⟨x, ·⟩ is geodesically concave (ContinuousRankLatticesAndFiltrationsPartII §4.1(d)), and limits of concave functions are concave.
- (f) Π_q(z ⊞ z′) = Π_q z ⊞ (z′)^q (6.1(d)), superadditivity of the pairing (ContinuousRankLatticesAndFiltrationsPartII §4.2(b)), and ⟨jets^g_q(c), (z′)^q⟩ ≥ q·gp(z′; c) (6.3(d)).
- (b) The lower bound is (f) with z = 0, as 0 ⊞ z′ = z′. The upper bound integrates 6.2(f) over the values of c with the layer cake.
- (g) 6.2(c), (d) and the layer cake.

*Needs:* 2.6, 6.1, 6.2, 6.3; CATZeroSpaces §1.3; ContinuousRankLatticesAndFiltrations §§7.2 and 8.1; ContinuousRankLatticesAndFiltrationsPartII §§4.1, 4.2 and 7.2.

**Checks.**

- *One point.* For c = const(z), (b) reads ‖z‖² ≤ ⟨z, z⟩ ≤ ⟨z, z⟩, and J_g(const(z); z) = ‖z‖².
- *Shifts.* For finite-step y, J_g(const(y); const_a) = ⟨y, const_a⟩ = a·m(y) by (g); for y = 1_S this is a·rank S.

(AAC26, SF/SaturatedFiltration.lean for the definition, SF/LimUnderLeMatrix.lean and SF/PullEqMul.lean for (a)–(g).) Lean: `jetPairing` is J_g(c; z) in the integer form of (a).

### 6.5 Asymptotic independence and the defect of a family

Prove:

- (a) *Asymptotic independence of jet conditions.* Let K be any field, 𝔟 saturated, g_v (v < k) invertible with pairwise non-proportional first rows, q_v ∈ ℕ, Q = Σ_v q_v and Λ_v ∈ Sub(q_v). Then, as e → ∞,

      rank(𝔟(e + Q) ∩ ⋂_v (jet^(g_v)_(q_v))⁻¹(Λ_v)) − rank 𝔟(e) → Σ_v rank(jets^(g_v)_(q_v)(𝔟) ∩ Λ_v).

- (b) Let K be infinite and E data at k points. For 𝔟 of finite degree, the *defect* is Φ_E(𝔟) = Σ_v j_(g_v)(𝔟; z_v, R_v) − degree(𝔟). Then rank(𝔟(e) ∩ S(e)) − (e − ΣR)·rank 𝔟 → Φ_E(𝔟) as e → ∞.
- (c) For a saturated filtration c of forms put T_E(c) = Σ_v J_(g_v)(c; z_v) − ∫degree c. Then T_E(c) = ∫ (Φ_E(c_a) − [a < 0]·Σ_v m(z_v)) da.

Route:

- (a) Let J be the stacked jet map of 1.4 on Form_(e+Q), and T = ∏_v jets^(g_v)_(q_v)(𝔟). On 𝔟(e + Q) the kernel of J is 𝔟(e + Q) ∩ V_q·Form_e = V_q·𝔟(e) (2.1(a)), of rank rank 𝔟(e). So I(e) = J(𝔟(e + Q)) ⊆ T has rank rank 𝔟(e + Q) − rank 𝔟(e) → Q·rank 𝔟 = rank T (2.2(c), 2.3(a)). Rank–nullity on 𝔟(e + Q) ∩ J⁻¹(∏_v Λ_v) turns the left side into rank(I(e) ∩ ∏_v Λ_v). Finally 0 ≤ rank(T ∩ Λ) − rank(I(e) ∩ Λ) ≤ rank T − rank I(e) (ContinuousRankLatticesAndFiltrations §1.2(c)), and rank(T ∩ ∏_v Λ_v) = Σ_v rank(jets ∩ Λ_v).
- (b) (a) with q_v = 2R_v and Λ_v = ∏_(j<2R_v) (z_v)_(R_v−j) (4.1(a)), and rank 𝔟(e) = e·rank 𝔟 − degree(𝔟) + o(1) (2.2(d)).
- (c) 6.4(a), summed over v.

*Needs:* 1.4, 2.1, 2.2, 2.3, 4.1, 6.2, 6.4; ContinuousRankLatticesAndFiltrations §§1.2, 9.2 and 10.2.

**Checks.**

- *The tautological line at one point.* With one point at 0, R = 1 and z = 1_L, S(e) = {f : f_0 ∈ L}. If L ≠ K·(0, 1), then 𝔟(e) ∩ S(e) forces u_0 = 0, of rank e − 2, and Φ_E(𝔟) = (e − 2) − (e − 1) = −1. If L = K·(0, 1), the rank is e − 1 and Φ_E(𝔟) = 0. Both agree with j − degree(𝔟) = j − 1 (6.2, Checks).
- *Constants.* Φ_E(const S) = Σ_v ⟨1_S, z_v⟩, as degree(const S) = 0.

(AAC26, SF/ConstSubSub.lean and SF/PullEqFam.lean for (a), SF/ValueEqZero.lean for (b) and (c), SF/Data.lean for the definitions.) Lean: `PointData.totalJetPairing` is Σ_v J_(g_v)(c; z_v).

### 6.6 The pointwise bound and modularity of the defect

Let K be infinite and E data at k points. Prove:

- (a) Φ_E(𝔟) ≤ ⟨1_(fibre_p(𝔟)), h_E(p)⟩ for every saturated 𝔟 of finite degree and every nonzero p, with equality for 𝔟 = H_e, where both sides equal rank S(e) − (e − ΣR)·ρ_e.
- (b) Φ_E(𝔟) + Φ_E(𝔟′) ≤ Φ_E(𝔟 ∨ 𝔟′) + Φ_E(𝔟 ∧ 𝔟′) for saturated 𝔟, 𝔟′ of finite degree.

Route:

- (a) *Induction on e.* rank(𝔟(e) ∩ S(e)) ≤ Σ_(j<e) rank(fibre_p 𝔟 ∩ fibre_p H_(j+1)). For s off the points, the kernel of ev_s on 𝔟(e + 1) ∩ S(e + 1) is l_s·(𝔟(e) ∩ S(e)), by 1.3(b), saturation of 𝔟 and 4.2. Its image lies in fibre_s(𝔟 ∧ H_(e+1)), since S(e + 1) ⊆ H_(e+1)(e + 1) (5.1(c)). That fibre has rank rank(𝔟 ∧ H_(e+1)) ≤ rank(fibre_p 𝔟 ∩ fibre_p H_(e+1)) (2.2(c), (e)).
- (a) *Comparison.* By 5.4(b), h_E(p)_(ΣR−j) = fibre_p(H_(j+1)), and h_E(p) has integer steps within ΣR. The identity of the first step of 6.2's route, with S = fibre_p(𝔟) of rank rank 𝔟, gives Σ_(j<e) rank(fibre_p 𝔟 ∩ fibre_p H_(j+1)) = ⟨1_(fibre_p 𝔟), h_E(p)⟩ + (e − ΣR)·rank 𝔟 for e ≥ 2ΣR. Let e → ∞ and use 6.5(b).
- (a) *Equality for H_e.* G(e, e + j) ⊆ H_e(e + j) ∩ S(e + j) has rank rank S(e) + j·ρ_e (4.5(d)), so Φ_E(H_e) ≥ rank S(e) − (e − ΣR)·ρ_e. On the other side the hulls are nested, so Σ_(j<n) rank(fibre_p H_e ∩ fibre_p H_(j+1)) = rank S(e) + (n − e)·ρ_e, and the comparison gives the same value.
- (b) Modularity of rank on 𝔟(e) ∩ S(e) and 𝔟′(e) ∩ S(e), whose sum lies in (𝔟 ∨ 𝔟′)(e) ∩ S(e) and whose meet is (𝔟 ∧ 𝔟′)(e) ∩ S(e); 3.2(a) for the ranks and the finite degrees; 6.5(b).

*Needs:* 1.3, 2.2, 2.4, 3.2, 4.2, 4.5, 5.1, 5.3, 5.4, 6.2, 6.5; ContinuousRankLatticesAndFiltrations §§8.1 and 10.2.

**Checks.**

- *The tautological line at one point.* For L = K·(0, 1), Φ_E(𝔟) = 0 ≤ rank(K·p ∩ L), with equality at every p ∉ L. For L ≠ K·(0, 1), Φ_E(𝔟) = −1 < 0 ≤ rank(K·p ∩ L).
- *Superadditivity for constants.* For 𝔟 = const S, (a) reads Σ_v ⟨1_S, z_v⟩ ≤ ⟨1_S, h_E(p)⟩.

(AAC26, SF/ValueEqZero.lean and SF/StepBound.lean for (a), SF/ValueEqZero.lean for (b).)

### 6.7 The slope inequality for data at points

Let K be infinite, E data at k points and c a saturated filtration of forms. Prove:

- (a) T_E(c) ≤ ⟨c(p), h_E(p)⟩ for every nonzero p.
- (b) T_E(c) ≤ gp(c, h_E).
- (c) T_E(h_E) = gp(h_E, h_E) = ‖h_E(p)‖² for every nonzero p.

Route: by 6.5(c) and 6.6(a), T_E(c) ≤ ∫ (⟨1_(fibre_p(c_a)), h_E(p)⟩ − [a < 0]·m(h_E(p))) da, using m(h_E(p)) = Σ_v m(z_v) (5.4(d)). The right side is ⟨c(p), h_E(p)⟩ by the layer cake (ContinuousRankLatticesAndFiltrations §8.1(b)). This gives (a). Take the limit along the cofinite filter (6.3(a)) for (b). For c = h_E every value is a hull family, where 6.6(a) is an equality, so T_E(h_E) = ‖h_E(p)‖², which is gp(h_E, h_E) by 6.3(b).

*Needs:* 5.4, 6.3, 6.5, 6.6; ContinuousRankLatticesAndFiltrations §8.1.

**Checks.**

- *One point.* h_E = const(z) has degree 0 at every level, and T_E(h_E) = J_g(const(z); z) = ‖z‖² = gp(h_E, h_E). For general c, (b) and 6.4(b) give 0 ≤ J_g(c; z) − gp(z; c) ≤ ∫degree c.
- *The tautological filtration.* With c as in 6.3, Checks (c(p) = 1_(K·p)), one point at 0, R = 1 and z = 1_L: J(c; z) = rank(K·(0, 1) ∩ L) =: δ and ∫degree c = 1, so T_E(c) = δ − 1. The bounds read δ − 1 ≤ rank(K·p ∩ L) and δ − 1 ≤ gp(c, h_E) = 0, with equality in the second exactly when L = K·(0, 1).

(AAC26, SF/ValueEqZero.lean, SF/Data.lean.) Lean: `PointData.totalJetPairing_sub_integratedDegree_le` states (a), and `PointData.totalJetPairing_sub_integratedDegree_saturatedFiltration` states (c) with 5.4(a), with the pairing `filtrationPairing`.

### 6.8 The distance bound, superadditivity and few points

Let K be infinite. Prove, for data E at k points and every nonzero p:

- (a) *Distance bound.* If E′ is data with the matrices of E, then gd(h_E, h_(E′)) ≤ Σ_v d(z_v, z′_v), and so d(h_E(p), h_(E′)(p)) ≤ Σ_v d(z_v, z′_v).
- (b) *Superadditivity.* Σ_v ⟨z_v, y⟩ ≤ ⟨h_E(p), y⟩ for every filtration y.
- (c) *Few points.* h_E(p) = 0 if k = 0, h_E(p) = z_0 if k = 1, and h_E(p) = z_0 ⊞ z_1 if k = 2.

Route:

- (a) Write h = h_E, h′ = h_(E′) and J_v for the jet pairing at P_v. By 6.7, gp(h, h) = Σ_v J_v(h; z_v) − ∫degree h, gp(h′, h′) = Σ_v J_v(h′; z′_v) − ∫degree h′, gp(h′, h) ≥ Σ_v J_v(h′; z_v) − ∫degree h′ and gp(h, h′) ≥ Σ_v J_v(h; z′_v) − ∫degree h. So gd(h, h′)² ≤ Σ_v [(J_v(h; z_v) − J_v(h; z′_v)) − (J_v(h′; z_v) − J_v(h′; z′_v))] ≤ Σ_v d(z_v, z′_v)·gd(h, h′) by 6.4(d). Then 6.3(c).
- (b) 6.6(a) for const S, with Φ_E(const S) = Σ_v ⟨1_S, z_v⟩, then integrate over the values of y with the layer cake and m(h_E(p)) = Σ_v m(z_v).
- (c) If x_a ∩ y_b ⊆ w_(a+b) for all a, b, then x ⊞ y ≤ w levelwise, by the formula of ContinuousRankLatticesAndFiltrations §7.1 and left-continuity of w. If moreover m(w) ≤ m(x) + m(y) = m(x ⊞ y) (ContinuousRankLatticesAndFiltrations §7.2(b)), then x ⊞ y = w (ContinuousRankLatticesAndFiltrations §8.1(d)). Apply this with 5.6(a) and 5.4(d); for k = 1 and k = 0 the same argument runs with z_0 and 0 in place of x ⊞ y.

*Needs:* 5.4, 5.6, 6.3, 6.4, 6.6, 6.7; ContinuousRankLatticesAndFiltrations §§7.1, 7.2 and 8.1.

**Checks.**

- *Two lines.* In the system of all subspaces of the powers of K² with rank the dimension, two points with z_0 = 1_(ℓ₁) and z_1 = 1_(ℓ₂) for distinct lines have h_E(p) = const_1 at every p (ContinuousRankLatticesAndFiltrations §7.1, Checks). For y = 1_(ℓ₃) with a third line ℓ₃, distinct from ℓ₁ and ℓ₂, (b) reads 0 + 0 < ⟨const_1, 1_(ℓ₃)⟩ = 1, strict; for ℓ₃ = ℓ₁ it reads 1 + 0 ≤ 1.
- *Sharpness of the distance bound.* For one point, h_E(p) = z and h_(E′)(p) = z′, so (a) is an equality.

(AAC26, SF/ValueEqZero.lean, LC/SqEqSqValueNonnegLe.lean.) Lean: `PointData.filtrationDist_saturatedFiltration_le` states (a) for the fibres, and `PointData.fibreFiltration_saturatedFiltration_eq_supConv` states (c) for k = 2.

### Examples

Shifted products of filtrations; the tautological line and its jet pairings at the point 0; one point, where the slope inequality is an equality at c = h_E = const(z) and strict for the tautological filtration against z = 1_L with L ≠ K·(0, 1); two lines, whose saturated filtration has fibre const_1.

### Dependencies

6.1 uses ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1, 7.2, 9.2 and 10.2 and ContinuousRankLatticesAndFiltrationsPartII §§1.1, 4.2 and 7.2. 6.2 uses 1.2, 2.3 and 6.1, ContinuousRankLatticesAndFiltrations §§1.3, 3.3, 8.1 and 10.2 and ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.1 and 8.2. 6.3 uses 2.2, 2.3, 2.6, 3.2 and 6.1 and ContinuousRankLatticesAndFiltrations §§4.3, 5.1 and 8.1. 6.4 uses 2.6 and 6.1–6.3, CATZeroSpaces §1.3, ContinuousRankLatticesAndFiltrations §§7.2 and 8.1 and ContinuousRankLatticesAndFiltrationsPartII §§4.1, 4.2 and 7.2. 6.5 uses 1.4, 2.1–2.3, 4.1, 6.2 and 6.4 and ContinuousRankLatticesAndFiltrations §§1.2, 9.2 and 10.2. 6.6 uses 1.3, 2.2, 2.4, 3.2, 4.2, 4.5, 5.1, 5.3, 5.4, 6.2 and 6.5 and ContinuousRankLatticesAndFiltrations §§8.1 and 10.2. 6.7 uses 5.4, 6.3, 6.5 and 6.6 and ContinuousRankLatticesAndFiltrations §8.1. 6.8 uses 5.4, 5.6, 6.3, 6.4, 6.6 and 6.7 and ContinuousRankLatticesAndFiltrations §§7.1, 7.2 and 8.1.

## Layer 7: Frobenius limits of placed filtrations

Throughout, M is a finite-mass system over a field K. Points of P¹(K) are acted on coordinatewise by field automorphisms. For a point a ∈ K the standard matrix is [[1, −a], [0, 1]], with zero a, and at ∞ it is [[0, 1], [−1, 0]]; both have determinant 1. The laws of Frobenius limits carry one numbering, (1)–(10), across 7.3–7.5: (1), (2) and (4) in 7.3, (3), (5)–(8) and (10) in 7.4, and (9) in 7.5. Lean: `stdMatrix` and `stdPoint` are the standard matrices and the representatives (a, 1) and (1, 0).

### 7.1 Frobenius pullback of data

Let q be additive on K (2.5), and let E and E′ be data at k points such that the first row of g_v is the entrywise q-th power of the first row of g′_v, and z′_v = q·z_v, for every v. Prove:

- (a) If R′_v = q·R_v for every v, then the sections of E′ are the pullbacks of those of E: E′.S(e) = pull_q(E.S)(e) for every e, where E.S is the graded family of sections of E.
- (b) If K is infinite, then h_(E′)(p) = q·h_E((p₁^q, p₂^q)) for every nonzero p, whatever the radii.

Route:

- (a) *Levels.* For z with integer steps within R, (q·z)_(qR−j) = z_(R−⌊j/q⌋). So at each point the conditions of E′ are the local conditions at g′_v with the levels j ↦ A_(⌊j/q⌋), where A_j = (z_v)_(R_v−j) are the levels of E at g_v.
- (a) *The per-point lemma, outlined.* For invertible g, g′ with λ_(g′)^q = λ_g(X^q, Y^q) and increasing levels A, LC_(g′)(j ↦ A_(⌊j/q⌋)) = pull_q(LC_g(A)). By 1.2(c) the second rows are free, so take the second row of g to be the q-th power of that of g′, of determinant (det g′)^q ≠ 0. Then F ↦ F(X^q, Y^q) sends λ_g and λ′_g to λ_(g′)^q and λ′_(g′)^q. The step that carries the difficulty is the comparison of two residue decompositions: that of pull_q in the coordinates X, Y, which defines it, and that in the local coordinates λ_(g′), λ′_(g′), in which the conditions are read. Equivalently, it is the equivariance γ·pull_q(𝔟) = pull_q(γ^(q)·𝔟) of pullbacks under substitution, for graded families 𝔟 closed under linear forms, with γ^(q) the entrywise q-th power of γ, which uses additivity of q; LC_g(A) is closed under linear forms by 1.2(d). Given the equivariance, the lemma at g′ = 1 is the definition of pull_q. The development proves the lemma in LC/ExpandCondition.lean. Intersect over the points.
- (b) By 5.5, take R′_v = q·R_v. The level indices satisfy n′(a) ≤ q·n(a/q). E′.S(q·n) = pull_q(E.S)(q·n) ⊆ pull_q(H_n)(q·n), because every component of degree n lies in S(n) ⊆ H_n(n) (5.1(c)). pull_q(H_n) is saturated (2.5(b)), so H′_(q·n) ≤ pull_q(H_n) by 5.2, and (h_(E′))_a ≤ pull_q((h_E)_(a/q)). By 2.5(c), h_(E′)(p) ≤ q·h_E((p₁^q, p₂^q)) levelwise. Both have first moment q·Σ_v m(z_v) (5.4(d), dilation), so they are equal (ContinuousRankLatticesAndFiltrations §8.1(d)).

*Needs:* 1.2, 2.5, 4.1, 5.1, 5.2, 5.4, 5.5; ContinuousRankLatticesAndFiltrations §§3.3 and 8.1.

**Checks.**

- *q = 1.* pull_1 is the identity and (b) reads h_(E′)(p) = h_E(p).
- *One point.* For E′ with one point at a and filtration q·z, and E with one point at a^q and filtration z, both sides of (b) are q·z.

- *Closure is needed for the equivariance.* Let q = 2 over a field of characteristic 2, γ = [[1, 1], [0, 1]], so that γ^(2) = γ, and let 𝔟(1) = W and 𝔟(e) = 0 for e ≠ 1, a graded family not closed under linear forms. In degree 3, e_0 = 2 and e_1 = 1, so pull_2(𝔟)(3) = {w·XY : w ∈ W}. Then γ·pull_2(𝔟)(3) = {w·(XY + Y²)}, while γ^(2)·𝔟 = 𝔟 gives pull_2(γ^(2)·𝔟)(3) = {w·XY}. For the closed family LC_1(A) both sides are {h : h_1 ∈ A_0, h_2 ∈ A_1, h_0 + h_2 ∈ A_0} in degree 3.

(AAC26, LC/PowIdentity.lean for the levels, (a) and (b), LC/ExpandCondition.lean for the per-point lemma, LC/ValuationBound.lean for (b) at a Frobenius datum and at the powers p^i of the characteristic.)

### 7.2 Placed fibres and Frobenius approximants

Let K be infinite. *Placed data* are a finite set N ⊆ P¹(K) and a map z from P¹(K) to filtrations. For R ∈ ℕ and a point s define the *placed fibre* Fib(N, z, R, s) as the fibre at s of h_E for the data E with the points of N, the standard matrices, the filtrations disc_(1,0)(trunc_R(z_v)), and all radii R. For a Frobenius datum (q, φ) and f ∈ ℕ define the *Frobenius approximant*

    Fr_f(N, z, s) = q^(−f)·Fib(φ^(−f)N, v ↦ q^f·z(φ^f v), f·q^f, φ^(−f)s).

For a map w such that every q^f·w(φ^f v), v ∈ φ^(−f)N, has integer steps within R, write G_f(w, R) for q^(−f) times the fibre at φ^(−f)s of the data with points φ^(−f)N, filtrations v ↦ q^f·w(φ^f v) and radii R. Prove:

- (a) Fib(N, z, R, s) is well defined. It does not depend on the matrices chosen with these zeros, nor on the order of N. If every z_v (v ∈ N) has integer steps within R, it is h_E(s) for every data E with points N and filtrations z_v.
- (b) *Frobenius step.* G_(f+e)(w, q^e·R) = G_f(w, R) for e ∈ ℕ.
- (c) *Distance.* d(G_f(w, R), G_(f′)(w′, R′)) ≤ Σ_(v∈N) d(w_v, w′_v).
- (d) *Rounding.* With lab_f(x) = disc_(q^(−f),0)(trunc_f(x)), Fr_f(N, z, s) = G_f(lab_f∘z, f·q^f) and d(x, lab_f(x)) ≤ mass^(1/2)/q^f + d(x, trunc_f(x)).

Route:

- (a) disc_(1,0)(trunc_R(x)) has integer steps within R. 4.6(a) and 5.5 (points, second rows and radii), and the definition of h_E, which does not order the points.
- (b) 7.1(b) with q^e, which is additive on K: the first rows at the points φ^(−f)N are the q^e-th powers of those at φ^(−f−e)N, and (φ^(−f−e)s)^(q^e) = φ^(−f)s.
- (c) Compare at the level f + f′ by (b), then 6.8(a) for data with the same matrices, and d(c·x, c·y) = c·d(x, y).
- (d) Dilation conjugates reparametrisations (ContinuousRankLatticesAndFiltrations §3.3(a)), so q^(−f)·disc_(1,0)(trunc_(f·q^f)(q^f·x)) = lab_f(x). Then ContinuousRankLatticesAndFiltrationsPartII §8.1(d) with δ = q^(−f), and the triangle inequality.

*Needs:* 2.5, 4.6, 5.5, 6.8, 7.1; ContinuousRankLatticesAndFiltrations §§3.3 and 10.3; ContinuousRankLatticesAndFiltrationsPartII §§7.2 and 8.1; Mathlib `OnePoint`.

**Checks.**

- *Rounding loses non-integer jumps.* For one point a and z_a = const_(1/2), Fib({a}, z, R, s) = disc_(1,0)(const_(1/2)) = const_0 for R ≥ 1, since the discretisation rounds levels down (ContinuousRankLatticesAndFiltrations §3.3(b)). It lies at distance mass^(1/2)/2 from z_a.
- *q = 1.* For the Frobenius datum (1, identity), Fr_f is the placed fibre of z truncated at f and rounded to integers: the grid is never refined.

(AAC26, PLC/OneCoordSub.lean for the definitions, BSF/TendstoFinsetSumOnePoint.lean for (b)–(d), PLC/AppRangeCondition.lean and PLC/DetNeZeroOnePoint.lean for (a).) Lean: `frobeniusApprox` is Fr_f for the Frobenius datum (p, φ) of 7.3.

### 7.3 Existence of Frobenius limits

Let K be infinite and perfect of characteristic p, with the Frobenius datum (p, φ) of φ(x) = x^p. For placed data (N, z) and a point s, the *Frobenius limit* is FL(N, z, s) = lim_(f→∞) Fr_f(N, z, s). No integrality of z is assumed. Prove:

- (1) Fr_f(N, z, s) converges as f → ∞.
- (2) If every z_v (v ∈ N) has integer steps within R, then FL(N, z, s) = Fib(N, z, R, s) = h_E(s) for data E with points N and filtrations z_v. More generally, if every p^f·z_v has integer steps within R, then FL(N, z, s) = G_f(z, R).
- (4) d(FL(N, z, s), FL(N, z′, s)) ≤ Σ_(v∈N) d(z_v, z′_v), and ‖FL(N, z, s)‖ ≤ Σ_(v∈N) ‖z_v‖.

Route:

- (1) By 7.2(c), (d), d(Fr_f, Fr_(f′)) ≤ Σ_(v∈N) d(lab_f(z_v), lab_(f′)(z_v)). By 7.2(d), lab_f(x) → x as f → ∞, since p^f → ∞ and truncations converge (ContinuousRankLatticesAndFiltrationsPartII §8.1(e)). So the sequence is Cauchy, and the filtrations form a complete space (ContinuousRankLatticesAndFiltrations §6.2).
- (2) p^f·z_v has integer steps within p^f·R, so d(Fr_f, G_f(z, p^f·R)) ≤ Σ_v d(lab_f(z_v), z_v) → 0 by 7.2(c), (d), and G_f(z, p^f·R) = G_0(z, R) for every f by 7.2(b). G_0(z, R) is the placed fibre, where truncation and rounding change nothing. In the general form, G_(f+e)(z, p^e·R) = G_f(z, R) for every e by 7.2(b), and the same estimate applies.
- (4) The limit of 7.2(c). For the norm take z′ = 0, where FL(N, 0, s) = 0 by (2) and 5.4, Checks.

*Needs:* 5.4, 7.2; ContinuousRankLatticesAndFiltrations §6.2; ContinuousRankLatticesAndFiltrationsPartII §8.1; Mathlib `PerfectRing`, `frobeniusEquiv`.

**Checks.**

- *Non-integer jumps are recovered.* For one point and z_a = const_(1/2), Fr_f = lab_f(const_(1/2)) = const_(p^(−f)·⌊p^f/2⌋), which tends to const_(1/2) and equals it for p = 2 and f ≥ 1. So FL({a}, z, s) = const_(1/2), while Fib({a}, z, 1, s) = const_0 (7.2, Checks).
- *N empty.* Every approximant is h_E for data with no points, which is 0.

(AAC26, BSF/TendstoFinsetSumOnePoint.lean for (1), (2) and (4), PLC/AppRangeCondition.lean for the statements.) Lean: `exists_tendsto_frobeniusApprox` states (1), and `filtrationDist_le_of_tendsto_frobeniusApprox` states the first claim of (4).

### 7.4 Laws of Frobenius limits

In the setting of 7.3, prove, for placed data (N, z) and (N, z′), points s, s′ and every filtration u:

- (3) FL(N, z, s) depends only on the z_v with v ∈ N. Points v with z_v = 0 may be added to N or removed. FL(N, 0, s) = 0.
- (5) Σ_(v∈N) ⟨z_v, u⟩ ≤ ⟨FL(N, z, s), u⟩.
- (6) m(FL(N, z, s)) = Σ_(v∈N) m(z_v). The rank measure of FL(N, z, s), hence its norm, does not depend on s.
- (7) If z_v ≤ z′_v levelwise for v ∈ N, then FL(N, z, s) ≤ FL(N, z′, s) levelwise. FL(N, v ↦ shift_(c_v)(z_v), s) = shift_(Σ_(v∈N) c_v)(FL(N, z, s)) for reals c_v.
- (8) FL({a}, z, s) = z_a, and FL({a, b}, z, s) = z_a ⊞ z_b for a ≠ b.
- (10) FL(γN, z∘γ⁻¹, γs) = FL(N, z, s) for γ ∈ GL₂(K). FL(N, ψ∘z, s) = ψ∘FL(N, z, s) for every rank-preserving morphism ψ from M to a finite-mass system over K.

Route: each statement holds for the approximants G_f with integer-step data, by 4.6(a) and 5.5 for (3), 6.8(b) for (5), 5.4(d) for (6), 5.6(b) and 5.5 for (7), 6.8(c) for (8), and 5.7(a), (b) for (10). There γ is replaced at level f by its Frobenius twist, and ψ commutes with reparametrisations because it preserves joins (ContinuousRankLatticesAndFiltrations §12.1). Such data are dense: lab_f∘z → z. The statements pass to the limit by 7.3(4) and these continuity facts:

- ⟨·, u⟩ is continuous (ContinuousRankLatticesAndFiltrationsPartII §4.1(d));
- the levelwise order is closed (ContinuousRankLatticesAndFiltrations §6.3(a));
- d-convergence makes the rank functions converge in L¹ (ContinuousRankLatticesAndFiltrations §5.2), so equal rank measures stay equal.

Real shifts c_v are approximated by ⌊c_v·p^f⌋/p^f.

*Needs:* 4.6, 5.4, 5.5, 5.6, 5.7, 6.8, 7.2, 7.3; ContinuousRankLatticesAndFiltrations §§5.2, 6.3 and 12.1; ContinuousRankLatticesAndFiltrationsPartII §4.1.

**Checks.**

- *One and two points.* FL({a}, z, s) = z_a does not depend on s, even at s = a. For two distinct lines ℓ₁, ℓ₂ in the system of all subspaces of the powers of K², FL({a, b}, z, s) = 1_(ℓ₁) ⊞ 1_(ℓ₂) = const_1 for z_a = 1_(ℓ₁) and z_b = 1_(ℓ₂).
- *Norm bound and superadditivity at two points.* ‖const_1‖² = 2 ≤ (‖1_(ℓ₁)‖ + ‖1_(ℓ₂)‖)² = 4, and for u = 1_(ℓ₃) with a third line ℓ₃, distinct from ℓ₁ and ℓ₂, (5) reads 0 + 0 ≤ 1.

(AAC26, PLC/AppRangeCondition.lean.) Lean: `sum_filtrationPairing_le_of_tendsto_frobeniusApprox` states (5), and `tendsto_frobeniusApprox_singleton_and_pair` states (8).

### 7.5 Frobenius scaling

In the setting of 7.3, prove:

- (9) FL(φ^(−e)N, v ↦ p^e·z(φ^e v), φ^(−e)s) = p^e·FL(N, z, s) for e ∈ ℕ. If N lies in the image of P¹(F_p), then FL(N, p^e·z, φ^(−e)s) = p^e·FL(N, z, s).

Route: if every p^f·z_v (v ∈ N) has integer steps within some R, the argument of 7.3(2) gives FL(N, z, s) = G_f(z, R). For f ≥ e (replace (f, R) by (f + 1, p·R) if needed), both sides of (9) are p^(e−f) times the fibre at φ^(−f)s of the data with points φ^(−f)N, filtrations p^f·z∘φ^f and radii R. Such z are dense, as lab_f∘z → z, and both sides are continuous in z by 7.3(4). The second form is the first with (3), since φ fixes the points of P¹(F_p).

*Needs:* 7.2, 7.3, 7.4; Mathlib `ZMod`.

**Checks.**

- *One point.* FL({φ^(−e)a}, p^e·z(φ^e ·), φ^(−e)s) = p^e·z_a = p^e·FL({a}, z, s).
- *Points over F_p.* For N = {0, ∞} ⊆ P¹(F_p), the second form reads FL(N, p^e·z, s′) = p^e·(z_0 ⊞ z_∞) for s′ = φ^(−e)s, and p^e·z_0 ⊞ p^e·z_∞ = p^e·(z_0 ⊞ z_∞) by the laws of ⊞ (ContinuousRankLatticesAndFiltrationsPartII §4.2(d)).

(AAC26, PLC/AppRangeCondition.lean.)

### Examples

Placed fibres of one point, rounding const_(1/2) down to const_0; the Frobenius limit const_(1/2) of the same data; two lines, whose Frobenius limit is const_1 at every point.

### Dependencies

7.1 uses 1.2, 2.5, 4.1, 5.1, 5.2, 5.4 and 5.5 and ContinuousRankLatticesAndFiltrations §§3.3 and 8.1. 7.2 uses 2.5, 4.6, 5.5, 6.8 and 7.1, ContinuousRankLatticesAndFiltrations §§3.3 and 10.3 and ContinuousRankLatticesAndFiltrationsPartII §§7.2 and 8.1. 7.3 uses 5.4 and 7.2, ContinuousRankLatticesAndFiltrations §6.2 and ContinuousRankLatticesAndFiltrationsPartII §8.1. 7.4 uses 4.6, 5.4–5.7, 6.8, 7.2 and 7.3, ContinuousRankLatticesAndFiltrations §§5.2, 6.3 and 12.1 and ContinuousRankLatticesAndFiltrationsPartII §4.1. 7.5 uses 7.2–7.4.

## Layer 8: Sections over an arithmetic Gaussian geometry

Throughout, 𝔄 is an arithmetic Gaussian geometry (ArithmeticGaussianGeometriesPartII §5.1) on a coordinate alphabet (EntropyProfilesAndGaussianModels §1.1). Its Gaussian geometry (M, F, ·) is over ℚ, so K = ℚ and M has mass 1. deg is an Arakelov degree on 𝔄 (ArakelovDegreesOnArithmeticGaussianGeometries §2.1). The notation is that of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions):

- step-generated subspaces form the step family, closed under ∩, +, products and images and preimages under rational matrices (ArakelovDegreesOnArithmeticGaussianGeometries, Conventions);
- fsg filtrations are the filtrations of Sub(1) with finitely many values, all step-generated;
- D is the filtration height (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1);
- a change of integral structure ν has a finite support supp ν, and deg_ν and D_ν are the changed degree and height (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3); the trivial change gives deg and D;
- λ(m) = m·log(2m), with λ(0) = 0;
- at a prime P, (N_P, red_P) are the residue data over F̄_P, an infinite field, and ldef_P is the local image defect (ArithmeticGaussianGeometriesPartII §5.1).

### 8.1 Integral data, reduced data and the stacked jet map

*Integral data* E at k points are data over ℚ in M (4.1) with every g_v = m_v an integer matrix of determinant 1 and every z_v fsg. H is the largest absolute value of an entry of the m_v (H = 0 for k = 0). *Reduced data* of E at a prime P are data E′ over F̄_P in N_P with g′_v = m̄_v, the reduction mod P, z′_v = red_P∘z_v and R′_v = R_v. Prove:

- (a) H ≥ 1 if k ≥ 1. Reduced data at P exist exactly when P divides none of the 2 × 2 minors m_v,00·m_w,01 − m_v,01·m_w,00 (v ≠ w), and then they are unique. They do not exist when k > P + 1.
- (b) For e ≥ 1, the stacked jet map co_e (4.1) is an integer matrix with entries of absolute value at most (2H)^(e−1). Its reduction mod P is the stacked jet map of the reduced data.
- (c) Λ_E and every S(e) are step-generated, red_P(Λ_E) = Λ_(E′) for reduced data E′, and h_E(p) and spec_p are fsg for every nonzero p ∈ ℚ².
- (d) deg_ν(Λ_E) = −Σ_v D_ν(z_v) for every change of integral structure ν.

Route:

- (a) An integer matrix of determinant 1 has a nonzero entry. m̄_v has determinant 1. The reduced first rows are non-proportional exactly when P does not divide the minors. red_P∘z_v is a filtration with integer steps within R_v (ArithmeticGaussianGeometriesPartII §4.1(a), (e)). Distinct points of P¹(F̄_P) given by first rows over F_P lie in P¹(F_P), which has P + 1 points.
- (b) The local coefficients at m_v are the substitution by m_v⁻¹, the adjugate, with entries at most H (Mathlib `Matrix.adjugate_fin_two`). The coefficients of (aX + bY)^j·(cX + dY)^(e−1−j) are at most (abs a + abs b)^j·(abs c + abs d)^(e−1−j) ≤ (2H)^(e−1) in absolute value. Reduction commutes with substitution.
- (c) Λ_E is a product of values of fsg filtrations, and S(e) = co_e⁻¹(Λ_E) (4.1(a)). red_P commutes with products (ArithmeticGaussianGeometriesPartII §4.1(b)). For the fibres and specialisations use 5.7(d) and 4.6(c) with 𝒰 the step subspaces, and 5.4(b) for finitely many values.
- (d) ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b) for the product Λ_E of one-coordinate step-generated subspaces, then §3.3(d) there, since the indices R_v − j, j < 2R_v, run over −R_v < i ≤ R_v.

*Needs:* 4.1, 4.6, 5.4, 5.7; ArithmeticGaussianGeometriesPartII §§4.1 and 5.1; ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and its Conventions; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3; EntropyProfilesAndGaussianModels §1.1; Mathlib `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `ZMod`.

**Checks.**

- *Colliding points.* The points 0 and P, with the standard matrices [[1, 0], [0, 1]] and [[1, −P], [0, 1]], have minor −P, so no reduced data exist at P: the two points meet in P¹(F_P).
- *Too many points.* Four points of P¹(ℚ) have no reduced data at P = 2, since P¹(F_2) has three points.
- *The jet bound.* For one point at 1, m = [[1, −1], [0, 1]] and H = 1, the local coefficients are the Taylor coefficients at 1, f ↦ f(X + Y, Y). For e = 3 the matrix has rows (1, 1, 1), (0, 1, 2) and (0, 0, 1), with largest entry 2 ≤ (2H)² = 4.

(AAC26, MDD/ScalarColumnImage.lean for integral and reduced data, FH/TruncTerm.lean for (b)–(d), FH/LogDegCondition.lean and FH/EHp.lean for (a) and (c).) Lean: `IntegralData` and `IntegralData.IsValid` for integral data, `IntegralData.toPointData` for the data over ℚ, `IntegralData.height` for H, `IntegralData.jetMap` and `IntegralData.jetLevels` for co_e and Λ_E, and `reducedFiltration` and `IntegralData.reduce` for reduced data.

### 8.2 The master inequality

Let E be integral data at k ≥ 1 points, e ≥ 1, ν a change of integral structure and s a finite set of primes disjoint from supp ν. Put δ_P(e) = ldef_P([co_e | −1], W^e ⊕ Λ_E), a finite nonnegative number by (D1). Then

    −Σ_v D_ν(z_v) − deg_ν(co_e·W^e + Λ_E) + Σ_(P∈s) log P·δ_P(e) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR) ≤ deg_ν(S(e)).

Moreover:

- (a) For e ≥ 2ΣR, co_e·W^e + Λ_E = W^κ, and the second term vanishes.
- (b) For trivial ν, −deg(co_e·W^e + Λ_E) ≥ 0 and deg(S(e)) ≤ 0 by (D2). So Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR) for every finite set s of primes.
- (c) *The trivial change.* For trivial ν, where deg_ν = deg and D_ν = D, the inequality reads

      −Σ_v D(z_v) − deg(co_e·W^e + Λ_E) + Σ_(P∈s) log P·δ_P(e) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR) ≤ deg(S(e))

  for every finite set s of primes. For e ≥ 2ΣR and s empty it is deg(S(e)) ≥ −Σ_v D(z_v) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR).

Route: ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1 with ι = {0, …, e − 1}, κ of size 2ΣR, t = co_e, Λ = Λ_E and N = (2H)^(e−1) ≥ 1 (8.1(a), (b)). Its error card κ·log N + 3λ(card ι + 2·card κ) is the error above, its preimage t⁻¹Λ is S(e) (4.1(a)), and deg_ν(Λ_E) = −Σ_v D_ν(z_v) (8.1(d)). For (a), co_e is onto for e ≥ 2ΣR (4.3(a)), and deg_ν(W^κ) = 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b)). For (b) all subspaces involved are step-generated (8.1(c)). For (c), ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(c), and (a) for the last sentence.

*Needs:* 4.1, 4.3, 8.1; ArakelovDegreesOnArithmeticGaussianGeometries §2.1; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1.

**Checks.**

- *Full levels.* If every z_v = const_(R_v), then Λ_E = W^κ, S(e) = W^e, every deg_ν and D_ν term vanishes, and δ_P(e) = 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1, Checks). The inequality reads −2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR) ≤ 0.
- *The error at small values.* For e = 1 and ΣR = 1 the error is 0 + 3λ(5) = 15·log 10.

(AAC26, FH/PowLeAdd.lean, FH/GeneralTypeAdjoin.lean.) Lean: `IntegralData.jetDefect` is δ_P(e), and `IntegralData.master_le_deg_sections` states (c).

### 8.3 The bounds with the constant 90

Let E be integral data. Prove:

- (A) For every change of integral structure ν and every e ≥ 2ΣR, deg_ν(S(e)) ≥ −Σ_v D_ν(z_v) − 90·e²·log(2·H·e).
- (B) If ΣR ≥ 1 and 1 ≤ e ≤ 2ΣR + 1, then deg(S(e)) ≥ −Σ_v D(z_v) − 90·(ΣR)²·log(2·H·ΣR), and Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 90·(ΣR)²·log(2·H·ΣR) for every finite set s of primes.

Route:

- *The constant.* For integers μ ≥ 1, 1 ≤ e ≤ 3μ, ΣR ≤ μ and H ≥ 1: 2ΣR·(e − 1)·log(2H) ≤ 6μ²·log(2H), and 3λ(e + 4ΣR) ≤ 21μ·log(14μ) ≤ 84μ²·log(2μ), the last because log(14μ) ≤ 4μ·log(2μ) for μ ≥ 1 (at μ = 1, log 14 ≈ 2.64 ≤ 4·log 2 ≈ 2.77). So the error is at most 90μ²·log(2Hμ).
- (A) If ΣR = 0, then every z_v = 0 and S(e) = W^e, so the left side is 0 and the right side is −90·e²·log(2He) ≤ 0, with log 0 = 0. Otherwise k ≥ 1, e ≥ 2ΣR ≥ 2, and 8.2 with s empty and 8.2(a) applies, with μ = e.
- (B) 8.2 with trivial ν and μ = ΣR, as e ≤ 2ΣR + 1 ≤ 3ΣR; drop −deg(co_e·W^e + Λ_E) ≥ 0 and take s empty for the first claim; use 8.2(b) for the second.

*Needs:* 8.1, 8.2; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3; Mathlib `Real.log`.

**Checks.**

- *ΣR = 0.* S(e) = W^e, and (A) reads 0 ≥ −90·e²·log(2He).
- *The constant at μ = 1.* For e = 3 and ΣR = H = 1: 2·2·log 2 + 3λ(7) = 4·log 2 + 21·log 14 ≈ 58.2, below 90·log 2 ≈ 62.4.

- *Degree 0.* The source states (B) for every e ≤ 2ΣR + 1, e = 0 included. At e = 0 both claims hold trivially: S(0) = 0 has degree 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b)), every D(z_v) ≥ 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1(a)) and the error 90·(ΣR)²·log(2·H·ΣR) is nonnegative, while δ_P(0) is the image defect of the invertible matrix −1, which is 0. So nothing is lost by taking e ≥ 1.

(AAC26, FH/GeneralTypeAdjoin.lean, FH/LogDegCondition.lean.) Lean: `IntegralData.neg_ninety_le_deg_sections` states (A) at the trivial change, and `IntegralData.neg_ninety_le_deg_sections_of_le` states (B).

### 8.4 Reduction of sections

Let E be integral data with reduced data E′ at a prime P. Prove, for every e:

- (C) red_P(E.S(e)) ⊆ E′.S(e).
- (D) 0 ≤ rank E′.S(e) − rank E.S(e) ≤ δ_P(e), the first rank taken in N_P.

Route: (C) is ArithmeticGaussianGeometriesPartII §4.1(c) with S = W^e, t = co_e and S″ = Λ_E, using red_P(W^e) = W^e (ArithmeticGaussianGeometriesPartII §4.1(a)), red_P(Λ_E) = Λ_(E′) and the reduction of co_e (8.1(b), (c)). The lower bound in (D) follows from (C) and rank red_P(S) = rank S (N1). The upper bound is ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 with t = co_e and Λ = Λ_E, since E′.S(e) is the preimage of red_P(Λ_E) under the reduced matrix (4.1(a) for E′).

*Needs:* 4.1, 8.1; ArithmeticGaussianGeometriesPartII §§4.1 and 5.1; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2.

**Checks.**

- *One point.* The local coefficients identify E.S(e) with ∏_(j<e) z_(R−j) and E′.S(e) with ∏_(j<e) (red_P∘z)_(R−j), of the same rank, so the rank jump is 0.
- *Trivial filtrations.* If every z_v = 0, both E.S(e) and E′.S(e) are the multiples of ∏_v λ_v^(R_v), at distinct points, of rank max(e − ΣR, 0), so the rank jump is 0.

(AAC26, FH/GeneralTypeAdjoin.lean, FH/LogDegCondition.lean, LDP/HpSumLeSum2.lean.) Lean: `IntegralData.rank_reduce_sections_sub_le` states (C) and (D).

### Examples

One point over ℚ, where the rank jump is 0; two points that collide modulo P; data with full levels, where the master inequality reads −error ≤ 0.

### Dependencies

8.1 uses 4.1, 4.6, 5.4 and 5.7, ArithmeticGaussianGeometriesPartII §§4.1 and 5.1, ArakelovDegreesOnArithmeticGaussianGeometries §2.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 and EntropyProfilesAndGaussianModels §1.1. 8.2 uses 4.1, 4.3 and 8.1, ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1. 8.3 uses 8.1 and 8.2 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3. 8.4 uses 4.1 and 8.1, ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2.

## Downstream consumers

The roadmaps named here are planned roadmaps of this family, under the names they are planned with.

- HeightsOfFilteredBinaryFormsPartII continues this roadmap with the estimates at integer points and their assembly into ten estimates. It is planned to use the integral and reduced data, the stacked jet map and the bounds of Layer 8; jets (2.3); evaluation off the points (4.4); the fibre identities of hull families and of the saturated filtration (5.3, 5.4); dependence and generation (4.6, 5.5, 5.7); and the jet pairings at the identity matrix (6.2, 6.4).
- PrimePowerFiltrationSystems and PrimePowerFiltrationSystemsPartII are planned to use the Frobenius limits of Layer 7 over F̄_p, with their laws 7.3(4), 7.4(3), (5) and (8), and their values at all points.
- RankDimensionComparisonAndPrimeVanishingPartIII is planned to use integer steps (Conventions) and the Frobenius limits of Layer 7.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry is planned to use Layers 4 and 5 over a number field at mass 1, and Layer 8.

## Scope and ownership

This roadmap owns:

- binary forms with coefficients in the module of a submodule system over a field, with their matrices of multiplication, substitution and evaluation, local coefficients and jets, the exactness lemma for split sequences of K-matrices on powers of W, and interpolation at distinct points (Layer 1);
- graded and saturated families of such forms, with fibres, rank, degree, jets, saturations and saturated joins, Frobenius pullbacks, and saturated filtrations of forms (Layer 2), and the ranks and degrees of meets and saturated joins over an infinite field (Layer 3);
- data at finitely many points of P¹(K), their sections, generated sections and specialisations (Layer 4), and the hull families and the saturated filtration with its fibres, dependence on the data, monotonicity and equivariance (Layer 5);
- product filtrations of Sub(q) (6.1). They are a general construction on finite-mass systems and belong with the maps of lattices of ContinuousRankLatticesAndFiltrationsPartII Layer 8, which does not state them; they are stated here for every finite-mass system;
- jet pairings, the generic pairing, the defect of a family, the slope inequality for data at points and its consequences (Layer 6);
- Frobenius pullbacks of data and Frobenius limits of placed filtrations (Layer 7);
- integral and reduced data over an arithmetic Gaussian geometry, the master inequality for the degrees of sections, the bounds with the constant 90 and the reduction of sections (Layer 8).

Stated elsewhere and used here, not restated:

- ContinuousRankLatticesAndFiltrations: real-valued and continuous rank lattices (§§1.2, 1.3), L² filtrations and their reparametrisations and images (§§3.1–3.4), joint rank measures and moments (§§4.2, 4.3), the distance and the levelwise L¹ bound (§§5.1, 5.2), completeness and closed conditions (§§6.2, 6.3), convolution (§§7.1, 7.2), the layer-cake identities (§8.1), submodule systems, morphisms and generated families (§§9.1–9.4), measured and finite-mass systems with rank–nullity and the lattices Sub(ι) (§§10.1–10.3), rank-preserving and lax morphisms (§§12.1, 12.4).
- ContinuousRankLatticesAndFiltrationsPartII: geodesic points (§1.1), cone structures with the pairing, norm and box sum (§§4.1, 4.2), the cone theorem (§7.2), functional calculus with the discretisation and truncation estimates (§8.1) and maps of lattices (§8.2).
- CATZeroSpaces: Reshetnyak's quadruple inequality (§1.3).
- EntropyProfilesAndGaussianModels: coordinate alphabets (§1.1).
- ArithmeticGaussianGeometriesPartII: residue data and reductions (§4.1) and arithmetic Gaussian geometries with their local image defects (§5.1).
- ArakelovDegreesOnArithmeticGaussianGeometries: the step family (Conventions) and Arakelov degrees (§2.1).
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII: λ and integer steps (Conventions), filtration heights (§3.1), changes of integral structure (§3.3), the degree of a preimage (§4.1) and its rank jump under reduction (§4.2).
- Mathlib: homogenisation and homogeneous polynomials, determinants and adjugates of 2 × 2 matrices, perfect rings and the Frobenius, the cofinite filter, P¹ as the one-point compactification, Fubini and dominated convergence.
- Tau Ceti: K-valued binary forms with substitution by 2 × 2 matrices, and their Frobenius subforms.

Outside this roadmap:

- the estimates at integer points (good reduction, heights at coprime points, fibres at coprime points, the place function at a prime, the four-point inequality) and the ten estimates, which belong to the planned roadmap HeightsOfFilteredBinaryFormsPartII;
- prime-power filtration systems, the comparison of ranks with dimensions of polynomial spaces, and counterparts of the sections over number fields, which belong to the planned roadmaps named under Downstream consumers;
- the development's lower bound for the jet pairing at a point off the points, for k ≥ 2 at mass 1 (AAC26, LC/ValuationBound.lean), which no statement here or in the planned roadmaps uses.

Stated elsewhere and kept here as variants:

- Hermite interpolation of K-valued polynomials at distinct points of K, with Hasse jets, is ArithmeticInterpolationDeterminants §§1.1 and 1.2, realised by Tau Ceti `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub` and `Polynomial.hermiteJetEquiv`. Interpolation 1.4 is its form for binary forms over P¹(K), with the point ∞ and coefficients in W; the agreement is a Check of 1.4.
- The saturation of a submodule by a submonoid is Tau Ceti `Submodule.saturation`. The saturation of 2.4 is the join in the continuous rank lattice Sub(e), which agrees with it in the field system (2.4, Checks).

Roadmaps and libraries that use nearby words own other objects:

- Tau Ceti `TauCeti.SpecialLinear.binaryForms` and SymmetricPolynomialsAndBinaryForms Layer 5 treat K-valued binary forms as representations of SL₂ and their invariants. Layer 1 agrees with them for the field system (1.1(d), 2.5, Checks).
- Bost's slope inequality for hermitian vector bundles, the inverse Frobenius limits of perfectoid rings, and saturated filtrations of lattices in p-adic Hodge theory are other objects (Conventions, Names).
- Vector bundles on P¹ appear only as the reading of the tautological line in a Check of 2.2.

## Exact supplier contracts

### From Mathlib

- `Algebra/Polynomial/Homogenize.lean`: `Polynomial.homogenize`; `RingTheory/MvPolynomial/Homogeneous.lean`: `MvPolynomial.IsHomogeneous`; used in the Conventions and 1.1.
- `LinearAlgebra/Matrix/Determinant/Basic.lean`: `Matrix.det_fin_two`, used in 1.2 and 8.1; `LinearAlgebra/Matrix/Adjugate.lean`: `Matrix.adjugate_fin_two`, used in 8.1.
- `Data/Fintype/EquivFin.lean`: `Infinite.exists_notMem_finset`, used in 3.1 and 4.5.
- `Order/Filter/Cofinite.lean`: `Filter.cofinite`, used in 3.2 and 6.3; `Topology/Compactification/OnePoint/Basic.lean`: `OnePoint`, used in the Conventions, 3.2 and Layer 7.
- `Algebra/CharP/Lemmas.lean`: `add_pow_char_pow`; `FieldTheory/Perfect.lean`: `PerfectRing`, `frobeniusEquiv`; `Algebra/Polynomial/Expand.lean`: `Polynomial.expand`; used in 2.5 and 7.3.
- `MeasureTheory/Integral/Prod.lean`: `MeasureTheory.integral_prod`, used in 6.2; `MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_of_dominated_convergence`, used in 6.2 and 6.3.
- `Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log`, used in Layer 8; `Data/ZMod/Defs.lean`: `ZMod`, used in 7.5 and 8.1.

### From Tau Ceti

- `TauCeti/RingTheory/MvPolynomial/LinearSubst.lean`: `MvPolynomial.linearSubst`, the substitution X_i ↦ Σ_j M_ij·X_j, used in 1.1(d).
- `TauCeti/Algebra/Polynomial/Homogenize/Substitution.lean`: `Polynomial.homogSubst` and `Polynomial.homogSubst_mul_matrix`, substitution of a 2 × 2 matrix in the dehomogenised coordinates, composing as a right action, used in the Conventions and 1.1.
- `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Frobenius.lean`: `TauCeti.SpecialLinear.frobeniusBinaryForms`, the forms in X^p and Y^p, used in a Check of 2.5.
- `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Basic.lean`: `TauCeti.SpecialLinear.binaryForms`, named in the scope.
- `TauCeti/LinearAlgebra/HermiteInterpolation.lean`: `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub` and `Polynomial.hermiteJetEquiv`, Hermite interpolation at nodes whose differences are units, used in a Check of 1.4 and named in the scope.
- `TauCeti/Algebra/Module/Submodule/Saturation.lean`: `Submodule.saturation`, the saturation of a submodule by a submonoid, used in a Check of 2.4.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §§1.2(c) and 1.3(b), (d): the joint Lipschitz inequality, directed joins as limits and the distributive laws, used in 2.2–2.4, 3.1, 6.1, 6.2 and 6.5.
- §§3.1–3.4: L² filtrations, const_c, 1_S and shifts, reparametrisations (dilation, truncation, discretisation) and images under rank-preserving and controlled maps, used throughout from 2.6 on.
- §§4.2, 4.3, 5.1, 5.2: joint rank measures, moments, the distance d with d² = ∫ (s − t)² dν and the levelwise L¹ bound, used in 5.4, 6.1, 6.3 and 7.4.
- §§6.2, 6.3: completeness and closedness of the levelwise order, used in 7.3 and 7.4.
- §§7.1, 7.2: the sup-convolution and its laws, used in 6.1 and 6.8.
- §8.1: the layer-cake identities and the comparison x ≤ y with m(y) ≤ m(x) forcing x = y, used in 6.2–6.8 and 7.1.
- §§9.1–9.4, 10.1–10.3: submodule systems, morphisms, generated families, finite-mass systems, rank–nullity and the continuous rank lattices Sub(ι), used throughout.
- §§12.1, 12.4: rank-preserving and lax morphisms, used in 2.2, 4.6, 5.7 and 7.4.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- §1.1: geodesic points and their preservation by distance-preserving maps, used in 6.1.
- §§4.1, 4.2: the pairing ⟨·,·⟩ = (‖x‖² + ‖y‖² − d²)/2, its Lipschitz bound and geodesic concavity, the box sum with its superadditivity, laws and criterion, used in 6.1–6.4, 7.4 and 7.5.
- §7.2: the cone theorem, that the L² filtrations of a continuous rank lattice form a Hadamard space with ⊞ = ∗ and ⟨x, y⟩ = M(x, y), used in Layer 6.
- §8.1: functional calculus, (a) ⟨φ∘x, ψ∘y⟩ = ∫ φ(s)ψ(t) dν_(x,y) for increasing φ, ψ of linear growth, whose case φ = id, ψ(s) = s + a is ⟨x, shift_a(y)⟩ = ⟨x, y⟩ + a·m(x); (d) the discretisation estimate d(x, disc_(δ,θ)(x)) ≤ δ·val(⊤)^(1/2); (e) convergence of truncations; used in 6.2, 7.2 and 7.3.
- §8.2: maps of lattices, the preservation of pairings by rank-preserving morphisms, used in 6.2.

Product filtrations, which belong with ContinuousRankLatticesAndFiltrationsPartII Layer 8, are stated in 6.1.

### From TauCetiRoadmap.ArithmeticInterpolationDeterminants

- §§1.1 and 1.2: the Hermite jet map at distinct nodes with arbitrary multiplicities and the kernel of the unrestricted jet map, which 1.4 extends to binary forms over P¹(K) with coefficients in W; used in a Check of 1.4.

### From TauCetiRoadmap.CATZeroSpaces

- §1.3: Reshetnyak's quadruple inequality d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2·d(x₁, x₂)·d(x₃, x₄), used in 6.4(d).

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- §1.1: coordinate alphabets, on which the arithmetic Gaussian geometry of Layer 8 is defined.

### From TauCetiRoadmap.ArithmeticGaussianGeometriesPartII

- §4.1: residue data with the laws (N1)–(N5), and (a) red(W^ι) = W^ι, (b) red of products, (c) red(S ∩ t⁻¹S″) ⊆ red(S) ∩ t̄⁻¹red(S″), (e) reduced filtrations, used in 8.1 and 8.4.
- §5.1: arithmetic Gaussian geometries, with their residue data over F̄_P and local image defects ldef_P, used in Layer 8.

### From TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometries

- Conventions: step subspaces, the step family and its closure under ∩, +, products and rational matrices, used in 8.1.
- §2.1: Arakelov degrees with (D1)–(D8), of which (D1) and (D2) are used in 8.2 and 8.3.

### From TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII

- Conventions: λ(m) = m·log(2m), integer steps within R and fsg filtrations, used in the Conventions and Layer 8.
- §3.1: the filtration height D(y) = −∫ deg(y_a) da, used in 8.1 and 8.3.
- §3.3: changes of integral structure ν with deg_ν and D_ν, (b) additivity of deg_ν on products and deg_ν(W^ι) = 0, (d) D_ν(y) = −Σ_(−R<i≤R) deg_ν(y_i) for integer steps within R, used in 8.1 and 8.2.
- §4.1: the degree of a preimage, deg_ν(Λ) − deg_ν(tW^ι + Λ) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(E, X) − card κ·log N − 3λ(card ι + 2·card κ) ≤ deg_ν(t⁻¹Λ) for integer t with entries at most N ≥ 1, used in 8.2.
- §4.2: the rank jump rank(t̄⁻¹red_P(Λ)) − rank(t⁻¹Λ) ≤ ldef_P(E, X), used in 8.4.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. Folders P/Framework/BinaryFormFiltrations/SaturatedFamilies and P/Framework/BinaryFormFiltrations/LocalConditionsAtPoints, with files of P/Framework/PointHyperplaneModels/ProjectiveLineConfigurations, P/Framework/ArakelovDegreeBounds and P/LocalDegreesAtPrimes/PrimeWeightedDegrees named at the sections. Locators only.
