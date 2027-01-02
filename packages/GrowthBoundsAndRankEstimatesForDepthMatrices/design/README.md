# Roadmap: growth bounds and rank estimates for depth matrices

**Summary.** The end goal this roadmap serves is the theorem, stated in the source collection conditionally on inputs it names, that for every abelian variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient there is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It is reached through the three later parts of this roadmap, GrowthBoundsAndRankEstimatesForDepthMatricesPartII, GrowthBoundsAndRankEstimatesForDepthMatricesPartIII and GrowthBoundsAndRankEstimatesForDepthMatricesPartIV, which bound products of propagators, derive rank bounds for depth matrices and rebuild decaying rows, and which take their uniform bounds from this first part.

This part is general mathematics. Its basic objects are families of real numbers indexed by an arbitrary set I, together with a real parameter u on I. An *allowance* is a nonnegative nondecreasing function P with P(x) ≤ (2 + x)ⁿ for x ≥ 0, and with ℓ(x) = log(1 + |x|) a family f is *polynomially bounded* in u if |f| ≤ P(|u|) for one allowance P, and of *moderate size* if ℓ(f) ≤ P(|u|). Every bound is uniform over I, never eventual. On these words the roadmap builds scaled and fibrewise bounds, requirements tested by countably many conditions, marked families of morphisms in a preadditive category (tame systems), gradings of families of sets by degrees, and stretched exponential decay. A second layer collects general tools that the later parts use beside these bounds.

Among its headline theorems:

- *The selector.* For countably many real scores R_n on a set α and a countably tested requirement G on pairs (a, b) with b ∈ β(a), there is one pointwise choice sel(a) ∈ β(a) such that G holds for (x_i, sel(x_i)) at parameter u whenever every R_n∘x is polynomially bounded in u, every β(x_i) is nonempty, and G is solvable along every sequence on which the scores are linearly bounded.
- *Transfer to roots.* If q ≥ 0 is submultiplicative on a commutative monoid with q(1) = 1, f : ℝ² → ℝ is continuous, monotone on nonnegative arguments and homogeneous of degree one, and q(zw) ≤ f(q(xw), q(yw)) for every monomial w in x, y, z, then ρ(z) ≤ f(ρ(x), ρ(y)) for the spectral radius ρ(x) = inf over n ≥ 1 of q(xⁿ)^(1/n).
- *Continuity on a moment ball.* On a metric space with its Borel sets and a continuous nonnegative g, integration of a continuous f with |f| ≤ C_ε + εg for every ε > 0 is weakly continuous on the probability measures with ∫g ≤ B.
- *Sums over a grading.* Let G grade sets J_i over u, and let F(x, s) ≥ 0 be nonincreasing in s, decay stretched-exponentially along G at s = 0, and satisfy F(x, Q(t)) ≤ e^(−t) for an allowance Q whenever t ≥ 1 and the cost of x is at most t. Then one allowance R gives Σ_j F((i, j), R(t)) ≤ e^(−t) whenever t ≥ 1 and |u_i| ≤ t.

The roadmap rests on Mathlib's Landau relations (`Asymptotics.IsBigO`), Fekete's lemma and Prokhorov's theorem; on Tau Ceti's uniform nodes, iterated tail integrals, label entropy and weak lower semicontinuity of integrals; on SmoothRepresentationsOfLocalGroups, to which it adds integration against an additive content on a ring of sets; and on BanachAlgebras, to which it adds the spectral radius of a submultiplicative function on a monoid.

Layer 1 defines the growth classes, their scaled and fibrewise forms, countably tested requirements with the selector, and tame systems with their pullback along additive functors. Layer 2 holds the tools: uniform partitions of an interval, uniform equivalence relations and digit encodings, integration of locally constant functions, roots of submultiplicative functions, tail integrals and exponential profiles, and moment balls. Layer 3 treats gradings, stretched decay and sums over a grading.

## How to read the build

Layer 2 needs nothing from Layer 1; Layer 3 needs 1.1 only. The sections are numbered continuously through the three layers (1.1–1.6, 2.7–2.12, 3.13–3.15), so the minor number of a section is its place in the whole roadmap, and lettered clauses ((a), (b), …) are cited with their section (1.1(b)(iv), 3.13(c)). The section after the layers compares the definitions with the manuscripts of the collection.

## Conventions

- **Index sets and universes.** Index sets may be empty unless said otherwise. The growth classes (1.1–1.3) and gradings and decay (3.13–3.15) are stated for index types in every universe. Requirements, the selector and tame systems (1.4–1.6) quantify over index sets, so they are defined relative to a universe w fixed with them: *small* means of universe w, and the index sets of 1.4–1.6 and the sets ι(b) of 1.4(b) are small. Every statement of 1.4–1.6 holds for each w, and w = 0 is the lowest case. Where a statement of 1.5 uses sequences, the index set is ℕ lifted to universe w.
- **Notation.** ℓ(x) = log(1 + |x|) for real x; x⁺ = max(0, x); sc(T) = max(1, T). #A is the natural cardinality of A (Mathlib's `Nat.card`), zero on infinite sets. For a family J_i of sets indexed by i ∈ I, ΣJ is the set of pairs (i, j) with j ∈ J_i and π : ΣJ → I the projection; a bound "in u" for a family on ΣJ means a bound in u∘π. ℕ contains 0.
- **Junk values.** x/0 = 0 for real x; log 0 = 0; 0⁰ = 1 and 0·∞ = 0 in [0, ∞]. Sums of terms in [0, ∞] are unconditional.
- **Statuses.** Every section carries a status. *T1* means that the route written is complete: every step follows from what is stated, from earlier sections, from the cited sections of named roadmaps and from Mathlib and Tau Ceti. A clause marked as a deduction, a general fact, a general statement or an addition is proved from the cited owners and earlier sections. "Proved in the collection's Lean development" means that the collection's formal library (OAI26lib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer at commit 0364b3e) has a closed declaration of the statement; its files and declarations are named at the section in plain type, as the collection's names and not as Lean names of this roadmap.
- **Witnesses.** ℓ(0) = 0, ℓ(−1) = ℓ(1) = log 2 and ℓ(e − 1) = 1; sc(0) = sc(1) = 1 and sc(3) = 3; an allowance is evaluated at |u|, never at u.

## Layer 1: Growth classes, requirements and tame systems

This layer defines the four uniform growth classes and their rules, the scaled class, bounds over finite fibres and covers, countably tested requirements with the pointwise selector, and tame systems with the functors that preserve them.

### 1.1 Uniform growth classes

Let I be an index set and u, f : I → ℝ; u is the parameter.

(a) Define an *allowance* as a function P : ℝ → ℝ that is nonnegative, nondecreasing, and satisfies P(x) ≤ (2 + x)ⁿ for all x ≥ 0 for some natural number n. Define, uniformly over I: f is *linearly bounded* in u if |f_i| ≤ C(1 + |u_i|) for all i with one C ≥ 0; *polynomially bounded* in u if |f_i| ≤ P(|u_i|) for all i with one allowance P; of *exponential-linear size* in u if ℓ∘f is linearly bounded in u; of *moderate size* in u if ℓ∘f is polynomially bounded in u. Prove: the constants |c| (c real) and x ↦ x⁺ are allowances, and allowances are closed under sums, products, fixed natural powers and composition; a family of exponential-linear size has |f_i| ≤ exp(C(1 + |u_i|)) for some C ≥ 0, and one of moderate size has |f_i| ≤ exp(P(|u_i|)) for some allowance P; log⁺|x| ≤ ℓ(x) ≤ log⁺|x| + log 2, so log⁺|f| may replace ℓ(f) in the last two definitions (a deduction from the cited comparisons of logarithms); linear ⇒ polynomial ⇒ exponential-linear ⇒ moderate. As a deduction from `Asymptotics.isBigO_top`, the definitions and the closure of allowances: f is linearly bounded in u exactly when f = O(1 + |u|) along the top filter of I, and polynomially bounded exactly when f = O((1 + |u|)ⁿ) along the top filter for some n; the two ℓ-classes are these conditions on ℓ∘f.

- Allowances are determined by their values; for every allowance P there is C ≥ 0 with ℓ(P(x)) ≤ C(1 + ℓ(x)) for all real x.
- ℓ is even, nondecreasing in |x|, zero at 0, and satisfies ℓ(x + y) ≤ ℓ(x) + ℓ(y), ℓ(xy) ≤ ℓ(x) + ℓ(y), ℓ(x) ≤ |x| and ℓ(exp x) ≤ 1 + |x|.

(b) Rules. (i) Constant families and u itself pass all four tests, and, vacuously (a deduction from the definitions), every family passes them when I is empty. (ii) Reindexing u and f together along any map J → I preserves each class. (iii) Domination in absolute value preserves each class, hence so do negation and |·|; a linear bound on the sum or the maximum of two nonnegative families bounds each of them. (iv) Each class is closed under +, −, max, min, binary cases (f on the indices where a given condition holds and g elsewhere, for any condition), and multiplication or division by a constant (with x/0 = 0); each class except the linear one is closed under products and fixed natural powers. (v) The parameter u may be replaced by v when u is linearly bounded in v (for the linear and exponential-linear classes) or polynomially bounded in v (for the other two). (vi) Applying an allowance to f preserves the polynomial, exponential-linear and moderate classes; exp sends linearly and polynomially bounded families to families of exponential-linear and moderate size respectively; and if f is of exponential-linear (respectively moderate) size, so is ℓ∘f, which is then even linearly (respectively polynomially) bounded. (vii) If f is polynomially bounded in v and v is of exponential-linear (respectively moderate) size in u, then f is of exponential-linear (respectively moderate) size in u.

(c) Eventual consequences. Let v → +∞ along a filter on I. Then ℓ∘v → +∞; if f is polynomially bounded in v, then eventually |f| < vᵏ for one fixed k, and for every c > 0, f·exp(−cv) → 0 and eventually |f| < exp(cv); if f is polynomially bounded in ℓ∘v, then eventually |f| < √v and, for every ε > 0, eventually |f| < εv.

Route. The top-filter criterion unfolds `Asymptotics.isBigO_top`. Closure of allowances: as 2 + x ≥ 2, a constant is below some power of 2 + x and a sum needs one higher power; products add exponents and powers multiply them; for P∘Q apply the power bound of P at Q(x), then that of the allowance (2 + Q)ⁿ. The comparison of ℓ with log⁺ is `Real.posLog_le_log_one_add` and `Real.log_one_add_le_posLog`. The rules split sums and maxima under |f| + |g| and use the inequalities for ℓ listed above, with ℓ(P(x)) ≤ C(1 + ℓ(x)). For (c): (2 + v)ⁿ < v^(2n+1) for v ≥ 2; exponential domination of powers (`Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero`); ℓ(v) = o(v^ε) (`isLittleO_log_rpow_rpow_atTop`).

*Needs:* Mathlib `Asymptotics.IsBigO`, `Asymptotics.isBigO_top`, `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.IsBigO.add`, `Asymptotics.IsBigO.mul`, `Real.posLog_le_log_one_add`, `Real.log_one_add_le_posLog`, `Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero`, `isLittleO_log_rpow_rpow_atTop`.

**Checks.**

- On I = ℕ with u_i = i, the four classes are distinct: i² is polynomially bounded but not linearly bounded, 2^i is of exponential-linear size but not polynomially bounded, 2^(i²) is of moderate size but not of exponential-linear size, and 2^(2^i) is not of moderate size.
- The family exp(−exp(i)) on ℕ, with u_i = i, is linearly bounded (it is at most 1), while |log of it| = exp(i) is not polynomially bounded in i: a definition of moderate size through log|f| in place of ℓ(f) would wrongly exclude a family of tiny numbers.
- x ↦ x⁺ is an allowance (n = 1), while x ↦ x (negative values) and x ↦ eˣ (no power bound) are not. The classes see only |u|: on ℕ with u_i = −i, f_i = i is linearly bounded in u, whereas a bound P(u_i) by a nondecreasing P would be at most P(0) and fail.
- On the empty index set every family of every class has every bound, with any C and any allowance.

Status: definitions of the family's words; instances of the cited rules; T1. Locator: OAI26lib, BSD/Bound/Defs.lean (ell, Growth, Lin, Poly, ExpLin, Moderate); BSD/Bound/Growth.lean (Growth.const, Growth.id, Growth.comp, the sums, products and powers of allowances, ell_add, ell_mul, ell_exp, Growth.ell_le); BSD/Bound/Basic.lean (the rules of (b), with ExpLin.bound and Moderate.bound); BSD/Bound/ExpDecay.lean and BSD/Bound/Eventually.lean (the clauses of (c)); proved in the collection's Lean development, the top-filter criterion excepted.

### 1.2 Scaled bounds

Let u, T, f : I → ℝ. Define f to be of *moderate size in u at scale T* if the family i ↦ ℓ(f_i)/sc(T_i) is polynomially bounded in u; prove that this holds exactly when there is one allowance P with |f_i| ≤ exp(sc(T_i)·P(|u_i|)) for all i.

(a) A family of moderate size in u, so every family of the four classes of 1.1, is of moderate size in u at every scale. The scaled and the unscaled notions agree for T = 0 and for T = 1; as a deduction, they agree for every T with all T_i ≤ 1, since then sc(T_i) = 1.

(b) The class is closed under reindexing of (u, T, f) together, under domination, f ± g, products, division by constants (including 0, with x/0 = 0), powers fⁿ for a fixed n ∈ ℕ, max, min and binary cases (f_i where a given condition on i holds and g_i elsewhere, for any condition). Moreover exp∘g is in the class when g/sc(T) is polynomially bounded in u; this includes g = sc(T)·h for h polynomially bounded in u, for example h = P(|u|) for an allowance P.

(c) If f is of moderate size in u at scale T, u is polynomially bounded in u′, and sc(T)/sc(T′) is polynomially bounded in u′, then f is of moderate size in u′ at scale T′.

Route. If ℓ(f) ≤ sc(T)·P(|u|) then |f| ≤ exp(sc(T)·P(|u|)); conversely ℓ(f) ≤ log 2 + sc(T)·P(|u|) ≤ sc(T)(log 2 + P(|u|)), as sc ≥ 1. (a): sc ≥ 1, and sc = 1 where T ≤ 1. (b): reindexing and domination are 1.1(b) for the quotients ℓ(f)/sc(T), as ℓ(f) increases with |f|; sums and products use ℓ(f + g), ℓ(fg) ≤ ℓ(f) + ℓ(g); differences, max, min and binary cases are dominated by |f| + |g|; division by c is multiplication by the constant 1/c (0 if c = 0); powers by induction on n from the constant 1; for the exponential, ℓ(exp g)/sc(T) ≤ 1 + |g/sc(T)|. (c): ℓ(f)/sc(T′) is the product of ℓ(f)/sc(T) and sc(T)/sc(T′); apply 1.1(b)(iv) and (v).

*Needs:* §1.1.

**Checks.**

- With I = ℕ, u = 0 and T_i = i, the family f_i = exp(i) is of moderate size in u at scale T (ℓ(f_i)/sc(T_i) ≤ 2) but not of moderate size in u, since ℓ(f_i) ≥ i is unbounded while u is constant: the scale is a genuine weakening.
- With T_i = −5 for all i, sc(T_i) = 1 and the scaled class is the unscaled one; a definition dividing by T instead of sc(T) would divide by a negative number and by zero at T = 0.

Status: definition; T1. Locator: OAI26lib, BSD/Bound/Scale.lean (scale, one_le_scale, scale_zero, scale_one), BSD/Bound/ScaledModerate.lean (ScaledModerate), BSD/Bound/ScaledModerateAPI.lean (Moderate.scaled, ScaledModerate.zero_iff, ScaledModerate.one_iff, the closure rules, mono, bound, of_exp, scaled_exp, envelope, of_bound); proved in the collection's Lean development.

### 1.3 Finite fibres and finite covers

Let J_i (i ∈ I) be finite sets, possibly empty, and u, T : I → ℝ. In (a)–(c), f : ΣJ → ℝ, written f(i, j).

(a) For every i and every B_i ≥ 0 bounding all |f(i, j)|, |Σ_j f(i, j)| ≤ #J_i·B_i (`norm_sum_le`, then the additive form of `Finset.prod_le_pow_card`). Hence: if f (in u∘π) and #J are polynomially bounded in u, so is i ↦ Σ_j f(i, j); if f is of moderate size in u∘π and #J is of moderate size in u, then i ↦ Σ_j f(i, j) is of moderate size in u; if f is of moderate size in u∘π at scale T∘π and #J is of moderate size in u at scale T, then i ↦ Σ_j f(i, j) is of moderate size in u at scale T.

(b) For every i and B_i as in (a), |Π_j f(i, j)| ≤ B_i^(#J_i) (`Finset.le_prod_of_submultiplicative_of_nonneg` for |·|, and Tau Ceti `Finset.prod_le_prod_of_nonneg_of_le`). Hence f of moderate size in u∘π (at scale T∘π) and #J polynomially bounded in u give i ↦ Π_j f(i, j) of moderate size in u (at scale T).

(c) Cardinalities. Applied to #K_(i,j) for finite sets K_(i,j), (a) bounds #(Σ_j K_(i,j)) (polynomial, moderate); the unscaled form of (b), applied to #K_(i,j) for arbitrary sets K_(i,j), bounds #(Π_j K_(i,j)) when #K is of moderate size in u∘π and #J is polynomially bounded in u.

(d) Let f and g be functions on a set X, f with values in a type with a norm and g with values in a seminormed additive commutative group, and let F_a (a ∈ A, A finite) be filters on X. Then f = O(g) along the supremum of the F_a exactly when f = O(g) along each F_a (a general statement, from `Asymptotics.isBigO_sup` by induction on A; the empty supremum is the bottom filter, along which every f is O(g)). Instance, summing bounds: if A is finite, r_a : K_a → I (a ∈ A) have images covering I, and each f∘r_a is polynomially bounded (of moderate size) in u∘r_a, then f is polynomially bounded (of moderate size) in u. Likewise at scale T on finitely many subsets covering I, and finite sums of families of moderate size at scale T are of moderate size at scale T.

Route. Take the bounds of 1.1(a), P for the terms and Q for #J. Polynomial sums are at most PQ. For moderate sums take B_i = exp(P(|u_i|)), and at scale T take B_i = exp(sc(T_i)·P(|u_i|)); #J_i·B_i is then a product of two families of the required class, hence in that class (1.1, 1.2). Products are at most exp(PQ) (at scale T, exp(sc(T_i)·PQ)), the empty product included. (c) uses `Nat.card_sigma` and `Nat.card_pi`; (d) sums the finitely many bounds.

*Needs:* §§1.1 and 1.2; Mathlib `norm_sum_le`, `Finset.prod_le_pow_card`, `Finset.le_prod_of_submultiplicative_of_nonneg`, `Asymptotics.isBigO_sup`, `Nat.card_sigma`, `Nat.card_pi`; Tau Ceti `Finset.prod_le_prod_of_nonneg_of_le`.

**Checks.**

- Moderate #J does not suffice in (b): for I = ℕ, T = 1, u_i = i, f = 2 and #J_i = ⌈exp(i)⌉, the family #J is of moderate size but the product 2^(#J_i) has ℓ ≈ exp(i)·log 2, not polynomial in i.
- Empty fibres: if J_i is empty the sum is 0 and the product is 1, both of every class, and (d) along the empty supremum of filters holds for every f and g.
- #(Π_j K_(i,j)) = 0 when one K_(i,j) is infinite and another empty, and also when one is infinite and all are nonempty, in agreement with the product of the natural cardinalities (`Nat.card_pi`).

Status: instances of the cited bounds; (b)'s counterexample follows from the definitions of 1.1 and 1.2; (d)'s Landau statement along a finite supremum of filters is a general statement, deduced from `Asymptotics.isBigO_sup` by induction; T1. Locator: OAI26lib, BSD/Bound/Fiber.lean (Poly.fiberSum, Moderate.fiberSum, Moderate.fiberProd, Poly.fiberCardSigma, Moderate.fiberCardSigma, Moderate.fiberCardPi, Poly.fiberCover, Moderate.fiberCover); BSD/Bound/ScaledModerateAPI.lean (ScaledModerate.sum, prod, finiteSum, cover); proved in the collection's Lean development, (d)'s Landau statement excepted.

### 1.4 Countably tested requirements

Fix a set α. Define a *requirement* on α as an assignment of a truth value G(u, x) to each small index set I, parameter u : I → ℝ and family x : I → α. Call it *countably tested* if

- (i) G(u, x) and u polynomially bounded in v imply G(v, x), and
- (ii) there are relations ok_n(t, a) (n ∈ ℕ, t ∈ ℝ, a ∈ α) such that ok_n(t, a), n ≤ m and |t| ≤ |s| imply ok_m(s, a), and such that for all I, u, x, G(u, x) holds exactly when some n has ok_n(u_i, x_i) for all i.

*Comparison* (a deduction). The sets U_n = {(t, a) : ok_n(t, a)} increase with n; their subsets are the bounded sets of a bornology on U = ⋃ U_n (`Bornology.ofBounded`) whose cobounded filter is countably generated (`Filter.IsCountablyGenerated`), and G(u, x) says that i ↦ (u_i, x_i) takes values in U with bounded range. Condition (i) and the monotonicity in |t| are extra structure beyond the bornology.

(a) On α = ℝ, "x polynomially bounded in u" is countably tested by the relations |a| ≤ (2 + |t|)ⁿ, and "x of moderate size in u" by ℓ(a) ≤ (2 + |t|)ⁿ.

(b) If G is countably tested on α, so are: the pullback (u, x) ↦ G(u, φ∘x) along any map φ : β → α; any requirement equivalent to G; G ∧ H for H countably tested; for a predicate p on α, G restricted to the indices with p(x_i), tested by "p(a) ⇒ ok_n(t, a)"; and, for small sets ι(b) and maps φ_b : ι(b) → α (b ∈ β), the requirement on β that G hold for the family (i, j) ↦ φ_(x_i)(j), j ∈ ι(x_i), at the parameter (i, j) ↦ u_i, tested by "ok_n(t, φ_b(j)) for all j ∈ ι(b)".

(c) Dependent form. For sets β(a) (a ∈ α), a *dependent requirement* assigns a truth value G(u, x, y) to u and x as before and to y with y_i ∈ β(x_i); it is countably tested if it is countably tested as a requirement on the pairs (a, b) with b ∈ β(a).

Remarks (deductions). A countably tested requirement holds over the empty index set. Condition (i) does not follow from (ii): see the Checks.

Route. (a): (ii) by 1.1(a) and (2 + |t|)ⁿ ≤ (2 + |s|)ᵐ for n ≤ m and |t| ≤ |s|; (i) by 1.1(b)(v); the moderate case is the pullback along ℓ. (b): pull the tests back; for the conjunction use max(n, n′); the last two satisfy (i) by 1.1(b)(ii). Comparison: (ii) with s = t; U_m ∪ U_n ⊆ U_max(m,n); the sets U ∖ U_n generate the cobounded filter. Empty index set: any n works.

*Needs:* §1.1; Mathlib `Bornology.ofBounded`, `Filter.IsCountablyGenerated`.

**Checks.**

- Condition (i) is independent of (ii): on ℝ the relations ok_n(t, a) = (|a| ≤ |t|) for every n satisfy the monotonicity of (ii), and on one index they accept a = 1 at parameter 1 but not at parameter 0, although the parameter 1 is polynomially bounded in 0.
- Over the empty index set every countably tested requirement holds (take n = 0), while the requirement "false" satisfies (i) and fails there, so it is not countably tested.

Status: definitions; T1. Locator: OAI26lib, BSD/Bound/Rating.lean (Requirement, Counted, Counted.comp, congr, and, entries, restrict, poly, moderate, DepRequirement, DepCounted); proved in the collection's Lean development, the comparison excepted.

### 1.5 The pointwise selector

Let α be a set, β(a) a set for each a ∈ α, R_n : α → ℝ (n ∈ ℕ) a sequence of *scores*, and G a countably tested dependent requirement on (α, β) (1.4(c)).

(1) Prove that there is a function sel, depending on R and G only, with sel(a) ∈ β(a) for every a with β(a) nonempty, such that G(u, x, i ↦ sel(x_i)) holds for every small index set I, every u : I → ℝ and every x : I → α satisfying:

- (H1) for each n, the family i ↦ R_n(x_i) is polynomially bounded in u;
- (H2) for every r : ℕ → I and v : ℕ → ℝ such that, for each n, the family j ↦ R_n(x_(r(j))) is linearly bounded in v, there is y with y_j ∈ β(x_(r(j))) and G(v, x∘r, y);
- (H3) β(x_i) is nonempty for every i.

Route. Fix tests ok_n for G (1.4) and put s_n(a) = max(0, |R_0(a)|, …, |R_(n−1)(a)|), nondecreasing in n. Let sel(a) be some z ∈ β(a) with ok_n(s_n(a), (a, z)) for the least n admitting one, and any element of β(a) if no n does; by the monotonicity of the tests, (∗) if some z ∈ β(a) passes ok_n(s_n(a), (a, z)), so does sel(a). Claim: some n admits such a z for every x_i. Otherwise choose r(n) failing at n and put v_j = s_j(x_(r(j))); then j ↦ R_n(x_(r(j))) is linearly bounded in v (|R_n(x_(r(j)))| ≤ v_j for j > n, and the finitely many j ≤ n go into the constant), and (H2) with 1.4(ii) gives n with ok_n(v_j, (x_(r(j)), y_j)) for all j, false at j = n. For an n as in the claim, (∗) and 1.4(ii) give G(s_n∘x, x, sel∘x); by (H1) and 1.1(b)(iii), (iv), s_n∘x is polynomially bounded in u, and 1.4(i) gives G(u, x, sel∘x).

*Needs:* §§1.1 and 1.4.

**Checks.**

- The choice matters, not only its existence: for α = ℕ, β(a) = ℝ, R_0(a) = a, R_n = 0 for n ≥ 1, and G(u, x, y) = "|y_i| ≥ x_i for all i, and y is polynomially bounded in u" (countably tested by |b| ≥ a and |b| ≤ (2 + |t|)ⁿ), the hypotheses hold for every x polynomially bounded in u (in (H2) take y = x∘r). The choice a ↦ e^a also lies in β(a) with |e^a| ≥ a, but fails G at u = x; the least-level choice of the route has a ≤ |sel(a)| ≤ a + 2 for a ≥ 2 (and |sel(a)| ≤ 1 for a ≤ 1) and satisfies G.
- (H3) cannot be dropped: if some β(x_i) is empty there is no family i ↦ sel(x_i) at all.

Status: T1. Locator: OAI26lib, BSD/Bound/Rating.lean (Rating, Rating.select, Rating.select_spec); proved in the collection's Lean development.

### 1.6 Tame systems and the functors preserving them

Let C and D be categories.

(a) Define a *tame system* T on C as a marking, for each small index set I and each u : I → ℝ, of object families (X_i)_(i∈I) and of morphism families (f_i : X_i → Y_i)_(i∈I) as *good at u*, the two markings independent. For C preadditive, call T *lawful* if:

- (O) X good at u implies X∘e good at u∘e for every map e : J → I; X good at u implies X good at u′ when u is polynomially bounded in u′; the empty family is good; X good on {p} and on {¬p} (p a predicate on I), at the restrictions of u, implies X good at u;
- (M1) the same reindexing, change-of-parameter and gluing rules hold for morphism families;
- (M2) zero families (with any endpoints), identities of good object families, negatives, sums and composites of good morphism families are good;
- (M3) if J_i are finite small sets with #J of moderate size in u and (i, j) ↦ f_(i,j) : X_i → Y_i is good at u∘π, then i ↦ Σ_j f_(i,j) is good at u;
- (M4) if n : I → ℕ is polynomially bounded in u with n_i ≥ 1, and the family (i, j) ↦ f_(i,j) : X_(i,j) → X_(i,j+1) (j < n_i) is good at u∘π over the pairs (i, j), then the family of composites X_(i,0) → X_(i,n_i) in order (j = 0 first) is good at u.

Prove that in a lawful system differences of good morphism families are good. Deduction: on a preadditive C the system in which every family is good is lawful, because each condition of (O) and (M1)–(M4) concludes only that some family is good. The composite of (M4) is the morphism from the first to the last object of the composable arrows that Mathlib `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc` builds from the f_(i,j).

(b) For tame systems T on C and S on D, a functor F : C → D *preserves* (T, S) if, at the same u, it sends T-good object families to S-good ones and T-good morphism families between T-good object families to S-good ones; it *preserves all* if moreover it sends every T-good morphism family to an S-good one. The identity functor preserves all, and composites preserve (preserve all) when both factors do.

(c) Define the *pullback* F*S on C: an object family X is good at u when F∘X is S-good at u, and a morphism family f is good at u when (F(f_i)) is S-good at u. (2) Prove that F preserves all for (F*S, S), and that if C and D are preadditive, F is additive and S is lawful, then F*S is lawful.

Route. (a): the difference is the sum with the negative. (b): unfold. (c): the laws of S, since F commutes with each operation of (M2)–(M4): F preserves zero morphisms, identities, negatives, sums (`CategoryTheory.Functor.mapAddHom`, `CategoryTheory.Functor.map_sum`), composites and composites of chains.

*Needs:* §1.1; Mathlib `CategoryTheory.Functor.mapAddHom`, `CategoryTheory.Functor.map_sum`, `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`.

**Checks.**

- The system with no good family is not lawful: (O) requires the empty family to be good. The system whose good families are exactly the empty ones is not lawful either, since (M2) makes every zero family good, also on nonempty index sets.
- The pullback along the identity functor of C is the system itself; along the inclusion of a full subcategory C ⊆ D it is the restriction of S to the families of objects and morphisms of C, and for S lawful this restriction is lawful, the inclusion being additive.

Status: definitions; T1. Locator: OAI26lib, BSD/TameSys.lean (TameSys, TameSys.Law, GoodMap.sub); BSD/TameSys/Preserves.lean (Preserves, PreservesAll, PreservesAll.id, Preserves.comp, PreservesAll.comp, pull, PreservesAll.pull, the Law instance for pull); BSD/Chain.lean (chain, map_chain); proved in the collection's Lean development.

### Examples

- Constants, u, u², exp(u) and exp(u²) on I = ℕ with u_i = i realise the inclusions of 1.1 strictly (1.1 Checks).
- Polynomial boundedness and moderate size are countably tested requirements (1.4(a)), and their conjunction with any other countably tested requirement is one (1.4(b)).
- On any preadditive category the system of all families is lawful, and its pullback along an additive functor is again the system of all families (1.6(a), (c)).

### Dependencies

1.1 needs Mathlib's Landau relations and comparisons of logarithms. 1.2 needs 1.1. 1.3 needs 1.1, 1.2 and Mathlib's and Tau Ceti's finite-sum and finite-product bounds. 1.4 needs 1.1 and Mathlib's bornologies. 1.5 needs 1.1 and 1.4. 1.6 needs 1.1 and Mathlib's additive functors and composable arrows.

## Layer 2: Interval partitions, uniform relations, integration and spectral radii

This layer collects six general tools: uniform partitions of a real interval, uniform equivalence relations with digit encodings, integration of locally constant functions against finitely additive clopen measures, roots of submultiplicative functions with the transfer of homogeneous comparisons, tail integrals with the detection of exponential profiles, and moment balls of probability measures.

### 2.7 Uniform partitions of a real interval

Let a ≤ b be real, L = b − a, and n ∈ ℕ (with L/0 = 0). The nodes are t_k = a + k(L/n) (k ∈ ℕ), Tau Ceti's `TauCeti.uniformNode` a b n k, and the cells are the closed intervals [t_i, t_(i+1)] for 0 ≤ i < n (none for n = 0).

(a) For every n the t_k increase weakly and t_0 = a; for n > 0, t_n = b. Each cell lies in [a, b] and has length L/n. For cell indices i < j, t_(i+1) ≤ t_j; if moreover i and j have equal parity, t_(i+1) + L/n ≤ t_j.

(b) Covering. For n > 0 every x ∈ [a, b] lies in some cell.

(c) Additivity. Let n > 0, G an additive commutative group and f a G-valued function on the nonempty closed subintervals of [a, b] with f([u, v]) + f([v, w]) = f([u, w]) whenever a ≤ u ≤ v ≤ w ≤ b. Then the sum of f over the n cells is f([a, b]).

(d) Mesh count. For real δ put m = max(1, ⌈L/δ⌉), so m ≥ 1. If δ > 0, then m ≤ L/δ + 1 and each of the m cells for n = m has length at most δ; as a deduction, also L/δ ≤ m.

Route. (a): `TauCeti.uniformNode_zero`, `TauCeti.uniformNode_self` (t_n = b for n ≠ 0), `TauCeti.uniformNode_succ_sub` (t_(i+1) − t_i = L/n), `TauCeti.uniformNode_monotone`, `TauCeti.le_uniformNode` and `TauCeti.uniformNode_le` (nodes of index at most n lie in [a, b]); a cell index i < n forces n ≠ 0; i < j gives i + 1 ≤ j, equal parity gives i + 2 ≤ j, and t_(i+2) = t_(i+1) + L/n. (b): `TauCeti.exists_lt_mem_Icc_add_natCast_mul` with step L/n, since a + n(L/n) = b. (c): u = v = w = a gives f([a, a]) = 0; `Finset.sum_range_sub` applied to k ↦ f([a, t_k]), k ≤ n, whose increments are the values on the cells. (d): for y = L/δ ≥ 0, y ≤ ⌈y⌉ < y + 1 and 1 ≤ y + 1 give y ≤ m ≤ y + 1, so L/m ≤ δ.

*Needs:* Tau Ceti `TauCeti.uniformNode`, `TauCeti.uniformNode_zero`, `TauCeti.uniformNode_self`, `TauCeti.uniformNode_succ_sub`, `TauCeti.uniformNode_monotone`, `TauCeti.le_uniformNode`, `TauCeti.uniformNode_le`, `TauCeti.exists_lt_mem_Icc_add_natCast_mul`; Mathlib `Finset.sum_range_sub`.

**Checks.**

- For [a, b] = [0, 1] and n = 4 the nodes are 0, 1/4, 1/2, 3/4, 1; the cells of indices 0 and 2 are separated by a full cell, 1/4 + 1/4 ≤ 1/2, while the cells of indices 0 and 1 share the node 1/4.
- For a = b the mesh count is m = 1 for every δ > 0, and the single cell is {a}; for δ = 1/3 and L = 1, m = 3 and the cells have length exactly 1/3.
- For n = 0 there are no cells and (c) is not claimed: the empty sum is 0 while f([a, b]) need not be.

Status: application, T1. Locator: OAI26lib, NonemptyInterval/Mesh.lean (joint, joint_mono, joint_zero, joint_last, cell, cell_le, length_cell, cell_disj, sum_cells, cell_cover, mesh, mesh_pos, length_cell_mesh, mesh_bound, cell_gap); proved in the collection's Lean development.

### 2.8 Uniform equivalence relations and digit encodings

Finite nonempty alphabets are the types of positive natural cardinality; a type whose natural cardinality divides that of one is one. Alphabets of size 2ⁿ include the singleton and the two-letter alphabet, and both classes are closed under products.

(a) Define a *uniform equivalence relation* on α as an equivalence relation o whose classes all have one natural cardinality c (c = 0 allows infinite classes of different sizes). Write Out(o) for the quotient and h(o) = log #Out(o). Examples: the kernel of a map whose nonempty fibres have one natural cardinality, transport along a bijection, products, equality, the universal relation and, for any β, the pullback o∘π₁ to α × β. For q, k ∈ ℕ, o has *k digits in base q* if #C·qᵏ = #α for each class C; equality has k digits when #α = qᵏ, and the universal relation has 0 digits. Digits add on products in a common base and persist under transport along a bijection and pullback along π₁, without finiteness.

*Conditional support* (a general notion). For maps X and Y on one set, X has *conditional support size at most d* (d ∈ ℕ) over Y if on each nonempty fibre of Y the map X takes finitely many values, at most d of them. For uniform o and p on α, applied to their quotient maps, this says: for every a, some set of at most d points meets the o-class of every b with p(a, b). Prove that it is monotone in d; holds with d = 1 when p(a, b) implies o(a, b), in particular for p = o; survives transport of o and p along a bijection and passage to o∘π₁ and p∘π₁; holds when some map f with f(a) = f(b) ⇒ o(a, b) takes at most d values on each p-class (`Set.ncard_image_le`); and that the bounds multiply under products (`Set.prodMap_image_prod`, `Set.ncard_prod`); as a deduction, it forces d ≥ 1 when α is nonempty.

(b) On a finite nonempty alphabet α the quotient map splits α as Out(o) × C for any class C, o comparing first coordinates. Hence #Out(o)·c = #α; k digits mean #Out(o) = qᵏ, and then h(o) = k log q; o has one digit in base #Out(o). As a deduction, under the uniform probability on α, h(o) is the Shannon entropy (Tau Ceti `TauCeti.labelEntropy`) of the quotient label. Further, 0 ≤ h(o) ≤ log #α, the bounds attained at the universal relation and at equality; h is invariant under bijections, adds on products of two finite nonempty alphabets, and is unchanged by pullback along π₁ from α × β with β finite nonempty. *Descent* (a general statement): for a surjection π : X → Y, inverse image is an order isomorphism from the equivalence relations on Y onto those on X containing the kernel of π (`Setoid.correspondence` with `Setoid.quotientKerEquivOfSurjective`); if all fibres of π have one finite positive cardinality m, the inverse image of a class C has natural cardinality m·#C, so the lifted relation is uniform exactly when the relation on Y is. Instance: for any α and finite nonempty β, a uniform p on α × β identifying points with equal first coordinates is q∘π₁ for a uniform q on α.

(c) Digit encodings (the collection's own notion). A *q-ary coordinatization* of α over ι is a bijection from α to the functions ι → {0, …, q − 1}. Fix one, b, a time function τ : ι → ℕ and a finite S ⊆ ι, and let E_t be agreement at every i with τ(i) < t. A uniform o on α is *digit-encoded on S* if (i) τ(i) = τ(j) and i ∈ S imply j ∈ S, and (ii) some q-ary coordinatization e over ι has o(x, y) exactly when e(x) and e(y) agree on S, and for all t, x, y, E_t(e(x), e(y)) holds exactly when E_t(b(x), b(y)) does. As a deduction, for ι finite each class is in bijection with the functions ι ∖ S → {0, …, q − 1} (`Equiv.piEquivPiSubtypeProd`, `Fintype.card_pi`), so o has #S digits in base q and classes of size q^(#ι − #S).

Route. Conditional support: one representative per class met; transport; fix the second coordinate; a point forces a representative. Digits: class sizes multiply (`Nat.card_prod`). (b): the classes are finite of one size c > 0, so each is in bijection with a fixed one, and `Equiv.sigmaFiberEquiv` with `Equiv.sigmaEquivProdOfEquiv` gives α ≃ Out(o) × C; cancel c > 0; surjectivity of the quotient map and monotonicity of log. Transport along a bijection preserves #α and c, hence #Out(o). The classes of a product are the products of classes, so comparing #Out·c = #α for the product and for both factors shows that #Out multiplies; pullback along π₁ is the product with the universal relation. Under the uniform probability each fibre of the quotient label has mass c/#α = 1/#Out(o), so the sum defining `TauCeti.labelEntropy` equals log #Out(o). Descent: the inverse image of C is in bijection with C × {0, …, m − 1}, and m > 0. Instance: fix a point of β and cancel #β > 0.

*Needs:* Mathlib `Setoid.correspondence`, `Setoid.quotientKerEquivOfSurjective`, `Equiv.sigmaFiberEquiv`, `Equiv.sigmaEquivProdOfEquiv`, `Equiv.piEquivPiSubtypeProd`, `Fintype.card_pi`, `Nat.card_prod`, `Set.ncard_image_le`, `Set.prodMap_image_prod`, `Set.ncard_prod`; Tau Ceti `TauCeti.labelEntropy`.

**Checks.**

- On α = {0, 1, 2, 3} with o "same parity", the two classes have 2 elements, Out(o) has 2 elements and h(o) = log 2; in base 2, o has 1 digit (2·2¹ = 4), equality has 2 digits and the universal relation 0.
- The relation on {0, 1, 2} with classes {0} and {1, 2} is not uniform; on ℕ the relation with classes {0} and ℕ ∖ {0} is not uniform (the natural cardinalities are 1 and 0), while the relation with classes "even" and "odd" is uniform with c = 0.
- On α = ℕ with o equality and p the universal relation, the map X = identity takes infinitely many values on the single fibre of Y, so the conditional support size is at most d for no d; a definition counting values with the natural cardinality (zero on infinite sets) would wrongly accept d = 0.
- For α × β with β empty, α × β is empty and h(o∘π₁) = 0, which differs from h(o) for #Out(o) ≥ 2: the nonemptiness of β in the invariance under pullback is needed.

Status: definitions and applications; the descent in (b) and the general notion of conditional support are general statements; T1. Locator: OAI26lib, BSD/Obs.lean (Obs, ListBound, ListBound.mono, listBound_of_forall, listBound_self, comap, ListBound.comap, fst, ListBound.fst, ofFun, listBound_of_cover, full); BSD/Obs/Digits.lean (Digits, Digits.comap, Digits.fst, digits_ofFun, digits_full, DigitCode, DigitEncoded); BSD/Obs/BitSpace.lean (BitSpace, FinAlphabet, FinAlphabet.of, prod, Digits.prod, Output, out, entropy); BSD/Obs/BitLemmas.lean (ListBound.prod, blank, digits_blank, prod_blank, FinAlphabet.of_dvd); proved in the collection's Lean development for alphabets of the lowest universe, the descent, the comparison with label entropy and the count of 2.8(c) excepted; there the deduction d ≥ 1 is for α finite and nonempty.

### 2.9 Integration of locally constant functions

A *finitely additive clopen measure* on a topological space X with values in an additive commutative monoid M is an additive content (Mathlib `MeasureTheory.AddContent`) on the ring of clopen subsets of X (`MeasureTheory.IsSetRing.addContent_of_union`). For any X (not necessarily compact, and with no module structure), a content in M composed with an additive monoid homomorphism M → M′ into an additive commutative monoid M′ is a content in M′.

Below X is compact, R is a semiring, M a left R-module and μ a finitely additive clopen measure with values in M. Define ∫, the integral of locally constant functions X → R against μ, as the integral of the section on integration against an additive content on a ring of sets at the end of SmoothRepresentationsOfLocalGroups Layer SR.1, for the ring of compact clopens of X (every clopen is compact, `IsClosed.isCompact`), with V = R, W = N = M and the pairing β(r, m) = r·m. Prove:

- for locally constant g : X → Y and any φ : Y → R, ∫(φ∘g) = Σ_y φ(y)·μ(g⁻¹(y)) over the range of g; hence ∫f = Σ_r r·μ(f⁻¹(r)) and ∫r = r·μ(X) for the constant r;
- a locally constant f : X → Y has finite range (`LocallyConstant.range_finite`), and for Y an additive commutative monoid, f is the sum over its nonzero values of the value times the indicator of the clopen fibre (Tau Ceti `LocallyConstant.eq_sum_indicator_fiberClopens_of_finite_range`);
- induction: a property of all functions y·1_K (K clopen, y ∈ Y, 0 included) that is closed under + holds for every locally constant f : X → Y; for Y a unital, not necessarily associative semiring, the functions 1_K, closure under + and closure under left multiplication by elements of Y suffice;
- ∫ is R-linear; it is multiplicative when M is a nonunital nonassociative semiring with r(ab) = (ra)b = a(rb) and μ(K ∩ L) = μ(K)μ(L) for all clopens K, L; and it is a unital R-algebra map for R commutative, M an R-algebra, μ(K ∩ L) = μ(K)μ(L) for all clopens K, L and μ(X) = 1.

Route. μ is a content (`MeasureTheory.IsSetRing.addContent_of_union`); the integral, its independence of the expansion, its additivity, its uniqueness through the values on v·1_K and its multiplicativity criterion are the supplier section's. The range formula: φ∘g = Σ_y φ(y)·1_(g⁻¹(y)) and 1 = 1_X. The induction: the fibre expansion (the empty sum is 0·1_∅, and y·1_K = y(1_K)).

*Needs:* SmoothRepresentationsOfLocalGroups §SR.1.1; SmoothRepresentationsOfLocalGroups Layer SR.1 (its section on integration against an additive content on a ring of sets); Mathlib `MeasureTheory.AddContent`, `MeasureTheory.IsSetRing.addContent_of_union`, `IsClosed.isCompact`, `LocallyConstant.range_finite`; Tau Ceti `LocallyConstant.eq_sum_indicator_fiberClopens_of_finite_range`.

**Checks.**

- On X = {0, 1} discrete with R = M = ℤ and μ({0}) = 2, μ({1}) = 3, the function f with f(0) = 5, f(1) = −1 has ∫f = 5·2 + (−1)·3 = 7, and ∫1 = μ(X) = 5.
- Orientation: for R = ℤ and M = ℤ × ℤ (a ℤ-module, not a ring), ∫ takes scalar functions to vectors, ∫(r·1_K) = r·μ(K); the pairing β(m, a) = a·m of module-valued functions against a scalar content is the other orientation, which Tau Ceti `TauCeti.CompactOpensAddContent.integral` realises.
- The counting content on X = {0, 1} with values in ℤ has μ(K ∩ L) ≠ μ(K)μ(L) for K = L = X (2 ≠ 4), and ∫(1_X·1_X) = 2 ≠ 4 = ∫1_X·∫1_X: the multiplicativity hypothesis is needed.

Status: application with addition, T1. Locator: OAI26lib, BSD/LC/LCDefs.lean (indicator, fiber, values, sum_fiber, induction, induction', Measure, Measure.map, integral, integral_refine, integral_add, integral_smul, integrate, integrate_indicator, integrate_const, integrate_one, Multiplicative, integrate_mul, algebra, algebraUnital); proved in the collection's Lean development.

### 2.10 Roots of submultiplicative functions

Let M be a commutative monoid and q : M → ℝ with q ≥ 0, q(1) = 1 and q(xy) ≤ q(x)q(y).

(a) The *spectral radius* ρ(x) = inf over n ≥ 1 of q(xⁿ)^(1/n) is the instance p = q of the section on the spectral radius of a submultiplicative function on a monoid at the end of BanachAlgebras Layer 1, with its properties there; for a ring seminorm μ with μ(1) = 1 on a commutative ring it is Mathlib's `smoothingFun` μ (a deduction: both are the same infimum). If q(xⁿ) ≤ q(yⁿ) for all n, then ρ(x) ≤ ρ(y). If a ≥ 0 and aⁿ ≤ q(xⁿ) for all n, then a ≤ ρ(x); if aⁿ = q(xⁿ) for all n, then ρ(x) = a.

(b) *Transfer.* Let f : ℝ² → ℝ be continuous, with f(a, b) ≤ f(a′, b′) whenever 0 ≤ a ≤ a′ and 0 ≤ b ≤ b′, and f(ca, cb) = c·f(a, b) for c ≥ 0. Let x, y, z ∈ M satisfy q(zw) ≤ f(q(xw), q(yw)) for all w = xⁱyʲzⁿ, i, j, n ∈ ℕ. (3) Prove that ρ(z) ≤ f(ρ(x), ρ(y)). Instances, with the hypothesis for all w ∈ M: f = a + b gives ρ(z) ≤ ρ(x) + ρ(y), and f = K·max(a, b) with K ≥ 0 gives ρ(z) ≤ K·max(ρ(x), ρ(y)).

(c) *Modification at an element.* For u ∈ M let σ(x) = inf over n ∈ ℕ of q(xuⁿ)/q(u)ⁿ, defined for every u with the convention x/0 = 0. Let now q(u) > 0. Then σ is the instance p = q of the modification at u in the same BanachAlgebras section, with its properties there; for a ring seminorm f with f(1) = 1 on a commutative ring and c with f(c) ≠ 0 it is Mathlib's `seminormFromConst` c f (a deduction: both are limits of the same sequence, `tendsto_seminormFromConst`). Both instances of (b) hold for σ, with K any real number. If q(xuⁿ) ≤ q(yuⁿ) for all n, then σ(x) ≤ σ(y). For real a, a·q(u)ⁿ ≤ q(xuⁿ) for all n gives a ≤ σ(x), and equality for all n gives σ(x) = a. Hence, if q(uⁿ) = q(u)ⁿ for all n, then σ(u) = q(u) and σ(xu) = σ(x)σ(u).

Route. (a): the limit and the growth constant are the supplier section's; comparisons termwise in the limit. (b): for a > ρ(x) and b > ρ(y) take growth constants A and B; f(a, b) ≥ 0 by homogeneity at c = 0 and monotonicity; by induction on n, for all i and j, q(xⁱyʲzⁿ) ≤ AB·aⁱbʲf(a, b)ⁿ; at i = j = 0, (AB)^(1/n) → 1 gives ρ(z) ≤ f(a, b); let (a, b) tend to (ρ(x), ρ(y)) and use continuity. (c): the terms decrease (`tendsto_atTop_ciInf`); the index shift gives σ(xu) = q(u)σ(x); the rest termwise in the limit; with K < 0 the hypothesis forces q(zw) = q(xw) = q(yw) = 0 for all w, so both sides vanish.

*Needs:* BanachAlgebras Layer 1 (its section on the spectral radius of a submultiplicative function on a monoid); Mathlib `Submultiplicative.tendsto_lim`, `tendsto_atTop_ciInf`, `smoothingFun`, `seminormFromConst`, `tendsto_seminormFromConst`.

**Checks.**

- On M = ℕ under addition (identity 0), q(x) = 3^x·(x + 1) is submultiplicative with q(0) = 1, since x + y + 1 ≤ (x + 1)(y + 1), and ρ(x) = lim (3^(nx)(nx + 1))^(1/n) = 3^x: the polynomial factor disappears in the root, while q itself is not multiplicative.
- The monomial hypothesis of (b) cannot be weakened to w = 1: on the free commutative monoid on x, y, z let q be 1 on the powers of z (including 1) and on x and y, and 0 elsewhere. Then q is submultiplicative with q(1) = 1 and q(z) = 1 ≤ q(x) + q(y) = 2, yet ρ(z) = 1 > 0 = ρ(x) + ρ(y) since q(x²) = q(y²) = 0; the hypothesis fails at w = z, where q(z²) = 1 > 0 = q(xz) + q(yz).
- The instance f = K·max(a, b) with K < 0 is not monotone, and (b) is not claimed for ρ then; for σ both instances hold for every K, because the hypothesis then forces all values to vanish.

Status: T1 for (a)–(c); (a) and (c) are instances of the addition to BanachAlgebras. Deductions, proved here with no declaration in the collection: the comparisons with `smoothingFun` and `seminormFromConst` (definition, uniqueness of limits); σ(u) = q(u) and σ(xu) = σ(x)σ(u) under q(uⁿ) = q(u)ⁿ (the equality case and σ(xu) = q(u)σ(x)). Locator: OAI26lib, BSD/Growth/Refine.lean (Scale, root, sat, Scale.pow, root_inf, root_nonneg, root_le, root_growth, tendstoRoot, le_root, root_constant, root_scale, root_pow, root_mono, root_triangle, root_add, root_max, sat_inf, sat_le, sat_step, tendstoSat, sat_lower, sat_constant, sat_scale, sat_mono, sat_add, sat_max); proved in the collection's Lean development for commutative monoids.

### 2.11 Tail integrals and exponential profiles

For f : ℝ → ℝ let Tf(z) = ∫ over (z, ∞) of f (the Lebesgue integral, zero where undefined) and E(z) = exp(−z). Call f *fading* if it is nonnegative, nonincreasing and at most cE for some real c.

(a) 0 and E are fading, and so are sums and nonnegative real multiples of fading functions. T preserves fading functions; T and every iterate Tⁿ are additive and order preserving on them; and Tⁿ(cE) = cE for every real c. Every iterate commutes with real scalar multiples of any function (`MeasureTheory.integral_smul`). For fading f, Tⁿf is Tau Ceti's iterated tail integral of f of order n.

(b) *Uniqueness of the integrand* (a general statement). Let U be an open interval of ℝ and f, g : ℝ → ℝ locally integrable on U with equal integrals over every compact subinterval of U. Then f = g almost everywhere on U, and f = g everywhere on U if f is monotone (nondecreasing or nonincreasing) on U and g is continuous on U. (4) In particular, if f and g are fading, g is continuous and Tf = Tg, then f = g; and if f is fading, c ≥ 0, n ∈ ℕ and Tⁿf = cE, then f = cE.

(c) *Right-endpoint sums.* For real a, h and natural n, R(a, h, n; f) = Σ_(k<n) h·f(a + h(k + 1)). It is linear in f, sends the constant c to hnc, preserves pointwise limits along any filter and, for h ≥ 0, preserves order. For h ≥ 0 and f nonincreasing, the integral of f over [a, a + hn] minus R(a, h, n; f) lies in [0, h(f(a) − f(a + hn))]; for f nondecreasing this difference is at most 0. If a < b, f is nonincreasing and R(a, h, n; f) ≤ C for all h > 0 and n with hn = b − a, then the integral of f over [a, b] is at most C. For fading f, R(a, h, n; f) ≤ C for all h > 0 and all n gives Tf(a) ≤ C. If every F_t (t real) is fading and h ≥ 0, then z ↦ R(a, h, n; t ↦ F_t(z)) is fading, and for every k ∈ ℕ, Tᵏ sends it to z ↦ R(a, h, n; t ↦ (TᵏF_t)(z)).

Route. (a): closure from the definition; a fading function has integrable tails (`integral_exp_neg_Ioi`); Tf ≥ 0, Tf is nonincreasing (the domain shrinks) and Tf ≤ T(cE) = cE; for fading f the iterated tail integral of order n equals Tⁿf by induction on n (Tau Ceti `TauCeti.iteratedTailIntegral_succ_eq_integral_Ioi`), and Tⁿ(cE) = cE (Tau Ceti `TauCeti.iteratedTailIntegral_exp_neg_mul` at rate 1); iterates by induction. (b): for a compact interval K = [α, β] ⊂ U, the function (f − g)·1_K is locally integrable on ℝ with zero integral over every interval, so it vanishes almost everywhere (Tau Ceti `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero`, which rests on Lebesgue differentiation); countably many such K cover U. If f is monotone and g continuous, f = g everywhere on every bounded open subinterval of U (Tau Ceti `MonotoneOn.eqOn_of_ae_eq`, `AntitoneOn.eqOn_of_ae_eq`), and these cover U; for f and g both continuous this is Mathlib `MeasureTheory.Measure.eqOn_of_ae_eq`. (4): Tf(a) − Tf(b) is the integral over [a, b] (`intervalIntegral.integral_Ioi_sub_Ioi`), so Tf = Tg gives equal integrals over every compact interval, and fading functions are locally integrable; for Tⁿf = cE induct on n through T(cE) = cE, using that Tⁿ⁻¹f is fading and cE continuous. (c): limits of finite sums (`tendsto_finsetSum`); the comparison on unit steps (`AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`), substitution and telescoping; negate f for the nondecreasing case; h = (b − a)/n with n → ∞; b → ∞ through Tf(a) = ∫_[a,b] f + Tf(b) and 0 ≤ Tf(b) ≤ c·E(b) → 0 (`MeasureTheory.intervalIntegral_tendsto_integral_Ioi`); for the families, induct on n from the zero sum, adding h·F_t at t = a + h(n + 1), by (a).

*Needs:* Mathlib `MeasureTheory.integral_smul`, `tendsto_finsetSum`, `integral_exp_neg_Ioi`, `intervalIntegral.integral_Ioi_sub_Ioi`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`, `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`, `MeasureTheory.Measure.eqOn_of_ae_eq`; Tau Ceti `TauCeti.iteratedTailIntegral_succ_eq_integral_Ioi`, `TauCeti.iteratedTailIntegral_exp_neg_mul`, `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero`, `MonotoneOn.eqOn_of_ae_eq`, `AntitoneOn.eqOn_of_ae_eq`.

**Checks.**

- T(E) = E and T(2E) = 2E, from ∫ over (z, ∞) of exp(−x) = exp(−z). The indicator 1_(−∞,0] is fading (with c = 1, as exp(−z) ≥ 1 for z ≤ 0); T sends it to z ↦ (−z)⁺ and T² to z ↦ ((−z)⁺)²/2, both again fading.
- Continuity of g cannot be dropped in (4): f = 1_(−∞,0]·E and g = 1_(−∞,0)·E are both fading, Tf = Tg, and f(0) = 1 ≠ 0 = g(0).
- On U = (0, 1), the functions f = 1_[1/2,1) and g = 1_(1/2,1) have equal integrals over every compact subinterval and differ at 1/2; f is monotone but g is not continuous, so (b) gives only equality almost everywhere.
- For h = 1, n = 2 and f = E from a = 0, R = exp(−1) + exp(−2) ≈ 0.503, while the integral over [0, 2] is 1 − exp(−2) ≈ 0.865; the difference 0.362 lies in [0, 1 − exp(−2)].

Status: (a), (c) and (4) T1; the first sentence of (b) is a general statement, proved in the route from the cited owners. Locator: OAI26lib, BSD/Cascade/Cascade.lean (decay, B, iter, Fade, fade_decay, Fade.mul, Fade.add, Fade.tails, B_decay, B_le, B_mul, fade_B, iter_succ, iter_le, iter_decay, iter_mul, iter_add, of_B_eq, of_iter_eq_decay, right, right_le, right_const, right_add, right_mul, right_succ, right_tendsto, fade_zero, iter_zero, fade_right, iter_right, right_bounds, right_lower, right_upper, integral_le_of_right, B_le_of_right); proved in the collection's Lean development, the uniqueness in (b) only for tails of fading functions (of_B_eq).

### 2.12 Moment bounds under weak convergence

Let X be a metric space with its Borel sets. For real functions g and real B, define the *moment ball* Ball(g, B) as the set of probability measures on X that integrate g with expectation at most B. Say that a continuous real f *grows sublinearly relative to* g if for every ε > 0 some C gives |f| ≤ C + εg everywhere. Prove: then so does −f; with ε = 1, f is integrable for every finite measure integrating g, dominated by C + g (`MeasureTheory.Integrable.mono'`, `MeasureTheory.integrable_const`); for continuous f with |f| ≤ a + b|v| (any real function v and real a, b), f grows sublinearly relative to v², since |b||v| ≤ εv² + b²/(4ε) (Young's inequality at exponents 2 and 2, Tau Ceti `Real.mul_le_mul_rpow_add_div_mul_rpow`). Example: on X = ℝ, for every real t, the function x ↦ max(x − t, 0) grows sublinearly relative to x ↦ x².

Now let g be continuous and nonnegative.

(a) g is lower semicontinuous, so the set of probability measures whose nonnegative integral of g is at most B is weakly closed (Tau Ceti `TauCeti.isClosed_setOfPred_lintegral_le_probabilityMeasure`). For B ≥ 0 this set is Ball(g, B), since a finite integral gives integrability; for B < 0 the ball is empty. For probability measures converging weakly along a nontrivial filter and eventually in the ball, the limit lies in the ball. The limit also lies in Ball(g, B) if the measures eventually integrate g and their expectations of g tend to B (the liminf form, Tau Ceti `TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure`).

(b) If every sublevel set {g ≤ r} is compact, the ball is compact.

(c) (5) For f continuous and growing sublinearly relative to g, the map μ ↦ ∫f dμ is continuous on Ball(g, B) for the topology of weak convergence. Hence, under the eventual membership of (a), the expectations of f converge to that of the limit.

Route. (b): Markov's inequality (`MeasureTheory.mul_meas_ge_le_integral_of_nonneg`) gives mass at most B/r off {g ≤ r} for r > 0, so the ball is tight; Prokhorov's theorem (`isCompact_closure_of_isTightMeasureSet`) and (a). (c): (a) applied to the nonnegative continuous functions C + εg ± f gives |∫f dμ − ∫f dμ₀| ≤ ε(1 + B) for μ near μ₀ in the ball.

*Needs:* Mathlib `MeasureTheory.Integrable.mono'`, `MeasureTheory.integrable_const`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `isCompact_closure_of_isTightMeasureSet`; Tau Ceti `Real.mul_le_mul_rpow_add_div_mul_rpow`, `TauCeti.isClosed_setOfPred_lintegral_le_probabilityMeasure`, `TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure`.

**Checks.**

- On X = ℝ with g(x) = x², the Dirac measures δ_n do not lie in any one ball, and the measures (1 − 1/n²)δ_0 + (1/n²)δ_n lie in Ball(g, 1), converge weakly to δ_0, and have ∫x dμ_n = 1/n → 0 = ∫x dδ_0, as (c) predicts for f(x) = x, which grows sublinearly relative to x²; for f(x) = x², which does not grow sublinearly relative to g, ∫f dμ_n = 1 does not tend to 0.
- With g = 0 on X = ℝ every sublevel set is ℝ, not compact, and Ball(0, 0) is the set of all probability measures, which is not compact (δ_n has no convergent subsequence): the compactness hypothesis of (b) is needed.
- For B < 0 the ball is empty, while the set of measures with nonnegative integral of g at most max(B, 0) = 0 contains δ_x for every x with g(x) = 0.

Status: general statement, T1. Locator: OAI26lib, BSD/Ad/Moments.lean (momentBall, isClosed_momentBall, isCompact_momentBall, Mild, Mild.neg, Mild.integrable, Mild.continuousOn, Mild.square, Mild.call, moment_closed, Mild.tendsto, moment_closed_lim); proved in the collection's Lean development.

### Examples

- The uniform partition of [0, 1] into 4 cells and its mesh count (2.7 Checks).
- The parity relation on four letters, with one binary digit and entropy log 2 (2.8 Checks).
- The integral of a function on two points against a content (2.9 Checks) and the spectral radius 3^x of 3^x(x + 1) (2.10 Checks).
- T(cE) = cE and the failure of (4) without continuity (2.11 Checks); the weak continuity of the first moment on Ball(x², 1) (2.12 Checks).

### Dependencies

2.7 needs Tau Ceti's uniform nodes and Mathlib's telescoping sums. 2.8 needs Mathlib's quotients, equivalences and cardinalities and Tau Ceti's label entropy. 2.9 needs SmoothRepresentationsOfLocalGroups §SR.1.1 and the section on integration against an additive content on a ring of sets at the end of SmoothRepresentationsOfLocalGroups Layer SR.1, with Mathlib's additive contents and Tau Ceti's fibre expansions. 2.10 needs the section on the spectral radius of a submultiplicative function on a monoid at the end of BanachAlgebras Layer 1 and Mathlib's Fekete lemma, smoothing and seminorm-from-constant constructions. 2.11 needs Mathlib's improper integrals and sum–integral comparisons and Tau Ceti's iterated tail integrals, Lebesgue differentiation on ℝ and removable discontinuities of monotone functions. 2.12 needs Mathlib's integrability, Markov's inequality and Prokhorov's theorem and Tau Ceti's Young inequality and weak lower semicontinuity. No section of this layer needs Layer 1.

## Layer 3: Gradings and stretched decay

This layer grades families of sets by natural degrees with moderately many elements of each degree, defines stretched exponential decay uniformly in a parameter, and bounds sums over a grading.

### 3.13 Gradings

Let u : I → ℝ and J_i a set for each i ∈ I.

(a) Define a *grading* of J over u as maps deg_i : J_i → ℕ such that every set {j ∈ J_i : deg_i(j) ≤ n} is finite and (i, n) ↦ #{j ∈ J_i : deg_i(j) ≤ n} is of moderate size in (i, n) ↦ |u_i| + ℓ(n) on I × ℕ. Its parameter on ΣJ is par(i, j) = |u_i| + ℓ(deg_i(j)); in it deg is of moderate size and u∘π is polynomially bounded. For w : I → ℝ write w − deg for the family (i, j) ↦ w_i − deg_i(j) on ΣJ.

(b) *Codes.* (6) Prove that maps d_i : J_i → ℕ form a grading over u exactly when there are injective maps c_i : J_i → ℕ with (i, j) ↦ c_i(j) of moderate size in (i, j) ↦ |u_i| + ℓ(d_i(j)).

(c) Operations. Let G grade J over u. (i) Any family of maps d with deg of moderate size in |u| + ℓ(d) is a grading. (ii) Along any map r : I′ → I, G grades J∘r over u∘r. (iii) If u is polynomially bounded in v, G grades J over v. (iv) For injections φ_i : K_i → J_i, deg∘φ grades K; hence subsets are graded. (v) J_i = ℕ with deg(n) = n is a grading over every u; finite sets J_i with #J_i of moderate size in u are graded by degree 0. (vi) If H grades sets L_(i,j) over par on ΣJ, then i ↦ Σ_j L_(i,j) is graded over u by deg_G(j) + deg_H(l). (vii) Gradings of J and of K over u grade J_i × K_i by the sum of the degrees.

Route. (b), ⇒: c_i(j) = ⟨d_i(j), index of j in {d_i ≤ d_i(j)}⟩, where ⟨a, b⟩ is the pairing of natural numbers (`Nat.pair_eq_pair` for injectivity), ⟨a, b⟩ < (max(a, b) + 1)² (`Nat.pair_lt_max_add_one_sq`), and the index, counted from 0, is below #{d_i ≤ d_i(j)}, of moderate size by (a); then 1.1(b). ⇐: c ≤ exp(P(|u| + ℓ(d))) injects {d_i ≤ n} into the natural numbers up to exp(P(|u_i| + ℓ(n))). (c) by (b): (i) G's codes; (ii)–(iv) restricted or composed codes; (v) c(n) = n, and an enumeration; (vi) ⟨c_G, c_H⟩, with par(i, j) + ℓ(deg_H(l)) ≤ |u_i| + 2ℓ(deg_G(j) + deg_H(l)); (vii) (ii), then (iii) by (a), then (vi), then (iv).

*Needs:* §1.1; Mathlib `Nat.pair_eq_pair`, `Nat.pair_lt_max_add_one_sq`.

**Checks.**

- J_i = ℤ with deg(j) = |j| is a grading over every u, with #{deg ≤ n} = 2n + 1; J_i = ℕ with deg ≡ 0 is not, as {deg ≤ 0} is infinite.
- The finite binary words graded by length are a grading over no u: #{deg ≤ n} = 2^(n+1) − 1 has ℓ about (n + 1)·log 2, not bounded by a polynomial in |u_i| + ℓ(n) at a fixed i. A definition using the parameter |u_i| + n in place of |u_i| + ℓ(n) would wrongly accept them.
- Empty sets J_i are graded by the empty maps, with the empty code.

Status: definition; T1. Locator: OAI26lib, BSD/Bound/Grading.lean (Grading, Grading.param, Grading.decay, moderate_deg, poly_base, Moderate.pair, exists_code, code_aux, ofCode, regrade, reindex, mono, inject, subtype, nat, ofFinite, sigma, prod); proved in the collection's Lean development.

### 3.14 Stretched decay

Let u, w : I → ℝ (the parameter and the coordinate) and f : I → [0, ∞].

(a) Define f to be *stretched* in (u, w) if for some allowance Q, for all i and all t ≥ 1 with |u_i| ≤ t and Q(t) ≤ w_i, f_i ≤ exp(−t).

(b) *Power form.* (7) Prove that f is stretched in (u, w) exactly when for some δ > 0 and some allowance Q, f_i ≤ exp(−w_i^δ) for all i with Q(|u_i|) ≤ w_i.

(c) Rules. 0 and exp(−w) are stretched in (u, w). If f is stretched in (u, w), so are: f∘r in (u∘r, w∘r) for any r; every g with g_i ≤ f_i for all i, or for all i with Q₀(|u_i|) ≤ w_i (Q₀ an allowance); f in (u, z) if z ≤ w or z_i ≤ Q₀(|u_i| + max(0, w_i)) for all i; f in (v, w) if u is polynomially bounded in v; c·f for 0 ≤ c < ∞; max(f, g), f + g and fg for g stretched in (u, w); m⁺·f for real m of moderate size in u. *Padding:* f is stretched in (u, w) exactly when it is stretched in (|u| + ℓ(w), w); so m⁺·f is stretched when m is of moderate size in |u| + ℓ(w), hence when m is polynomially bounded in |u| + |w|.

(d) Limits. If f is stretched in (u, w), r : J → I, and for every allowance Q eventually Q(|u_(r(j))|) ≤ w_(r(j)) along a filter on J, then f_(r(j)) → 0 along that filter.

(e) Series. (8) If g : I × ℕ → [0, ∞] is stretched in the parameter (i, n) ↦ u_i and the coordinate (i, n) ↦ max(w_i, n), then i ↦ Σ_n g(i, n) is stretched in (u, w). Call f on I × ℕ a *stretched sequence* over u if it is stretched in the parameter u_i and the coordinate n. Its tails (i, m) ↦ Σ_n f(i, m + n) form a stretched sequence; f(i, n) → 0 as n → ∞ for each i; and Σ_n f(i, n) < ∞ when all terms are finite. Hence, for g : I × ℕ → ℝ with g⁺ a stretched sequence over u and g(i, n) ≥ 0 for all n, n ↦ g(i, n) is summable.

Route. *Cutoff lemma:* each allowance Q has an allowance R with Q(t + ℓ(x)) ≤ x whenever t ≥ 0 and R(t) ≤ x (R(t) = C + Q(2t), with C ≥ 0 such that Q(2ℓ(x)) ≤ x for all x ≥ C, by 1.1(c); split at ℓ(x) = t). (b): Q(s) ≤ (2 + s)ⁿ, δ = 1/(n + 1), cutoff (3ⁿ + |u|)^(n+1); conversely take n > 1/δ and the cutoff Q + tⁿ. (c): 0 takes any cutoff and exp(−w) the cutoff t. With Q the cutoff of f: Q + Q₀ for a comparison on large w; Q₀(t + Q(t)) + 1 for z; Q(t + P(t)), applying f at level t + P(t), both when |u| ≤ P(|v|) and when m⁺ ≤ exp(P(|u|)); max(f, g) takes the sum of the two cutoffs; f + g ≤ 2max(f, g); for fg, g_i ≤ 1 once R(|u_i| + 1) ≤ w_i; unpadding by the cutoff lemma; the last rule by 1.1(b)(vii). (d): the allowance Q(|u| + t), and exp(−t) small. (e): with a_n = (n + 1)(n + 2), the last rule of (c) gives one allowance Q with g(i, n) ≤ exp(−t)/a_n for all n; sum with Σ 1/a_n ≤ 1; tails from m + n ≥ max(m, n); finiteness: a tail is finite by (d), then finitely many finite terms remain.

*Needs:* §1.1.

**Checks.**

- exp(−√w) is stretched in (0, w) (the power form with δ = 1/2), while 1/(1 + w⁺) is not stretched in (0, w) for w_i = i on ℕ: polynomial decay fails the power form for every δ > 0. A definition with a fixed linear threshold Q(t) = t and exp(−t) would not accept exp(−√w).
- The rule for m⁺·f needs moderate size: on ℕ with u = 0 and w_i = i, f_i = exp(−i) is stretched, but m_i = exp(i) is not of moderate size in u = 0, and m·f = 1 is not stretched.
- The coordinate max(w_i, n) in (e) is needed: g(i, n) = exp(−w_i) for n ≤ exp(w_i) and 0 after is stretched in the coordinate w_i alone, but Σ_n g(i, n) ≥ 1.

Status: definition; T1. Locator: OAI26lib, BSD/Bound/Stretched.lean (Stretched, zero, exp, reindex, of_le, of_le_of_large, lower, mono, lower_poly, sup, mul_base, mul_const, add, mul, Growth.threshold, pad, unpad, mul_moderate, mul_poly, tendsto, tsum_nat, StretchedSeq, tail, tendsto_atTop, tsum_ne_top, summable, stretched_iff); proved in the collection's Lean development.

### 3.15 Sums over a grading

Let G be a grading of J over u (3.13) and cost(i, j) = |u_i| + deg_i(j). Say that f : ΣJ → [0, ∞] *decays along* G if it is stretched in the parameter (i, j) ↦ u_i and the coordinate (i, j) ↦ deg_i(j).

(a) Every J_i is countable. The *cuts* {deg_i < n} and *layers* {deg_i = n} are finite, of moderate size in |u_i| + ℓ(n), and #{deg_i < n} ≤ exp(C(|u_i| + n)) for an allowance C. By `ENNReal.tsum_fiberwise` and the additive form of `Multipliable.tprod_mul_tprod_compl`, Σ_j f(i, j) is the sum over n of the layer sums, and equals the sum over a cut {deg_i < n} plus the layer sums from n on. If f decays along G, its layer sums and its tails (i, n) ↦ Σ over deg_i(j) ≥ n of f(i, j) are stretched sequences over u, and, for each i, Σ_j f(i, j) is finite when f(i, j) is finite for every j ∈ J_i.

(b) (9) Let F : ΣJ × ℝ → [0, ∞] be such that s ↦ F(x, s) is nonincreasing for every x; x ↦ F(x, 0) decays along G; and there is an allowance Q with F(x, Q(t)) ≤ exp(−t) for all t ≥ 1 and all x with cost(x) ≤ t. Prove that there is an allowance R with Σ_j F((i, j), R(t)) ≤ exp(−t) for all t ≥ 1 and all i with |u_i| ≤ t.

Route. (a): counts from 3.13, with ℓ(n) ≤ n; the cuts are cofinal among the finite subsets; a layer sum is at most the count times the supremum; 3.14(c) and (e). (b): take allowances S (for the tails of F(·, 0), by (a)) and C (for the cut counts); put B(t) = t⁺ + S(t⁺ + 1) + 1 and R = Q∘(B + C∘B). For t ≥ 1, |u_i| ≤ t and N = ⌈S(t + 1)⌉: the terms with deg_i(j) < N have cost at most B(t), so their sum is at most exp(C(B(t)))·exp(−B(t) − C(B(t))) ≤ exp(−(t + 1)); the rest is at most the tail of F(·, 0) at N (F nonincreasing, R ≥ 0), hence at most exp(−(t + 1)); and 2·exp(−(t + 1)) ≤ exp(−t).

*Needs:* §§1.1, 3.13 and 3.14; Mathlib `ENNReal.tsum_fiberwise`, `Multipliable.tprod_mul_tprod_compl`.

**Checks.**

- For J_i = ℕ graded by deg(n) = n, u = 0 and F((i, n), s) = exp(−n − s⁺), the hypotheses hold with Q(t) = t and the conclusion holds with R(t) = t + 1: Σ_n exp(−n − t − 1) = exp(−t − 1)/(1 − e⁻¹) ≤ exp(−t).
- The decay of F(·, 0) cannot be dropped: F((i, n), s) = exp(−s⁺) is nonincreasing in s and satisfies F(x, Q(t)) ≤ exp(−t) at every cost with Q(t) = t, but F(·, 0) = 1 does not decay along the grading of ℕ and Σ_n F((i, n), s) = ∞ for every s.
- If every J_i is empty, every F satisfies the conclusion with R = 0, the sums being empty.

Status: T1. Locator: OAI26lib, BSD/Bound/Grading/StretchedSum.lean (cost, Decays, countable, finite_below, cut, layer, cut_succ, sum_cut_succ, tendsto_cut, moderate_cut, moderate_layer, moderate_cut', Decays.layer, tsum_split, tsum_layer, Decays.tsum_ne_top, Decays.tail, decay_sum); proved in the collection's Lean development.

### Examples

- ℤ graded by |j| and ℕ graded by the identity, with their codes (3.13 Checks).
- exp(−√w) and the failure of polynomial decay (3.14 Checks).
- The geometric sums over ℕ in 3.15's Checks.

### Dependencies

3.13 needs 1.1 and Mathlib's pairing of natural numbers. 3.14 needs 1.1. 3.15 needs 1.1, 3.13, 3.14 and Mathlib's sums in [0, ∞]. No section of this layer needs Layer 2.

## What the manuscripts state

The collection's manuscripts use the words of 1.1, 1.6, 3.14 and 3.15 in their own setting; this section compares and states nothing.

- OAI26SAC4, Definition 20.1 (p. 95): a basic bound is C(B₀)e^(CT) with C independent of B₀; a moderate bound is e^(O(T)) with a constant depending on B₀, or e^(O(u)) at a larger parameter u; an unrestricted numerical index i contributes ℓ(i) = log(1 + |i|); presentations of size exp P(u) are called log-polynomial. For fixed data and u ≥ 1, its moderate and log-polynomial bounds correspond to exponential-linear and moderate size in 1.1, and ℓ enters the parameter of a grading in 3.13 the same way. This roadmap has no class for the basic bound.
- OAI26SAC3, §38.1 and Definition 38.1 (p. 269): a size parameter n ≥ 1 and polynomial bounds P with nonnegative coefficients, uniform in the index; cardinality at most exp P(n) at each index is moderate size, as in 1.1. Among its closure rules for tame families, reindexing, finite unions and change of parameter with n ≤ P(n′) match (O) and (M1) of 1.6, and zero and identity maps, differences, sums of moderate size and composites of polynomial length match (M2)–(M4). It requires further that single objects and morphisms be tame, finite direct sums, and completeness in rank. 1.6 takes a real parameter through |u|, and its rules are hypotheses on an abstract system.
- OAI26SAC2, Lemma 57.2 with its proof (p. 400): double sums converge unconditionally in cost, by grouping by the larger index and keeping half of the stretched exponential decay. 3.14(e) and 3.15(b) correspond; their routes use the summable coefficients 1/((n + 1)(n + 2)) and a split into a cut and a tail.

## Downstream consumers

- GrowthBoundsAndRankEstimatesForDepthMatricesPartII uses ℓ, the rules of 1.1(a) and (b), 1.3(a), (c) and (d), 3.13(a) and 3.13(c)(i)–(v) for weight systems, delay intervals and path counts by slack; GrowthBoundsAndRankEstimatesForDepthMatricesPartIII and GrowthBoundsAndRankEstimatesForDepthMatricesPartIV use the layers for projector counts, rank categories and the reconstruction of decaying rows.
- OperatorCostsGaugesAndLogVolume uses ℓ, 1.1(a), (b) and 1.2 (sc and moderate size at a scale).
- ControlledMatricesAndLicensedPresentations uses 1.1(a), (b), 1.2(a)–(c) and 1.3(a), (d); ControlledMatricesAndLicensedPresentationsPartII uses 1.1(a), (b) and 1.2.
- BandsAndRealizationOfWideSystems uses 1.1(a), (b) and 1.3(a).
- The end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, is reached through the later parts.

## Scope and ownership

This roadmap owns: allowances and the four uniform growth classes with their rules (1.1); moderate size at a scale (1.2); bounds over finite fibres and finite covers, including the Landau statement along a finite supremum of filters, a general statement stated here (1.3); countably tested requirements and their bornology comparison (1.4); the pointwise selector (1.5); tame systems, lawful systems, preserving functors and the pullback (1.6); uniform partitions of an interval as an application of Tau Ceti's uniform nodes (2.7); uniform equivalence relations, conditional support, digits, the entropy h, descent along surjections and digit encodings (2.8); integration of locally constant functions on a compact space as an application of the supplier section below (2.9); the roots ρ and σ as instances of the BanachAlgebras section below, with the transfer of homogeneous comparisons (2.10); fading functions, the tail operator, the uniqueness of the integrand on an open interval (a general statement stated here) and right-endpoint sums (2.11); moment balls and sublinear growth (2.12); gradings and codes (3.13); stretched decay (3.14); and sums over a grading (3.15).

Already in the libraries and cited: the Landau relations, Fekete's lemma, the Gelfand radius, smoothing and seminorm-from-constant constructions, Lebesgue differentiation, Prokhorov's theorem, Markov's inequality and the pairing of natural numbers (Mathlib); uniform nodes and the covering of an interval by uniform cells, iterated tail integrals, label entropy, compact-open contents with their integral, fibre expansions of locally constant functions, Young's inequality and weak lower semicontinuity of integrals (Tau Ceti).

Stated by other roadmaps and cited: locally constant functions with compact support, A-valued Haar measures and finite-sum integration (SmoothRepresentationsOfLocalGroups §SR.1.1). This roadmap adds two sections to suppliers: integration against an additive content on a ring of sets with a biadditive pairing, at the end of SmoothRepresentationsOfLocalGroups Layer SR.1 (2.9), and the spectral radius of a submultiplicative function on a monoid with its modification at a central element, at the end of BanachAlgebras Layer 1 (2.10).

Neighbours, compared and not used: the Wasserstein spaces and their compactness criterion (OptimalTransport §§3.3 and 3.4), which treat the cost g = d(x₀, ·)^p, where 2.12 allows any continuous nonnegative g and integrands of growth o(g). Ring-level tame structures with budgets are not treated here; the tame systems of 1.6 mark families of morphisms in a preadditive category. The weight systems, delay intervals and path counts, the depth matrices, projector counts, rank categories, strong maps and transport, and the reconstruction of decaying rows belong to GrowthBoundsAndRankEstimatesForDepthMatricesPartII, GrowthBoundsAndRankEstimatesForDepthMatricesPartIII and GrowthBoundsAndRankEstimatesForDepthMatricesPartIV.

## Exact supplier contracts

### From Mathlib

- Landau relations: `Asymptotics.IsBigO`, `Asymptotics.isBigO_top` (Analysis/Asymptotics/Lemmas.lean), `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.isBigO_sup` (Analysis/Asymptotics/Basic.lean), `Asymptotics.IsBigO.add` (Arith.lean), `Asymptotics.IsBigO.mul` (Ring.lean); `isLittleO_log_rpow_rpow_atTop` (Analysis/SpecialFunctions/Pow/Asymptotics.lean); `Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero` (Analysis/SpecialFunctions/Exp.lean); `Real.posLog_le_log_one_add`, `Real.log_one_add_le_posLog` (Analysis/SpecialFunctions/Log/PosLog.lean).
- Finite sums, products and cardinalities: `norm_sum_le`, `Finset.prod_le_pow_card`, `Finset.le_prod_of_submultiplicative_of_nonneg`, `Finset.sum_range_sub` (the additive form of `Finset.prod_range_div`), `Nat.card_sigma`, `Nat.card_pi`, `Nat.card_prod` (SetTheory/Cardinal/Finite.lean), `Fintype.card_pi` (Data/Fintype/BigOperators.lean), `Set.ncard_image_le`, `Set.ncard_prod` (Data/Set/Card.lean), `Set.prodMap_image_prod` (Data/Set/Prod.lean).
- Bornologies and filters: `Bornology.ofBounded`, `Filter.IsCountablyGenerated`.
- Categories: `CategoryTheory.Functor.mapAddHom`, `CategoryTheory.Functor.map_sum` (CategoryTheory/Preadditive/AdditiveFunctor.lean); `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc` (CategoryTheory/ComposableArrows/Basic.lean).
- Quotients and equivalences: `Setoid.correspondence`, `Setoid.quotientKerEquivOfSurjective` (Order/Setoid/Basic.lean), `Equiv.sigmaFiberEquiv`, `Equiv.sigmaEquivProdOfEquiv`, `Equiv.piEquivPiSubtypeProd`.
- Contents and locally constant functions: `MeasureTheory.AddContent`, `MeasureTheory.IsSetRing.addContent_of_union` (MeasureTheory/Measure/AddContent.lean), `MeasureTheory.IsSetRing` (MeasureTheory/SetSemiring.lean), `IsClosed.isCompact`, `LocallyConstant.range_finite`.
- Submultiplicative sequences and seminorms: `Submultiplicative`, `Submultiplicative.tendsto_lim` (Fekete's lemma for nonnegative submultiplicative sequences, Analysis/Subadditive.lean), `tendsto_atTop_ciInf`, `smoothingFun` (Analysis/Normed/Unbundled/SmoothingSeminorm.lean), `seminormFromConst`, `tendsto_seminormFromConst` (Analysis/Normed/Unbundled/SeminormFromConst.lean), `gelfandRadius` (Analysis/Normed/Algebra/GelfandRadius.lean).
- Limits of finite sums: `tendsto_finsetSum` (the additive form of `tendsto_finsetProd`, Topology/Algebra/Monoid.lean).
- Integrals: `MeasureTheory.integral_smul`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (MeasureTheory/Integral/Bochner/Basic.lean), `integral_exp_neg_Ioi` (Analysis/SpecialFunctions/ImproperIntegrals.lean), `intervalIntegral.integral_Ioi_sub_Ioi`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`, `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral` (Analysis/SumIntegralComparisons.lean), `MeasureTheory.Measure.eqOn_of_ae_eq` (MeasureTheory/Measure/OpenPos.lean), `MeasureTheory.Integrable.mono'`, `MeasureTheory.integrable_const`, `isCompact_closure_of_isTightMeasureSet` (Prokhorov's theorem for a Hausdorff space with its Borel sets, MeasureTheory/Measure/Prokhorov.lean).
- Sums in [0, ∞] and pairing: `ENNReal.tsum_fiberwise`, `Multipliable.tprod_mul_tprod_compl`, `Nat.pair_eq_pair`, `Nat.pair_lt_max_add_one_sq` (Data/Nat/Pairing.lean).

### From Tau Ceti

- `TauCeti.uniformNode` with `TauCeti.uniformNode_zero`, `TauCeti.uniformNode_self`, `TauCeti.uniformNode_succ_sub`, `TauCeti.uniformNode_monotone`, `TauCeti.le_uniformNode`, `TauCeti.uniformNode_le` (TauCeti/NumericalAnalysis/Enclosure/ProjectionConstants.lean); `TauCeti.exists_lt_mem_Icc_add_natCast_mul` (TauCeti/Algebra/Order/Floor/UniformMesh.lean).
- `Finset.prod_le_prod_of_nonneg_of_le` (TauCeti/Algebra/Order/BigOperators/GroupWithZero/Finset.lean).
- `TauCeti.labelEntropy` (TauCeti/InformationTheory/LabelEntropy.lean): the sum of negMulLog of the masses of the fibres of a label into a finite type.
- `LocallyConstant.eq_sum_indicator_fiberClopens_of_finite_range` (TauCeti/Topology/LocallyConstant/CompactSupport.lean); `TauCeti.CompactOpensAddContent` and `TauCeti.CompactOpensAddContent.integral` (TauCeti/MeasureTheory/Measure/CompactOpensAddContent), compared in 2.9.
- `TauCeti.iteratedTailIntegral`, `TauCeti.iteratedTailIntegral_succ_eq_integral_Ioi` (TauCeti/MeasureTheory/Integral/IteratedTailIntegral/Basic.lean), `TauCeti.iteratedTailIntegral_exp_neg_mul` (Evaluation.lean in the same directory).
- `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero` (TauCeti/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean): a locally integrable function on ℝ with zero integral over every interval vanishes almost everywhere.
- `MonotoneOn.eqOn_of_ae_eq`, `AntitoneOn.eqOn_of_ae_eq` (TauCeti/MeasureTheory/Function/Monotone.lean): on a bounded open interval, a monotone function almost everywhere equal to a continuous one equals it everywhere.
- `Real.mul_le_mul_rpow_add_div_mul_rpow` (TauCeti/Analysis/MeanInequalities.lean), Young's inequality with a parameter ε.
- `TauCeti.isClosed_setOfPred_lintegral_le_probabilityMeasure`, `TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure` (TauCeti/MeasureTheory/Measure/LowerSemicontinuousLintegral.lean), for a pseudometric space with its open sets measurable and a lower semicontinuous integrand.

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups

- §SR.1.1: locally constant functions with compact support, A-valued Haar measures and finite-sum integration, of which 2.9 is the scalar-function, module-valued-content form on a compact space.
- A section the package adds, at the end of Layer SR.1 (expected §SR.1.6), *Integration against an additive content on a ring of sets*: for a ring 𝒦 of subsets of a set S (Mathlib `MeasureTheory.IsSetRing`), additive commutative monoids V, W and N, a pairing β : V × W → N additive in each variable and zero when either argument is zero, and an additive content μ : 𝒦 → W (Mathlib `MeasureTheory.AddContent`), there is a unique additive map I from the finite sums Σ_i v_i·1_(K_i) (K_i ∈ 𝒦, v_i ∈ V) to N with I(v·1_K) = β(v, μ(K)); it sends every such sum to Σ_i β(v_i, μ(K_i)), overlaps among the K_i allowed; it is R-linear when V and N are modules over a semiring R and β is R-linear in v; and, for V and N nonunital nonassociative semirings, I is multiplicative exactly when β(v, μ(K))·β(w, μ(L)) = β(vw, μ(K ∩ L)) for all v, w ∈ V and K, L ∈ 𝒦. Instances: the compact clopens of a topological space, whose finite sums are the compactly supported locally constant functions; §SR.1.1's finite-sum integration against an A-valued Haar measure (W = A, the compact opens of a Hausdorff group); Tau Ceti `TauCeti.CompactOpensAddContent.integral` (W a commutative semiring, V = N a W-module, β(m, a) = a·m, on a Hausdorff space). Route: refine the K_i by a common partition of their union inside the ring (Tau Ceti `Finpartition.exists_forall_le_or_disjoint`, applied in the generalized Boolean algebra of the members of 𝒦), so that every part lies in 𝒦 and in or outside each K_i; additivity of μ and biadditivity of β give the value on a sum from its values on the parts, hence independence of the expansion, additivity and uniqueness; products by (v·1_K)(w·1_L) = vw·1_(K∩L). Needs Mathlib `MeasureTheory.IsSetRing`, `MeasureTheory.AddContent`, `MeasureTheory.addContent_biUnion`, and Tau Ceti `Finpartition.exists_forall_le_or_disjoint`.

### From TauCetiRoadmap.BanachAlgebras

- A section the package adds, at the end of Layer 1 (expected §1.5), *Spectral radius of a submultiplicative function on a monoid*: let M be a monoid and p : M → ℝ with p ≥ 0, p(1) = 1 and p(xy) ≤ p(x)p(y). Then p(xⁿ)^(1/n) converges (Fekete's lemma, Mathlib `Submultiplicative.tendsto_lim` for n ↦ p(xⁿ)) to r(x) = inf over n ≥ 1 of p(xⁿ)^(1/n); 0 ≤ r ≤ p; r(xᵏ) = r(x)ᵏ for k ∈ ℕ; r(xy) ≤ r(x)r(y) when xy = yx; r is the largest s with 0 ≤ s ≤ p and s(xⁿ) = s(x)ⁿ for n ≥ 1; and for a > r(x) some C > 0 has p(xⁿ) ≤ C·aⁿ for all n ∈ ℕ. *Modification at an element:* for u ∈ M central with p(u) > 0, the sequence p(xuⁿ)/p(u)ⁿ (n ∈ ℕ) is nonincreasing with limit its infimum σ(x) (Mathlib `tendsto_atTop_ciInf`); 0 ≤ σ ≤ p and σ(xu) = p(u)σ(x), and σ is the largest function with these two properties; σ(x)p(u) ≤ p(xu); if p(uⁿ) = p(u)ⁿ for all n, then σ(1) = 1 and σ(xy) ≤ σ(x)σ(y). Commutation is used only for r(xy) ≤ r(x)r(y), and centrality of u only for σ(xy) ≤ σ(x)σ(y). Instances: for a seminormed ring A with ‖1‖ = 1 and p = ‖·‖ on its multiplicative monoid, r is Mathlib's `gelfandRadius`; for a ring seminorm with value 1 at 1 on a commutative ring, r is `smoothingFun` and σ is `seminormFromConst`. Route: p(x^(m+n)) ≤ p(xᵐ)p(xⁿ) and Fekete; powers along kn; the growth constant from one n with p(xⁿ)^(1/n) < a; maximality from s(x) = s(xⁿ)^(1/n) ≤ p(xⁿ)^(1/n) and s(x) = s(xuⁿ)/p(u)ⁿ ≤ p(xuⁿ)/p(u)ⁿ; σ(xy) is at most the term at 2n, which is at most the product of the terms at n since u is central.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math, folder lean/OAI), commit 0364b3e, 2026; files under lean/OAI/NumberTheory/BirchSwinnertonDyer as named at each section. Machine-written, not refereed.
- [OAI26SAC2] OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, 2026, Lemma 57.2 (p. 400). Machine-written, not refereed.
- [OAI26SAC3] OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, 2026, §38.1 and Definition 38.1 (p. 269). Machine-written, not refereed.
- [OAI26SAC4] OpenAI, *Synthetic arithmetic cohomology IV. L-functions of abelian varieties*, 2026, Definition 20.1 (p. 95). Machine-written, not refereed.
