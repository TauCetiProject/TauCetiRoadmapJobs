# Roadmap: positive Hermite interpolation, part I — smooth functions with exponential weight, sparse multiplicities, corkscrews on large scales and smooth majorants

**Summary.** The end goal this roadmap serves is the theorem, stated in the source collection conditionally on inputs it names, that for every abelian variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient there is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It is reached through PositiveHermiteInterpolationPartII, which proves positive Hermite interpolation: for 0 < a < B, a set E satisfying the interior corkscrew condition on large scales at a point, and even logarithmically sparse multiplicities with a gap from zero, every smooth real family decaying with its derivatives like e^(−a|x|) has a nonnegative interpolant supported in E, decaying like e^(−B|x|), whose bilateral Laplace transform has the same derivatives at the nodes up to one common real offset per order at zero.

This part builds that vocabulary. For real a and a real normed space V, a family (f_j) of smooth maps ℝ → V is *bounded in 𝓔_a* when every e^(a|x|)‖f_j^(l)(x)‖ is bounded uniformly in j and x; the best bounds are seminorms, the bounded families form a Fréchet space, and for a > 0 their transforms f̂(z) = ∫ e^(zx) f(x) dx are holomorphic on |Re z| < a. On this rest logarithmically sparse multiplicities m : ℝ → ℕ, the corkscrew condition, matching of transform derivatives along m, and smooth majorants. Among the headline theorems:

- *Cutoffs.* If f is bounded in 𝓔_a, b ≤ a, and χ_T is the smooth even cutoff equal to 1 on [−T, T] and to 0 for |x| ≥ T + 1, then ‖f − χ_T f‖_(b,k) ≤ e^((b−a)T) κ_k ‖f‖_(a,k), with κ_k depending only on k.
- *Kernel bound.* If Σ_(y∈s) m(y) ≤ D log(2 + |u|) for every real u and finite s ⊆ [u, u + 1], then Σ_y m(y)/(2 + |t − y|)² ≤ κ D log(2 + |t|) for every real t, with an absolute constant κ.
- *Offsets.* If real families f, g have transforms with equal derivatives of order k < m(y) at each node iy ≠ 0 and equal label differences of these derivatives at 0, then f̂_j^(k)(0) − ĝ_j^(k)(0) is a real number c_k independent of the label j; no decay is needed.
- *Smooth majorants.* If f is locally bounded on ℝ^d and ρ ≥ 0 is smooth of unit mass supported in the closed s-ball, then h = ρ ∗ S_s f, with S_s f(x) the supremum of f over the open s-ball about x, is smooth, lies between f and the supremum of f over the open 2s-ball, and |D^α h(x)| ≤ ‖D^α ρ‖₁ sup of |f| over that ball.

The transform is the two-sided Laplace transform of ProbabilisticAndMetricNumberTheoryPartII, with holomorphy on strips from there and derivatives from the logarithm rule of MellinTransformOnWeightedSpaces; normal summability in 𝓔_a is a case of the vector summation of AutomorphicSpectralTheory; the seminorms are Tau Ceti's best constants of weighted estimates.

Layer 1 treats the spaces 𝓔_a with their rules, cutoffs, transforms, series and completeness (1.1), sparse multiplicities with the amalgam estimate (1.2), the corkscrew condition with its banks (1.3), and matching with its offsets (1.4). Layer 2 constructs smooth majorants (2.5). Layer 3 describes the strip of absolute convergence through exponential moments (3.6).

## How to read the build

The sections are numbered continuously through the three layers (1.1–1.4, 2.5, 3.6), so the minor number of a section is its place in the whole roadmap, and lettered clauses are cited with their section (1.1(d), 1.4(c)). The clauses 1.1(f), 1.3(d), 1.4(e) and 2.5(c) state general forms of the clauses before them, which follow from them. Section 3.6 states one clause, (d); its letters (a)–(c) name the cutoffs of 1.1(c) and the derivative and complex-reading instances of 1.1(b), which are stated there. Layers 2 and 3 need only 1.1; within Layer 1, 1.2 and 1.3 need nothing from the other sections and 1.4 needs 1.1.

## Conventions

- **Families.** A family on a set J of labels, which may be empty or infinite, is a map j ↦ f_j from J to functions ℝ → V, where V is a real normed space; V is complete where this is said. Operations, equalities and inequalities of families are label by label and pointwise; f_j′ and f_j^(l) are the derivative and the l-th iterated derivative (Mathlib's `iteratedDeriv`). A scalar family takes values in ℝ or ℂ; a real family is read as a complex family, through ℝ ⊂ ℂ, whenever a transform is taken.
- **Transforms.** For f : ℝ → ℂ and z ∈ ℂ, f̂(z) = ∫ e^(zx) f(x) dx is a Bochner integral over ℝ with Lebesgue measure, and f̂^(k) is the k-th complex derivative of f̂ (Mathlib's `iteratedDeriv` over ℂ); for a family, f̂_j is the transform of f_j. When x ↦ e^(zx) f(x) is integrable, f̂(z) is the two-sided Laplace transform at the parameter −z: `TauCeti.HasLaplace f (−z) (f̂(z)) volume`.
- **Weights and multiplicities.** W(t) = 2 + |t| for real t. A multiplicity function is any m : ℝ → ℕ; its nodes are the y with m(y) ≠ 0, and also the points iy; m is even if m(−y) = m(y) for all y. log is the natural logarithm and conj is complex conjugation.
- **Total conventions.** The library's conventions apply outside the stated hypotheses: the Bochner integral of a non-integrable function is 0; the derivative at a point of non-differentiability is 0, at each iteration; the real supremum of a set that is empty or unbounded above is 0; x/0 = 0 and 0⁻¹ = 0; Σ … < ∞ means summability, and sums over an index set are unconditional. In [0, ∞], 0·∞ = 0. A rule stated "with no convergence hypothesis" holds because of these conventions and says so; every other rule carries its hypotheses. A seminorm ‖f‖_(a,k) is written only for a family f bounded in 𝓔_a.
- **Statuses.** Every section carries a status. *T1* means that the route written is complete: every step follows from what is stated, from earlier sections, from the cited sections of named roadmaps and from Mathlib and Tau Ceti. A *general statement* is a known result stated here in general form; its instance carries T1. A clause marked as a general fact stated in place is proved by the route written at its section. "Proved in the collection's Lean development" means that the collection's formal library (OAI26AHPIlib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD at commit a2bbc6f) has a closed declaration of the statement; its files and declarations are named at the section in plain type, as the collection's names and not as Lean names of this roadmap. Files are written relative to that folder, with P1 for BSD/P1 and I for P1/Interpolation.
- **Witnesses.** The transform of x ↦ 1/cosh x is z ↦ π/cos(πz/2) on |Re z| < 1, so its value at 0 is π and its second derivative at 0 is π³/4 = ∫ x²/cosh x dx. Translation multiplies the transform by e^(cz), not e^(−cz): the transform of the indicator of [0, 1] is (e^z − 1)/z, and that of the indicator of [1, 2] is (e^(2z) − e^z)/z = e^z (e^z − 1)/z. The weight of 𝓔_a is e^(a|x|), symmetric in x: the constant 1 lies in 𝓔_a exactly for a ≤ 0.

## Layer 1: Weighted smooth spaces, sparse multiplicities, corkscrews and matching

This layer sets up the spaces 𝓔_a and the calculus of their seminorms, smooth cutoffs, transforms and series; the counting condition on multiplicities with its kernel bound; the interior corkscrew condition at a point on large scales; and matching of transform derivatives along a multiplicity function.

### 1.1 Smooth functions with exponential weight: seminorms, cutoffs, transforms and series

Let a be real, J a set of labels and V a real normed space. (OAI26AHPI, Definition 6.1, p. 22, is the case a > 0 with J finite and nonempty.)

(a) Definitions.

- Define 𝓔_a(V) as the set of smooth g : ℝ → V whose seminorms ‖g‖_(a,k), the supremum over x ∈ ℝ and l ≤ k of e^(a|x|)‖g^(l)(x)‖, are finite for every k ∈ ℕ.
- A family f on J is *bounded in 𝓔_a* if every f_j is smooth and, for every k, some c satisfies e^(a|x|)‖f_j^(k)(x)‖ ≤ c for all j and x. These families form a real vector space 𝓔_a(J; V), a subspace of the maps J → ℝ → V. For f in it, ‖f‖_(a,k) is the supremum of 0 and of all e^(a|x|)‖f_j^(l)(x)‖ with j ∈ J, l ≤ k and x ∈ ℝ. On 𝓔_a(J; V) this is the seminorm `Seminorm.weightedSup` of the linear maps f ↦ f_j^(l)(x), indexed by (j, l, x) with l ≤ k, for the weights e^(−a|x|) (`Seminorm.weightedSup_apply`). It is nondecreasing in k, is 0 only for f = 0, and is 0 when J is empty. 𝓔_a(J; V) carries the topology of the seminorms ‖·‖_(a,k), k ∈ ℕ, and 𝓔_a(V) is 𝓔_a(J; V) for a one-point J.
- As a general fact stated in place: f is bounded in 𝓔_a exactly when every f_j lies in 𝓔_a(V) and the set of the f_j is von Neumann bounded in 𝓔_a(V) (`WithSeminorms.isVonNBounded_iff_seminorm_bounded`).
- Translates: (τ_t f)_j(x) = f_j(x − t) for real t.
- For f : ℝ → ℂ the bilateral Laplace transform is f̂(z) = ∫ e^(zx) f(x) dx. When it converges absolutely at z it is `TauCeti.HasLaplace` at −z for Lebesgue measure, the two-sided transform of ProbabilisticAndMetricNumberTheoryPartII §2.5. Real functions are read as complex.
- A complex number z lies in the *open strip of absolute convergence* of f̂ if x ↦ e^(wx) f(x) is integrable for every w in some neighbourhood of z; the transform is then said to *converge absolutely near z*. This set is open by definition, and 3.6 shows that it is the set of z whose real part lies in an open interval.

(b) Rules. For a continuous weight w > 0 on ℝ and a family g of smooth maps, let p_(w,k)(g) ∈ [0, ∞] be the supremum over j, x and l ≤ k of w(x)‖g_j^(l)(x)‖; for w(x) = e^(a|x|) and g bounded in 𝓔_a it equals ‖g‖_(a,k). Prove, as general facts stated in place:

- p_(w,k)(g^(l)) ≤ p_(w,k+l)(g); p_(w,k)(g + g′) ≤ p_(w,k)(g) + p_(w,k)(g′); and p_(w,k)(L∘g) ≤ ‖L‖ p_(w,k)(g) for a continuous linear map L : V → V′;
- for a continuous bilinear map β : V × V′ → V″, weights w, w′ and families g, h on the same labels, p_(ww′,k)(β(g, h)) ≤ 2^k ‖β‖ p_(w,k)(g) p_(w′,k)(h), label by label;
- if N ≥ 0 and w(x) ≤ N w′(x) at every x where some g_j(x) ≠ 0, then p_(w,k)(g) ≤ N p_(w′,k)(g);
- if w(x) ≤ N w′(cx + t) for all x, then p_(w,k)(x ↦ g_j(cx + t)) ≤ N max(1, |c|)^k p_(w′,k)(g);
- for a > 0 and an almost everywhere strongly measurable f : ℝ → V, ∫‖f‖ ≤ (2/a) sup_x e^(a|x|)‖f(x)‖ in [0, ∞];
- for real a and every n, the n-th derivative of 1/cosh(ax) is a^n P_n(tanh(ax))/cosh(ax), where P_0 = 1 and P_(n+1)(u) = (1 − u²)P_n′(u) − u P_n(u).

Instances, for f bounded in 𝓔_a; each family given a bound in a space 𝓔 below is bounded there:

- f is bounded in 𝓔_b for b ≤ a, with ‖f‖_(b,k) ≤ ‖f‖_(a,k);
- ‖f ± g‖_(a,k) ≤ ‖f‖_(a,k) + ‖g‖_(a,k) for g bounded in 𝓔_a, and likewise for finite sums;
- ‖c·f‖_(a,k) ≤ ‖c‖ ‖f‖_(a,k) for a scalar c of a nontrivially normed field over which V is a normed space whose action commutes with that of ℝ;
- ‖L∘f‖_(a,k) ≤ ‖L‖ ‖f‖_(a,k) for a continuous real-linear L; in particular the real parts of a complex family, and a real family read as complex, are bounded in 𝓔_a with norms at most those of the family;
- reindexing the labels along a map J′ → J and reflecting x ↦ −x keep boundedness and do not increase the norms;
- ‖τ_t f‖_(a,k) ≤ e^(|a||t|) ‖f‖_(a,k), and ‖f′‖_(a,k) ≤ ‖f‖_(a,k+1);
- x ↦ f_j(cx) is bounded in 𝓔_(a|c|), with norms at most (1 + |c|)^k ‖f‖_(a,k);
- for a family u of functions with values in a normed field 𝕜 ⊇ ℝ, on the same labels and bounded in 𝓔_(a′), with V a normed space over 𝕜 compatible with ℝ, ‖u·f‖_(a+a′,k) ≤ 2^k ‖u‖_(a′,k) ‖f‖_(a,k);
- for a > 0 every f_j is integrable, with ∫‖f_j‖ ≤ (2/a) ‖f‖_(a,0);
- if N ≥ 0 and e^((b−a)|x|) ≤ N at every x where some f_j(x) ≠ 0, then ‖f‖_(b,k) ≤ N ‖f‖_(a,k).

Examples, each with one function at every label: a constant c lies in 𝓔_0, with norms at most ‖c‖; x ↦ e^(cx) (c real) lies in 𝓔_(−|c|), with norms at most (1 + |c|)^k; x ↦ 1/cosh(ax) lies in 𝓔_a for every real a, with e^(a|x|)/cosh(ax) ≤ 2, and e^(−a|x|) ≤ 1/cosh(ax) when a ≥ 0; a family with finitely many distinct members is bounded in 𝓔_a if each member is, and in every 𝓔_a if its members are smooth with compact support.

(c) Cutoffs. Let s = `Real.smoothTransition` and σ_i = max(1, sup_x |s^(i)(x)|), a finite number (`Real.smoothTransition.exists_forall_norm_iteratedDeriv_le`). For real p, q let s_(p,q)(x) = s((x − p)/(q − p)) if p < q, and s_(p,q) = 0 if q ≤ p; for p < q, |s_(p,q)^(i)| ≤ (q − p)^(−i) σ_i. For real p, q, p′, q′ let π_(p,q,p′,q′)(x) = s_(p,q)(x)·s_(−q′,−p′)(−x), a smooth plateau with independent widths q − p and q′ − p′. Prove: π_(p,q,p′,q′) = 0 if q ≤ p or q′ ≤ p′; otherwise it takes values in [0, 1], equals 1 on [q, p′] and 0 off (p, q′), and, when q ≤ p′, equals s_(p,q) − s_(p′,q′) and satisfies |π^(i)| ≤ ((q − p)^(−i) + (q′ − p′)^(−i)) σ_i. Put c(k, r) = max(1, |r|)^k Σ_(i≤k) σ_i. Then s_(p,q) is bounded in 𝓔_0 with ‖s_(p,q)‖_(0,k) ≤ c(k, (q − p)⁻¹), and ‖π_(p,q,p′,q′)‖_(0,k) ≤ 2^k c(k, (q − p)⁻¹) c(k, (q′ − p′)⁻¹). Let κ_k = 1 + 4^k c(k, 1)² and, for real T, χ_T = π_(−T−1,−T,T,T+1). Then χ_T is even, takes values in [0, 1], equals 1 on [−T, T] and 0 for |x| ≥ T + 1, and is nondecreasing in T. For f bounded in 𝓔_a: χ_T f is bounded in 𝓔_a with ‖χ_T f‖_(a,k) ≤ κ_k ‖f‖_(a,k); for b ≤ a, f − χ_T f is bounded in 𝓔_b with ‖f − χ_T f‖_(b,k) ≤ e^((b−a)T) κ_k ‖f‖_(a,k), which tends to 0 as T → ∞ when b < a. (Tau Ceti's `TauCeti.exists_contDiff_plateau` is a plateau with equal widths.)

(d) Transforms. Let f : ℝ → ℂ and z ∈ ℂ.

- With no convergence hypothesis, under the total conventions: the transform at z of τ_c f (c real) is e^(cz) f̂(z); of conj∘f it is conj(f̂(conj z)); of x ↦ f(−x) it is f̂(−z); of x ↦ e^(cx) f(x) (c complex) it is f̂(z + c); |f̂(z)| ≤ ∫ e^((Re z)x)|f(x)| dx; and for every constant c ∈ ℂ and every k, the k-th derivative of the transform of cf is c f̂^(k)(z).
- As general facts stated in place: if σ = Re z, f is k times continuously differentiable and every x ↦ e^(σx) f^(l)(x) with l ≤ k is integrable, then the transform of f^(l) at z is (−z)^l f̂(z), and (A + |z|)^k |f̂(z)| ≤ Σ_(l≤k) C(k, l) A^(k−l) ∫ e^(σx)|f^(l)(x)| dx for every A ≥ 0.
- On the open strip of absolute convergence f̂ is holomorphic, with f̂^(k)(z) = ∫ x^k e^(zx) f(x) dx. Holomorphy is the holomorphy bullet of ProbabilisticAndMetricNumberTheoryPartII §2.5 at −z, and the derivative formula is the logarithm rule of MellinTransformOnWeightedSpaces §1.2 read through the Mellin adapter of ProbabilisticAndMetricNumberTheoryPartII §2.5 with u = e^x.
- If the transforms of f and g converge absolutely near z, the k-th derivative at z of the transform of f + g is f̂^(k)(z) + ĝ^(k)(z). If the transform of f converges absolutely near z, then for real c the n-th derivative at z of the transform of τ_c f is Σ_(k≤n) C(n, k) f̂^(k)(z) c^(n−k) e^(cz). If it converges absolutely near conj z, the k-th derivative at z of the transform of conj∘f is conj(f̂^(k)(conj z)); this last identity holds for every f and every z with no convergence hypothesis (`deriv_conj_conj`).
- For a complex family f bounded in 𝓔_a with a > 0, and |Re z| ≤ b < a: f̂_j is holomorphic on |Re z| < a with f̂_j^(k)(z) = ∫ x^k e^(zx) f_j(x) dx; |f̂_j(z)| ≤ (2/(a − b)) ‖f‖_(a,0); the transform of f_j′ is −z f̂_j(z), and (2 + |z|)^k |f̂_j(z)| ≤ (2/(a − b)) 3^k ‖f‖_(a,k); and |f̂_j^(k)(iy)| ≤ ‖f‖_(a,0) ∫ |x|^k e^(−a|x|) dx = 2 k! a^(−k−1) ‖f‖_(a,0).
- On the imaginary axis: f̂(iy) → 0 as |y| → ∞ for every f : ℝ → ℂ (Riemann–Lebesgue; f̂(iy) is the Fourier transform of f at −y/(2π), `Real.zero_at_infty_fourier`), and if f and y ↦ f̂(iy) are integrable and f is continuous at x, then f(x) = (2π)⁻¹ ∫ e^(−iyx) f̂(iy) dy (`MeasureTheory.Integrable.fourierInv_fourier_eq`).

(e) Limits and normal summability. For families u_i (i in the domain of a filter l) and f bounded in 𝓔_a, *u_i → f in 𝓔_a along l* means convergence in the topology of 𝓔_a(J; V), that is ‖f − u_i‖_(a,k) → 0 for every k (`WithSeminorms.tendsto_nhds`). Then u_(i,j)(x) → f_j(x) and ‖u_i‖_(a,k) → ‖f‖_(a,k); convergence passes to 𝓔_b for b ≤ a, to sums, and to continuous linear maps applied to the values. A family (u_i)_(i∈I) of families is *normally summable in 𝓔_a* if a ≥ 0, every u_i is bounded in 𝓔_a, and Σ_i ‖u_i‖_(a,k) < ∞ for every k. For complete V, the pointwise sum Σ_i u_i is then bounded in 𝓔_a, ‖Σ_i u_i‖_(a,k) ≤ Σ_i ‖u_i‖_(a,k), and the finite partial sums converge to it in 𝓔_a: this is the instance in 𝓔_a(J; V), a complete Hausdorff locally convex space by (f), of the unordered summation of absolutely seminorm-summable families of AutomorphicSpectralTheory §0.12. Hence, for complete V and a ≥ 0, a sequence (u_n) with u_0 and all u_(n+1) − u_n bounded in 𝓔_a and Σ_n ‖u_(n+1) − u_n‖_(a,k) < ∞ for every k converges in 𝓔_a. For scalar families and a > 0, f ↦ f̂_j^(k)(iy) is continuous for convergence in 𝓔_a and commutes with normally summable sums.

(f) The Fréchet space (general form of the completeness used in (e)). For complete V, every real a and every set of labels J, 𝓔_a(J; V) is a Fréchet space: Hausdorff, locally convex, metrizable and complete. Consequently the conclusions of (e) for normally summable families and telescoping sequences hold for every real a, with the condition a ≥ 0 dropped; (e) is the case a ≥ 0.

Route. (b): the chain rule and the Leibniz formula, whose binomial coefficients sum to 2^l ≤ 2^k (`ContinuousLinearMap.norm_iteratedFDeriv_le_of_bilinear`); where w(x) > N w′(x), continuity gives a neighbourhood on which all g_j vanish, so their derivatives vanish at x; e^(a|x|) ≤ e^(|a||t|) e^(a|x−t|) for both signs of a; the derivative of x ↦ g(cx + t) of order l is c^l g^(l)(cx + t); ∫ e^(−a|x|) dx = 2/a and Hölder's inequality (`MeasureTheory.eLpNorm_smul_le_mul_eLpNorm`) for f = e^(−a|x|)·(e^(a|x|) f); differentiate P_n(tanh(ax))/cosh(ax) and use |tanh| ≤ 1; compact supports. (c): s^(i) vanishes off (0, 1) for i > 0 (`Real.smoothTransition.iteratedDeriv_eq_zero_of_notMem_Ioo`), s(1 − x) = 1 − s(x) (`Real.smoothTransition.one_sub`), so s_(−q′,−p′)(−x) = 1 − s_(p′,q′)(x) and s_(p,q) s_(p′,q′) = s_(p′,q′) when q ≤ p′; rescaling (`iteratedDeriv_comp_const_mul`); monotone factors; the product rule (`norm_iteratedFDeriv_mul_le`); the weight rule of (b) with N = e^((b−a)T), valid also for T < 0 because then e^((b−a)|x|) ≤ 1 ≤ N. (d): substitution (`MeasureTheory.integral_sub_right_eq_self`, `MeasureTheory.integral_neg_eq_self`) and conjugation (`integral_conj`, `TauCeti.integral_laplace_conj`) under the integral, with no integrability needed; multiplication by e^(cx) shifts the parameter (`TauCeti.hasLaplace_cexp_mul_smul_iff`); `MeasureTheory.norm_integral_le_integral_norm` with `Complex.norm_exp`; `iteratedDeriv_const_mul_field`; integration by parts (`MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`) with the binomial expansion of (A + |z|)^k; holomorphy and differentiation under the integral on a closed disc of radius r inside the strip, with majorant (e^((σ−r)x) + e^((σ+r)x))|f(x)| (`TauCeti.analyticOnNhd_integral_of_dominated`, `TauCeti.hasDerivAt_integral_of_dominated_of_differentiableOn`), as an alternative to the cited sections; linearity and the Leibniz rule for e^(cz) f̂(z); for the conjugation identity, z ↦ conj(f̂(conj z)) and `deriv_conj_conj` at each iteration; for families, |e^(zx) f_j(x)| ≤ ‖f‖_(a,0) e^(−(a−b)|x|), with integral at most 2‖f‖_(a,0)/(a − b), and on Re z = 0 the integrable majorant ‖f‖_(a,0)|x|^k e^(−a|x|); the (A + |z|)^k bound at A = 2 with ∫ e^((Re z)x)|f_j^(l)(x)| dx ≤ 2‖f‖_(a,k)/(a − b) and Σ_l C(k, l) 2^(k−l) = 3^k; Fourier's normalisation f̂(iy) = 𝓕f(−y/(2π)). (e): `contDiff_tsum` and `iteratedFDeriv_tsum_apply` with the majorants ‖u_i‖_(a,l) e^(−a|x|), which are global bounds because a ≥ 0; tail bounds; pointwise bounds and the rules of (b); the bounds of (d) applied to differences. (f): the seminorms are countably many and separate points (‖g‖_(a,0) = 0 forces g = 0), so the space is Hausdorff, locally convex (`WithSeminorms.toLocallyConvexSpace`) and metrizable (`WithSeminorms.firstCountableTopology`, `UniformSpace.metrizableSpace`). For completeness, let (u_n) be Cauchy for every seminorm. On every compact set the weight e^(a|x|) is bounded below, so each derivative u_(n,j)^(l) converges uniformly on compact sets, uniformly in j; the limits g_j are smooth with g_j^(l) = lim u_(n,j)^(l) (`hasDerivAt_of_tendstoLocallyUniformlyOn`, by induction on l); the weighted bounds pass to the pointwise limit, and e^(a|x|)‖g_j^(l)(x) − u_(n,j)^(l)(x)‖ ≤ sup_(m≥n) ‖u_m − u_n‖_(a,k) for l ≤ k gives convergence in every seminorm. Absolutely seminorm-summable families are then summable, and the sum is the pointwise sum because evaluation is continuous.

*Needs:* Mathlib `Real.smoothTransition`, `iteratedDeriv_comp_const_mul`, `ContinuousLinearMap.norm_iteratedFDeriv_le_of_bilinear`, `norm_iteratedFDeriv_mul_le`, `MeasureTheory.eLpNorm_smul_le_mul_eLpNorm`, `WithSeminorms.isVonNBounded_iff_seminorm_bounded`, `WithSeminorms.tendsto_nhds`, `WithSeminorms.toLocallyConvexSpace`, `WithSeminorms.firstCountableTopology`, `UniformSpace.metrizableSpace`, `hasDerivAt_of_tendstoLocallyUniformlyOn`, `contDiff_tsum`, `iteratedFDeriv_tsum_apply`, `MeasureTheory.integral_sub_right_eq_self`, `MeasureTheory.integral_neg_eq_self`, `integral_conj`, `deriv_conj_conj`, `iteratedDeriv_const_mul_field`, `MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`, `MeasureTheory.norm_integral_le_integral_norm`, `Complex.norm_exp`, `Real.zero_at_infty_fourier`, `MeasureTheory.Integrable.fourierInv_fourier_eq`; Tau Ceti `Seminorm.weightedSup`, `TauCeti.HasLaplace`, `TauCeti.integral_laplace_conj`, `TauCeti.hasLaplace_cexp_mul_smul_iff`, `TauCeti.analyticOnNhd_integral_of_dominated`, `TauCeti.hasDerivAt_integral_of_dominated_of_differentiableOn`, `Real.smoothTransition.iteratedDeriv_eq_zero_of_notMem_Ioo`, `Real.smoothTransition.exists_forall_norm_iteratedDeriv_le`, `Real.smoothTransition.one_sub`; ProbabilisticAndMetricNumberTheoryPartII §2.5; MellinTransformOnWeightedSpaces §1.2; AutomorphicSpectralTheory §0.12.

**Checks.**

- The function 1/cosh x lies in 𝓔_a exactly for a ≤ 1, and ‖1/cosh‖_(1,0) = sup_x 2/(1 + e^(−2|x|)) = 2, approached as |x| → ∞ and not attained; for a > 1, e^(a|x|)/cosh x is unbounded. This agrees with the example bound e^(a|x|)/cosh(ax) ≤ 2 at a = 1.
- The weight is e^(a|x|), not e^(ax): the smooth function 1 − s(x), equal to 1 for x ≤ 0 and to 0 for x ≥ 1, has e^x (1 − s(x)) bounded but lies in no 𝓔_a with a > 0, and its transform diverges at every z with Re z ≤ 0; a definition with the one-sided weight e^(ax) would admit it and lose the holomorphy of f̂ on |Re z| < a.
- The translation factor e^(|a||t|) is attained: x ↦ e^x lies in 𝓔_(−1) with ‖e^x‖_(−1,0) = sup_x e^(x−|x|) = 1, and τ_t of it is e^(−t) e^x, of norm e^(−t) = e^(|t|) for t ≤ 0.
- χ_(−1/2)(0) = s(1/2)² = 1/4, since s(1/2) = 1/2 by s(1 − x) = 1 − s(x); χ_T ≠ 0 exactly when T > −1. With (p, q, p′, q′) = (−1/2, 1/2, −1/2, 1/2), which violates q ≤ p′, the difference s_(p,q) − s_(p′,q′) is 0 while the plateau is 1/4 at 0: the hypothesis q ≤ p′ of the difference formula cannot be dropped.
- For f = 1/cosh (one label, a = 1, b = 0, z = 0): |f̂(0)| = π ≤ (2/(1 − 0))·‖f‖_(1,0) = 4; |f̂″(0)| = π³/4 ≈ 7.752 ≤ ‖f‖_(1,0)·2·2!/1³ = 8; and (2 + 0)·π ≈ 6.283 ≤ 2·3·‖f‖_(1,1) = 12, where ‖f‖_(1,1) = 2 because e^(|x|)|tanh x|/cosh x < 2.
- Fourier inversion at x = 0 for f = 1/cosh: f̂(iy) = π/cosh(πy/2) is integrable and (2π)⁻¹ ∫ π/cosh(πy/2) dy = (2π)⁻¹·π·2 = 1 = f(0).
- Completeness of V is needed in (e) and (f): for a normed space V that is not complete and a Cauchy sequence (v_n) in V with no limit, the constant functions v_n form a Cauchy sequence in 𝓔_0(V) with no limit, since a limit would be a constant function with value lim v_n.

Status: definitions; T1. Locator: OAI26AHPI, Definition 6.1, p. 22; OAI26AHPIlib, P1/Decay.lean (HasDecay, decayNorm, laplace) and I/Match.lean (shift, realPart, complexify, jetC) for the definitions; P1/DecayBasic.lean and P1/DecayExp.lean for (b); CommonStep.lean (trStep, trPlateau and their lemmas) and P1/Window.lean (stepCost, plateauCost, cutoff, cutCost, cutSignal, norm_cut, norm_tail, tendsto_tail) for (c); P1/Laplace.lean (HolomorphicIntegralAt, LaplaceAt and the lemmas after them), P1/Inversion.lean (laplace_inversion, tendsto_laplace_cocompact) and P1/Continuous.lean (laplace_kernel_le to laplace_jet_sub) for (d); P1/Continuous.lean (DecayLimit, DecaySeries and their lemmas) for (e). Proved in the collection's Lean development, except for the general facts stated in place: the von Neumann description of bounded families; the seminorms p_(w,k), their rules and the integral bound for a single measurable f, which the Lean states for the weights e^(a|x|); the derivative rule and the (A + |z|)^k bound for a single f integrable against e^(σx), which the Lean states for bounded families with A = 2; the bound |f̂(z)| ≤ ∫ e^((Re z)x)|f(x)| dx, for which the Lean has only the norm of the kernel (P1/Laplace.lean, laplace_kernel_norm); the polynomial form a^n P_n(tanh(ax))/cosh(ax) with its recursion, where the Lean (P1/DecayExp.lean, sech_iterated) states only that the n-th derivative is 1/cosh(ax) times a smooth function of tanh(ax); the conjugation identity with no convergence hypothesis; and (f).

### 1.2 Logarithmically sparse multiplicities

Let m be a multiplicity function (OAI26AHPI, Definition 6.2 and (6.1), p. 22, treat a discrete symmetric set of nodes with positive multiplicities).

(a) Definitions. m is *logarithmically sparse with constant D* if D > 0 and Σ_(y∈s) m(y) ≤ D log W(u) for every real u and every finite s ⊆ [u, u + 1]. m has *gap δ from zero* if δ > 0 and |y| ≥ δ for every node y ≠ 0.

(b) Let m be logarithmically sparse with constant D.

- Every multiplicity function m′ ≤ m is logarithmically sparse with constant D; since log W > 0, m is logarithmically sparse with every constant D′ ≥ D (a general fact stated in place).
- Every bounded interval contains finitely many nodes: an instance of the finiteness of the atoms of mass at least 1 of a measure that is finite on the interval (`MeasureTheory.Measure.finite_const_le_meas_of_disjoint_iUnion`, for μ = Σ_y m(y) δ_y). Hence the nodes are countable and m has some gap from zero.
- General statement: the weighted amalgam convolution estimate. Let μ be a positive measure on ℝ^d, Q = [0, 1)^d, C, D ≥ 0 and v, w ≥ 0 functions on ℝ^d with μ(x + Q) ≤ D v(x) and v(x + u) ≤ C v(x) w(u) for all x and u. Then ∫ |K(t − y)| dμ(y) ≤ C D v(t) Σ_(n∈ℤ^d) w(n) sup_(r∈n+Q) |K(−r)| for every measurable complex-valued K on ℝ^d and every t, in [0, ∞] with 0·∞ = 0.
- Put κ = 16 Σ_(n∈ℤ) log W(n)/W(n)², a convergent series of positive terms, so 0 < κ < ∞. The instance d = 1, μ = Σ_y m(y) δ_y, v = w = log W, C = 4 and K = W^(−2) gives Σ_(y∈s) m(y)/W(t − y)² ≤ κ D log W(t) for every real t and every finite s ⊂ ℝ; so Σ_y m(y)/W(t − y)² converges, with the same bound.

Route. W(s + t) ≤ W(s) W(t) and log W ≥ log 2 ≥ 1/2, and α + β ≤ 4αβ for α, β ≥ 1/2, give log W(s + t) ≤ 4 log W(s) log W(t). Σ_(n∈ℤ) W(n)^(−p) converges for p > 1 by comparison with |n|^(−p) (`Real.summable_abs_int_rpow`); p = 3/2 and log W ≤ 2√W give the convergence of κ. The estimate: split ℝ^d into the tiles t + n + Q (n ∈ ℤ^d), bound |K(t − y)| on a tile by sup_(r∈n+Q)|K(−r)| and μ(t + n + Q) by C D v(t) w(n), and sum. The instance: μ(x + [0, 1)) ≤ D log W(x) is the definition, and sup_(r∈[n,n+1)) W(r)^(−2) ≤ 4/W(n)² because W(s) ≤ 2W(r) when |s − r| ≤ 2. Finiteness: a bounded interval is covered by finitely many intervals [u, u + 1], each of μ-mass at most D log W(u), so μ is finite on it, and the cited theorem applies with ε = 1 to the singletons of its nodes. Gap: δ = 1 if no nonzero node lies in [−1, 1], and otherwise the least |y| over the finitely many nonzero nodes there.

*Needs:* Mathlib `Real.summable_abs_int_rpow`, `MeasureTheory.Measure.finite_const_le_meas_of_disjoint_iUnion`.

**Checks.**

- The indicator of ℤ is logarithmically sparse with constant 2/log 2 ≈ 2.885 (each [u, u + 1] contains at most two integers and log W(u) ≥ log 2) and has gap 1 from zero. At t = 0 its kernel sum is 1/4 + 2(π²/6 − 5/4) ≈ 1.0399, below the bound κ·(2/log 2)·log 2 = 2κ ≈ 54.46, where κ = 16(log 2/4 + 2(−ζ′(2) − log 2/4)) ≈ 27.23 with −ζ′(2) = Σ_(k≥1) log k/k² ≈ 0.93755.
- The indicator of {1/n : n ≥ 1} is logarithmically sparse with no constant, since [0, 1] holds infinitely many nodes; so the count over finite sets already forces local finiteness.
- m = 0 is logarithmically sparse with every D > 0 and has every gap δ > 0; a node at y = 0 is allowed and plays no role in the gap.

Status: definitions; T1. The weighted amalgam convolution estimate is a general statement; its instance carries T1. Locator: OAI26AHPI, Definition 6.2 and (6.1), p. 22; OAI26AHPIlib, P1/Sparse.lean (LogSparse, ZeroGap, W and its lemmas, mono, kernelC, sum_kernel, summable_kernel, tsum_kernel, countable, finite, exists_zeroGap); proved in the collection's Lean development, except the amalgam estimate in general, the monotonicity in D, and the derivation of finiteness from the measure theorem (the Lean derives the countability and finiteness of the nodes from the convergence of the kernel sum, whose terms at nodes with |t − y| ≤ r are at least W(r)^(−2)).

### 1.3 The interior corkscrew condition at a point on large scales

(a) Definition. For E ⊆ ℝ and real T and C, E *satisfies the interior corkscrew condition at T on large scales with constant C* if for every L ≥ 1 there is u with |u − T| ≤ C L and [u − L/2, u + L/2] ⊆ E (OAI26AHPI, Definition 6.3 and (6.2), p. 22, where E is closed and C ≥ 1). Prove that for C ≥ 0 this holds exactly when, for every R ≥ C + 1/2, the set E ∩ [T − R, T + R] contains a closed interval of radius R/(2C + 1).

(b) [T, ∞), (−∞, T] and ℝ satisfy it at T with constant 1. It passes to larger sets and to larger constants. If E satisfies it at T with constant C, then {x : x + t ∈ E} satisfies it at T − t with constant C.

(c) Banks. Fix T and an integer n ≥ 1. For an integer 0 ≤ i < n and a side (left or right), the bank of (T, i, side) is the set of x with x ≤ T − 1 (left side) or x ≥ T + 1 (right side), |x| ≥ |T|/2 + 1, and 16^μ ≤ |x − T| ≤ 2·16^μ for some natural number μ ≡ i mod n. Prove: points of banks with different i, on any sides, are at distance at least 1; and every bank satisfies the interior corkscrew condition at T with constant 2·16^(3n).

(d) General form. Let X be a pseudometric space, E ⊆ X, T ∈ X and C real. E satisfies the interior corkscrew condition at T on large scales with constant C if for every L ≥ 1 there is u ∈ X with dist(u, T) ≤ C L and the closed ball of radius L/2 about u contained in E. Prove: it passes to larger sets and larger constants; for C ≥ 0 it implies that for every R ≥ C + 1/2 the set E ∩ closedBall(T, R) contains a closed ball of radius R/(2C + 1); in a real seminormed space the converse holds as well, so that the two conditions are equivalent; in a seminormed additive commutative group, if E satisfies it at T with constant C, then {x : x + t ∈ E} satisfies it at T − t with constant C. On ℝ, where closed balls are closed intervals (`Real.closedBall_eq_Icc`), these are the statements of (a) and (b) other than the half-lines.

Route. (a): pass between L ≥ 1 and R = (2C + 1)L/2, using C L + L/2 = R; [u − L/2, u + L/2] ⊆ [T − R, T + R] exactly when |u − T| ≤ R − L/2 = C L. (b): take u = T ± L/2; keep u for larger sets or constants; use u − t for the shift. (c): for μ < μ′ the distances to T differ by at least 16^(μ′) − 2·16^μ ≥ 14. Given L ≥ 1, take μ ≡ i mod n with L ≤ 16^μ ≤ 16^(2n) L, replaced by μ + n if |T| < 6·16^μ; then u = T ± (3/2)·16^μ (the sign of the side) has |u − T| ≤ 2·16^(3n) L; |x − u| ≤ L/2 puts x on that side with |x − T| in [16^μ, 2·16^μ], and the triangle inequality gives |x| ≥ |T|/2 + 1 in both cases. (d): the triangle inequality for the forward direction; for the converse, a closed ball of radius r about u inside the closed ball of radius R about T, in a real seminormed space, contains the point u + r(u − T)/‖u − T‖ when ‖u − T‖ > 0, so ‖u − T‖ + r ≤ R. In a pseudometric space with few points the inclusion of balls does not control the distance of their centres (in ℤ, the closed ball of radius 0.95 about 1 lies in that of radius 1.9 about 0, while 1 > 1.9 − 0.95), which is why the converse is stated for seminormed spaces.

*Needs:* Mathlib `Real.closedBall_eq_Icc`.

**Checks.**

- The set E = ⋃_(μ≥0) [4^μ, 2·4^μ] of OAI26AHPI (p. 22) satisfies the condition at T = 0 with constant 9/2, and with no smaller constant: for L ≥ 1 the smallest 4^μ ≥ L has 4^μ < 4L (or L = 1), and u = 4^μ + L/2 works; for L slightly above 4^(μ−1) the nearest admissible centre is 4^μ + L/2 ≈ 4.5 L. The manuscript's constant 5 is admissible by (b).
- No set satisfies the condition with C < 0, since |u − T| ≤ C L < 0 is impossible. The hypothesis C ≥ 0 of the equivalence in (a) is needed: for C = −1/2 the radius R/(2C + 1) is R/0 = 0 under the conventions, and the ball form holds for E = {T} although the condition fails.
- A bounded set satisfies the condition with no constant (L larger than its diameter), and ℝ satisfies it with constant 0 (u = T).
- For n = 1 and T = 0 the right bank is ⋃_(μ≥0) [16^μ, 2·16^μ], the set of the first Check with 16 in place of 4; its best constant is 33/2, well below 2·16³ = 8192.

Status: definitions; T1. Locator: OAI26AHPI, Definition 6.3 and (6.2), p. 22; OAI26AHPIlib, P1/Room.lean (Room; Ici, Iic, mono, univ, shift for (b); bank, bank_near, bank_sep, bankConst, room_bank for (c)); proved in the collection's Lean development, except the equivalence in (a), an elementary deduction proved in the route, and (d).

### 1.4 Matching of transform derivatives

Let f, g be real families on labels J and m a multiplicity function; transforms and their derivatives are those of the families read as complex.

(a) Definition. f *matches g along m* if for every real y and every k < m(y): f̂_j^(k)(iy) = ĝ_j^(k)(iy) for all j when y ≠ 0; and f̂_i^(k)(iy) − f̂_j^(k)(iy) = ĝ_i^(k)(iy) − ĝ_j^(k)(iy) for all i and j.

(b) Rules. Matching along m is reflexive, symmetric and transitive, and passes to real multiples: if f matches g then r f matches r g for real r, with no convergence hypothesis. For a > 0 and families bounded in 𝓔_a it passes to sums (f + g matches f′ + g′ if f matches f′ and g matches g′), to finite sums, to translates (τ_t f matches τ_t g) and to limits (if u_i → f and w_i → g in 𝓔_a along a nontrivial filter and u_i matches w_i for every i, then f matches g).

(c) Offsets. Let a > 0, let f, g be bounded in 𝓔_a, and let f match g along m. Then there are real numbers c_0, c_1, … such that for every real y, every k < m(y) and every j, the k-th derivative of f̂_j − ĝ_j at iy is c_k if y = 0 and 0 if y ≠ 0.

(d) Sums over clusters. Let a > 0, b > 0, m even, and f a real family bounded in 𝓔_a. Let (p_i)_(i∈I) be real and (v_i)_(i∈I) complex families on J, each of the two normally summable in 𝓔_b, with p_i matching the real part Re v_i along m for every i. Suppose that for every y and every k < m(y) some i satisfies, for all j, v̂_(i,j)^(k)(iy) = f̂_j^(k)(iy) and v̂_(l,j)^(k)(iy) = 0 for every l ≠ i. Then Σ_i p_i matches f along m.

(e) General form of (b) and (c), with no decay. Let f, g be any real families on J and m any multiplicity function, with f matching g along m. Then there are real numbers c_k such that, for every real y, every k < m(y) and every j, f̂_j^(k)(iy) − ĝ_j^(k)(iy) is c_k if y = 0 and 0 if y ≠ 0. For real families whose transforms converge absolutely near every node iy, matching passes to sums and to translates. Statement (c) follows, since for families bounded in 𝓔_a with a > 0 the transforms are holomorphic on |Re z| < a, where the derivative of a difference is the difference of the derivatives (`iteratedDeriv_sub`), and so do the sum and translate rules of (b).

Route. (b): reflexivity, symmetry and transitivity are read off (a). Real multiples: a constant passes through the integral and through every derivative with no convergence hypothesis (1.1(d), `iteratedDeriv_const_mul_field`). Sums: the linearity of derivatives of transforms (1.1(d)), and induction for finite sums; translates: the shift formula of 1.1(d) for orders at most n < m(y), in which the differences at labels i, j combine with the same coefficients; limits: continuity of f ↦ f̂_j^(k)(iy) in 𝓔_a (1.1(e)). (e): for a real family, f̂_j(conj z) = conj f̂_j(z) for every z with no integrability hypothesis (`integral_conj`, or 1.1(d)), so f̂_j equals z ↦ conj(f̂_j(conj z)), and `deriv_conj_conj` at each iteration gives f̂_j^(k)(conj z) = conj f̂_j^(k)(z) for all z and k; hence f̂_j^(k)(0) is real. Put c_k = f̂_j^(k)(0) − ĝ_j^(k)(0) at a fixed label j (c_k = 0 if J is empty); it does not depend on j by the difference clause of (a), and the value 0 off y = 0 is the equality clause. The sum and translate rules use only the linearity and shift formulas of 1.1(d), which need absolute convergence near iy. (c) from (e) as stated there. (d): let V = Σ_i v_i; Σ_i p_i matches Re V by (b) and 1.1(e) (finite partial sums and the limit); termwise differentiation of normally summable sums (1.1(e)) gives V̂_j^(k)(±iy) = f̂_j^(k)(±iy) for k < m(y) = m(−y); the real part of V has transform derivatives at iy equal to half the sum of those of V at iy and the conjugates of those at −iy (1.1(d)), so Re V matches f; conclude by transitivity.

*Needs:* §1.1; Mathlib `integral_conj`, `deriv_conj_conj`, `iteratedDeriv_sub`, `iteratedDeriv_const_mul_field`.

**Checks.**

- Let J = {1, 2}, m the indicator of {0}, ψ = 1/cosh and 0 the zero family. The family (ψ, ψ) matches (0, 0), with offset c_0 = ψ̂(0) = π; the family (ψ, 0) does not, since its label difference at 0 is π ≠ 0. A definition with equality at the node zero would reject the first; this is the freedom of a common offset.
- The offsets are real, not merely equal across labels: for a real family, f̂^(k)(0) = ∫ x^k f(x) dx is real whenever f is bounded in some 𝓔_a with a > 0; for f = 1/cosh, f̂″(0) = π³/4.
- The symmetry behind (e) needs no holomorphy: for f = 1/(1 + x²), which lies in 𝓔_0 and in no 𝓔_a with a > 0, the integrand e^(zx) f(x) is integrable only on Re z = 0, so f̂(z) = π e^(−|Im z|) on the imaginary axis and f̂(z) = 0 off it under the conventions. Then f̂(conj z) = conj f̂(z) at every z, f̂ is holomorphic at no point of the imaginary axis (it is discontinuous there), f̂^(k)(0) = 0 for k ≥ 1 and f̂(0) = π is real: (e) applies to f, while (c) does not.

Status: definition; T1. Locator: OAI26AHPIlib, I/Match.lean (jet, SameJet, JetMatch for (a); jet_realPart, jet_conj, jet_add, jet_smul, jet_shift and the lemmas refl, symm, trans, add, smul, shift, sum, limit for (b); jets for (c); clusters for (d)); proved in the collection's Lean development, except (e).

### Examples

- For a > 0, the family (x ↦ 1/cosh(a(x − t)))_(t∈[−1,1]), labelled by t, is bounded in 𝓔_a with ‖·‖_(a,0) ≤ 2e^a (translation factor of 1.1(b)), and its transforms are z ↦ (π/a) e^(tz)/cos(πz/(2a)) on |Re z| < a.
- The left banks of 1.3(c) for n = 2 and T = 100 are, for i = 0, [98, 99] ∪ [−412, −156] ∪ [−130972, −65436] ∪ … (μ = 0, 2, 4, …), and, for i = 1, [68, 84] ∪ [−8092, −3996] ∪ … (μ = 1, 3, …); the gap between [68, 84] and [98, 99] is 14 = 16 − 2, the least distance the route of 1.3(c) allows.

### Dependencies

1.1 uses ProbabilisticAndMetricNumberTheoryPartII §2.5, MellinTransformOnWeightedSpaces §1.2 and AutomorphicSpectralTheory §0.12. 1.2 and 1.3 need nothing beyond Mathlib. 1.4 uses §1.1.

## Layer 2: Smooth majorants

This layer constructs a smooth function above a given locally bounded one, with its supremum and every derivative controlled by the supremum of the given function on a slightly larger ball, and specialises it to families bounded by an exponential weight.

### 2.5 Smooth majorization by mollification of a local supremum

(a) General statement. Let f be a locally bounded real function on ℝ^d (d ≥ 1) and s > 0. Let S_s f(x) = sup{f(y) : |y − x| < s}, the flat dilation of f by the open ball of radius s. Its strict superlevel sets are open, being those of f plus the open ball (`IsOpen.mul_left`, additive form), so S_s f is lower semicontinuous and locally bounded. Let ρ be smooth, nonnegative, of unit mass and supported in the closed ball of radius s. Then h = ρ ∗ S_s f is smooth, f(x) ≤ h(x) ≤ sup{f(y) : |y − x| < 2s}, and |D^α h(x)| ≤ ‖D^α ρ‖₁ sup{|f(y)| : |y − x| < 2s} for every multi-index α.

(b) Instance. Let f : ℝ → ℝ be any function and r real. Let ψ be `ContDiffBump.normed` at 0 with radii 1/8 and 1/4 for Lebesgue measure, S(t) = sup{f(rs) : |s − t| < 1/4}, and h(x) = (ψ ∗ S)(r⁻¹x); these formulas are read with the total conventions. From here on f is bounded; then h is smooth. The substitution u = rt shows that for r > 0 this is (a) with s = r/4 and ρ(u) = r⁻¹ψ(u/r). Hence, for r > 0:

- f ≤ h, and h(x) ≤ N if f ≤ N on (x − r, x + r);
- if |f| ≤ N on (x − r, x + r), then |h^(n)(x)| ≤ c_k r^(−n) N for n ≤ k, where c_k = Σ_(n≤k) ∫ |ψ^(n)|;
- h(x) ≠ 0 forces f ≠ 0 somewhere in (x − r, x + r).

For a family f of such functions with r > 0, a ≥ 0, N ≥ 0 and e^(a|x|)|f_j(x)| ≤ N for all j and x, the family h of the majorants h_j is bounded in 𝓔_a with ‖h‖_(a,k) ≤ c_k max(1, 1/r)^k e^(ar) N.

(c) General form of (a). Let E be a finite-dimensional real normed space with an additive Haar measure μ, f : E → ℝ locally bounded, s > 0, S_s f(x) the supremum of f over the open ball of radius s about x, and ρ : E → ℝ smooth, nonnegative, with ∫ ρ dμ = 1 and support in the closed ball of radius s. Then h(x) = ∫ ρ(x − y) S_s f(y) dμ(y) is smooth; f(x) ≤ h(x) ≤ the supremum of f over the open ball of radius 2s about x; the n-th derivative of h is the convolution of the n-th derivative of ρ with S_s f; and for every n and all vectors v_1, …, v_n, |D^n h(x)(v_1, …, v_n)| ≤ (∫ |D^n ρ(z)(v_1, …, v_n)| dμ(z)) times the supremum of |f| over the open ball of radius 2s about x, so that ‖D^n h(x)‖ ≤ (∫ ‖D^n ρ‖ dμ) times the same supremum. Statement (a) is the case of ℝ^d with the Euclidean norm and Lebesgue measure, with v_1, …, v_n coordinate vectors.

Route. (c), hence (a): the superlevel sets of S_s f are those of f plus the open ball, so S_s f is lower semicontinuous, hence Borel (`LowerSemicontinuous.measurable`), and locally bounded, hence locally integrable; `HasCompactSupport.contDiff_convolution_left` gives smoothness and `HasCompactSupport.iteratedFDeriv_convolution_left` the convolution formula for D^n h (for d = 1 one differentiation step is `HasCompactSupport.hasDerivAt_convolution_left`). Where ρ(x − y) > 0, and off the sphere |x − y| = s, which is null (`MeasureTheory.Measure.addHaar_sphere`), one has |x − y| < s, so S_s f(y) ≥ f(x), while S_s f(y) involves only values of f within 2s of x; unit mass gives the two bounds on h. For the derivatives, D^n ρ(x − y) ≠ 0 forces |x − y| ≤ s (`tsupport_iteratedFDeriv_subset`), and off the same null sphere |S_s f(y)| ≤ sup{|f(z)| : |z − x| < 2s}. (b): for every real r, (a) with s = 1/4 and ρ = ψ (`ContDiffBump.integral_normed`, `ContDiffBump.support_normed_eq`), applied to t ↦ f(rt), makes h smooth; for r > 0 rescale, ∫ |ρ^(n)| = r^(−n) ∫ |ψ^(n)|. Support: if f = 0 on (x − r, x + r), the derivative bound with n = 0 and N = 0 gives h(x) = 0. Weighted case: a ≥ 0 gives |f_j| ≤ N everywhere, and on (x − r, x + r) the local bound is N e^(ar − a|x|); then r^(−n) ≤ max(1, 1/r)^k for n ≤ k.

*Needs:* §1.1; Mathlib `ContDiffBump.normed`, `ContDiffBump.integral_normed`, `ContDiffBump.support_normed_eq`, `IsOpen.mul_left`, `LowerSemicontinuous.measurable`, `HasCompactSupport.contDiff_convolution_left`, `HasCompactSupport.hasDerivAt_convolution_left`, `MeasureTheory.Measure.addHaar_sphere`, `tsupport_iteratedFDeriv_subset`; Tau Ceti `HasCompactSupport.iteratedFDeriv_convolution_left`.

**Checks.**

- Let d = 1, f the indicator of {0}, and ρ supported in [−s, s] and positive on (−s, s). Then S_s f is the indicator of (−s, s) and h(x) = ∫ ρ(x − y) 1_(|y|<s) dy, so h(0) = 1 = f(0), h(x) > 0 for |x| < 2s and h(x) = 0 for |x| ≥ 2s. The bound by the supremum over the ball of radius 2s cannot be improved to radius s: at x = 3s/2, h(x) > 0 while f vanishes on (x − s, x + s).
- The weighted instance for one label f = e^(−a|x|) with a ≥ 0 and N = 1: c_0 = ∫ ψ = 1, so ‖h‖_(a,0) ≤ e^(ar); directly, h(x) ≤ sup over |y − x| < r/2 of e^(−a|y|) ≤ e^(−a|x| + ar/2).
- A continuous f gives h ≥ f but in general h ≠ f: for f = 1 (constant) h = 1, while for f(x) = x, S_s f(x) = x + s and h(x) = x + s for ρ even, so the majorant lies strictly above f.

Status: general statement ((a)); definition and T1 ((b)). Locator: OAI26AHPIlib, P1/InterpolationUpper.lean (the unit-scale construction of (b) from φ to rescale_bd, a bounded one-dimensional case of (a) with s = 1/4 and ρ = ψ, with its upper and derivative bounds taken over |y − x| < 1; smoothHull, hullCost, contDiff_smoothHull, le_smoothHull, smoothHull_le, smoothHull_iteratedDeriv_le, smoothHull_support, decay_smoothHull for the statements of (b)); proved in the collection's Lean development for (b), except its identification with (a); (a) and (c) have no declaration in the collection.

### Examples

- For f the indicator of [0, 1] and r = 1, S is the indicator of (−1/4, 5/4), so the majorant h of 2.5(b) equals 1 on [0, 1], vanishes outside (−1/2, 3/2), and its derivatives of order n ≤ k are bounded by c_k.

### Dependencies

2.5 uses §1.1 (the spaces 𝓔_a, for the weighted instance), Mathlib and Tau Ceti.

## Layer 3: The strip of absolute convergence

This layer identifies the open strip of absolute convergence of 1.1(a) with the interior of an exponential-moment interval, which gives its shape.

### 3.6 The strip of absolute convergence through exponential moments

The letters (a)–(c) of this section name statements of Layer 1: the rescaled smooth transitions and interval cutoffs of 1.1(c), defined for all real parameters; the derivative rule ‖f′‖_(a,k) ≤ ‖f‖_(a,k+1) of 1.1(b), the rule p_(w,k)(g^(l)) ≤ p_(w,k+l)(g) with l = 1; and the complex reading of real families of 1.1(b), the continuous-linear-map rule for the inclusion ℝ → ℂ of norm 1.

(d) For f : ℝ → ℂ and z ∈ ℂ, z lies in the open strip of absolute convergence of f̂ (1.1(a)) exactly when f is almost everywhere strongly measurable and Re z lies in the interior of `ProbabilityTheory.integrableExpSet` for the identity of ℝ and the measure with density ‖f‖ with respect to Lebesgue measure. That set is an interval (`ProbabilityTheory.convex_integrableExpSet`), so the strip is {z : Re z ∈ I} for an open interval I, possibly empty. This is the hypothesis under which 1.1(a) reads f̂ as an absolutely convergent integral near z.

Route. One integrable e^(wx) f(x) makes f almost everywhere strongly measurable, as f is its product with the continuous e^(−wx). For such f, x ↦ e^(wx) f(x) is integrable exactly when e^((Re w)x) is integrable for the density ‖f‖, as |e^(wx)| = e^((Re w)x); and neighbourhoods of z and of Re z correspond under taking real parts.

*Needs:* §1.1; Mathlib `ProbabilityTheory.integrableExpSet`, `ProbabilityTheory.convex_integrableExpSet`.

**Checks.**

- For f = 1/cosh the exponential-moment interval is (−1, 1), so the strip is |Re z| < 1, where f̂(z) = π/cos(πz/2) has its poles at z = ±1.
- For f = 1/(1 + x²) the interval is {0}, with empty interior, so the strip is empty although the integrand is integrable on the whole line Re z = 0: the strip is open, and absolute convergence at a point does not put the point in it.

Status: definitions; T1. Locator: OAI26AHPIlib, P1/Laplace.lean (LaplaceAt); the characterisation follows from the definition and has no declaration of its own. The letters (a)–(c) correspond to CommonStep.lean (trStep, trPlateau), P1/DecayBasic.lean (deriv, norm_deriv) and P1/DecayExp.lean (ofReal, norm_ofReal).

### Examples

- For f = e^(x)/cosh(2x) the exponential-moment interval is (−3, 1) and the strip is −3 < Re z < 1, not symmetric about the imaginary axis.

### Dependencies

3.6 uses §1.1 (the definition of the strip) and Mathlib.

## Downstream consumers

- **PositiveHermiteInterpolationPartII** states and proves positive Hermite interpolation. It uses 1.1 (the seminorms p_(w,k) and ‖·‖_(a,k), translates, the transform bounds, Fourier inversion on the imaginary axis, the plateau cutoffs and normal summability), 1.2(b) (finiteness of nodes and the kernel bound), 1.3(b) (translation of the corkscrew condition) and 1.4(b)–(d) (the rules of matching, offsets and sums over clusters).
- The parts of the same family that use this one include ContactAndRecoveryOnCharts, WidthsOfTwistsAndNumericalRiemannRochPartIII, WidthsOfTwistsAndNumericalRiemannRochPartIV, DisplacementAndTestsForFramesAndSharpPairsPartII, SwitchesAndEquationsPreservingIntersectionLengthsPartIII, SectionTestsAndAssemblyOfRigidOperatorPresentationsPartVI, SystemsOfRelationsAndRecoveryFromShortEdgesPartIII and DepthCutoffsAndFaceCohomologyPartIII; the majorants of 2.5 and the strip of 3.6 are there for them.

## Scope and ownership

This roadmap owns, above: the spaces 𝓔_a(V) and 𝓔_a(J; V) of smooth maps and families with exponential weight, their seminorms, the weighted suprema p_(w,k) and their rules, their Fréchet structure and normal summability in them; rescaled smooth transitions, plateaus with independent widths and the cutoffs χ_T with their tail bounds; the rules of the bilateral transform at the level of single functions and of families bounded in 𝓔_a, beyond the two-sided transform itself; the open strip of absolute convergence and its description through exponential moments; logarithmically sparse multiplicities, gaps from zero, the weighted amalgam convolution estimate and its kernel bound; the interior corkscrew condition at a point on large scales, in a pseudometric space and on ℝ, with its banks; matching of transform derivatives along a multiplicity function, with its rules, offsets and sums over clusters; and smooth majorants by mollification of a local supremum.

It leaves to named roadmaps:

- the two-sided transform as `TauCeti.HasLaplace` with Lebesgue measure, its splitting and zero extension, holomorphy on strips, the Mellin adapter and translation: stated by ProbabilisticAndMetricNumberTheoryPartII §2.5;
- the logarithm rule for derivatives of Mellin transforms on X_(a,b): stated by MellinTransformOnWeightedSpaces §1.2;
- unordered sums of absolutely seminorm-summable families in quasi-complete locally convex spaces: stated by AutomorphicSpectralTheory §0.12;
- the positive Hermite interpolation theorem (OAI26AHPI, Theorem 6.4) and everything it needs beyond the sections above (the Blaschke product of the nodes, contours, cluster transforms, inversion on a strip, positive majorants with prescribed transform zeros, packets and the iteration): PositiveHermiteInterpolationPartII.

The application of positive Hermite interpolation to the zeros of Artin L-functions (OAI26AHPI, Corollary 6.5) is not treated here. Already in the library: Fourier inversion and the Riemann–Lebesgue lemma (Mathlib), and the algebra of `TauCeti.HasLaplace` (Tau Ceti), which 1.1(d) cites. For comparison only: pointwise inversion of two-sided transforms at Dini points is AnalyticNumberTheoryPartIII §7.3, whereas 1.1(d) inverts an integrable transform at a point of continuity; the unweighted amalgam norm Σ_k sup_(Q+k)|u| is TimeFrequencyAnalysis §5.5, the case v = w = 1 of the right side of the estimate of 1.2(b); and the corkscrew lemmas of Tau Ceti (`TauCeti.exists_ball_subset_inter_ball_of_mem_closure`, `Set.IsLipschitzDomain.exists_ball_subset_inter_ball`) are small-scale conditions at frontier points, another notion than 1.3.

## Exact supplier contracts

### From Mathlib

- Smooth transitions, bumps and convolution: `Real.smoothTransition`; `ContDiffBump.normed`, `ContDiffBump.integral_normed` (unit mass), `ContDiffBump.support_normed_eq` (support the open ball of the outer radius); `HasCompactSupport.contDiff_convolution_left`, `HasCompactSupport.hasDerivAt_convolution_left` (a compactly supported smooth factor and a locally integrable one).
- Derivatives: `iteratedDeriv`, `iteratedDeriv_comp_const_mul`, `iteratedDeriv_sub` (at a point where both functions are smooth enough), `iteratedDeriv_const_mul_field` (no differentiability hypothesis), `deriv_conj_conj` (an identity of functions with no hypothesis), `ContinuousLinearMap.norm_iteratedFDeriv_le_of_bilinear`, `norm_iteratedFDeriv_mul_le`, `tsupport_iteratedFDeriv_subset`, `hasDerivAt_of_tendstoLocallyUniformlyOn`, `contDiff_tsum`, `iteratedFDeriv_tsum_apply` (global summable bounds on the derivatives).
- Integration: `MeasureTheory.eLpNorm_smul_le_mul_eLpNorm`, `MeasureTheory.norm_integral_le_integral_norm` (any function), `MeasureTheory.integral_sub_right_eq_self` and `MeasureTheory.integral_neg_eq_self` (any function, invariant measure), `integral_conj` (any function), `MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`, `MeasureTheory.Measure.finite_const_le_meas_of_disjoint_iUnion`, `MeasureTheory.Measure.addHaar_sphere`, `LowerSemicontinuous.measurable`, `Complex.norm_exp`.
- Seminorms and topology: `WithSeminorms.isVonNBounded_iff_seminorm_bounded`, `WithSeminorms.tendsto_nhds`, `WithSeminorms.toLocallyConvexSpace`, `WithSeminorms.firstCountableTopology` (a countable family), `UniformSpace.metrizableSpace`.
- Fourier analysis on ℝ: `Real.zero_at_infty_fourier` (any function), `MeasureTheory.Integrable.fourierInv_fourier_eq` (f and its Fourier transform integrable, continuity at the point).
- Series and moments: `Real.summable_abs_int_rpow`, `ProbabilityTheory.integrableExpSet`, `ProbabilityTheory.convex_integrableExpSet`.
- Metric and topology: `Real.closedBall_eq_Icc`, `IsOpen.mul_left` (used in its additive form).

### From Tau Ceti

- `TauCeti.HasLaplace` (integrability of t ↦ e^(−st) f(t) for a given measure, with value z); `TauCeti.integral_laplace_conj` (no integrability hypothesis) and `TauCeti.hasLaplace_cexp_mul_smul_iff`.
- `Seminorm.weightedSup` with `Seminorm.weightedSup_apply` (the supremum of ‖L_i a‖/w_i when every element satisfies some estimate), the seminorm ‖·‖_(a,k) of 1.1(a).
- `TauCeti.analyticOnNhd_integral_of_dominated` and `TauCeti.hasDerivAt_integral_of_dominated_of_differentiableOn` (holomorphic integrands with a local integrable majorant).
- `Real.smoothTransition.iteratedDeriv_eq_zero_of_notMem_Ioo`, `Real.smoothTransition.exists_forall_norm_iteratedDeriv_le`, `Real.smoothTransition.one_sub`.
- `HasCompactSupport.iteratedFDeriv_convolution_left` (the n-th derivative of a convolution with a compactly supported smooth factor, the other factor locally integrable, for a left- and negation-invariant measure).
- For comparison: `TauCeti.exists_contDiff_plateau` (equal widths) and `HasCompactSupport.norm_iteratedFDeriv_convolution_left_le` (globally bounded functions).

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII

- §2.5, Two-sided Laplace and Mellin adapters: the two-sided transform as `TauCeti.HasLaplace f s z volume`; holomorphy on a < Re s < b when f is almost everywhere strongly measurable and t ↦ sup_(σ∈[c,d]) e^(−σt)‖f(t)‖ is integrable for every compact [c, d] ⊂ (a, b); the Mellin adapter g(u) = f(log u), under which `TauCeti.HasLaplace f s z volume` holds exactly when g is Mellin convergent at −s with value z; translation, t ↦ f(t − c) having transform e^(−sc) z. Here f̂(z) is the transform at s = −z, so translation reads e^(cz) f̂(z), and the strip of absolute convergence of 1.1(a) satisfies the integrability hypothesis of the holomorphy bullet on every compact sub-interval of real parts.

### From TauCetiRoadmap.MellinTransformOnWeightedSpaces

- §1.2, Holomorphy, the logarithm rule and decay on vertical lines: for f in X_(a,b), the Mellin transform is holomorphic on a < Re s < b and its r-th derivative is the Mellin transform of (log x)^r f. Through the Mellin adapter with u = e^x, f̂ is the Mellin transform of x ↦ f(log x) at z, and the rule gives f̂^(k)(z) = ∫ x^k e^(zx) f(x) dx on the strip of absolute convergence.

### From TauCetiRoadmap.AutomorphicSpectralTheory

- §0.12, Quasi-complete vector integration and summation: in a quasi-complete Hausdorff locally convex space, absolutely seminorm-summable families admit unordered sums, and continuous linear maps commute with them. Applied in 1.1(e) to 𝓔_a(J; V), which is complete by 1.1(f).

## References

- [OAI26AHPI] OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release preprint, December 25, 2026 edition (authors' repository openai/math, commit a2bbc6f; machine-written, not refereed). Section 6.1, p. 22: Definition 6.1 (exponential decay), Definition 6.2 (Hermite data) with (6.1), Definition 6.3 (room at a point) with (6.2); Theorem 6.4 and Corollary 6.5, p. 23, are named in the scope only.
- [OAI26AHPIlib] OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit a2bbc6f, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD (Lean 4 over Mathlib; machine-written, unrefereed): P1/Decay.lean, P1/DecayBasic.lean, P1/DecayExp.lean, P1/Laplace.lean, P1/Inversion.lean, P1/Window.lean, P1/Continuous.lean, CommonStep.lean, P1/Interpolation/Match.lean, P1/Sparse.lean, P1/Room.lean, P1/InterpolationUpper.lean. Cited by file and declaration name.
