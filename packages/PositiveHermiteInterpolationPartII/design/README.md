# Roadmap: positive hermite interpolation, part ii: the blaschke product of the nodes, contour isolation of clusters, strip inversion, a positive majorant from random signs, and the iteration

**Summary.** The end goal this roadmap serves, stated given named inputs, is that for each abelian
variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its
group of rational points and the leading coefficient is the predicted one
(LeadingTermsOfLFunctionsOfAbelianVarieties). Towards it this roadmap proves positive Hermite
interpolation, on the base PositiveHermiteInterpolation, which supplies the weighted spaces 𝓔_a,
logarithmic sparsity, interior corkscrews and matching of transform derivatives.

Fix 0 < a < B, C ≥ 1 and D > 0. Let m : ℝ → ℕ be an even multiplicity function, logarithmically
sparse with constant D and with gap δ > 0 from zero, let E ⊆ ℝ satisfy the interior corkscrew
condition at T on large scales with constant C, and let f = (f_h) be a family of real functions,
on an arbitrary set of labels, bounded in 𝓔_a. **Positive Hermite interpolation** gives a family
P ≥ 0, bounded in 𝓔_B and vanishing off E, whose two-sided Laplace transforms agree with those of f
at every node iγ in all derivatives of order below m(γ), except for one real offset per order at
γ = 0 common to all labels, with ‖(P(T + ·))‖_{B,j} ≤ M_j e^{H/δ} e^{a|T|} ‖f‖_{a,j+k}, where k, H
and M_j depend only on (a, B, C, D). The theorem is also proved for 0 < a ≤ B, C > 0 and every
logarithmically sparse m, even or not.

The route has five headline ingredients, each a theorem of the layers below. A Blaschke product B_m
of the half-plane Re z > −R/2 with zeros at the nodes converges on a strip and is bounded below by
a power of 2 + |n| on the boundaries of rectangles Q_n that separate the nodes into clusters. A
Gaussian contour integral of Hermite's type against B_m interpolates a holomorphic function on one
cluster with Gaussian decay in Im z, and inverse transforms of such functions are bounded in 𝓔_b.
A Rademacher series X = Σ ε_i π/(2y) over the positive nodes gives a function q = E φ_b(· − X) with
q ≥ e^{−b|x|} whose transform vanishes to order m(y) at every nonzero node. Cutting translated
packets with intervals of E and iterating the discarded tails, which contract, proves the theorem.

PositiveHermiteInterpolation supplies the function spaces and the matching calculus; Tau Ceti's
half-plane Blaschke products, contour cycles and Mellin inversion carry the complex analysis;
ProbabilisticAndMetricNumberTheoryPartII carries the two-sided transform, to which this roadmap adds
weighted derivative bounds for the inverse transform on a strip; SeriesOfIndependentRandomVariables
and Tau Ceti's Rademacher law carry the random signs.

Layer 1 builds the product, the contours, the cluster transforms with Hermite's contour formula,
and strip inversion. Layer 2 builds the positive majorant, the packets, one step of the
construction and the iteration that proves the theorem.

## Conventions

- **Numbering.** The family cites this roadmap's sections as §1–§8 with their clause letters; the
  minor id is that number and every clause letter is kept: §§1–4 are 1.1–1.4 and §§5–8 are
  2.5–2.8, so the clause §7(c) is 2.7(c). Added clauses take the next free letter: 1.3(e) (Hermite's
  contour formula for cycles of absolutely continuous curves) and 2.8(d) (the theorem for
  0 < a ≤ B, C > 0 and every logarithmically sparse m). The comparison with the manuscript is the
  section *Comparison with the manuscript* near the end.
- **The base.** The first four sections of PositiveHermiteInterpolation are cited as its §§1.1–1.4,
  clause letters kept. From it: 𝓔_a, the seminorms ‖·‖_{a,k} (stated only for
  families bounded in 𝓔_a) and p_{w,k}, translates τ_t f(x) = f(x − t), the transform and its bounds,
  cutoffs and normal summability (§1.1); logarithmic sparsity with constant D, the gap δ from zero
  and the kernel bound Σ_y m(y)/W(t − y)² ≤ κ·D·log W(t) with κ = 16·Σ_{n∈ℤ} log W(n)/W(n)²
  (κ ≈ 27.229) (§1.2); the interior corkscrew condition at T on large scales with constant C and its
  translation (§1.3); matching along m, its rules, offsets and sums over clusters (§1.4).
- **Notation.** W(t) = 2 + |t| for real t. A multiplicity function is any m : ℝ → ℕ; its nodes are
  the y with m(y) ≠ 0 (also the points iy); m is even if m(−y) = m(y) for all y. A family is a map
  j ↦ f_j from a set J of labels, possibly empty or infinite, to functions on ℝ; operations,
  equalities and inequalities of families are label by label and pointwise. R = 4(b + 1) whenever
  b is fixed. I_0 = ∫_{−1}^{1} (−log|x|) dx = 2.
- **Transforms.** f̂(z) = ∫_ℝ e^{zx} f(x) dx, the bilateral Laplace transform with kernel e^{+zx};
  where it converges absolutely it is `TauCeti.HasLaplace` at −z for Lebesgue measure
  (ProbabilisticAndMetricNumberTheoryPartII §2.5). f̂^{(k)}(iy) is the k-th complex derivative at iy.
  Witness: for f = 1_{[0,∞)} e^{−x}, f̂(z) = 1/(1 − z) on Re z < 1 and the transform of τ_1 f is
  e^{z}/(1 − z) = e^{1·z} f̂(z). The inverse transform on the imaginary axis is
  F^∨(x) = (2π)⁻¹ ∫_ℝ e^{−iyx} F(iy) dy. Witness: for F(z) = e^{z² + z},
  F^∨(1) = 1/(2√π) ≈ 0.282095 and F^∨(−1) = e^{−1}/(2√π) ≈ 0.103777; the kernel e^{+iyx} would swap
  the two values.
- **Contours.** ∂Q_n is the boundary of a closed rectangle, traversed counterclockwise, each of its
  four sides integrated separately as an interval integral: the four-edge form of
  `TauCeti.Contour.rectangle_boundary_integral_eq_residues`. The divided difference of B is
  ΔB(z, w) = (B(w) − B(z))/(w − z) for w ≠ z and ΔB(z, z) = B′(z); ΔB(z, w) = ΔB(w, z).
- **Total conventions.** Sums and products over an index set are unconditional; integrals are
  Bochner integrals. Outside the convergence hypotheses a failed Bochner integral, derivative,
  sum, unbounded real supremum or division by zero is 0, and a failed product is 1; the derivative
  convention applies at each iteration, and Σ … < ∞ means summability. Every statement below
  carries the hypotheses under which its objects converge; where a definition uses a convention
  (the product B_m, peaks and lifts in 2.6(a)) the statement says so.
- **Constants.** "There are k, H, M_j depending only on (a, B, C, D) such that for every m, δ, E,
  T, J, f …" fixes the constants before the data: the order of the quantifiers is the one written.
  log is the natural logarithm and conj is complex conjugation.
- **Status.** Each section carries the status the family gives it. *T1*: the route follows from
  Mathlib, Tau Ceti, earlier sections and the cited sections, including the supplier addition named
  in the section. *Definition(s)*: the defining items of a section, which carry no route. *General
  statement*: a known result stated in general form, with its instance carrying T1.
- **Sources.** OAI26AHPI is the manuscript, cited by printed number and page; OAI26AHPIlib is the
  formal library of the same collection, cited by file (relative to
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD) and declaration name in plain type. Both are
  machine-written and unrefereed; they are locators, never inputs of a route.

## Layer 1: The Blaschke product of the nodes, contour isolation and strip inversion

The nodes of a logarithmically sparse m are the zeros of a bounded holomorphic function on a strip,
whose modulus is controlled from below on the boundaries of a system of rectangles. Dividing by it
inside a Gaussian contour integral interpolates any holomorphic function on the nodes of one
rectangle and kills its jets on all the others; the inverse transform then turns the Gaussian decay
in Im z into a bound in 𝓔_b.

### 1.1 The Blaschke product of the nodes on a strip

Let b be real and R = 4(b + 1). The definitions (a) are made for every real b; the description of
β_y as a half-plane factor, and everything from (b) on except the square identity, assume b ≥ 0.

**(a) Definitions.** For real y define ε_0 = 1, ε_y = −(R/2 − iy)/(R/2 + iy) for y ≠ 0, and the
factor β_y(z) = ε_y·(z − iy)/(z − iy + R). For a multiplicity function m define the Blaschke
product of the nodes B_m(z) = ∏_y β_y(z)^{m(y)}, the unconditional product over all real y (the
value 1 where it does not converge). Then:

- |ε_y| = 1 and ε_y ε_{−y} = 1 for every real y.
- For b ≥ 0, β_y is the Blaschke factor of the half-plane Re z > −R/2 with zero iy. With
  ζ = i(z + R/2), which maps Re z > −R/2 onto the upper half-plane, and λ_y = −y + iR/2, one has
  (z − iy)/(z − iy + R) = (ζ − λ_y)/(ζ − conj λ_y); so β_y(z) = κ_y·b_{λ_y}(ζ), where b_λ is the
  normalised upper half-plane factor `TauCeti.upperHalfPlaneBlaschkeFactor` (the factor b_λ of
  DiracScatteringAndNonlinearFourierTransform §7.1 up to its normalising constant) and κ_y is a
  constant of modulus 1. The factors differ from the library's only in the normalising constants.
- Under w = z/(z + R), which maps Re z > −R/2 onto the unit disc, β_y is a unimodular multiple of
  the disc factor with zero iy/(iy + R) (compare ConformalMappingPartII §3.1 and
  `TauCeti.blaschkeFactor`).
- For even m, pairing the factors of y and −y gives the unnormalised pair
  (z² + y²)/((z + R)² + y²) up to ε_y ε_{−y} = 1, the pairing of OAI26AHPI (6.5).

**(b) Factor bounds.** Let b ≥ 0 and |Re z| ≤ b + 2. Then:

- |z − iy + R| ≥ 1 and W(Im z − y) ≤ 2|z − iy + R|;
- |z − iy + R|² = |z − iy|² + R(R + 2 Re z) for all complex z and real b; hence |β_y(z)| ≤ 1, and
  β_y(z) ≠ 0 for z ≠ iy;
- 1/|β_y(z)| ≤ 1 + 2R²/|z − iy|² for z ≠ iy;
- if 2 + |z| ≤ N, then |β_y(z)^n − 1| ≤ n·(8 + 4N·R·(N + R))/W(y)² for every n ≥ 0.

**(c) The product.** Let b ≥ 0 and let m be logarithmically sparse with constant D. For
|Re z| ≤ b + 2 the product B_m(z) converges, |B_m(z)| ≤ 1, and B_m(z) ≠ 0 unless z = iy with
m(y) ≠ 0. B_m is holomorphic on |Re z| < b + 2 and vanishes at iy to order exactly m(y), for every
real y. For b > 0 and |Re z|, |Re w| < b + 1, |ΔB_m(z, w)| ≤ 1; at w = z this reads |B_m′(z)| ≤ 1.

Route (T1).
- (b) Re(z − iy + R) ≥ 3b + 2 ≥ 2 gives the first bullet. Expanding the square gives the identity;
  0 ≤ R + 2 Re z ≤ 2R then gives |β_y(z)| ≤ 1 and 1/|β_y(z)|² ≤ 1 + 2R²/|z − iy|², and
  1/|β_y| ≤ 1/|β_y|² as |β_y| ≤ 1. For the last bullet take n = 1. If y = 0,
  |β_0(z) − 1| ≤ 2 = 8/W(0)². If y ≠ 0, β_y(z) − 1 = −R(z + R/2)/((R/2 + iy)(z − iy + R)), with
  |z + R/2| ≤ N + R, W(y) ≤ 2|R/2 + iy| and W(y) ≤ W(Im z)·W(Im z − y) ≤ 2N|z − iy + R|, so
  W(y)² ≤ 4N·|R/2 + iy|·|z − iy + R|. Induct on n with |β_y(z)| ≤ 1.
- (c) For |Re z| ≤ b + 2, the last bullet of (b) with N = 2 + |z| and n = m(y), and the kernel bound
  of PositiveHermiteInterpolation §1.2 at t = 0, give Σ_y |β_y(z)^{m(y)} − 1| < ∞; Mathlib's
  `multipliable_one_add_of_summable` and `tprod_one_add_ne_zero_of_summable` give convergence and,
  as no factor vanishes off the nodes, B_m(z) ≠ 0 there. |B_m(z)| ≤ 1 is a limit of finite products
  of modulus at most 1.
- Holomorphy and orders. Index the zeros by the pairs (y, i) with i < m(y), with λ_y at (y, i). The
  Blaschke condition Σ_y m(y)·(R/2)/(1 + |λ_y|²) < ∞ holds by the kernel bound. The poles conj λ_y
  correspond to the points iy − R on Re z = −R < −(b + 2), so the strip lies off their closure.
  There `TauCeti.hasProdLocallyUniformlyOn_upperHalfPlaneBlaschkeProduct`,
  `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct` and
  `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct` give locally uniform convergence and
  holomorphy of the library product `TauCeti.upperHalfPlaneBlaschkeProduct` at ζ = i(z + R/2), and
  `TauCeti.analyticOrderAt_upperHalfPlaneBlaschkeProduct` gives its order m(y) at λ_y and 0 at every
  other point off the closure of the poles. At the non-node z = 1 both products converge to nonzero
  values, so the constants κ_y^{m(y)} have a convergent product c with |c| = 1, and
  B_m(z) = c·(library product)(i(z + R/2)) on the strip. An affine change of variable and a nonzero
  constant factor preserve holomorphy and orders of zeros.
- The divided difference. For |Re z| < b + 1 the closed disc of radius 1 about z lies in
  |Re z| < b + 2, where B_m is holomorphic with |B_m| ≤ 1; the Cauchy estimate
  (`Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`) gives |B_m′(z)| ≤ 1, and the mean value
  inequality on the convex strip (`Convex.norm_image_sub_le_of_norm_deriv_le`) gives the bound on
  ΔB_m.

*Needs:* PositiveHermiteInterpolation §1.2; DiracScatteringAndNonlinearFourierTransform §7.1;
Mathlib `multipliable_one_add_of_summable`, `tprod_one_add_ne_zero_of_summable`,
`TendstoLocallyUniformlyOn.differentiableOn`, `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`,
`Convex.norm_image_sub_le_of_norm_deriv_le`; Tau Ceti `TauCeti.upperHalfPlaneBlaschkeFactor`,
`TauCeti.upperHalfPlaneBlaschkeProduct`,
`TauCeti.hasProdLocallyUniformlyOn_upperHalfPlaneBlaschkeProduct`,
`TauCeti.hasProd_upperHalfPlaneBlaschkeProduct`,
`TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct`,
`TauCeti.analyticOrderAt_upperHalfPlaneBlaschkeProduct`.

The finite Blaschke products of the disc, ConformalMappingPartII §§3.1–3.2 (`TauCeti.blaschkeFactor`,
`TauCeti.blaschkeProduct`), are a comparison for (a) only.

Locators: OAI26AHPI, the product (6.5) and the paragraph after it, pp. 24–25; OAI26AHPIlib,
P1/Interpolation/Blaschke.lean (pitch, post, phase, factor, blaschke, norm_phase, denominator_sq,
norm_factor_le, factor_inv_le, factor_pow_sub_one, hasProd, ne_zero, norm_le, analytic, order) and
P1/Interpolation/Cluster.lean (norm_deriv, norm_dslope).

*Status:* definition; T1.

**Checks.**
- *The normalisation.* At b = 0 (R = 4) and y = 2: ε_2 = −(2 − 2i)/(2 + 2i) = i, ε_{−2} = −i, so
  ε_2 ε_{−2} = 1, and β_2(0) = i·(−2i)/(4 − 2i) = 0.4 + 0.2i, of modulus ≈ 0.447 ≤ 1.
- *Without the normalisation the product diverges.* For nodes at the positive integers (m(n) = 1
  for integers n ≥ 1, logarithmically sparse with D = 2/log 2), the unnormalised factors
  (z − in)/(z − in + R) at z = 0 have arguments −arctan(R/n), whose sum over n ≤ N grows like
  −R log N (at R = 4 and N = 10⁴ it is ≈ −34.53), while their moduli have a nonzero product; so the
  partial products do not converge. With ε_n, |β_n(0) − 1| = (R²/2)/(|R/2 + in|·|R − in|) = O(n⁻²).
- *A single node.* For m = 1 at 0 only and b = 0, B_m(z) = z/(z + 4): |B_m(1)| = 1/5, B_m′(0) = 1/4,
  the order at 0 is 1, and |ΔB_m(z, w)| = 4/|(z + 4)(w + 4)| ≤ 4/9 on |Re z|, |Re w| < 1. For m = 0,
  B_m = 1.
- *The factor bound.* At b = 0, z = 0.7 + 0.3i and y = 50: |β_50(z) − 1| ≈ 0.00435, while the bound
  of (b) with n = 1 and N = 2 + |z| is ≈ 0.113.

### 1.2 Choice of contours: systems of boxes and clusters

Let 0 < a ≤ b and D > 0. There is a natural number M, depending only on (a, b, D), such that for
every multiplicity function m that is logarithmically sparse with constant D there are real
heights h_n (n ∈ ℤ) with:

- (i) n ≤ h_n ≤ n + 1/2;
- (ii) |B_m(z)| ≥ W(n)^{−M} for every n and every z on the boundary ∂Q_n of the rectangle
  Q_n = {z : |Re z| ≤ a/2, h_n ≤ Im z ≤ h_{n+1}};
- (iii) m(h_n) = 0 for every n, and every node lies in (h_n, h_{n+1}) for exactly one n.

Such heights are a *system of boxes for (a, b, m, M)*, and the nodes in (h_n, h_{n+1}), with their
multiplicities, are the *n-th cluster*. Explicitly, with c_h = (36R² + 64·I_0)·κ·D and
c_w = 2R²·(1 + 4/a)², every natural M > max(2c_h, 2c_w·κ·D) works (OAI26AHPI, Lemma 6.8 and
Definition 6.9, p. 25).

Route (T1). Put ℓ(x) = log(1 + 2R²/x²) with ℓ(0) = 0, and ϖ(x) = −log|x| for 0 < |x| ≤ 1, else 0.
1. ℓ(x) ≤ 18R²/W(x)² + 2ϖ(x), by cases x = 0, |x| ≥ 1 (log(1 + u) ≤ u and W(x) ≤ 3|x|) and
   0 < |x| < 1 (log(1 + 2R²) ≤ 2R²).
2. For real t and 0 < d ≤ 1: the average of Σ_y m(y)ϖ(x − y) over [t, t + d] is at most
   16·I_0·κ·D·log W(t)/d, by the kernel bound for the nodes with |t − y| ≤ 2. Averaging over
   [t, t + d] minus the countable node set (`MeasureTheory.exists_le_setAverage`) gives a non-node x
   in [t, t + d] with Σ_{y∈s} m(y)ϖ(x − y) ≤ 16·I_0·κ·D·log W(t)/d for all finite s; by 1, the
   kernel bound at x and log W(x) ≤ 2 log W(t), Σ_{y∈s} m(y)ℓ(x − y) ≤ (36R² + 32·I_0/d)·κ·D·log W(t).
3. h_n is this x for t = n, d = 1/2.
4. Bounds on finite products pass to B_m by 1.1(c). On ∂Q_n, |Re z| ≤ a/2 < b + 2 and only nodes
   enter the products. On a horizontal side Im z = h_j, j ∈ {n, n + 1}, every node y differs from
   h_j and 0 < |h_j − y| ≤ |z − iy|, so |β_y(z)| ≥ e^{−ℓ(h_j − y)} by 1.1(b); then use 2 at t = j
   and log W(n + 1) ≤ 2 log W(n). On a vertical side, |z − iy| ≥ max(a/2, |Im z − y|),
   W(t)/max(a/2, |t|) ≤ 1 + 4/a, 1.1(b) and 1 + u ≤ e^u give |β_y(z)| ≥ exp(−c_w/W(Im z − y)²);
   then use the kernel bound at Im z and log W(Im z) ≤ 2 log W(n).
5. The h_n increase strictly (h_{n+1} ≥ n + 1 > h_n), are unbounded in both directions and avoid
   the nodes, which gives (iii).

*Needs:* §1.1; PositiveHermiteInterpolation §1.2; Mathlib `MeasureTheory.exists_le_setAverage`.

Locators: OAI26AHPI, Lemma 6.8 and Definition 6.9, p. 25; OAI26AHPIlib,
P1/Interpolation/Contours.lean (Boxes, penalty, loss, loss_le, choose_penalty, choose_height,
lower, wall, unique_interval, choose_boxes; the explicit bound on M is in the proof of
choose_boxes).

*Status:* T1.

**Checks.**
- *No nodes.* For m = 0, B_m = 1 and h_n = n is a system of boxes for every M ≥ 0.
- *The explicit M.* For a = b = 1 and D = 1: R = 8, I_0 = 2, κ ≈ 27.229, c_h = 2432κ ≈ 66 221,
  c_w = 3200 and 2c_w·κ·D ≈ 174 265, so every natural M ≥ 174 266 works.
- *The heights must avoid the nodes.* If a node y lies on a horizontal side (h_j = y), then
  B_m(iy) = 0 by 1.1(c) and (ii) fails for every M; and the integer heights h_n = n fail (iii) for
  the nodes at the positive integers of the second Check of 1.1.

### 1.3 Gaussian cluster transforms and Hermite's contour formula

Let 0 < a ≤ b, m a multiplicity function, (h_n) a system of boxes for (a, b, m, M), B = B_m and
n ∈ ℤ. The definition (a) needs nothing more; in (b) and (c) m is also logarithmically sparse with
constant D.

**(a) Definition.** For F : ℂ → ℂ and z ∈ ℂ, the *Gaussian cluster transform*
C_n F(z) = (2πi)⁻¹ ∮_{∂Q_n} ΔB(z, w)·e^{(w − z)²}·F(w)/B(w) dw, in the four-edge form of the
Conventions. Its companion is r_n F(z) = (2πi)⁻¹ ∮_{∂Q_n} e^{(w − z)²}·F(w)/((w − z)·B(w)) dw.

**(b) Bound.** If |Re z| ≤ b and |F| ≤ L on ∂Q_n, then
|C_n F(z)| ≤ c_cl·W(n)^M·L·e^{−(Im z − n)²/2}, with c_cl = 2(b + 2)·e^{4(b+1)² + 4}.

**(c) Holomorphy and jets.** Let F be holomorphic on a neighbourhood of Q_n. Then C_n F is
holomorphic at every z with |Re z| < b + 1, and r_n F is holomorphic off ∂Q_n. At points z off ∂Q_n,
C_n F = F − B·r_n F inside Q_n and C_n F = −B·r_n F outside Q_n. Hence, for real y: if
h_n < y < h_{n+1}, C_n F − F vanishes at iy to order at least m(y); otherwise C_n F vanishes at iy to
order at least m(y).

**(d) Hermite's contour formula (general statement).** Let V ⊆ U ⊆ ℂ be open, Γ a piecewise C¹
cycle in V with winding number 0 about every point outside V and winding number 0 or 1 about every
point off Γ, B holomorphic on U and nonzero on Γ, and F holomorphic on V. Put
H(z) = (2πi)⁻¹ ∮_Γ ΔB(z, w)·F(w)/B(w) dw and r(z) = (2πi)⁻¹ ∮_Γ F(w)/((w − z)·B(w)) dw. Then H is
holomorphic on U, r is holomorphic on U ∖ Γ, F − H = B·r at the points off Γ about which Γ winds
once, and H = −B·r at the points of U ∖ Γ about which it winds zero times. Hence H agrees with F to
order at least the order of B at each zero of B inside Γ, and vanishes to that order at each zero of
B in U outside Γ.

**(e) Hermite's contour formula for cycles.** (d) holds for every cycle Γ of Tau Ceti's
`TauCeti.Contour.Cycle` (a finite integer combination of closed absolutely continuous curves) whose
trace lies in V, which is null-homologous in V (`TauCeti.Contour.Cycle.IsNullHomologous`) and whose
winding number (`TauCeti.Contour.Cycle.windingNumber`) is 0 or 1 at every point off its trace, with
the integrals read as `TauCeti.Contour.Cycle.integral` and "off Γ" as off its trace. (d) follows from
(e), a piecewise C¹ closed curve being absolutely continuous
(`TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`).

The instance used in (c): Γ = ∂Q_n counterclockwise, U the strip |Re z| < b + 1, V an open
neighbourhood of Q_n inside U on which F is holomorphic, and, for fixed z, w ↦ e^{(w−z)²}F(w) in
place of F; this gives the identities of (c) at every z of U off ∂Q_n. As the integrand changes with
z, holomorphy and orders in (c) are proved directly. For polynomial B with all zeros inside Γ, H is
the Hermite interpolant of F at the zeros of B (ArithmeticInterpolationDeterminants §1.1,
`Polynomial.ordinaryHermiteJet_bijective`; H = 0 for constant B), and F − H = B·r is the error
formula (OAI26AHPI, proof of Lemma 6.10, p. 25, after Hermite's letter to Borchardt; Berenstein and
Taylor, p. 132, (44), for interpolation on groups of zeros).

Route (T1 for (a)–(c); (d), (e) general statements with the route written).
- (b) On ∂Q_n: |ΔB| ≤ 1 by 1.1(c) (|Re z| ≤ b and |Re w| ≤ a/2 are below b + 1); 1/|B| ≤ W(n)^M by
  1.2(ii); |e^{(w−z)²}| ≤ e^{4(b+1)² + 4}·e^{−(Im z − n)²/2}, as |Re(w − z)| ≤ 2(b + 1) and
  |Im w − n| ≤ 2; the perimeter is at most 2a + 3 ≤ 2(b + 2); and |(2πi)⁻¹| ≤ 1.
- (c) On each side, `TauCeti.analyticOnNhd_integral_of_dominated` (holomorphy of a parameter
  integral under a local integrable bound), with z ↦ ΔB(z, w) holomorphic
  (`Complex.differentiableOn_dslope` and the symmetry of ΔB) and the integrand bounded as in (b);
  r_n F likewise off ∂Q_n. Off ∂Q_n split ΔB(z, w)/B(w) = 1/(w − z) − B(z)/((w − z)B(w)): the first
  part gives F(z) inside by the residue theorem on the rectangle
  (`TauCeti.Contour.rectangle_boundary_integral_eq_residues`, the residue of
  e^{(w−z)²}F(w)/(w − z) at w = z being F(z)) and 0 outside by Cauchy's theorem
  (`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`). Orders: m(y) ≠ 0 forces
  iy ∉ ∂Q_n (m(h_j) = 0 by 1.2(iii), and |Re iy| = 0 < a/2); there B vanishes to order at least
  m(y) (1.1(c)) and r_n F is holomorphic; `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`
  turns orders into vanishing derivatives.
- (e), hence (d). H is holomorphic on U by `TauCeti.analyticOnNhd_integral_of_dominated` on each
  generator (z ↦ ΔB(z, w) is holomorphic on U for every w on the trace, and the integrand is locally
  bounded); r is holomorphic off the trace by `TauCeti.Contour.Cycle.differentiableOn_integral_div_sub`
  applied to F/B. Off the trace, split ΔB(z, w)/B(w) as in (c); the first part is
  n(Γ, z)·F(z) by `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`, where the points
  with winding number 1 lie in V because Γ is null-homologous in V. Orders follow as in (c).

*Needs:* §§1.1 and 1.2; Mathlib `Complex.differentiableOn_dslope`,
`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`,
`natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`; Tau Ceti
`TauCeti.Contour.rectangle_boundary_integral_eq_residues`,
`TauCeti.analyticOnNhd_integral_of_dominated`, `TauCeti.Contour.Cycle`,
`TauCeti.Contour.Cycle.integral`, `TauCeti.Contour.Cycle.windingNumber`,
`TauCeti.Contour.Cycle.IsNullHomologous`,
`TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`,
`TauCeti.Contour.Cycle.differentiableOn_integral_div_sub`,
`TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`, `Polynomial.ordinaryHermiteJet_bijective`
(the polynomial instance after (e)).

Comparisons: the Cauchy-kernel case of the error formula at simple polynomial nodes is
RungePhenomenonAndLebesgueConstants §3.1 (Tau Ceti `Lagrange.X_sub_C_mul_interpolate_inv_sub`); the
polynomial Hermite jet map is ArithmeticInterpolationDeterminants §1.1; Tau Ceti
`AnalyticOnNhd.exists_polynomial_sub_eq_prod_pow_mul_and_iteratedDeriv_eq` gives a polynomial that
agrees with a holomorphic function to prescribed orders at finitely many points.

Locators: OAI26AHPI, Lemma 6.10 and its proof (the function V_n), pp. 25–26; OAI26AHPIlib,
P1/Interpolation/Cluster.lean (cluster, gaussianCost, clusterCost, norm_cluster, cluster_analytic,
split, inside_eq, outside_eq, cluster_inside, cluster_outside) and P1/Vertical.lean (rectIntegral,
rectIntegral_cauchy, norm_rectIntegral_le).

*Status:* definition; T1 ((a)–(c)); general statement ((d), (e)).

**Checks.**
- *Orientation.* For one simple node iy₀ inside Q_n and F = 1, B(iy₀) = 0 gives
  C_n F(iy₀) = (2πi)⁻¹ ∮ e^{(w − iy₀)²}/(w − iy₀) dw = 1 = F(iy₀), as (c) requires; the clockwise
  orientation would give −1.
- *Constant B.* For m = 0, B = 1, ΔB = 0 and C_n F = 0 for every F, while r_n F = F inside Q_n, so
  C_n F = F − B·r_n F = 0 there, as (c) says.
- *A polynomial instance of (d).* For B(w) = w² and F = e^w with Γ a circle about 0:
  ΔB(z, w) = w + z and H(z) = Res_{w=0} (w + z)e^w/w² = 1 + z, the Hermite interpolant of e^w at
  the double zero 0; outside Γ, r(z) = Res_{w=0} e^w/((w − z)w²) = −(1 + z)/z², and
  −B(z)·r(z) = 1 + z = H(z), as (d) says.

### 1.4 Functions with a Gaussian bound on a strip and their inverse transforms

**(a) Definitions.** For real b, t and N, a function F : ℂ → ℂ has *Gaussian bound N at height t
on the strip |Re z| ≤ b* if b > 0, N ≥ 0, and at each z with |Re z| ≤ b, F is holomorphic at z with
|F(z)| ≤ N·e^{−(Im z − t)²/2}. Its inverse transform is F^∨(x) = (2π)⁻¹ ∫_ℝ e^{−iyx} F(iy) dy.

**(b) Strip inversion.** If N ≥ 0 and each G_j (j ∈ J) has Gaussian bound N at height t on
|Re z| ≤ b, then (G_j^∨)_j is a complex family bounded in 𝓔_b with
‖G^∨‖_{b,k} ≤ e^{kb + (k+1)²/2}·W(t)^k·N for every k, and on |Re z| < b the transform of G_j^∨ is
G_j, with equal k-th derivatives for every k.

Route (T1). (b) is the instance F = G_j, for every k, of the inverse-transform bounds that this
roadmap adds to ProbabilisticAndMetricNumberTheoryPartII (the section *The inverse bilateral
transform on a strip with weighted derivative bounds*, under From
TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII below). For |Re z| ≤ b, s = |Im z − t| and
l ≤ k: |z| ≤ W(t)·e^{b + s}, so max(1, |z|)^l·|G_j(z)| ≤ W(t)^k e^{kb}·e^{ks − s²/2}·N ≤
e^{kb + (k+1)²/2}·W(t)^k·N·e^{−s}, since (k + 1)s − s²/2 ≤ (k + 1)²/2. Hence G_j(σ + iy) → 0 as
|y| → ∞ uniformly for |σ| ≤ b, and the constant A_k of the addition is at most
2·e^{kb + (k+1)²/2}·W(t)^k·N (∫ e^{−|y − t|} dy = 2), with 2/(2π) ≤ 1. Equality of the transform
with G_j on the open strip gives equality of all derivatives there. The same conclusions also follow
directly: differentiate under the integral (`hasDerivAt_integral_of_dominated_loc_of_deriv_le`) and
shift the line to Re z = ±b by the sign of x for the bound; Fourier inversion
(PositiveHermiteInterpolation §1.1(d)) for y ↦ G_j(iy), which is continuous and integrable with
transform x ↦ 2π·G_j^∨(−x), integrable by that bound, gives the transform of G_j^∨ equal to G_j on
the imaginary axis; the transform is holomorphic on |Re z| < b by the decay bound, and the identity
theorem on the strip (`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`) extends the equality.

*Needs:* PositiveHermiteInterpolation §1.1; ProbabilisticAndMetricNumberTheoryPartII §2.5;
ProbabilisticAndMetricNumberTheoryPartII Layer 2 (its section on the inverse bilateral transform on
a strip with weighted derivative bounds); MellinTransformOnWeightedSpaces §3.2; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`, `Real.contDiff_fourier`,
`Real.iteratedDeriv_fourier`; Tau Ceti `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`,
`TauCeti.norm_mellinInv_le`, `TauCeti.mellin_mellinInv_eq`.

Locators: OAI26AHPI, proof of Lemma 6.10 (the function v_n and the shift of the line to
Re z = ±b), pp. 25–26; OAI26AHPIlib, P1/Interpolation/Inversion.lean (StripGaussian, inverse,
cost, estimate, smooth, shift, iterated_bound, transform, jet, decay_and_norm) and P1/Vertical.lean
(tendsto_rectIntegral, vertical_shift).

*Status:* definitions; T1.

**Checks.**
- *A Gaussian.* F(z) = e^{z²} has Gaussian bound e^{b²} at height 0 on |Re z| ≤ b, as
  |e^{z²}| = e^{σ² − y²}. Its inverse transform is F^∨(x) = e^{−x²/4}/(2√π), with
  F^∨(0) ≈ 0.282095 and ∫ e^{zx}F^∨(x) dx = e^{z²}; ‖F^∨‖_{b,0} = e^{b²}/(2√π), attained at
  |x| = 2b, below the bound e^{1/2}·e^{b²} of (b) at k = 0.
- *The sign of the kernel.* F(z) = e^{z² + z} has Gaussian bound e^{b² + b} at height 0, and
  F^∨(x) = e^{−(x−1)²/4}/(2√π) peaks at x = 1, in agreement with the translation rule: F = e^{1·z}
  times the transform of the previous Check. The kernel e^{+iyx} would put the peak at x = −1.

### Examples

- *One node.* Let a = b = 1 (R = 8) and m = 1 at 0 only, so B_m(z) = z/(z + 8). The heights
  h_0 = 1/4 and h_n = n (n ≠ 0) form a system of boxes for (1, 1, m, 6): every point z of every ∂Q_n
  has |z| ≥ 1/4, so |B_m(z)| ≥ (1/4)/(1/4 + 8) = 1/33 ≥ 2^{−6} ≥ W(n)^{−6}. The node lies in the
  cluster n = −1. For F = 1, C_{−1}F(0) = (2πi)⁻¹ ∮_{∂Q_{−1}} e^{w²}/w dw = 1 = F(0), and
  C_nF(0) = 0 for n ≠ −1, as 0 lies outside Q_n.
- *A double node.* For m = 2 at 0 and the same heights, |B_m| ≥ 1/33² ≥ 2^{−11} on every ∂Q_n, and
  1.3(c) for F = e^z gives C_{−1}F(0) = 1 and (C_{−1}F)′(0) = 1.
- *Inversion at height n.* G(z) = e^{(z − in)²} has Gaussian bound e^{b²} at height n on
  |Re z| ≤ b, and G^∨(x) = e^{−inx}·e^{−x²/4}/(2√π). The oscillation e^{−inx} is why the bound of
  1.4(b) carries the factor W(n)^k: the k-th derivative of G^∨ grows like n^k.

### Dependencies

1.1 uses PositiveHermiteInterpolation §1.2 (the kernel bound, for the summability of the factors
and the Blaschke condition) and DiracScatteringAndNonlinearFourierTransform §7.1 (half-plane
factors, through Tau Ceti's upper half-plane products). 1.2 uses 1.1 and PositiveHermiteInterpolation
§1.2. 1.3 uses 1.1 and 1.2. 1.4 uses PositiveHermiteInterpolation §1.1 (the spaces 𝓔_b and Fourier
inversion), ProbabilisticAndMetricNumberTheoryPartII §2.5, the section this roadmap adds at the end
of ProbabilisticAndMetricNumberTheoryPartII Layer 2, and MellinTransformOnWeightedSpaces §3.2.

## Layer 2: The positive correction, packets and the iteration

A Rademacher series over the positive nodes produces a nonnegative function with prescribed zeros
of its transform at all nonzero nodes, which dominates the real part of any interpolant at the cost
of a common offset at zero. Packets combine the cluster interpolants of Layer 1 with this
correction, translated to centres chosen in E; one step keeps their middle parts and passes the
tails on, and iterating the contracting step proves the theorem.

### 2.5 Random signs and the positive majorant

**(a) Rademacher series.** *General statement.* Let I be a countable set, d : I → ℝ with
Σ_i d_i² < ∞, and (ε_i) independent random variables with the Rademacher law
(`TauCeti.Probability.rademacherMeasure`) on a probability space (one exists:
`ProbabilityTheory.exists_iid`). Then X = Σ_i ε_i d_i converges unconditionally in L² and almost
surely along each fixed enumeration of I, to the same limit almost everywhere; E X² = Σ_i d_i² and
E|X| ≤ ‖d‖₂; e^{zX} is integrable for every complex z, and E e^{zX} = ∏_i cosh(z d_i) is entire and
factors as E e^{zX_S}·E e^{zX_{I∖S}} over every partition of I into sets S and I ∖ S (X_S the
series over S); and for real t, E e^{tX} = sup over finite s ⊆ I of ∏_{i∈s} cosh(t d_i), which is at
most exp(t²‖d‖₂²/2). This extends Mathlib's finite-sum bound
`ProbabilityTheory.HasSubgaussianMGF.sum_of_iIndepFun` to countable sums.

*As used.* For square-summable real d on a countable I and a function μ : ℝ → ℝ with
μ(t) ≥ ∏_{i∈s} cosh(t d_i) for all real t and finite s ⊆ I, there are a probability space and a
measurable, integrable real X on it with: E|X| ≤ σ = (Σ_i d_i²)^{1/2}; e^{tX} integrable with
E e^{tX} ≤ μ(t) for every real t; and, for each finite s ⊆ I, an entire G_s with
E e^{zX} = G_s(z)·∏_{i∈s} cosh(z d_i).

**(b) Averages.** *Weighted Young inequality (general statement).* Let w > 0 be continuous on ℝ with
w(x + y) ≤ w(x)w(y), ν a positive measure on ℝ with ∫ w dν < ∞, and φ smooth with p_{w,k}(φ) < ∞
for every k (PositiveHermiteInterpolation §1.1(b)). Then A(x) = ∫ φ(x − ξ) dν(ξ) is smooth, with
A^{(l)}(x) = ∫ φ^{(l)}(x − ξ) dν(ξ) and p_{w,k}(A) ≤ p_{w,k}(φ)·∫ w dν. *Convolution theorem (general
statement).* If moreover ∫ e^{Re z·x}|φ(x)| dx < ∞ and ∫ e^{Re z·ξ} dν(ξ) < ∞, then
Â(z) = φ̂(z)·∫ e^{zξ} dν(ξ).

*Instance.* For b > 0 put φ_b(x) = e^{−b√(1 + x²)}, a function bounded in 𝓔_b. Let X be as in (a),
or more generally a measurable function on a measure space with e^{±bX} integrable and
E e^{±bX} ≤ μ(±b). Then A(x) = E φ_b(x − X) is bounded in 𝓔_b with
‖A‖_{b,k} ≤ ‖φ_b‖_{b,k}·(μ(b) + μ(−b)). For a probability space and X as in (a), moreover:
- A(x) ≥ e^{−b|x|}·e^{−b(1 + σ)} for every x;
- Â(z) = E e^{zX}·φ̂_b(z) for |Re z| < b;
- if d_i = t for every i in a finite set s and cos(y·t) = 0, then Â^{(k)}(iy) = 0 for every
  k < |s|.

**(c) Definition.** For real b and a multiplicity function m, a *positive majorant for (b, m)* is a
function q : ℝ → ℝ bounded in 𝓔_b with q(x) ≥ e^{−b|x|} for every x and q̂^{(k)}(iy) = 0 for every
y ≠ 0 and k < m(y).

**(d) Existence.** For b > 0 and D > 0 there are H > 0 and C_k > 0 (k ≥ 0), depending only on
(b, D), such that every even multiplicity function m, logarithmically sparse with constant D and
with gap δ from zero, has a positive majorant q for (b, m) with ‖q‖_{b,k} ≤ C_k·e^{H/δ} for every k.
Explicitly, with Θ = κ·D·log 2, x_0 = bπ/2 and c = (3π/2)√Θ: H = b·c + 9x_0Θ and
C_k = 1 + 2‖φ_b‖_{b,k}·exp(b(1 + c) + 9x_0²Θ) (OAI26AHPI, Lemma 6.7, p. 24).

**(e) Adding the majorant.** Let b > 0, q a positive majorant for (b, m), v a complex family bounded
in 𝓔_b and N ≥ ‖v‖_{b,0}. Then p = Re v + N·q, with the same q at every label, is a nonnegative real
family bounded in 𝓔_b that matches Re v along m, and ‖p‖_{b,k} ≤ ‖v‖_{b,k} + N‖q‖_{b,k}.

Route (T1; (a) and the general statements of (b) with the routes written).
- (a), general statement. Independent copies by `ProbabilityTheory.exists_iid`. The partial sums are
  orthogonal in L² with E(Σ_{i∈s} ε_i d_i)² = Σ_{i∈s} d_i²
  (`TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq`), which gives the unconditional L²
  limit, E X² and, by Cauchy–Schwarz, E|X|. Along a fixed enumeration the series converges almost
  surely (`TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`, the criterion of
  SeriesOfIndependentRandomVariables §3.4, or the two-series theorem
  `TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance`), and the almost sure limit
  is the L² limit. Finite products: independence and the Rademacher moment generating function
  cosh t (`TauCeti.Probability.mgf_rademacherMeasure`, `TauCeti.Probability.integral_rademacherMeasure`).
  Fatou's lemma (`MeasureTheory.lintegral_liminf_le`) along an almost surely convergent sequence of
  partial sums and cosh u ≤ e^{u²/2} (`Real.cosh_le_exp_half_sq`) bound E e^{±tX}, hence
  E e^{t|X|} < ∞ for every t and holomorphy (`ProbabilityTheory.analyticOnNhd_complexMGF`); uniform
  L² bounds of e^{zX_s} make the means converge; the infinite product converges locally uniformly
  because cosh(z d_i) − 1 = O(d_i²) locally uniformly (`Summable.hasProdLocallyUniformlyOn_one_add`);
  the partition identity is independence of the two subseries.
- (a), as used: E e^{tX} = sup_s ∏_{i∈s} cosh(t d_i) ≤ μ(t); E|X| ≤ (E X²)^{1/2} = σ; G_s is the
  transform E e^{zX_{I∖s}} of the series over I ∖ s.
- (b), general statements. 1/w(x − ξ) ≤ w(ξ)/w(x) dominates the differentiated integrands locally
  uniformly in x; differentiate under the integral (`hasDerivAt_integral_of_dominated_loc_of_deriv_le`)
  and take suprema. The convolution theorem is Fubini (`MeasureTheory.integral_integral_swap`), ν
  being σ-finite as e^{Re z·ξ} > 0 is ν-integrable.
- (b), instance: φ_b^{(l)}(x) = φ_b(x)·p_l(arctan x) with p_0 = 1 and
  p_{l+1}(θ) = −b sin θ·p_l(θ) + cos²θ·p_l′(θ), bounded on [−π/2, π/2], and e^{b|x|}φ_b(x) ≤ 1 as
  |x| ≤ √(1 + x²); the weight w = e^{b|x|} with ν the law of X, ∫ w dν ≤ μ(b) + μ(−b). Lower bound:
  √(1 + u²) ≤ 1 + |u| and Jensen's inequality (`ConvexOn.map_integral_le`) with E|X| ≤ σ. The jet:
  cosh(zt)^{|s|} divides E e^{zX} by (a), it vanishes at iy to order |s| as cosh(iyt) = cos(yt) = 0
  with t ≠ 0, and orders add (`analyticOrderAt_mul`).
- (d) I = {(y, i) : y > 0, i < m(y)}, countable by PositiveHermiteInterpolation §1.2, with
  d_{(y,i)} = π/(2y). For y ≥ δ, (π/(2y))·W(y) ≤ (3π/2)(1 + 1/δ) and
  W(y)² log cosh(x/y) ≤ 9(|x|/δ + x²) (cosh u ≤ e^{|u|} for y ≤ 1, `Real.cosh_le_exp_half_sq` for
  y ≥ 1). The kernel bound at t = 0 gives σ ≤ c(1 + 1/δ) and μ(t) = exp(9(|t|π/(2δ) + (tπ/2)²)Θ).
  Put q = e^{b(1+σ)}A. At y ≠ 0 the m(|y|) = m(y) indices at |y| (m is even) give
  cos(y·π/(2|y|)) = 0, so (b) gives the zeros; (b) with μ(−b) = μ(b) bounds ‖q‖_{b,k}.
- (e) |Re v_j| ≤ N e^{−b|x|} ≤ N q; p − Re v = N q is the same at every label, and its transform
  derivatives of order k < m(y) vanish at iy for every y ≠ 0; at y = 0 they are common to all labels.
  Linearity of transform derivatives is PositiveHermiteInterpolation §1.1(d).

*Needs:* PositiveHermiteInterpolation §§1.1, 1.2 and 1.4; SeriesOfIndependentRandomVariables §3.4;
Mathlib `ProbabilityTheory.exists_iid`, `MeasureTheory.lintegral_liminf_le`,
`ProbabilityTheory.analyticOnNhd_complexMGF`, `Real.cosh_le_exp_half_sq`,
`Summable.hasProdLocallyUniformlyOn_one_add`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `MeasureTheory.integral_integral_swap`,
`ConvexOn.map_integral_le`, `analyticOrderAt_mul`; Tau Ceti `TauCeti.Probability.rademacherMeasure`,
`TauCeti.Probability.integral_rademacherMeasure`, `TauCeti.Probability.mgf_rademacherMeasure`,
`TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq`,
`TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`,
`TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance`.

Locators: OAI26AHPI, Lemma 6.7 and its proof, p. 24; OAI26AHPIlib, P1/Interpolation/Rademacher.lean
(CoinLaw, exists_coinLaw, with the steps limit, fatou, split, law) for (a);
P1/Interpolation/CoinLaw/Average.lean (phi, base_decay, average, average_bound, average_lower,
average_transform, average_jet) for the instance of (b), the library having no general form;
P1/Interpolation/Majorant.lean (Majorant, step, variance, coshes, hit, build, exists_majorant,
majorize, Majorant.majorize_spec) for (c)–(e).

*Status:* definition; T1; general statements ((a) in general, the weighted Young inequality and the
convolution theorem of (b)).

**Checks.**
- *Random signs.* For I = ∅, X = 0 and E e^{zX} = 1, the empty product. For one sign with d = 1,
  E e^{zX} = cosh z and E|X| = 1 = ‖d‖₂. For d = (1, 1), X takes the values −2, 0, 0, 2 with equal
  probability: E|X| = 1 ≤ √2 and E e^{X} = cosh²1 ≈ 2.3811 ≤ e ≈ 2.7183.
- *The step π/(2y).* For m(±1) = 1, X = ±π/2 and Â(z) = cosh(πz/2)·φ̂_b(z) vanishes at ±i, as
  cosh(iπ/2) = cos(π/2) = 0. Translations by ±π/y instead would give the factor cosh(πz), which is
  −1 at z = i: that step misses the node.
- *No nodes.* For m = 0, X = 0, σ = 0 and q = e^b φ_b, and q(x) ≥ e^{−b|x|} because
  √(1 + x²) ≤ 1 + |x|; equality holds at x = 0.
- *The constants of (d).* For b = 1 and D = 1: Θ = κ log 2 ≈ 18.874, c = (3π/2)√Θ ≈ 20.47 and
  H = c + 9(π/2)Θ ≈ 287.3.

### 2.6 Lifts, peaks and packets

**(a) Lifts.** Let 0 < a ≤ b, (h_n) a system of boxes for (a, b, m, M) and g a complex family on J.
Put peak_n(g) = the supremum of 0 and all |ĝ_j(z)| with j ∈ J and z ∈ ∂Q_n, and
lift_n(g)_j = (C_n ĝ_j)^∨ (both read with the total conventions). If g is bounded in 𝓔_a:
- peak_n(g) ≤ 2^l·(4/a)·3^l·‖g‖_{a,l}/W(n)^l for every l ≥ 0 (OAI26AHPI, (6.6), p. 25);
- peak_n(τ_t g) ≤ e^{a|t|}·peak_n(g) for every real t.

If moreover m is logarithmically sparse with constant D:
- C_n ĝ_j has Gaussian bound c_cl·W(n)^M·peak_n(g) at height n on |Re z| ≤ b;
- lift_n(g) is bounded in 𝓔_b, with
  ‖lift_n(g)‖_{b,k} ≤ e^{kb + (k+1)²/2}·c_cl·W(n)^{M+k}·peak_n(g);
- for k < m(y), the k-th derivative at iy of the transform of lift_n(g)_j is ĝ_j^{(k)}(iy) if
  h_n < y < h_{n+1}, and 0 otherwise.

**(b) Definition.** Let a, b, h ∈ ℝ, K_{k,l} ∈ ℝ (k, l ∈ ℕ), M ∈ ℕ, m a multiplicity function, f a
real family on J and u_n ∈ ℝ (n ∈ ℤ). *Packets* for these data are complex families v_n and real
families p_n on J (n ∈ ℤ) with:
- (1) every v_n and p_n bounded in 𝓔_b;
- (2) p_n ≥ 0;
- (3) max(‖v_n‖_{b,k}, ‖p_n‖_{b,k}) ≤ K_{k,l}·exp(h + a|u_n| + (M + k − l)·log W(n))·‖f‖_{a,l} for
  all n, k and l;
- (4) for every b′ > 0, if (τ_{u_n} v_n)_n and (τ_{u_n} p_n)_n are normally summable in 𝓔_{b′}, then
  Σ_n τ_{u_n} p_n matches f along m;
- (5) f_i = f_j implies p_{n,i} = p_{n,j} for every n.

**(c) Existence.** Let 0 < a ≤ b and D > 0. There are M ∈ ℕ, K_{k,l} > 0 and H > 0, depending only
on (a, b, D), such that for every even m, logarithmically sparse with constant D and with gap δ,
every set J and every (u_n)_{n∈ℤ}, there are maps f ↦ v(f), f ↦ p(f) on real families on J that
give packets for (a, b, H/δ, M, K, m, f, u) whenever f is bounded in 𝓔_a (OAI26AHPI, Lemma 6.10 with
(6.7), p. 25, and the functions p_n after it).

Route (T1).
- (a) On ∂Q_n, |Re z| ≤ a/2 and W(n) ≤ 2W(Im z) ≤ 2(2 + |z|) (1.2); the transform bound of
  PositiveHermiteInterpolation §1.1(d) at |Re z| ≤ a/2 gives (2 + |z|)^l·|ĝ_j(z)| ≤ (4/a)·3^l·‖g‖_{a,l},
  whence the first estimate; τ_t multiplies the transform by e^{tz}, of modulus at most e^{a|t|/2}. On
  Q_n, |Re z| ≤ a/2 < a, so each ĝ_j is holomorphic on a neighbourhood of Q_n; then apply 1.3(b),
  1.3(c) and 1.4(b).
- (c) 1.2 gives M and boxes, and 2.5(d) gives q, H and C_k. Put v_n = lift_n(τ_{−u_n} f),
  N_n = e^{1/2}·c_cl·W(n)^M·e^{a|u_n|}·peak_n(f), p_n = Re v_n + N_n·q (2.5(e)), and
  K_{k,l} = (e^{kb + (k+1)²/2} + e^{1/2}C_k)·c_cl·2^l·(4/a)·3^l. By (a),
  ‖v_n‖_{b,0} ≤ e^{1/2}c_cl W(n)^M peak_n(τ_{−u_n} f) ≤ N_n, so 2.5(e) applies: p_n is nonnegative
  and bounded in 𝓔_b, and v_n is bounded in 𝓔_b by (a); this is (1) and (2). (3) follows from (a),
  2.5(d), 2.5(e), W(n)^M ≤ W(n)^{M+k} and e^{H/δ} ≥ 1. (4): each node lies in exactly one cluster
  (1.2(iii)); by (a), the translation rule for transform derivatives
  (PositiveHermiteInterpolation §1.1(d)) and τ_{u_n}τ_{−u_n} f = f, the derivatives of order
  k < m(y) at iy of the transform of τ_{u_n} v_n are those of f̂ for the cluster of y and 0 for every
  other n; τ_{u_n} p_n matches Re τ_{u_n} v_n by 2.5(e) and the translation rule of
  PositiveHermiteInterpolation §1.4(b); conclude with the sums over clusters of
  PositiveHermiteInterpolation §1.4(d). (5) holds label by label, N_n and q being common to all
  labels.

*Needs:* §§1.1–1.4 and 2.5; PositiveHermiteInterpolation §§1.1, 1.2 and 1.4.

Locators: OAI26AHPI, Definition 6.9 with (6.6), Lemma 6.10 with (6.7) and the definition of p_n,
pp. 25–26; OAI26AHPIlib, P1/Interpolation/Packets.lean (V, lift, values, peak, peak_rapid, peak_shift,
amplitude, gaussian, lift_decay, lift_norm, lift_jet, lift_jet_shift, GoodPackets, packets,
exists_packets).

*Status:* definition; T1.

**Checks.**
- *Zero input.* For f = 0: peak_n(f) = 0, v_n = 0, N_n = 0 and p_n = 0, and (1)–(5) hold.
- *The peak bound at l = 0.* For g = 1/cosh(ax), ‖g‖_{a,0} = 2 (a supremum, not attained) and
  ĝ(z) = (π/a)/cos(πz/(2a)) on |Re z| < a; on |Re z| ≤ a/2, |ĝ| is at most
  (π/a)/cos(π/4) = √2·π/a ≈ 4.443/a at the real points ±a/2, below the bound (4/a)·2 = 8/a.
- *Translation.* For g as above and t real, the transform of τ_t g is e^{tz}ĝ(z); at z = a/2 its
  modulus is e^{ta/2}|ĝ(a/2)|, within the factor e^{a|t|} of (a).

### 2.7 Steps kept in E: one step and the contracting step

**(a) Definitions.** A real family P is *kept in E in 𝓔_B* if it is bounded in 𝓔_B, P ≥ 0 and
P_j(x) = 0 for every label j and x ∉ E. For real a, B, a set E ⊆ ℝ, a multiplicity function m, a
natural number k, real sequences R = (R_j) and S = (S_j), and real families f, P and g on J,
(f, P, g) is a *step with data (a, B, E, m, k, R, S)* if: P is kept in E in 𝓔_B; g ≥ 0 and g is
bounded in 𝓔_a; ‖P‖_{B,j} ≤ R_j‖f‖_{a,j+k} and ‖g‖_{a,j} ≤ S_j‖f‖_{a,max(0, j−1)} for every j;
P + g matches f along m; and f_i = f_j implies P_i = P_j and g_i = g_j.

**(b) One step.** Let 0 < a ≤ B, C > 0 and D > 0. There are a natural number k, H > 0 and
R_j, S_j > 0, depending only on (a, B, C, D), such that for every even m, logarithmically sparse
with constant D and with gap δ, every A ≥ 1, every E satisfying the interior corkscrew condition at
0 with constant C, and every set J, there are maps f ↦ P(f), f ↦ g(f) on real families on J with
(f, P(f), g(f)) a step with data (a, B, E, m, k, (R_j e^{H/δ + (a+B)CA})_j, (S_j e^{H/δ − A})_j) for
every f bounded in 𝓔_a (OAI26AHPI, Lemma 6.11, p. 26).

**(c) Contracting step.** Under the same hypotheses there are k, H′ > 0, R_j > 0 and S_j > 0 with
S_0 ≤ 1/2, depending only on (a, B, C, D), such that for all such m, δ, E and J there are maps P, g
with (f, P(f), g(f)) a step with data (a, B, E, m, k, (R_j e^{H′/δ})_j, S) for every f bounded in
𝓔_a; one may take H′ = (1 + (a + B)C)·H with H from (b) (OAI26AHPI, Remark 6.12, p. 28).

Route (T1).
- (b) Put b = B + 4 + 8aC, take M, K and H from 2.6(c) for (a, b, D), and
  k = ⌈M + 2 + (a + B)C(M + 5)⌉. For n ∈ ℤ put L_n = A + (M + 5)·log W(n) ≥ 4. The corkscrew
  condition gives centres u_n with |u_n| ≤ C·L_n and [u_n − L_n/2, u_n + L_n/2] ⊆ E; take packets
  p_n, v_n from 2.6(c) for these u_n. With ψ_n the smooth plateau of
  PositiveHermiteInterpolation §1.1(c) equal to 1 on [−L_n/4, L_n/4] and 0 off (−L_n/2, L_n/2), put
  P = Σ_n τ_{u_n}(ψ_n p_n) and g = Σ_n τ_{u_n}((1 − ψ_n)p_n): both are ≥ 0 and P = 0 off E. The rules
  of PositiveHermiteInterpolation §1.1(b)–(c) give constants c_j ≥ 1, uniform because L_n ≥ 4, with
  ‖τ_{u_n}(ψ_n p_n)‖_{B,j} ≤ c_j e^{B|u_n|}‖p_n‖_{b,j} and
  ‖τ_{u_n}((1 − ψ_n)p_n)‖_{a,j} ≤ c_j e^{a|u_n| − (b−a)L_n/4}‖p_n‖_{b,j} (1 − ψ_n vanishes on
  |x| < L_n/4). Insert 2.6(b)(3) with l = j + k, resp. l = max(0, j − 1). By the choice of k the
  first exponent is at most H/δ + (a + B)CA − 2 log W(n); since 2aC + (a − b)/4 ≤ −1 the second is
  at most H/δ − A − 2 log W(n). Summing with Σ_n W(n)⁻² < ∞ (PositiveHermiteInterpolation §1.1(e))
  gives R_j and S_j, namely (Σ_n W(n)⁻²)·c_j times the constants K_{j,j+k}, resp.
  K_{j,max(0,j−1)}. The first bound also makes Σ_n τ_{u_n} p_n and Σ_n τ_{u_n} v_n normally summable
  in 𝓔_B, so 2.6(b)(4) applies with P + g = Σ_n τ_{u_n} p_n; labels by 2.6(b)(5).
- (c) Apply (b) with A = 1 + 2S_0 + H/δ, which is ≥ 1 as S_0 > 0, H > 0 and δ > 0; the constants are
  R_j e^{(a+B)C(1 + 2S_0)} and S_j e^{−1−2S_0}, and S_0 e^{−1−2S_0} ≤ 1/2 because
  e^{1+2S_0} ≥ 2 + 2S_0.

*Needs:* §2.6; PositiveHermiteInterpolation §§1.1, 1.2, 1.3 and 1.4.

Locators: OAI26AHPI, Lemma 6.11 and its proof, pp. 26–27, and Remark 6.12, p. 28; OAI26AHPIlib,
P1/Interpolation/Step.lean (Kept, Kept.series, Step, mask, cut, left, right, left_kept, left_bound,
right_bound, length, length_ok, Choice, series, full, make, one_step, contracting).

*Status:* definitions; T1.

**Checks.**
- *Lengths.* For A = 1 and M = 0, L_0 = 1 + 5 log 2 ≈ 4.466 ≥ 4.
- *The exponent of the tails.* For a = B = C = 1, b = 13 and 2aC + (a − b)/4 = 2 − 3 = −1: the
  condition holds with equality, and fails for any smaller b, e.g. b = B + 4 gives 2 − 1 = 1.
- *Contraction.* max over x ≥ 0 of x·e^{−1−2x} is e^{−2}/2 ≈ 0.0677 (at x = 1/2), below 1/2.
- *Centres in E.* For E = [0, ∞) at T = 0 (constant 1), the centres u_n = L_n/2 give the intervals
  [0, L_n] ⊆ E, and P vanishes on (−∞, 0).

### 2.8 The iteration and positive Hermite interpolation

**(a) Iteration.** Let 0 < a ≤ B, R_j > 0, S_j > 0 with S_0 ≤ 1/2, and let P(·), g(·) be maps on
real families on J with (F, P(F), g(F)) a step with data (a, B, E, m, k, R, S) for every F bounded
in 𝓔_a. Put e_0 = 2 and e_{j+1} = 1 + S_{j+1}e_j. For f bounded in 𝓔_a let F_0 = f,
F_{i+1} = g(F_i) and P = Σ_{i≥0} P(F_i). Then P is kept in E in 𝓔_B, matches f along m, satisfies
P_i = P_j whenever f_i = f_j, and ‖P‖_{B,j} ≤ R_j e_{j+k}‖f‖_{a,j+k} for every j.

**(b) Interpolants and the working form.** A real family P is an *interpolant for f* (with data
B, E, m) if it is kept in E in 𝓔_B and matches f along m; reindexing the labels of f and P
simultaneously preserves this (PositiveHermiteInterpolation §§1.1 and 1.4). *Working form.* Let
0 < a ≤ B, C > 0 and D > 0. There are k ∈ ℕ, H > 0 and M_j > 0, depending only on (a, B, C, D),
such that for every even m, logarithmically sparse with constant D and with gap δ, all E and T with
E satisfying the interior corkscrew condition at T with constant C, every set J and every real
family f on J bounded in 𝓔_a, some real family P on J is bounded in 𝓔_B, nonnegative, zero off E,
matches f along m, has P_i = P_j whenever f_i = f_j, and satisfies
‖τ_{−T}P‖_{B,j} ≤ M_j e^{H/δ} e^{a|T|}‖f‖_{a,j+k} for every j.

**(c) Theorem (positive Hermite interpolation).** Let 0 < a < B, C ≥ 1 and D > 0. There are k, H
and M_j as in (b) such that for every even m, logarithmically sparse with constant D and with gap δ,
every E ⊆ ℝ and T ∈ ℝ with E satisfying the interior corkscrew condition at T with constant C, every
set J and every real family f on J bounded in 𝓔_a, there are a real family P on J and reals
c_0, c_1, … with:
- (1) P bounded in 𝓔_B;
- (2) P_h(x) ≥ 0 for every h and x;
- (3) P_h(x) = 0 for every h and x ∉ E;
- (4) for every real γ, every l < m(γ) and every h, the l-th derivative of P̂_h − f̂_h at iγ is c_l if
  γ = 0, and 0 otherwise;
- (5) ‖(x ↦ P_h(T + x))_h‖_{B,j} ≤ M_j e^{H/δ} e^{a|T|}‖f‖_{a,j+k} for every j.

(OAI26AHPI, Theorem 6.4 with (6.3) and (6.4), p. 23.)

**(d) General form.** Let 0 < a ≤ B, C > 0 and D > 0, and let k, H and M_j be the constants of (b)
for (a, B, C, 3D). For every multiplicity function m, even or not, that is logarithmically sparse
with constant D and has gap δ from zero, and for E, T, J and f as in (b), there are a real family P
on J and reals c_0, c_1, … with (1)–(5) of (c) and with P_i = P_j whenever f_i = f_j. (c) follows
from (d), the constants of (d) depending only on (a, B, C, D).

Route (T1).
- (a) u_{j,i} = ‖F_i‖_{a,j} is nondecreasing in j and u_{j,i+1} ≤ S_j·u_{max(0,j−1),i}; by induction
  on j, Σ_{i<n} u_{j,i} ≤ e_j·u_{j,0} for every n. With ‖P(F_i)‖_{B,j} ≤ R_j‖F_i‖_{a,j+k}, the series
  Σ_i P(F_i) converges normally in 𝓔_B with the stated bound (PositiveHermiteInterpolation §1.1(e)),
  and F_i → 0 in 𝓔_a. Nonnegativity and vanishing off E pass to the sum termwise, so P is kept in E.
  Σ_{i<n} P(F_i) + F_n matches f for every n, by induction with the sum rule and transitivity of
  PositiveHermiteInterpolation §1.4(b), and tends to P in 𝓔_a, so P matches f by the limit rule of
  PositiveHermiteInterpolation §1.4(b). Labels by induction.
- (b) Apply (a) to the contracting step of 2.7(c) for the set {x : x + T ∈ E}, which satisfies the
  corkscrew condition at 0 (PositiveHermiteInterpolation §1.3(b)), with the constants R_j e^{H/δ},
  to τ_{−T} f, where ‖τ_{−T} f‖_{a,j} ≤ e^{a|T|}‖f‖_{a,j} (PositiveHermiteInterpolation §1.1(b));
  take P = τ_T P′, M_j = R_j e_{j+k}. Matching survives translation
  (PositiveHermiteInterpolation §1.4(b)), and τ_T τ_{−T} f = f. Reindexing: label by label.
- (c) (b) with the offsets of PositiveHermiteInterpolation §1.4(c) (a > 0 and P bounded in
  𝓔_B ⊆ 𝓔_a, as a ≤ B).
- (d) Apply (b) and PositiveHermiteInterpolation §1.4(c) to m*(y) = max(m(y), m(−y)). For finite
  s ⊆ [u, u + 1], Σ_{y∈s} m*(y) ≤ D log W(u) + D log W(−u − 1), and W(−u − 1) ≤ (3/2)W(u) with
  log(3/2) < log 2 ≤ log W(u), so m* is even and logarithmically sparse with constant 3D; its
  nonzero nodes are ± those of m, so it has the same gap δ. Matching along m* implies matching
  along m ≤ m*, and the offsets along m* are offsets along m.

*Needs:* §2.7; PositiveHermiteInterpolation §§1.1, 1.2, 1.3 and 1.4.

Locators: OAI26AHPI, Theorem 6.4 with (6.3) and (6.4), p. 23, and its proof, pp. 27–28;
OAI26AHPIlib, P1/Padding.lean (Iteration.cost, Iteration.total, Iteration.run, Interpolant,
Interpolant.reindex, padding, positive_hermite_interpolation).

*Status:* T1.

**Checks.**
- *The factors e_j.* For S_j = 1/2 for every j, e_j = 2 for every j (2 = 1 + 2/2); for S_j = 1 and
  S_0 = 1/2, e_1 = 3 and e_2 = 4.
- *No nodes.* For m = 0 the family P = 0 satisfies (1)–(5) with c = 0: all the content of (c) lies
  in the nodes.
- *The offsets at zero are needed.* If m(0) = 1 and f = −φ for a nonzero smooth φ ≥ 0 of compact
  support, every P ≥ 0 has P̂_h(0) = ∫P_h ≥ 0 > −∫φ = f̂_h(0), so c_0 > 0: no statement with c = 0 can
  hold.
- *The factor e^{H/δ} is needed* (OAI26AHPI, Remark 6.12, p. 28). Take nodes ±δ with multiplicity 1
  (even, logarithmically sparse with D = 2/log 2 for every δ > 0, gap δ), one label, E = ℝ, T = 0
  and a fixed f with ∫f = −2. For small δ, Re f̂(iδ) ≤ −1, and (4) with P ≥ 0 forces
  ∫_{|x| ≥ π/(2δ)} P ≥ 1, hence ‖P‖_{B,0} ≥ (B/2)e^{Bπ/(2δ)}: at B = 1 this is ≈ 2.405, 11.57 and
  3.3·10⁶ for δ = 1, 1/2 and 1/10, while ‖f‖_{a,j+k} is fixed; so no bound uniform in δ holds.
- *Evenness is not needed* ((d)). For m = 1 at y = 1 only, m* = 1 at ±1, and an interpolant along
  m* is one along m.

### Examples

- *Two nodes.* For m = 1 at ±1 (even, gap 1, logarithmically sparse with D = 2/log 2), 2.5(d)
  uses one sign with d = π/2, so σ = π/2 and q = e^{b(1+π/2)}·(φ_b(x − π/2) + φ_b(x + π/2))/2.
  Its transform e^{b(1+π/2)}·cosh(πz/2)·φ̂_b(z) vanishes at ±i, and q ≥ e^{−b|x|} by 2.5(b).
- *A half-line.* E = [T, ∞) satisfies the interior corkscrew condition at T with constant 1
  (PositiveHermiteInterpolation §1.3(b)). So 2.8(c) gives, for every real family f bounded in 𝓔_a,
  a family P ≥ 0 supported in [T, ∞) whose transform jets match those of f at the nonzero nodes, with
  e^{B|x|}|P_h^{(j)}(T + x)| ≤ M_j e^{H/δ} e^{a|T|}‖f‖_{a,j+k}.
- *No nodes.* For m = 0 every construction of this layer is trivial: q = e^bφ_b, packets and steps
  may be taken zero, and P = 0.

### Dependencies

2.5 uses PositiveHermiteInterpolation §§1.1, 1.2 and 1.4, SeriesOfIndependentRandomVariables §3.4
and Tau Ceti's Rademacher law. 2.6 uses all of Layer 1, 2.5 and PositiveHermiteInterpolation
§§1.1, 1.2 and 1.4. 2.7 uses 2.6 and PositiveHermiteInterpolation §§1.1–1.4 (the corkscrew
condition of §1.3 supplies the centres). 2.8 uses 2.7 and PositiveHermiteInterpolation §§1.1–1.4
(translation of the corkscrew condition, §1.3(b); offsets, §1.4(c)).

## Scope and ownership

This roadmap owns, at the ids above: the Blaschke product of the nodes on a strip and its factor
bounds (1.1); systems of boxes, clusters and the contour lower bound (1.2); Gaussian cluster
transforms and Hermite's contour formula in general form (1.3); Gaussian bounds on strips and strip
inversion of such functions (1.4); the Rademacher series theorem for a countable index set, the
weighted Young inequality and the convolution theorem for a function and a measure, and positive
majorants with their existence and addition (2.5); peaks, lifts and packets (2.6); steps kept in E,
one step and the contracting step (2.7); the iteration, interpolants, the working form, positive
Hermite interpolation and its general form (2.8).

The three general statements are stated here, at the generality their uses and the family call for,
because the roadmaps nearest to them state narrower results: SeriesOfIndependentRandomVariables
§3.4 states the almost sure criterion for ℕ-indexed random sign series, RungePhenomenonAndLebesgueConstants
§3.1 the polynomial error formula at simple nodes, and Tau Ceti has the Mellin convolution of two
functions (`TauCeti.hasMellin_mellinConv`).

Left to named owners and cited:

- PositiveHermiteInterpolation §§1.1–1.4: the spaces 𝓔_a and their calculus, logarithmic sparsity,
  the interior corkscrew condition and matching along m.
- ProbabilisticAndMetricNumberTheoryPartII §2.5: the two-sided transform and its adapters; and the
  weighted derivative bounds for the inverse bilateral transform on a strip, a section this roadmap
  adds at the end of that roadmap's Layer 2 (under From TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII
  below), of which 1.4(b) is an instance.
- MellinTransformOnWeightedSpaces §3.2: transform-side inversion on a strip.
- DiracScatteringAndNonlinearFourierTransform §7.1: Blaschke factors of the upper half-plane and
  meromorphic inner functions; Tau Ceti's half-plane Blaschke products with infinitely many zeros
  are used through the substitution ζ = i(z + R/2).
- SeriesOfIndependentRandomVariables §3.4: almost sure convergence of Σ a_i ε_i for square-summable
  a, proved in Tau Ceti as `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`.
- Comparisons only: ConformalMappingPartII §§3.1–3.2 (finite disc products);
  RungePhenomenonAndLebesgueConstants §3.1 and ArithmeticInterpolationDeterminants §1.1
  (polynomial interpolation).

This roadmap does not treat the application to Artin zeros (OAI26AHPI, Corollary 6.5).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/SpecialFunctions/Log/Summable.lean`: `multipliable_one_add_of_summable`,
  `tprod_one_add_ne_zero_of_summable` (an unconditional product ∏(1 + u_i) with Σ‖u_i‖ < ∞ in a
  complete normed ring converges, and is nonzero when no factor vanishes).
- `Mathlib/Analysis/Complex/LocallyUniformLimit.lean`: `TendstoLocallyUniformlyOn.differentiableOn`.
- `Mathlib/Analysis/Normed/Module/MultipliableUniformlyOn.lean`:
  `Summable.hasProdLocallyUniformlyOn_one_add` (locally uniform convergence of ∏(1 + f_i) under a
  summable uniform bound on ‖f_i‖).
- `Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`: `iteratedDeriv` (the l-th derivative in
  f̂^{(l)} and in the jets of 2.8(c)(4)).
- `Mathlib/Analysis/Complex/Liouville.lean`: `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`
  (Cauchy's estimate).
- `Mathlib/Analysis/Calculus/MeanValue.lean`: `Convex.norm_image_sub_le_of_norm_deriv_le`.
- `Mathlib/MeasureTheory/Integral/Average.lean`: `MeasureTheory.exists_le_setAverage` (an integrable
  function on a set of finite positive measure is at most its average at some point of the set).
- `Mathlib/Analysis/Complex/RemovableSingularity.lean`: `Complex.differentiableOn_dslope`.
- `Mathlib/Analysis/Complex/CauchyIntegral.lean`:
  `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`.
- `Mathlib/Analysis/Analytic/Order.lean`: `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`,
  `analyticOrderAt_mul`.
- `Mathlib/Analysis/Analytic/IsolatedZeros.lean`: `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.
- `Mathlib/Analysis/Calculus/ParametricIntegral.lean`:
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.
- `Mathlib/Analysis/Fourier/FourierTransformDeriv.lean`: `Real.contDiff_fourier`,
  `Real.iteratedDeriv_fourier`.
- `Mathlib/Probability/HasLawExists.lean`: `ProbabilityTheory.exists_iid`.
- `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_liminf_le` (Fatou).
- `Mathlib/Probability/Moments/ComplexMGF.lean`: `ProbabilityTheory.complexMGF`,
  `ProbabilityTheory.analyticOnNhd_complexMGF`; `ProbabilityTheory.iteratedDeriv_complexMGF`
  (comparison).
- `Mathlib/Analysis/SpecialFunctions/Trigonometric/Series.lean`: `Real.cosh_le_exp_half_sq`
  (cosh x ≤ exp(x²/2)).
- `Mathlib/Analysis/Convex/Integral.lean`: `ConvexOn.map_integral_le` (Jensen).
- `Mathlib/MeasureTheory/Integral/Prod.lean`: `MeasureTheory.integral_integral_swap` (Fubini).
- `Mathlib/Probability/Moments/SubGaussian.lean`: `ProbabilityTheory.HasSubgaussianMGF.sum_of_iIndepFun`
  (finite sums of independent sub-Gaussian variables; comparison for 2.5(a)).

### From Tau Ceti

- `TauCeti/Analysis/Complex/UpperHalfPlane/BlaschkeProduct.lean`:
  `TauCeti.upperHalfPlaneBlaschkeFactor` (the factor (z − l)/(z − conj l) times |l² + 1|/(l² + 1),
  or 1 if l = i), `TauCeti.upperHalfPlaneBlaschkeProduct` (the unconditional product of the factors),
  and, for zeros with positive imaginary part satisfying Σ Im a_i/(1 + |a_i|²) < ∞,
  `TauCeti.hasProdLocallyUniformlyOn_upperHalfPlaneBlaschkeProduct`,
  `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct`,
  `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct` (convergence and holomorphy off the
  closure of the conjugate zeros) and `TauCeti.analyticOrderAt_upperHalfPlaneBlaschkeProduct` (the
  order at z off that closure is the number of indices with a_i = z).
- `TauCeti/Analysis/Complex/Conformal/BlaschkeProduct.lean`: `TauCeti.blaschkeFactor`,
  `TauCeti.blaschkeProduct` (finite disc products; comparison).
- `TauCeti/Analysis/Complex/ParametricIntegralHolomorphy.lean`:
  `TauCeti.analyticOnNhd_integral_of_dominated` (an integral of functions holomorphic in a parameter
  on an open set, locally dominated by an integrable function, is analytic).
- `TauCeti/Analysis/Contour/Residue/Rectangle.lean`:
  `TauCeti.Contour.rectangle_boundary_integral_eq_residues` (the counterclockwise four-edge integral
  over a rectangle boundary of f, continuous on the closed rectangle and holomorphic inside off a
  finite set P, is 2πi times the sum of the residues at P).
- `TauCeti/Analysis/Contour/Cycle/Basic.lean`: `TauCeti.Contour.Cycle` (the free abelian group on
  closed absolutely continuous curves), `TauCeti.Contour.Cycle.integral`,
  `TauCeti.Contour.Cycle.windingNumber`, `TauCeti.Contour.Cycle.IsNullHomologous` (winding number 0
  at every point outside the set).
- `TauCeti/Analysis/Contour/Cycle/Residue.lean`:
  `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous` (for f holomorphic on an open U and a
  cycle in U null-homologous there, the integral of f(w)/(w − z) at z off the trace is
  2πi·n(z)·f(z)).
- `TauCeti/Analysis/Contour/Cycle/HomologyCauchy.lean`:
  `TauCeti.Contour.Cycle.differentiableOn_integral_div_sub` (the Cauchy integral over a cycle is
  holomorphic off its trace), `TauCeti.Contour.Cycle.homologyCauchyTheorem`.
- `TauCeti/Analysis/Calculus/ContDiff/PiecewiseC1On/AbsolutelyContinuous.lean`:
  `TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`.
- `TauCeti/LinearAlgebra/HermiteInterpolation.lean`: `Polynomial.ordinaryHermiteJet_bijective`
  (a polynomial of degree below the total multiplicity is determined by its jets at the nodes; used
  for the polynomial instance of 1.3(d)).
- `TauCeti/LinearAlgebra/Lagrange.lean`: `Lagrange.X_sub_C_mul_interpolate_inv_sub`;
  `TauCeti/Analysis/Analytic/HermiteInterpolation.lean`:
  `AnalyticOnNhd.exists_polynomial_sub_eq_prod_pow_mul_and_iteratedDeriv_eq` (comparisons for 1.3).
- `TauCeti/Analysis/MellinInversion.lean`: `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`
  (shifting a Mellin inversion line between σ₀ ≤ σ₁ under analyticity on the closed strip off a
  finite set, integrability on both lines and uniform decay of the horizontal sides),
  `TauCeti.norm_mellinInv_le` (‖mellinInv σ f x‖ ≤ x^{−σ}/(2π)·∫‖f(σ + it)‖ dt for x ≥ 0),
  `TauCeti.mellin_mellinInv_eq` (for G integrable and continuous on the line Re s = σ with the
  Mellin transform of its inverse convergent at σ, that transform recovers G on the line).
- `TauCeti/Probability/Distributions/Rademacher/Basic.lean`: `TauCeti.Probability.rademacherMeasure`,
  `TauCeti.Probability.integral_rademacherMeasure`, `TauCeti.Probability.mgf_rademacherMeasure`
  (moment generating function cosh t).
- `TauCeti/Probability/Distributions/Rademacher/SecondMoment.lean`:
  `TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq`.
- `TauCeti/Probability/IndependentSeries/RandomSigns.lean`:
  `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`;
  `TauCeti/Probability/IndependentSeries/TwoSeries.lean`:
  `TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance`.
- `TauCeti/Analysis/MellinTransform/Convolution.lean`: `TauCeti.hasMellin_mellinConv` (the Mellin
  transform of a Mellin convolution; comparison for 2.5(b)).

### From TauCetiRoadmap.PositiveHermiteInterpolation

- §1.1: the spaces 𝓔_a, bounded families, the seminorms ‖·‖_{a,k} and p_{w,k} with their rules
  (clause (b), including the translation bound ‖τ_t f‖_{a,k} ≤ e^{|a||t|}‖f‖_{a,k} and
  monotonicity in a), the cutoffs and plateaus (clause (c)), the transform, its bounds
  (2 + |z|)^k|f̂_j(z)| ≤ (2/(a − b))3^k‖f‖_{a,k} on |Re z| ≤ b < a, holomorphy, the translation,
  conjugation and linearity rules for transform derivatives and Fourier inversion on the imaginary
  axis (clause (d)), and normal summability (clause (e)).
- §1.2: logarithmic sparsity, the gap from zero, countability of the nodes and the kernel bound.
- §1.3: the interior corkscrew condition at T on large scales and its translation (clause (b)).
- §1.4: matching along m, its rules (clause (b)), offsets (clause (c)) and sums over clusters for
  even m (clause (d)).

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII

- §2.5: the two-sided transform as `TauCeti.HasLaplace f s z volume`, the Mellin adapter u = e^t and
  translation.
- **A section the package adds at the end of ProbabilisticAndMetricNumberTheoryPartII Layer 2: the
  inverse bilateral transform on a strip with weighted derivative bounds.** Let b > 0, k ≥ 0 and F
  holomorphic on |Re z| < b with F(σ + iy) → 0 as |y| → ∞ uniformly on closed substrips, with
  y ↦ max(1, |σ + iy|)^k·F(σ + iy) integrable for every |σ| < b and
  A_k = sup_{|σ|<b} ∫ max(1, |σ + iy|)^k·|F(σ + iy)| dy finite. Then
  g(x) = (2π)⁻¹ ∫ e^{−iyx}F(iy) dy is C^k, with g^{(l)}(x) = (2π)⁻¹ ∫ (−σ − iy)^l e^{−(σ+iy)x}
  F(σ + iy) dy for every |σ| < b and l ≤ k, satisfies sup_{x∈ℝ, l≤k} e^{b|x|}|g^{(l)}(x)| ≤ A_k/(2π),
  and ∫ e^{zx}g(x) dx = F(z), absolutely convergent, on |Re z| < b. Route, through Tau Ceti and
  Mathlib: (2π)⁻¹ ∫ e^{−(σ+iy)x}F(σ + iy) dy is `mellinInv σ F (e^x)`, so
  `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le` with no poles, between the lines
  Re z = min(0, σ) and max(0, σ) (F is integrable on both, A_k being finite, and the uniform decay
  controls the horizontal sides), gives g(x) = `mellinInv σ F (e^x)` for every |σ| < b; since
  ∫ |σ + iy|^l |F(σ + iy)| dy ≤ A_k for l ≤ k, `Real.contDiff_fourier` and
  `Real.iteratedDeriv_fourier` applied to x ↦ e^{σx}g(x) show that g is C^k with the formula above,
  whence e^{σx}|g^{(l)}(x)| ≤ A_k/(2π) (`TauCeti.norm_mellinInv_le` for (−z)^l F(z) at e^x); let
  σ → ±b by the sign of x. The transform identity at z with Re z = σ is `TauCeti.mellin_mellinInv_eq`
  after u = e^x (F is integrable and continuous on that line, and the transform converges
  absolutely since |g(x)| ≤ e^{−b|x|}A_0/(2π) and |σ| < b), read through the Mellin bullet of §2.5.
  Its Checks: for F(z) = e^{z²}, g(x) = e^{−x²/4}/(2√π) and ∫ e^{zx}g(x) dx = e^{z²}; for
  F(z) = e^{z²+z}, g peaks at x = 1. It needs §2.5, Mathlib `Real.contDiff_fourier`,
  `Real.iteratedDeriv_fourier` and Tau Ceti `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`,
  `TauCeti.norm_mellinInv_le`, `TauCeti.mellin_mellinInv_eq`; the line independence and the
  transform identity are also the instance in t = e^x of MellinTransformOnWeightedSpaces §3.2, a
  comparison only inside that section.

### From TauCetiRoadmap.MellinTransformOnWeightedSpaces

- §3.2: for F holomorphic on a strip, decaying uniformly on closed substrips and integrable on
  vertical lines, `mellinInv c F x` does not depend on c in the strip and its Mellin transform
  converges absolutely to F; in t = e^x this is the transform identity of 1.4(b).

### From TauCetiRoadmap.DiracScatteringAndNonlinearFourierTransform

- §7.1: the Blaschke factor b_λ(z) = (z − λ)/(z − conj λ) of the upper half-plane with its
  normalising constant, and Blaschke products of zeros satisfying the Blaschke condition; 1.1's
  factors are these after ζ = i(z + R/2).

### From TauCetiRoadmap.SeriesOfIndependentRandomVariables

- §3.4: for independent Rademacher signs ε_i and real a_i (i ∈ ℕ), Σ a_i ε_i converges almost surely
  exactly when Σ a_i² < ∞; used in 2.5(a) for almost sure convergence along an enumeration.

## Comparison with the manuscript

OAI26AHPI states Theorem 6.4 for a finite nonempty label set, discrete symmetric nodes with
positive multiplicities, a closed set E and constants C_j depending on the gap δ. Theorem 6.4
corresponds to 2.8(c), and Lemma 6.11 to 2.7. The differences, and further correspondences:

- In 2.8(c) labels are arbitrary, the estimates are uniform in the labels, discreteness of the nodes
  follows from the finite counts of PositiveHermiteInterpolation §1.2, E need not be closed, and the
  gap enters through the factor e^{H/δ}.
- Remark 6.12 gives the exponent H′/δ = (1 + (a + B)C)H/δ of 2.7(c).
- 2.7 and 2.8(b) allow a = B and C > 0; 2.8(d) also drops evenness.
- PositiveHermiteInterpolation §1.1 allows every real a and normed targets in 𝓔_a.
- PositiveHermiteInterpolation §1.4 keeps label differences at zero and recovers the common real
  offsets.
- For even m the pairing of opposite nodes in (6.5) agrees with 1.1, since ε_y ε_{−y} = 1 for y ≠ 0.
- The functions v_n and p_n of the manuscript, centred at u_n, are the translated packets
  τ_{u_n} v_n and τ_{u_n} p_n of 2.6.
- 2.7 fixes the maps before f, and 2.8(b) preserves equality of labels; neither is in Lemma 6.11
  or Theorem 6.4.

Provenance in the formal library (OAI26AHPIlib, files relative to
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD): 1.1 P1/Interpolation/Blaschke.lean and
P1/Interpolation/Cluster.lean; 1.2 P1/Interpolation/Contours.lean; 1.3 P1/Interpolation/Cluster.lean
and P1/Vertical.lean; 1.4 P1/Interpolation/Inversion.lean and P1/Vertical.lean; 2.5
P1/Interpolation/Rademacher.lean, P1/Interpolation/CoinLaw/Average.lean and
P1/Interpolation/Majorant.lean; 2.6 P1/Interpolation/Packets.lean; 2.7 P1/Interpolation/Step.lean;
2.8 P1/Padding.lean. The library has no general form of Hermite's contour formula, of the weighted
Young inequality or of the convolution theorem, and none of 2.8(d).

The manuscript applies Theorem 6.4 to the zeros of Artin L-functions (OAI26AHPI, Corollary 6.5,
p. 23). That application is not treated here.

## References

- [OAI26AHPI] OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release preprint,
  December 25, 2026 edition (repository openai/math, folder
  preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026); machine-written, not
  refereed. Section 6, pp. 22–28.
- [OAI26AHPIlib] OpenAI, formal library accompanying the OpenAI Math Release preprints (repository
  openai/math, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD), Lean 4; machine-written.
- [BT1979] C. A. Berenstein and B. A. Taylor, *A new look at interpolation theory for entire
  functions of one variable*, Advances in Mathematics 33 (1979), 109–143; p. 132, (44), cited by its
  locator as the manuscript gives it.
