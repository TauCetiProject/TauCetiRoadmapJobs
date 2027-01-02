# Roadmap: bands and realization of wide systems

**Summary.** The result this roadmap ultimately serves: for an abelian variety over a number field, the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points, and the leading coefficient takes its predicted value, proved from named inputs in LeadingTermsOfLFunctionsOfAbelianVarieties. It is reached through the later parts BandsAndRealizationOfWideSystemsPartII to BandsAndRealizationOfWideSystemsPartVII and further roadmaps of the family, which build Laurent functors, meromorphic sections and principal parts on the objects fixed here.

Let C be a preadditive category and V a set of places, possibly empty or infinite. A *pole* is a finitely supported a : V → ℝ, and deg a is the sum of its values. A *band* is a family of objects B[k, l) indexed by two real depths, zero when l ≤ k, with transitions lowering both endpoints, such that for k ≤ l ≤ m the maps B[l, m) → B[k, m) → B[k, l) form a kernel–cokernel pair. A *wide system* has thresholds c⁺ and c⁻, a band B_v at each place, an object E(a) for each pole, and, when deg a ≥ c⁺, increases E(a) → E(b) for a ≤ b and restrictions E(a) → B_v[k, l) for k ≤ −a(v). For a single-coordinate increase from a to b at a place v, the increase and the restriction E(b) → B_v[−b(v), −a(v)) form a kernel–cokernel pair if deg a ≥ c⁺, and the restriction is monic if deg a ≤ c⁻ and deg b ≥ c⁺.

The headline theorems:

- *Increases.* If deg a ≥ c⁺ and a ≤ b, the increase E(a) → E(b) is a monomorphism, and a map into E(b) factors through it exactly when its restrictions to the bands B_v[−b(v), −a(v)) all vanish.
- *Joint detection.* If V ≠ ∅, deg a ≤ c⁻ and deg b ≥ c⁺, with a and b in any order, a map into E(b) whose restrictions to all the bands B_v[−b(v), −a(v)) vanish is zero.
- *Frames.* Wide data with chosen splittings of the band sequences and increase pairs and chosen retractions of the detecting restrictions form a wide system; every split wide system has such a frame.
- *Tame fees.* A toll is a monotone map ℝ → ℝ with image unbounded above and below; a fee is a family of tolls fixing 0 at all but finitely many places. A family of fees is tame when, after any reindexing to a parameter polynomially bounding the old one, payment and back-payment keep small families of poles small; it is tame as soon as the supports of its payments of the zero pole form a small family and, after any such reindexing, its tolls at places of moderate weight preserve moderate size under evaluation and back-payment.

Tau Ceti supplies kernel–cokernel pairs; Mathlib splittings, the splitting lemma and restricted products; GrowthBoundsAndRankEstimatesForDepthMatrices the polynomial bounds and moderate size that measure sizes and tameness. GeneralAlgebraicKTheory receives from this roadmap the exact interval diagrams over a linearly ordered set, of which bands are the case ℝ.

Below, Layer 1 builds tolls and fees, Layer 2 bands and wide systems (also with poles in any linearly ordered abelian group), Layer 3 frames, Layer 4 sizes, small families and tameness, and Layer 5 dilations.

## Conventions

- **Numbering.** The other parts of the family cite this roadmap by short references §1–§13 with clause letters. Section k of that numbering is section L.k here, L being its layer, and the clause letters and the headline numbers (1)–(8) are kept.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | tolls; fees |
  | §§3–6 | 2.3–2.6 | exact interval diagrams; wide data and wide systems; increases at several places; updates at negated depths |
  | §7 | 3.7 | frames |
  | §§8–10 | 4.8–4.10 | sizes; small families; tame tolls and fees |
  | §11 | 5.11 | dilations |
  | §12 | the section *Comparison with the manuscript* after the supplier contracts | the manuscript's wide systems |
  | §13 | 3.13 | index of kernel–cokernel pairs, splittings and the basic structures |
  | — | 2.14, 4.10(f) | poles in a linearly ordered abelian group; infima of tame families |

- **Composition.** Composites are written g∘f, first f. In Layers 2 and 3, C is a preadditive category (Mathlib `CategoryTheory.Preadditive`); no kernels, cokernels, zero object or biproducts are assumed. A *kernel–cokernel pair* is Tau Ceti `TauCeti.IsKernelCokernelPair` of the short complex (Mathlib `CategoryTheory.ShortComplex`) formed by two maps once their composite is shown to vanish.
- **Places and poles.** V is a set of places, arbitrary (possibly empty or infinite) except where a hypothesis is stated. A pole is a finitely supported a : V → ℝ (Mathlib `Finsupp`), with the pointwise order, sum, maximum ⊔ and minimum ⊓. Write supp a for its support, δ_v(x) for the pole equal to x at v and 0 elsewhere (Mathlib `Finsupp.single`), and a[v ↦ x] for the update at v (Mathlib `Finsupp.update`). The degree deg a = Σ_v a(v) is Mathlib `Finsupp.degree`: additive, with deg δ_v(x) = x (Mathlib `Finsupp.degree_single`), and monotone (Mathlib `Finsupp.sum_le_sum_index` with identity summands). Since a[v ↦ x] = a + δ_v(x − a(v)), deg a[v ↦ x] = deg a + x − a(v). For a ≤ b: a ≤ b[v ↦ x] when x ≥ a(v), a[v ↦ x] ≤ b when x ≤ b(v), and a[v ↦ x] ≤ b[v ↦ y] when x ≤ y (Mathlib `update_le_update_iff`).
- **Poles and depths have opposite signs.** A restriction at a pole a reads the objects B_v[k, l) with k ≤ −a(v). Witness, in the projective-line wide system of the worked examples: the pole δ_∞(2) allows sections with a pole of order at most 2 at ∞, the polynomials of degree at most 2, whose expansions in t = 1/x begin at t^(−2), that is at depth −2; so δ_∞(2) restricts to B_∞[k, l) exactly for k ≤ −2.
- **Growth notation.** For an index set I and u, f : I → ℝ, write f ≼ u when f is polynomially bounded in u, and say that f is moderate in u when it has moderate size in u, both uniformly over I, in the sense of GrowthBoundsAndRankEstimatesForDepthMatrices §1(a): with an allowance P (a nonnegative nondecreasing function on ℝ with P(x) ≤ (2 + x)ⁿ for x ≥ 0 and some n), |f_i| ≤ P(|u_i|), respectively log(1 + |f_i|) ≤ P(|u_i|), for all i. These are Landau bounds along the top filter of I (Mathlib `Asymptotics.IsBigO`, `Asymptotics.isBigO_top`). In Layer 4, (G1) is the calculus of polynomial bounds (constants, reindexing, change of parameter: its §1(b)(i), (ii) and (v)), (G2) that of moderate size (its §1(b)(i)–(iii) and (v)), (G3) the arithmetic of moderate size (its §1(b)(iii) and (iv)), and (G4) sums of moderate size over finite fibres, the parameter pulled back along the projection (its §3(a)). That roadmap is cited by its sections §1–§15 in the L.k reading of the first bullet: its Layer 1 holds §§1–6, so GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 is its §1 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.3 its §3.
- **Universes.** V is a type of any universe. In Layer 4 the places V and the index sets I and J lie in one universe, over which tameness quantifies; the formal library takes the lowest universe.
- **Statuses.** Every section carries a status. *T1*: a complete derivation from the statements of this roadmap, the cited declarations of Mathlib and Tau Ceti and the cited statements of GrowthBoundsAndRankEstimatesForDepthMatrices. *General statement* marks an item stated in its natural generality and derived here by the route given; the formal library proves the instance the item names. The results of 1.1–5.11 and 3.13 are proved in the formal library OAI26lib at the files named. These are deductions here and have no declaration there: the zero composites in 2.3(b) and 2.4(c)(ii); the description of a single-coordinate increase in 2.4(b); uniqueness, the converse and the empty-interval remark in 2.5(d); the identification of the retraction in 3.7(c); the five-clause form, the comparison of indexing and the recovery in 2.3(b); the identities ht_h(a) = Σ_v φ_v(|a(v)|) and d(a, b) = ht_h(a − b) in 4.8(a), with what follows from the latter; the general rescaling of monotone maps in 5.11(c); and the checks of V = ∅ in 1.2 and 2.4 and of a = b and of the need for V ≠ ∅ in 2.5. The explicit poles in 2.4(e) are the witnesses of the existence proofs. The sections 2.14 and 4.10(f), the Checks and the worked examples are this roadmap's and not the collection's.
- **Sources.** OAI26lib is the collection's formal library; its locators are files under P4 = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P4, with W = P4/Wide, followed by declaration names in plain type, relative to the namespace OAI.NumberTheory.BirchSwinnertonDyer.BSD.P4.Wide. OAI26SAC3 is the manuscript, cited by section, definition and printed page, in the comparison only.
- **Formal statements.** The companion Lean file states the headline statements (1)–(8) and the general statements of 1.1 and 2.5(a) against the pinned Mathlib and Tau Ceti. A toll is a monotone map ℝ → ℝ with coinitial and cofinal range; a fee is a family of tolls fixing 0 outside a finite set, the restricted product of 1.2(a); a diagram is a functor from ℝᵒᵈ × ℝᵒᵈ; wide data form one structure carrying the thresholds, the family of diagrams, the objects E(a) for all poles and the increases and restrictions with their laws; and the pairs of 2.3(b) and 2.4(c) are short complexes built from the zero composites. The moderate-size class is written there by its defining inequality, a simple definition that the supplier's definition replaces by deletion.

## Layer 1: Tolls and fees

### 1.1 Tolls

(a) *General statement.* Let L be a lattice. The order endomorphisms f of L (Mathlib `OrderHom`) whose image is coinitial and cofinal (Mathlib `IsCoinitial`, `IsCofinal`), so that for each y some x, x′ satisfy f(x) ≤ y ≤ f(x′), form a submonoid of the monoid of order endomorphisms under composition (Mathlib `OrderHom.mul_eq_comp`, `OrderHom.one_eq_id`) and a sublattice for the pointwise order. Composition of order endomorphisms is monotone in each argument (Mathlib `OrderHom.comp_mono`), hence so is the product of these maps. Define a *toll* as the case L = ℝ: a monotone f : ℝ → ℝ such that for each y some x, x′ satisfy f(x) ≤ y ≤ f(x′). Write f·g = f∘g and 1 = id.

(b) *General statement.* Let d : L → M be an order anti-isomorphism of lattices, regarded as an order isomorphism from L to Mᵒᵈ. Then f ↦ d∘f∘d⁻¹ is an order anti-isomorphism from the order endomorphisms of L to those of M: it is Mathlib `OrderIso.arrowCongr` of d and d followed by the inverse of Mathlib `OrderHom.dualIso`. It preserves the identity and composition (Mathlib `OrderHom.dual_comp`), exchanges pointwise maxima and minima, and exchanges the conditions that the image be cofinal and that it be coinitial, so it restricts to the maps of (a). Define the *reflection* of a toll f as f°(x) = −f(−x), the case d = negation on ℝ. Then f° is a toll, 1° = 1, (f·g)° = f°·g°, (f ⊔ g)° = f° ⊓ g°, (f ⊓ g)° = f° ⊔ g°, f°(−x) = −f(x), and g ≤ f with x ≤ y gives f°(x) ≤ g°(y).

(c) *General statement.* For an ordered abelian group G, t ↦ σ_t with σ_t(x) = x + t (Mathlib `OrderIso.addRight`) is an injective homomorphism from G to the order automorphisms of G under composition; σ_s ≤ σ_t pointwise if and only if s ≤ t; and conjugation by negation sends σ_t to σ_(−t). For G = ℝ the σ_t are tolls, the *shifts*: σ_0 = 1, σ_(s+t) = σ_s·σ_t and σ_t°(s) = s − t.

API of tolls:

- Two tolls are equal when they agree at every real, and a toll is determined by its underlying monotone map, so the tolls are a subset of Mathlib `OrderHom` on ℝ.
- The tolls form a monoid under composition and a lattice under the pointwise order, with multiplication monotone in each argument, restricted from the order endomorphisms of ℝ (a).
- Reflection is an order-reversing monoid automorphism of the tolls, equal to its own inverse, f°° = f (b); t ↦ σ_t embeds (ℝ, +) into the tolls (c).

Poles and depths have opposite signs: a restriction at a pole a starts at a depth k ≤ −a(v) (2.4(a)). As f°(−x) = −f(x), the reflection f° acts on depths k = −x as f acts on pole values x; 2.6(b) is where it first enters.

Route (T1). (a) Given y, choose x with f(x) ≤ y and z with g(z) ≤ x; then f(g(z)) ≤ y, and likewise above. For f ⊔ g take x, z with f(x) ≤ y and g(z) ≤ y and evaluate at x ⊓ z; f ⊔ g ≥ f gives the other side; dually for f ⊓ g. (b) Two order reversals cancel; the image of d∘f∘d⁻¹ is d of the image of f; d exchanges joins with meets and upper with lower bounds. The last claim is f°(x) ≤ g°(x) ≤ g°(y). (c) x + s ≤ x + t for all x if and only if s ≤ t, and −(−x + t) = x − t. (OAI26lib, W/Fee.lean: Toll with its monoid and lattice instances, Toll.edge, Toll.shift.)

**Checks.**

- The floor x ↦ ⌊x⌋ is a toll: it is monotone and its image ℤ is coinitial and cofinal in ℝ. It is neither injective nor surjective, so the tolls form a monoid and not a group, and a definition of tolls as order automorphisms of ℝ would exclude it. The function arctan is monotone with bounded image and is not a toll.
- The reflection of the floor is the ceiling, −⌊−x⌋ = ⌈x⌉: at x = 1/2 it takes the value 1, while ⌊1/2⌋ = 0. The plausible wrong reflection x ↦ f(−x) is antitone: for the floor it takes 0 at 0 and −1 at 1/2.
- For the shift by 1, σ_1°(0) = −σ_1(0) = −1, so σ_1° = σ_(−1), as (c) says.

*Status:* definitions; T1; the general statements of (a) (submonoid and sublattice), (b) and (c).

*Needs:* Mathlib `OrderHom`, `OrderHom.comp_mono`, `OrderHom.mul_eq_comp`, `OrderHom.one_eq_id`, `IsCoinitial`, `IsCofinal`, `OrderHom.dualIso`, `OrderIso.arrowCongr`, `OrderHom.dual_comp`, `OrderIso.addRight`.

### 1.2 Fees

(a) *General statement.* Let M_v (v ∈ V) be monoids carrying lattice orders, and N_v ⊆ M_v submonoids closed under binary maxima and minima. The restricted product of the M_v relative to the N_v over the cofinite filter (Mathlib `RestrictedProduct` with `Filter.cofinite`: families x with x_v ∈ N_v for all but finitely many v; the same in (b)) is closed under pointwise maxima and minima, and its multiplication is monotone in each argument when that of every M_v is. Define a *fee* as an element of the case M_v = the tolls, N_v = the tolls fixing 0: a family f = (f_v) of tolls with f_v(0) = 0 off a finite set. So the fees form a monoid with a lattice order, multiplication monotone in each argument.

(b) *General statement.* Let monoids M_v act on sets X_v with base points *_v, and let N_v ⊆ M_v be submonoids fixing *_v. The restricted product relative to the N_v acts coordinatewise on the families (x_v) with x_v = *_v off a finite set. If moreover the M_v and X_v are lattices, N_v is closed under binary maxima and minima, and in every factor f ≤ g and x ≤ y give f·x ≤ g·y, (f ⊔ g)·x = f·x ⊔ g·x and (f ⊓ g)·x = f·x ⊓ g·x, then the same hold coordinatewise. *Payment* is the case X_v = ℝ, *_v = 0, with tolls acting by evaluation: for a fee f and a pole a, pay_f(a) is the pole v ↦ f_v(a(v)). Then pay_1(a) = a, pay_(f·g)(a) = pay_f(pay_g(a)), pay_(f⊔g)(a) = pay_f(a) ⊔ pay_g(a), pay_(f⊓g)(a) = pay_f(a) ⊓ pay_g(a), and pay_f(a) ≤ pay_g(b) whenever f ≤ g and a ≤ b.

(c) The *shift* by a pole a is the fee σ_a with (σ_a)_v = σ_(a(v)). It satisfies pay_(σ_a)(b) = b + a, σ_0 = 1, σ_(a+b) = σ_a·σ_b, and σ_a ≤ σ_b if and only if a ≤ b.

API of fees:

- Two fees are equal when their tolls agree at every place; products, maxima and minima are taken place by place.
- A fee is the same as a family of tolls with v ↦ f_v(0) finitely supported, the restricted-product description of (a).
- Payment is a monoid action of the fees on the poles, monotone in both arguments and compatible with maxima and minima (b); a ↦ σ_a is an injective monoid homomorphism from the poles, under addition, to the fees, and an order embedding (c).

Route (T1). (a) Off the union of the two exceptional finite sets both components lie in N_v, hence so do their maximum and minimum; monotonicity is componentwise. Maxima and minima of tolls fixing 0 fix 0, and 1.1(a) gives monotonicity. (b) f_v·x_v = *_v off the union of the two finite exceptional sets, and the laws hold coordinatewise; for tolls, f_v(a(v)) ≤ g_v(a(v)) ≤ g_v(b(v)). (c) (σ_a)_v(0) = a(v) vanishes off supp a; the rest is 1.1(c) place by place. (OAI26lib, W/Fee.lean: Fee with its monoid and lattice instances, Fee.pay, Fee.pay_mono, Fee.shift.)

**Checks.**

- V = ∅: the only fee is the empty family and the only pole is 0, and every statement of the section holds trivially.
- V infinite: the unit fee, every shift σ_a and the constant family with every toll x ↦ 2x are fees. The constant family with every toll σ_1 is not: it moves 0 at every place, and its payment of the zero pole would be the constant function 1, which is not finitely supported.
- For places v ≠ w, a = δ_v(1) + δ_w(−2) and b = δ_w(3): pay_(σ_a)(b) = δ_v(1) + δ_w(1) = b + a.

*Status:* definitions; T1; the general statements of (a) and (b).

*Needs:* §1.1; Mathlib `Finsupp`, `Finsupp.single`, `RestrictedProduct`, `Filter.cofinite`.

### Examples

The shifts σ_t, the floor and the ceiling are tolls, and so are the dilation tolls x ↦ sx for s > 0 of 5.11. The shifts σ_a by poles and the constant families of dilation tolls are fees; the constant family of σ_1 on an infinite V is not.

### Dependencies

1.1 needs Mathlib only; 1.2 needs 1.1 and Mathlib's finitely supported functions and restricted products.

## Layer 2: Exact interval diagrams and wide systems

In this layer and in Layer 3, C is a preadditive category.

### 2.3 Exact interval diagrams

(a) A *diagram with zero reversed intervals* in C is a functor B from ℝᵒᵈ × ℝᵒᵈ, as a thin category, to C (Mathlib `CategoryTheory.Functor`) such that B[k, l) is a zero object (Mathlib `CategoryTheory.Limits.IsZero`) whenever l ≤ k. Its maps B[k, l) → B[k′, l′) for k′ ≤ k and l′ ≤ l are the *transitions* τ; equivalently, such a diagram is given by objects and transitions satisfying the identity and composition laws.

(b) An *exact interval diagram*, or *band*, is such a diagram B for which, for all k ≤ l ≤ m, the transitions B[l, m) → B[k, m) → B[k, l) form a kernel–cokernel pair (Tau Ceti `TauCeti.IsKernelCokernelPair`); the first is the *suffix inclusion*, the second the *prefix projection*, and their composite vanishes because it factors through the zero object B[l, l). The following are deductions here.
- For maps i : A → D₁ and p : D₁ → D₂ of C with p∘i = 0, the short complex they form is a kernel–cokernel pair if and only if i is monic, p is epic, every map killed by p factors through i, and every map killing i factors through p.
- The restriction of a band B to the intervals with k ≤ l is the case P = ℝ, A(i, j) = B[−j, −i), of the exact interval diagrams over a linearly ordered set P of GeneralAlgebraicKTheory §5.15, the section this roadmap adds to that roadmap (see the supplier contracts below). Conversely, B is recovered from this restriction by extending by zero objects to the reversed intervals, up to the natural isomorphism that is the identity on the intervals with k ≤ l.

(c) In a band, B[k, l) → B[k′, l) is monic for k′ ≤ k and every l, and B[k, l) → B[k, l′) is epic for l′ ≤ l and every k.

API of bands:

- Transitions compose and are identities when both endpoints are kept (a); maps into and out of the objects of reversed intervals are zero.
- The suffix inclusions are monomorphisms and the prefix projections epimorphisms, and every transition lowering only the first endpoint is monic, every one lowering only the second is epic (b), (c).
- Kernel and cokernel factorizations through the pair of (b) come from Tau Ceti `TauCeti.IsKernelCokernelPair.lift` and `TauCeti.IsKernelCokernelPair.desc`.

Route (T1). (b) The composite factors through the zero object B[l, l). A kernel–cokernel pair gives the five clauses (Tau Ceti `TauCeti.IsKernelCokernelPair.mono_f`, `TauCeti.IsKernelCokernelPair.epi_g`, `TauCeti.IsKernelCokernelPair.lift`, `TauCeti.IsKernelCokernelPair.desc`); conversely Mathlib `CategoryTheory.Limits.KernelFork.IsLimit.ofι` and `CategoryTheory.Limits.CokernelCofork.IsColimit.ofπ` build the two universal properties, uniqueness coming from monicity and epicity. For the indexing: a componentwise increase of (i, j) lowers both endpoints of [−j, −i), the object A(i, i) = B[−i, −i) is zero, and A(i, j) → A(i, k) → A(j, k) is the pair of (b) at −k ≤ −j ≤ −i. For the recovery: on intervals with k ≤ l the extension has the objects and transitions of B, on reversed intervals both have zero objects, and maps into or out of a zero object are unique; so identities on the former and the unique isomorphisms on the latter form a natural isomorphism. (c) If k ≤ l, the map is the suffix inclusion for k′ ≤ k ≤ l; otherwise its source is zero. If k ≤ l′, it is the prefix projection for k ≤ l′ ≤ l; otherwise its target is zero. (OAI26lib, P4/WideBasic.lean: SES for the five clauses, BandData, BandData.Exact, Band, Band.mono_tr, Band.epi_tr.)

**Checks.**

- A decreasing filtration (F^s)_(s∈ℝ) of an object W of an abelian category (F^s ⊇ F^t for s ≤ t) gives the band B[k, l) = F^k/F^(max(k, l)), with transitions induced by the inclusions; the pair of (b) is F^l/F^m → F^k/F^m → F^k/F^l. For W = K((t)) over a field K and F^s = t^⌈s⌉·K[[t]], dim B[k, l) is the number of integers in [k, l): dim B[0, 1/2) = 1, dim B[1/2, 1) = 0 and dim B[−1/2, 3/2) = 2, and the dimensions are additive over k ≤ l ≤ m.
- Vanishing on empty intervals follows from exactness: for k = l = m the pair is (1, 1), whose composite must vanish, so B[k, k) = 0. Vanishing on strictly reversed intervals does not: adding to a band a nonzero summand at a single interval [k₀, l₀) with l₀ < k₀, with all transitions into and out of it zero, keeps the functor laws and every pair of (b), but violates (a).
- The monicity clause of the five-clause form cannot be dropped: i : ℚ → 0 and p : 0 → 0 satisfy the other four clauses, and i is not a kernel of p.
- The transitions lower both endpoints. Tau Ceti `TauCeti.IntervalDiagram`, Pardon's interval diagrams, has maps to subintervals [s′, t′] ⊆ [s, t], which raise the lower endpoint, and carries no exactness condition; it is a different object.

*Status:* definitions; T1.

*Needs:* Tau Ceti `TauCeti.IsKernelCokernelPair`, `TauCeti.IsKernelCokernelPair.mono_f`, `TauCeti.IsKernelCokernelPair.epi_g`, `TauCeti.IsKernelCokernelPair.lift`, `TauCeti.IsKernelCokernelPair.desc`; Mathlib `CategoryTheory.Functor`, `CategoryTheory.Limits.IsZero`, `CategoryTheory.Limits.KernelFork.IsLimit.ofι`, `CategoryTheory.Limits.CokernelCofork.IsColimit.ofπ`, `CategoryTheory.Limits.KernelFork.IsLimit.lift'`; GeneralAlgebraicKTheory Layer 5 (its section on exact interval diagrams over a linearly ordered set).

### 2.4 Wide data and wide systems

(a) *Wide data* over (V, C) consist of two reals, the *high threshold* c⁺ and the *low threshold* c⁻, with no relation assumed between them; a diagram B_v as in 2.3(a) for every place v; an object E(a) for every pole a; *increases* inc_(a,b) : E(a) → E(b) for deg a ≥ c⁺ and a ≤ b; and *restrictions* (the collection's reads) ρ_v[a; k, l) : E(a) → B_v[k, l) for deg a ≥ c⁺, v ∈ V, l ∈ ℝ and k ≤ −a(v). As deg is monotone, a ≤ b and deg a ≥ c⁺ give deg b ≥ c⁺, and b ≤ a and deg a ≤ c⁻ give deg b ≤ c⁻. The laws are: inc_(a,a) = 1 and inc_(b,c)∘inc_(a,b) = inc_(a,c); ρ_v[b; k, l)∘inc_(a,b) = ρ_v[a; k, l) for a ≤ b and k ≤ −b(v); and τ∘ρ_v[a; k, l) = ρ_v[a; k′, l′) for k′ ≤ k ≤ −a(v) and l′ ≤ l. Write ρ_v[a; l) for ρ_v[a; −a(v), l).

(b) A pole b is a *single-coordinate increase* (the collection's bump) of a at v if a ≤ b and a(w) = b(w) for all w ≠ v; equivalently, b = a[v ↦ y] with y ≥ a(v). For fixed v this relation is reflexive and transitive; a[v ↦ y] is a single-coordinate increase of a[v ↦ x] at v when x ≤ y; a[v ↦ x] is one of a when a(v) ≤ x; and a is one of a[v ↦ x] when x ≤ a(v).

(c) Wide data are *exact* if (i) every B_v is a band; (ii) (*increase*) for deg a ≥ c⁺ and b a single-coordinate increase of a at v, the pair E(a) → E(b) → B_v[−b(v), −a(v)), formed by inc_(a,b) and ρ_v[b; −a(v)), is a kernel–cokernel pair; and (iii) (*detection*) for deg a ≤ c⁻, deg b ≥ c⁺ and b a single-coordinate increase of a at v, the restriction ρ_v[b; −a(v)) : E(b) → B_v[−b(v), −a(v)) is a monomorphism. A *wide system* over (V, C) is exact wide data.

(d) Wide data are *split* if for every v and all k ≤ l ≤ m the transitions B_v[l, m) → B_v[k, m) → B_v[k, l) admit a splitting of short complexes (Mathlib `CategoryTheory.ShortComplex.Splitting`), each pair of (ii) admits one, and each restriction of (iii) is a split monomorphism (Mathlib `CategoryTheory.IsSplitMono`). Split wide data are exact, and their wide system is called *split*. So thresholds, objects E(a) and B_v[k, l), and maps inc, ρ and τ satisfying the laws of (a) and of 2.3(a) and the three splitting conditions form a split wide system with exactly these thresholds and objects. If all E(a) and all B_v[k, l) are zero objects, every choice of the maps satisfies all these conditions.

(e) *Raising and lowering.* For wide data, a pole a and a place v, the pole a[v ↦ max(c⁺ − deg a + a(v), a(v))] has degree at least c⁺ and is a single-coordinate increase of a at v; and the pole a[v ↦ min(c⁻ − deg a + a(v), a(v))] has degree at most c⁻, and a is a single-coordinate increase of it at v. Hence, if V ≠ ∅, every pole lies below a pole of degree at least c⁺; and if V has at least two elements, then for every pole a and place v there is b ≥ a with deg b ≥ c⁺ and b(v) = a(v).

(f) *Short restrictions vanish.* For wide data, deg a ≥ c⁺, k ≤ −a(v) and l ≤ −a(v): ρ_v[a; k, l) = 0.

(g) In a wide system, for deg a ≥ c⁺ and v ∈ V there is l ∈ ℝ with ρ_v[a; l) a monomorphism. Hence two maps f, g : Z → E(a) with ρ_v[a; l)∘f = ρ_v[a; l)∘g for all l ∈ ℝ are equal.

API of wide data:

- The poles of degree at least c⁺ are closed upward and those of degree at most c⁻ downward (a); the increases form a functor from the poles of degree at least c⁺, ordered pointwise, to C.
- The restrictions are natural in the pole (along increases) and in the interval (along transitions) (a), and vanish on intervals ending at or before −a(v) (f).
- A wide system carries a band at each place (2.4(c)(i); 3.13(k)), and its sections at a pole of degree at least c⁺ are detected by the restrictions at any single place (g).

Route (T1). (b) A pole b ≥ a that agrees with a away from v is a[v ↦ b(v)] with b(v) ≥ a(v); the converse, reflexivity, transitivity and the other three assertions follow from the conventions on updates. (c) The composite in (ii) is ρ_v[a; −b(v), −a(v)), which is zero by (f). (d) Tau Ceti `TauCeti.IsKernelCokernelPair.of_splitting`; a split monomorphism is monic (Mathlib `CategoryTheory.IsSplitMono.mono`); for zero objects, parallel maps agree, Mathlib `CategoryTheory.ShortComplex.Splitting.ofIsZero` splits, and the zero map retracts. (e) The degrees are deg a + max(c⁺ − deg a, 0) ≥ c⁺ and deg a + min(c⁻ − deg a, 0) ≤ c⁻; then (b); raise at any place, respectively at a place other than v. (f) ρ_v[a; k, l) = τ∘ρ_v[a; l), whose target B_v[−a(v), l) is zero. (g) By (e), a is a single-coordinate increase at v of a pole b with deg b ≤ c⁻; apply (iii) and take l = −b(v). (OAI26lib, P4/WideBasic.lean: Data, Bump, Data.Exact, Data.IsSplit, Data.IsSplit.exact, Wide, raise, lower, exists_high_ge, raise_away, short_read, exists_detect, read_ext; W/TreeWireFill.lean: Shape.Laws, Shape.Fill, laws_zero.)

**Checks.**

- V = ∅: the conditions (i)–(iii) are empty, the only pole is 0 and E(0) is arbitrary; so 2.5(e) assumes V ≠ ∅. Both c⁻ < c⁺ and c⁺ ≤ c⁻ are allowed.
- The objects E(a) with deg a < c⁺ enter no map and no condition: replacing them by arbitrary objects gives again a wide system, split if the original one was.
- If V ≠ ∅ and c⁺ ≤ c⁻, every pole a with c⁺ ≤ deg a ≤ c⁻ has E(a) = 0: a is a single-coordinate increase of itself, and detection makes E(a) → B_v[−a(v), −a(v)) = 0 a monomorphism. In the projective-line wide system with one place (worked examples), c⁺ = −1 ≤ c⁻ = −1/2, and indeed E(a) = 0 for −1 ≤ a ≤ −1/2.
- Raising, computed: for c⁺ = 0 and a = δ_v(1) + δ_w(−3), of degree −2, raising at v gives a[v ↦ max(0 + 2 + 1, 1)] = δ_v(3) + δ_w(−3), of degree 0.

*Status:* definitions; T1.

*Needs:* §2.3; Tau Ceti `TauCeti.IsKernelCokernelPair`, `TauCeti.IsKernelCokernelPair.of_splitting`; Mathlib `Finsupp.degree`, `Finsupp.sum_le_sum_index`, `Finsupp.update`, `update_le_update_iff`, `CategoryTheory.ShortComplex.Splitting`, `CategoryTheory.ShortComplex.Splitting.ofIsZero`, `CategoryTheory.SplitMono`, `CategoryTheory.IsSplitMono.mono`.

### 2.5 Increases at several places

X is a wide system over (V, C).

(a) *Induction on single-coordinate increases; general statement.* Let Q be a partially ordered set, a : V → Q, and P a property of the functions V → Q that differ from a at finitely many places, such that P(a) holds and P(c) implies P(c[v ↦ y]) whenever a ≤ c, v ∈ V and c(v) ≤ y. Then P(b) holds for every such b ≥ a. For Q = ℝ and a pole a these functions are the poles, and c[v ↦ y] with c(v) ≤ y is the general single-coordinate increase of c at v.

(b) **(1)** For deg a ≥ c⁺ and a ≤ b, the increase inc_(a,b) is a monomorphism.

(c) For deg a ≥ c⁺, a ≤ b, a map x : Z → E(a), a place v and l ∈ ℝ: ρ_v[b; l)∘inc_(a,b)∘x = 0 if and only if ρ_v[a; l)∘x = 0.

(d) **(2)** *The increase as the common kernel of the restrictions.* Let deg a ≥ c⁺, a ≤ b and x : Z → E(b). If ρ_v[b; −a(v))∘x = 0 for every v ∈ V, then x = inc_(a,b)∘y for a map y : Z → E(a), unique by (1). Conversely, ρ_v[b; −a(v))∘inc_(a,b) = 0 for every v. Where a(v) = b(v) the condition is empty, the target B_v[−b(v), −a(v)) being zero.

(e) **(3)** *Joint detection.* Let V ≠ ∅, deg a ≤ c⁻ and deg b ≥ c⁺, with no order assumed between a and b, and let x : Z → E(b). If ρ_v[b; −a(v))∘x = 0 for every v ∈ V, then x = 0.

(f) *Epimorphic restrictions.* Let deg a ≥ c⁺, v a place and l ∈ ℝ with deg a[v ↦ −l] ≥ c⁺. Then ρ_v[a; l) : E(a) → B_v[−a(v), l) is an epimorphism.

Route (T1). (a) Induct on a finite set S containing the places where a and b differ, for all b at once (Mathlib `Finset.induction_on`): for S = ∅, b = a; for S = S′ ∪ {v} put c = b[v ↦ a(v)], so that a ≤ c, c differs from a only inside S′, and b = c[v ↦ b(v)] with c(v) ≤ b(v). (b) By (a): inc_(a,a) = 1; in the step, inc_(a,b) = inc_(c,b)∘inc_(a,c) with deg c ≥ c⁺, and inc_(c,b) is monic by 2.4(c)(ii). (c) ρ_v[b; l)∘inc_(a,b) = ρ_v[a; −b(v), l) = τ∘ρ_v[a; l) by 2.4(a), and τ is monic by 2.3(c), as −b(v) ≤ −a(v). (d) Apply (a) to the property of b: if a ≤ b, every x : Z → E(b) with ρ_w[b; −a(w))∘x = 0 for all w factors through inc_(a,b). At a, y = x. In the step (a ≤ c, b a single-coordinate increase of c at v): ρ_v[b; −c(v))∘x = τ∘ρ_v[b; −a(v))∘x = 0, so x = inc_(c,b)∘y by the kernel property of 2.4(c)(ii); by (c), ρ_w[c; −a(w))∘y = 0 for all w; the property at c gives y = inc_(a,c)∘z, so x = inc_(a,b)∘z. The converse: ρ_v[b; −a(v))∘inc_(a,b) = ρ_v[a; −b(v), −a(v)) = 0 by 2.4(a) and (f). (e) Pick v; by 2.4(e) take c with deg c ≥ c⁺, a single-coordinate increase of a at v, and put m = b ⊔ c. By (c) and τ (−c(w) ≤ −a(w)), ρ_w[m; −c(w))∘inc_(b,m)∘x = 0 for all w, so (2) for c ≤ m gives inc_(b,m)∘x = inc_(c,m)∘y. By (c) for (c, m) and for (b, m), ρ_v[c; −a(v))∘y = 0; detection 2.4(c)(iii) for (a, c) gives y = 0, so inc_(b,m)∘x = 0 and x = 0 by (1). (f) If l ≤ −a(v) the target is zero. Otherwise a is a single-coordinate increase at v of a′ = a[v ↦ −l], with deg a′ ≥ c⁺ and −a′(v) = l, and by 2.4(c)(ii) for (a′, a), ρ_v[a; l) is the second map of a kernel–cokernel pair, an epimorphism. (OAI26lib, W/Inc.lean: bump_induction, mono_inc, inc_constraint, inc_kernel, detect, epi_read.)

**Checks.**

- a = b in (2): every target B_v[−a(v), −a(v)) is zero and y = x.
- In (3), V ≠ ∅ cannot be dropped: for V = ∅ the hypothesis is empty, the only pole is 0, and E(0) may be any nonzero object (2.4, Checks).
- In the projective-line wide system with V = {0, ∞}, c⁺ = 0 and c⁻ = −1/2 (worked examples), take a = δ_0(−1) + δ_∞(1/4), of degree −3/4, and b = 0, of degree 0, so that a and b are not comparable. E(b) is spanned by the constant 1; the restriction at 0 to B_0[0, 1) sends 1 to 1, and the target at ∞, B_∞[0, −1/4), is zero. So the restriction at the single place 0 already detects, as (3) requires.
- In the same system, a = 0 and b = δ_∞(2): the increase pair of (2) is E(a) = ⟨1⟩ → E(b) = ⟨1, x, x²⟩ → B_∞[−2, 0) = ⟨t^(−2), t^(−1)⟩, of dimensions 1, 3, 2, with x ↦ t^(−1), x² ↦ t^(−2) and 1 ↦ 0.

*Status:* T1; the general statement of (a).

*Needs:* §§2.3 and 2.4; Mathlib `Finset.induction_on`.

### 2.6 Updates at negated depths

(a) For a pole a, a place v and k ∈ ℝ, write a[v ↦ −k] for the update at the negated depth (Mathlib `Finsupp.update`). Then a[v ↦ a(v)] = a and a[v ↦ −k][v ↦ −l] = a[v ↦ −l] (Mathlib `Finsupp.update_idem`); a ≤ b and k ≤ −a(v) give a ≤ b[v ↦ −k]; a ≤ b and k ≤ l give a[v ↦ −l] ≤ b[v ↦ −k] (Mathlib `update_le_update_iff`); and for k ≤ l, a[v ↦ −k] is a single-coordinate increase of a[v ↦ −l] at v (2.4(b)).

(b) *Payment at an update.* Let f be a fee and a, b poles with pay_f(a) ≤ b. If k′ ≤ f_v°(k), then pay_f(a[v ↦ −k]) ≤ b[v ↦ −k′].

(c) Let V have at least two elements. For wide data, a place v, a pole a and x ∈ ℝ, there is a pole b with deg b ≥ c⁺, a[v ↦ x] ≤ b and b(v) = x; and for every k ∈ ℝ there is a pole b ≥ a with deg b[v ↦ −k] ≥ c⁺.

(d) **(4)** In a wide system, if deg a[v ↦ −k] ≥ c⁺ and deg a[v ↦ −l] ≥ c⁺ (k and l in either order), then ρ_v[a[v ↦ −k]; l) : E(a[v ↦ −k]) → B_v[k, l) is an epimorphism. If V has at least two elements, then for every place v and all k, l ∈ ℝ there is a pole a with deg a ≥ c⁺ and −a(v) = k for which ρ_v[a; l) : E(a) → B_v[k, l) is an epimorphism.

(e) In a wide system, for k ≤ l and deg a[v ↦ −l] ≥ c⁺, the pair E(a[v ↦ −l]) → E(a[v ↦ −k]) → B_v[k, l) is the kernel–cokernel pair of 2.4(c)(ii) for the single-coordinate increase a[v ↦ −k] of a[v ↦ −l] at v.

Route (T1). (b) At v the claim is f_v(−k) ≤ −k′, that is k′ ≤ −f_v(−k) = f_v°(k); at w ≠ v it is pay_f(a)(w) ≤ b(w). (c) 2.4(e) for a[v ↦ x], raised at a place other than v; for the second statement take such a b′ for x = −k and put b = a ⊔ b′, so that b′ ≤ b[v ↦ −k] by (a). (d) 2.5(f) applies to the pole a[v ↦ −k], since a[v ↦ −k][v ↦ −l] = a[v ↦ −l]. For the existence, (c) for the zero pole and the depth max(k, l) gives b; b[v ↦ −k] and b[v ↦ −l] lie above b[v ↦ −max(k, l)] by (a); take a = b[v ↦ −k]. (e) The targets agree: −a[v ↦ −k](v) = k and −a[v ↦ −l](v) = l. (OAI26lib, W/Inc.lean: anchor and its lemmas, Fee.anchor_pay, Data.at_pole, Data.anchor_high, anchor_epi, exists_epi_read, ses_read, anchor_ses.)

**Checks.**

- The existence in (4) needs two places. For V = {v}, a pole is a real number a(v) = deg a, so a pole with deg a ≥ c⁺ and −a(v) = k exists only for k ≤ −c⁺.
- In the projective-line wide system with V = {0, ∞} and c⁺ = 0, for v = ∞, k = 5 and l = 7 the route gives b = δ_0(7) and a = δ_0(7) + δ_∞(−5), of degree 2; E(a) is spanned by x^(−7), x^(−6), x^(−5), of orders 7, 6, 5 at ∞, and the restriction to B_∞[5, 7) = ⟨t⁵, t⁶⟩ sends x^(−5) ↦ t⁵, x^(−6) ↦ t⁶ and x^(−7) ↦ 0: an epimorphism.
- Payment at an update, computed: for the shift fee f = σ_(δ_v(1)), a = 0, b = δ_v(1) and k = 2, f_v°(2) = 1, and with k′ = 1, pay_f(a[v ↦ −2]) = δ_v(−1) ≤ δ_v(−1) = b[v ↦ −1].

*Status:* T1.

*Needs:* §§1.1, 1.2, 2.4 and 2.5; Mathlib `Finsupp.update`, `Finsupp.update_idem`, `update_le_update_iff`.

### 2.14 Poles in a linearly ordered abelian group

*General statement.* Let Γ be a linearly ordered abelian group (Mathlib `AddCommGroup`, `LinearOrder`, `IsOrderedAddMonoid`). A Γ-pole is a finitely supported a : V → Γ, with deg a = Σ_v a(v) (Mathlib `Finsupp.degree`), monotone by Mathlib `Finsupp.sum_le_sum_index`. Define diagrams indexed by Γᵒᵈ × Γᵒᵈ with zero reversed intervals, Γ-bands, Γ-wide data with thresholds c⁺, c⁻ ∈ Γ, exactness and splitness by the clauses of 2.3(a)–(b) and 2.4(a)–(d), with Γ in place of ℝ. Then the following hold over Γ, by the routes written for ℝ, which use only the addition, the linear order, maxima and minima of Γ: 2.3(b) (the five-clause form; the case P = Γ of GeneralAlgebraicKTheory §5.15 and the recovery by extension by zero) and 2.3(c); 2.4(b) and (e)–(g); 2.5, with (1), (2) and (3); and 2.6(a) and (c)–(e), with (4). The sections 2.3–2.6 are the case Γ = ℝ; the case Γ = ℤ covers the integral poles of the manuscript's Definition 40.1 (see the comparison after the supplier contracts). Payment at an update, 2.6(b), is stated over ℝ only, fees being families of real tolls.

Route (T1). Read each route of 2.3–2.6 with Γ in place of ℝ; every step is an identity or an inequality of the additive group, an instance of the linear order (the case split of 2.3(c) uses that any two depths are comparable), or a maximum or minimum (the raising and lowering of 2.4(e)). (OAI26lib states the case Γ = ℝ.)

**Checks.**

- Γ = ℤ, the projective-line wide system with V ⊆ {0, ∞} nonempty and integral poles (worked examples): E(a) has dimension max(deg a + 1, 0), and c⁺ = c⁻ = −1 make it a split wide system; every pole of degree −1 has E(a) = 0, as the Check of 2.4 requires when c⁺ ≤ c⁻. With real poles the floors cost up to one unit at each place, and the thresholds become c⁺ = #V − 2 and c⁻ = −1/2.
- Linearity is needed for 2.3(c). Over ℤ² with the product order, a lattice-ordered abelian group that is not linear, adding a nonzero summand Z at one interval [k₀, l₀) with k₀ = (1, 0) and l₀ = (0, 1) incomparable, with zero transitions into and out of it, keeps all the conditions of 2.3(a)–(b), since neither l₀ ≤ k₀ nor k₀ ≤ l₀; but the transition to [(0, 0), l₀) is zero on Z and is not monic.

*Status:* general statement; T1.

*Needs:* §§2.3, 2.4, 2.5 and 2.6; Mathlib `Finsupp.degree`, `Finsupp.sum_le_sum_index`, `IsOrderedAddMonoid`; GeneralAlgebraicKTheory Layer 5 (its section on exact interval diagrams over a linearly ordered set).

### Examples

The filtration bands of 2.3 (Checks), and the projective-line wide systems of the worked examples: with real poles and V ⊆ {0, ∞} nonempty, c⁺ = #V − 2 and c⁻ = −1/2; with integral poles (2.14), c⁺ = c⁻ = −1. The zero wide system, with all objects zero, is split for every choice of thresholds (2.4(d)).

### Dependencies

2.3 needs Tau Ceti's kernel–cokernel pairs, Mathlib's functors, zero objects and the constructors of kernel and cokernel limits, and GeneralAlgebraicKTheory Layer 5 for the comparison of indexing. 2.4 needs 2.3. 2.5 needs 2.3 and 2.4. 2.6 needs 1.1, 1.2, 2.4 and 2.5; only 2.6(b) uses Layer 1. 2.14 needs 2.3–2.6 and GeneralAlgebraicKTheory Layer 5.

## Layer 3: Frames

### 3.7 Frames

(a) A *frame* of a diagram B as in 2.3(a) is a choice, for all k ≤ l ≤ m, of a splitting of the short complex B[l, m) → B[k, m) → B[k, l) (Mathlib `CategoryTheory.ShortComplex.Splitting`). A frame of wide data X is a choice of a frame of each B_v; for deg a ≥ c⁺ and b a single-coordinate increase of a at v, of a splitting of the short complex E(a) → E(b) → B_v[−b(v), −a(v)); and for deg a ≤ c⁻, deg b ≥ c⁺ and b a single-coordinate increase of a at v, of a retraction of ρ_v[b; −a(v)) (Mathlib `CategoryTheory.SplitMono`). A frame of a band or of a wide system is a frame of its underlying data.

**(5)** A diagram as in 2.3(a) with a frame is a band. Wide data with a frame are split, hence a wide system. Split wide data admit a frame.

(b) For a splitting (r, s) of a short complex with maps i, p in a preadditive category, i∘r + s∘p = 1 (Mathlib `CategoryTheory.ShortComplex.Splitting.id`) and r∘s = 0 (Mathlib `CategoryTheory.ShortComplex.Splitting.s_r`). A map f into the middle object killed by p factors through i as i∘(r∘f), and a map f out of it killing i factors through p as (f∘s)∘p.

(c) *The splitting lemma* (Mathlib `CategoryTheory.Limits.isBilimitBinaryBiconeOfIsSplitEpiOfKernel`: in a preadditive category a split epimorphism with a kernel splits), in the form used here: let i : A → D₁ and p : D₁ → D₂ satisfy p∘i = 0, let r be a retraction of i and s a section of p, and let every map killed by p factor through i. Then (i, p) is a kernel–cokernel pair, and Tau Ceti `TauCeti.IsKernelCokernelPair.splittingOfSection` gives for s the splitting (r∘(1 − s∘p), s); its retraction is r∘(1 − s∘p) for every retraction r of i.

(d) *Suffix retractions and prefix sections.* Let F be a frame of a diagram B as in 2.3(a). For k′ ≤ k and every l, the transition B[k, l) → B[k′, l) has as retraction that of the splitting of F for k′ ≤ k ≤ l if k ≤ l, and 0 if l < k. For l′ ≤ l and every k, the transition B[k, l) → B[k, l′) has as section that of the splitting of F for k ≤ l′ ≤ l if k ≤ l′, and 0 if l′ < k.

(e) *General statement.* For a linearly ordered abelian group Γ as in 2.14, frames of Γ-diagrams and of Γ-wide data are defined by (a), and (5), (b), (c) and (d) hold for them, by the same routes.

Route (T1). (5) 2.4(d) with Tau Ceti `TauCeti.IsKernelCokernelPair.of_splitting`; for the last statement choose each splitting or retraction. (b) Compose i∘r + s∘p = 1 with f on either side. (c) The map 1 − s∘p is killed by p, so 1 − s∘p = i∘g for some g; then g = r∘(1 − s∘p), i∘g + s∘p = 1 and g∘i = 1, so (g, s) is a splitting, and Tau Ceti `TauCeti.IsKernelCokernelPair.of_splitting` applies; the splitting of `TauCeti.IsKernelCokernelPair.splittingOfSection` has the same section and its retraction is the unique g with i∘g = 1 − s∘p. (d) In the zero cases the source, respectively the target, of the transition is a zero object (2.3(a)). (e) As for ℝ. (OAI26lib, W/Frame.lean: BandData.Basis, Data.Basis, BandData.Basis.exact, Data.Basis.isSplit, Data.IsSplit.basis, Splitting.into, Splitting.out, Splitting.factor_i, Splitting.factor_p, Splitting.s_r, Splitting.adjust, BandData.Basis.suffix, BandData.Basis.prefix.)

**Checks.**

- Two unrelated one-sided inverses do not form a splitting, and (c) corrects them. In ℚ-vector spaces let i : ℚ → ℚ², x ↦ (x, 0), p : ℚ² → ℚ, (x, y) ↦ y, r(x, y) = x and s(y) = (y, y). Then i∘r + s∘p sends (0, 1) to (1, 1), not (0, 1), and r∘s(1) = 1 ≠ 0; the corrected retraction g = r∘(1 − s∘p) is (x, y) ↦ x − y, with i∘g + s∘p = 1, g∘i = 1 and g∘s = 0.
- For zero objects every pair splits with r = 0 and s = 0 (Mathlib `CategoryTheory.ShortComplex.Splitting.ofIsZero`), so the zero wide system carries the zero frame.
- The projective-line wide systems of the worked examples are split: every map is a partial identity on monomial bases, and the splittings and retractions are the complementary partial identities.

*Status:* definitions; T1.

*Needs:* §§2.3, 2.4 and 2.14; Mathlib `CategoryTheory.ShortComplex.Splitting`, `CategoryTheory.ShortComplex.Splitting.id`, `CategoryTheory.ShortComplex.Splitting.s_r`, `CategoryTheory.SplitMono`, `CategoryTheory.SplitEpi`, `CategoryTheory.Limits.isBilimitBinaryBiconeOfIsSplitEpiOfKernel`; Tau Ceti `TauCeti.IsKernelCokernelPair.of_splitting`, `TauCeti.IsKernelCokernelPair.splittingOfSection`.

### 3.13 Kernel–cokernel pairs, splittings and the basic structures

An index of the vocabulary of Layers 2 and 3 with the clause letters the family uses. In (a)–(c), C is a preadditive category.

(a) *Kernel–cokernel pair*: for i : A → D₁ and p : D₁ → D₂ with p∘i = 0, Tau Ceti `TauCeti.IsKernelCokernelPair` of the short complex A → D₁ → D₂; unfolded in 2.3(b).
(b) *Splitting of a short complex*: Mathlib `CategoryTheory.ShortComplex.Splitting`, as used in 2.4(d) and 3.7; r∘s = 0 is 3.7(b).
(c) The short complex *splits* if it has a splitting (a proposition, no data), the conflations of Tau Ceti `TauCeti.ConflationClass.split`; it is then a kernel–cokernel pair by Tau Ceti `TauCeti.IsKernelCokernelPair.of_splitting`.
(d) Diagram with zero reversed intervals: 2.3(a).
(e) Exact interval diagram (band): 2.3(b).
(f) Wide data: 2.4(a).
(g) Single-coordinate increase: 2.4(b).
(h) Pole of degree at least c⁺, and pole of degree at most c⁻: 2.4(a).
(i) Split wide data: 2.4(d).
(j) Wide system: 2.4(c).
(k) The band of a wide system X at v: the diagram B_v with condition 2.4(c)(i) at v.
(l) Transitivity of single-coordinate increases at a fixed place: 2.4(b), from transitivity of ≤ (Mathlib `LE.le.trans`) and of agreement off v (Mathlib `Set.EqOn.trans`).
(m) Raising and lowering: the first two statements of 2.4(e).

(OAI26lib, P4/WideBasic.lean: SES, Splitting, Splits, Splits.ses, BandData, BandData.Exact, Data, Bump, Data.High, Data.Low, Data.IsSplit, Data.Exact, Wide.band, Bump.trans, Data.raise, Data.lower.)

*Status:* definitions; T1.

*Needs:* §§2.3, 2.4 and 3.7; Tau Ceti `TauCeti.IsKernelCokernelPair`, `TauCeti.IsKernelCokernelPair.of_splitting`, `TauCeti.ConflationClass.split`; Mathlib `CategoryTheory.ShortComplex.Splitting`, `LE.le.trans`, `Set.EqOn.trans`.

### Examples

The ℚ² correction of 3.7 (Checks); the monomial frames of the projective-line wide systems; the zero frame of the zero wide system.

### Dependencies

3.7 needs 2.3, 2.4 and, for (e), 2.14. 3.13 needs 2.3, 2.4 and 3.7.

## Layer 4: Sizes and tameness

In this layer h : V → ℝ is any function, I an index set and u : I → ℝ; growth is measured as in the Conventions.

### 4.8 Sizes of sets of places and of poles

(a) For a finite set S of places, H_h(S) = Σ_(v∈S) (1 + |h(v)|), the counting measure of S with weights 1 + |h(v)|. For a pole a put ht_h(a) = H_h(supp a) + Σ_(v∈supp a) |a(v)|. Deduction: ht_h(a) = Σ_v φ_v(|a(v)|), with φ_v(0) = 0 and φ_v(t) = t + 1 + |h(v)| for t > 0. *General statement:* for weights w_v ≥ 0, d(a, b) = Σ_v (w_v·[a(v) ≠ b(v)] + |a(v) − b(v)|), the sum of the weighted Hamming distance and the ℓ¹ distance, is a metric on poles. Deduction: for w_v = 1 + |h(v)|, d(a, b) = ht_h(a − b), so ht_h(a) = d(a, 0); the symmetry of d is ht_h(−a) = ht_h(a) from (b), and its triangle inequality follows from (6). No condition is put on h; in applications a finite place gets the size of the rational prime below it.

(b) H_h(S) ≥ 0 and ht_h(a) ≥ 0; H_h(∅) = 0, H_h({v}) = 1 + |h(v)| and ht_h(0) = 0; #S ≤ H_h(S); H_h(S) ≤ H_h(T) for S ⊆ T; |h(v)| ≤ H_h(S) for v ∈ S; H_h(S ∪ T) ≤ H_h(S) + H_h(T); H_h(supp a) ≤ ht_h(a); |deg a| ≤ ht_h(a); |a(v)| ≤ ht_h(a) for every v; ht_h(δ_v(x)) ≤ 1 + |h(v)| + |x|; and ht_h(−a) = ht_h(a).

**(6)** *Triangle inequality.* This is an instance of the subadditivity of sums of increasing subadditive functions vanishing at 0, for the φ_v of (a): if poles a, b, c satisfy |c(v)| ≤ |a(v)| + |b(v)| for every v, then ht_h(c) ≤ ht_h(a) + ht_h(b). In particular ht_h(a + b) ≤ ht_h(a) + ht_h(b).

API of sizes:

- H_h is a nonnegative, monotone, subadditive function of finite sets of places, at least their cardinality; ht_h is a nonnegative even function of poles vanishing only at 0, bounding the size of the support, the degree and every value (b).
- ht_h satisfies the triangle inequality (6), and d(a, b) = ht_h(a − b) is a metric (a).

Route (T1). (a) Each term of d is symmetric and satisfies the triangle inequality, and d vanishes only on equal poles; the sum is finite because a − b is finitely supported. (b) The summands of H_h are at least 1 (Mathlib `Finset.card_nsmul_le_sum` and `Finset.single_le_sum`, the additive forms of `Finset.pow_card_le_prod` and `Finset.single_le_prod`); monotonicity by Mathlib `Finset.sum_le_sum_of_subset_of_nonneg`; unions by Mathlib `Finset.sum_union_inter`; |deg a| by Mathlib `Finset.abs_sum_le_sum_abs`; each |a(v)| is 0 or counted in ht_h(a); ht_h(δ_v(x)) is 0 for x = 0 and 1 + |h(v)| + |x| otherwise; −a has the support and the absolute values of a. (6) Extend φ_v by 0 to negative arguments; it then vanishes at 0 and is increasing and subadditive on all of ℝ. Apply Mathlib `Finsupp.sum_le_sum_index` to |c| ≤ |a| + |b|, then Tau Ceti `Finsupp.sum_add_index_le`. (OAI26lib, W/Height.lean: placeHeight, height and their lemmas, height_triangle, height_add.)

**Checks.**

- For places v ≠ w with h(v) = 2 and h(w) = −3: H_h({v, w}) = 3 + 4 = 7 and ht_h(δ_v(1/2) + δ_w(−1)) = 7 + 3/2 = 17/2.
- ht_h is not homogeneous, so it is no norm: for h = 0, ht_h(δ_v(1)) = 2 while ht_h(δ_v(2)) = 3 ≠ 4. It counts places: for h = 0, ht_h(Σ_(i≤n) δ_(v_i)(1/n²)) = n + 1/n, while the ℓ¹ norm of this pole is 1/n.
- (6) is sharp: for h = 0 and v ≠ w, ht_h(δ_v(1)) = ht_h(δ_w(1)) = 2 and ht_h(δ_v(1) + δ_w(1)) = 4.

*Status:* definitions; T1; the metric statement of (a), a general statement.

*Needs:* Mathlib `Finsupp`, `Finset.card_nsmul_le_sum`, `Finset.single_le_sum`, `Finset.sum_le_sum_of_subset_of_nonneg`, `Finset.sum_union_inter`, `Finset.abs_sum_le_sum_abs`, `Finsupp.sum_le_sum_index`; Tau Ceti `Finsupp.sum_add_index_le`.

### 4.9 Small families

(a) A family (S_i)_(i∈I) of finite sets of places is *small* (for h and u) if i ↦ H_h(S_i) is moderate in u; a family (a_i)_(i∈I) of poles is *small* if i ↦ ht_h(a_i) is moderate in u.

(b) Constant families of sets are small. If (S_i) is small for u, it is small for every w : I → ℝ with u ≼ w, and (S_(r(j)))_(j∈J) is small for u∘r for every r : J → I. If (S_i) and (T_i) are small, so are (S_i ∪ T_i) and every (R_i) with R_i ⊆ S_i; i ↦ #S_i is moderate in u; and i ↦ h(v_i) is moderate in u whenever v_i ∈ S_i for all i. If i ↦ h(v_i) is moderate in u, then ({v_i}) is small.

(c) Constant families of poles, in particular the zero family, are small; smallness passes to every w with u ≼ w and to (a_(r(j))) for u∘r. If (a_i) is small, then (supp a_i) is small, and i ↦ deg a_i and i ↦ a_i(v_i), for any places v_i, are moderate in u. If (a_i) and (b_i) are small and |c_i(v)| ≤ |a_i(v)| + |b_i(v)| for all i and v, then (c_i) is small. Hence (−a_i), (a_i + b_i), (a_i − b_i), (a_i ⊔ b_i), (a_i ⊓ b_i), every (c_i) with a_i ≤ c_i ≤ b_i, and every (c_i) with c_i(v) ∈ {a_i(v), b_i(v)} for all i and v, are small. If i ↦ h(v_i) and i ↦ x_i are moderate in u, then (δ_(v_i)(x_i)) is small, and so is (a_i[v_i ↦ x_i]) for (a_i) small.

(d) (S_i) is small if i ↦ #S_i is moderate in u and (i, v) ↦ h(v), on the pairs with v ∈ S_i, is moderate in (i, v) ↦ u(i). (a_i) is small if (supp a_i) is small and (i, v) ↦ a_i(v), on the pairs with v ∈ supp a_i, is moderate in (i, v) ↦ u(i).

Route (T1). (b) (G2) for constants, change of parameter and reindexing, and domination through 4.8(b); (G3) for unions and for 1 + |h(v_i)|. (c) The same; then H_h(supp a), |deg a| and |a(v)| are at most ht_h(a); the triangle case by (6), (G3) and (G2); the sandwich by c_i(v) ≤ |b_i(v)| and −c_i(v) ≤ |a_i(v)|; the other cases directly; a single place by ht_h(δ_v(x)) ≤ 1 + |h(v)| + |x|; an update takes the values of a_i or of δ_(v_i)(x_i). (d) (G4) applied to 1 + |h(v)|, respectively to |a_i(v)| (#supp a_i being moderate by (b)); then (G3). (OAI26lib, W/Height.lean: SmallSet, SmallPole and their lemmas, moderate_finset_sum, SmallSet.mk, SmallPole.mk.)

**Checks.**

- For u = 0, moderate in u means bounded, and a family of poles is small exactly when its sizes ht_h(a_i) are bounded.
- For I = ℕ and u_i = i, the poles δ_v(2^i) form a small family, since ht_h(δ_v(2^i)) = 1 + |h(v)| + 2^i and log(2 + |h(v)| + 2^i) grows linearly in i; so does any family whose sizes grow exponentially. The poles δ_v(exp(exp(i))) do not, as log(1 + exp(exp(i))) ≥ exp(i) is bounded by no allowance in i.

*Status:* definitions; T1.

*Needs:* §4.8; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3.

### 4.10 Tame tolls and fees

(a) *Back-payment.* For a toll f and y ∈ ℝ, the property f(−n) ≤ y of natural numbers n is monotone in n and holds for some n; its least witness n_f(y), a discrete generalized inverse, is characterised by n_f(y) ≤ m if and only if f(−m) ≤ y (Mathlib `Nat.find_le_iff`, Tau Ceti `TauCeti.leastENatBound_le_iff_of_monotone`). Put back_f(y) = −n_f(y). Then f(back_f(y)) ≤ y; back_f(y) = 0 if f(0) ≤ y; and |back_f(y)| ≤ |x| + 1 whenever f(x) ≤ y. Put far_f(l) = −back_f(−l); then l ≤ f°(far_f(l)). For a fee f and a pole a, back_f(a) is the pole v ↦ back_(f_v)(a(v)), and pay_f(back_f(a)) ≤ a.

(b) *Tests.* A family (f_i)_(i∈I) of tolls *passes the test* at u if for all x, y : I → ℝ moderate in u the families i ↦ f_i(x_i) and i ↦ back_(f_i)(y_i) are moderate in u. A family (f_i)_(i∈I) of fees on V passes the test at (h, u) if for every family (a_i) of poles that is small for h and u, the families (pay_(f_i)(a_i)) and (back_(f_i)(a_i)) are small. A family of tolls is *tame* at u, respectively a family of fees is tame at (h, u), if for every index set J, every w : J → ℝ and every r : J → I with u∘r ≼ w, the family (f_(r(j)))_(j∈J) passes the test at w, respectively at (h, w).

(c) A tame family passes the test at u. If (f_i) is tame at u, then (f_(r(j))) is tame at u∘r for every r : J → I, and (f_i) is tame at every w : I → ℝ with u ≼ w; the same holds for fees. If a family of tolls passes the test at u and x is moderate in u, then i ↦ f_i°(x_i) and i ↦ far_(f_i)(x_i) are moderate in u.

**(7)** *Back-payment from a witness.* Let (f_i) be any family of tolls and x, y : I → ℝ with x moderate in u and f_i(x_i) ≤ y_i for all i; y is not assumed moderate. Then i ↦ back_(f_i)(y_i) is moderate in u. Let (f_i) be any family of fees and (a_i), (b_i) families of poles with (a_i) small and pay_(f_i)(a_i) ≤ b_i for all i. Then (back_(f_i)(b_i)) is small.

(d) *Closure.* For tolls: the constant family 1 is tame at every u; (σ_(x_i)) is tame at u if x is moderate in u; and if (f_i) and (g_i) are tame at u, so are (f_i·g_i) and (f_i ⊔ g_i). For fees: the constant family 1 is tame at every (h, u); (σ_(a_i)) is tame at (h, u) if (a_i) is small; and if (f_i) and (g_i) are tame at (h, u), so are (f_i·g_i) and (f_i ⊔ g_i).

(e) *From fees to tolls.* If a family (f_i) of fees passes the test at (h, u) and v_i are places with i ↦ h(v_i) moderate in u, then the family of tolls ((f_i)_(v_i)) passes the test at u; if (f_i) is tame at (h, u), then ((f_i)_(v_i)) is tame at u.

**(8)** *Local criterion.* Let (f_i)_(i∈I) be a family of fees on V such that the family of sets (supp pay_(f_i)(0)) is small for h and u, and such that for every index set J, every w : J → ℝ, every r : J → I with u∘r ≼ w and every family (v_j)_(j∈J) of places with j ↦ h(v_j) moderate in w, the family of tolls ((f_(r(j)))_(v_j))_(j∈J) passes the test at w. Then (f_i) is tame at (h, u).

(f) *Infima.* If (f_i) and (g_i) are tame families of tolls at u, so is (f_i ⊓ g_i); if they are tame families of fees at (h, u), so is (f_i ⊓ g_i). With (d), the tame families of tolls at u form a submonoid and a sublattice of the families of tolls indexed by I, and likewise for fees.

Route (T1). (a) Some x has f(x) ≤ y, the image being coinitial, so the property holds for every n ≥ −x (Mathlib `Nat.find`, `Nat.find_spec`, `Nat.find_min'`); by the characterisation n_f(y) = 0 if f(0) ≤ y, and n_f(y) ≤ ⌈|x|⌉ < |x| + 1 if f(x) ≤ y (Mathlib `Nat.ceil_lt_add_one`); f°(far_f(l)) = −f(back_f(−l)) ≥ l; back_f(a) vanishes where f_v(0) = 0 = a(v), so it is a pole, and the inequality holds place by place. (c) r = id with (G1); compose reindexings; transitivity in (G1); f_i°(x_i) = −f_i(−x_i) and far_(f_i)(x_i) = −back_(f_i)(−x_i), with (G3). (7) Tolls: |back_(f_i)(y_i)| ≤ |x_i| + 1 by (a); then (G3) and (G2). Fees: 4.9(d); supp back_(f_i)(b_i) ⊆ supp a_i by (a), a small family by 4.9(b) and (c); on that support the values are moderate by the toll case with the witness a_i(v), which is moderate by 4.9(c) after reindexing. (d) Fix J, w and r with u∘r ≼ w, and reindex by r, using (G2) and 4.9. Tolls: for the unit, (7) with x = y; for a shift, y + x is moderate, and (7) with the witness y − x; for a product, evaluate twice, and (7) with the witness back_(g_i)(back_(f_i)(y_i)); for a supremum, the maximum of two moderate families, and (7) with the witness min(back_(f_i)(y_i), back_(g_i)(y_i)). Fees: the same with payment, 1.2(b) and (c), 4.9(c) and (7) for fees, with the witnesses b_i, b_i − a_i, back_(g_i)(back_(f_i)(b_i)) and back_(f_i)(b_i) ⊓ back_(g_i)(b_i). (e) For x moderate, (δ_(v_i)(x_i)) is small by 4.9(c); apply payment, respectively back-payment, and evaluate at v_i by 4.9(c); for tameness, reindex first. (8) Fix J, w and r with u∘r ≼ w; T_j = supp pay_(f_(r(j)))(0) is small for w. For (a_j) small, supp pay_(f_(r(j)))(a_j) ⊆ supp a_j ∪ T_j, which is small by 4.9(b) and (c); on the set K of pairs (j, v) with v in it, with parameter w(j) and reindexing r(j), apply the hypothesis through (G1) to the places v (h moderate by 4.9(b)) and the reals a_j(v) (moderate by 4.9(c)); conclude by 4.9(d). For back-payment, supp back_(f_(r(j)))(b_j) ⊆ supp b_j ∪ T_j by (a); the same with the back half of the test. (f) The infimum of two moderate families is moderate, and of two small families of poles is small (4.9(c)); for back-payment use (7) with the witness back_(f_i)(y_i), since (f_i ⊓ g_i)(back_(f_i)(y_i)) ≤ f_i(back_(f_i)(y_i)) ≤ y_i, and for fees with the witness back_(f_i)(b_i). (OAI26lib, W/FeeTame.lean: Toll.back, Toll.back_le, Toll.back_of, Toll.abs_back_le, Toll.far, Toll.le_far, Fee.back, Fee.back_le, Toll.Test, Fee.Test, Toll.Tame, Fee.Tame and their lemmas, Toll.moderate_back, Fee.small_back, Tame.one, Tame.shift, Tame.mul, Tame.sup, Fee.Test.toll, Fee.Tame.toll, Fee.Tame.of_local; (f) is not in the library.)

**Checks.**

- Back-payment, computed: for f = σ_(1/2) and y = −1, n_f(−1) = 2, since f(−2) = −3/2 ≤ −1 < −1/2 = f(−1); so back_f(−1) = −2. Then far_f(1) = 2 and f°(2) = 3/2 ≥ 1. In general back_(σ_t)(y) = −max(⌈t − y⌉, 0).
- A single toll need not be tame. For I = ℕ and u_i = i, the constant family of the toll sinh (monotone, with image ℝ) fails the test: x_i = 2^i is moderate in u, while log(1 + sinh(2^i)) ≥ 2^i − 1 is bounded by no allowance in i. The constant family of x ↦ x³ is tame, since log(1 + |x|³) ≤ 3 log(1 + |x|) and |back(y)| ≤ |y|^(1/3) + 1.
- Shifts by exponentially large reals are tame: (σ_(2^i)) is tame at u_i = i, as 2^i is moderate in i; a definition of tameness through polynomial bounds in place of moderate size would exclude them.
- The support hypothesis of (8) cannot be dropped. For V infinite, places v_1, v_2, … with h = 0, and f_i = σ_(a_i) with a_i = Σ_(j≤N_i) δ_(v_j)(1) and N_i = ⌈exp(exp(i))⌉, every toll of every f_i is σ_0 or σ_1, so the tolls pass every test; but pay_(f_i)(0) = a_i has support of size N_i, not moderate in u_i = i, so (f_i) is not tame.

*Status:* definitions; T1. (f) is this roadmap's.

*Needs:* §§1.1, 1.2, 4.8 and 4.9; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; Mathlib `Nat.find`, `Nat.find_spec`, `Nat.find_min'`, `Nat.find_le_iff`, `Nat.ceil_lt_add_one`; Tau Ceti `TauCeti.leastENatBound_le_iff_of_monotone`.

### Examples

Sizes of single poles and of pairs (4.8, Checks); small and non-small families over ℕ (4.9, Checks); tame shifts and the non-tame constant family sinh (4.10, Checks).

### Dependencies

4.8 needs Mathlib and Tau Ceti's estimate for sums of subadditive functions. 4.9 needs 4.8 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.3. 4.10 needs 1.1, 1.2, 4.8, 4.9 and the same two sections of GrowthBoundsAndRankEstimatesForDepthMatrices.

## Layer 5: Dilations

### 5.11 Dilations

(a) A *dilation* is a real s > 0. It acts on ℝ by the order isomorphism μ_s of positive multiplication (Mathlib `OrderIso.mulLeft₀`) and on poles by a ↦ s·a. The formal library bundles both actions and the inverse action on ℝ with s, so that the unit dilation s = 1 acts by the identity by definition; the factor s determines the bundle. Then deg(s·a) = s·deg a; a ≤ b implies s·a ≤ s·b; and x ≤ −a(v) implies s·x ≤ −(s·a)(v).

(b) μ_s(x) = s·x and μ_s⁻¹(x) = x/s (Mathlib `OrderIso.mulLeft₀` and `OrderIso.divRight₀`) are tolls, inverse to one another, with μ_s° = μ_s and (μ_s⁻¹)° = μ_s⁻¹. The constant families whose tolls are all μ_s, respectively all μ_s⁻¹, are fees, with payments a ↦ s·a, respectively a ↦ s⁻¹·a.

(c) *Rescaling.* For dilations d (applied to arguments) and e (applied to values) and a toll t, the rescaled toll is the product of tolls t^(d,e) = μ_e⁻¹·t·μ_d, that is x ↦ t(d·x)/e; as a monotone map ℝ → ℝ it is the image of t under Mathlib `OrderIso.arrowCongr` for μ_d⁻¹ and μ_e⁻¹. Its reflection is x ↦ t°(d·x)/e; 1^(d,d) = 1; and (σ_x)^(d,d) = σ_(x/d). For a fee f, the rescaled fee f^(d,e) has the tolls (f_v)^(d,e); it is the product of the constant fee μ_e⁻¹, of f and of the constant fee μ_d; 1^(d,d) = 1; and (σ_a)^(d,d) = σ_(d⁻¹·a).

Route (T1). (a), (b) deg(s·a) = s·deg a by Mathlib `Finsupp.sum_smul_index'` for identity summands, pulling s out of the sum; Mathlib `smul_le_smul_of_nonneg_left` gives s·a ≤ s·b on poles (Mathlib `Finsupp.instPosSMulMono`) and s·x ≤ s·(−a(v)) = −(s·a)(v) on ℝ. An order isomorphism of ℝ has image ℝ, so it is a toll. Both maps commute with x ↦ −x, so each is its own reflection. Both fix 0, and their payments cancel in either order. (c) 1.1(b) gives (μ_e⁻¹·t·μ_d)° = (μ_e⁻¹)°·t°·μ_d°; Mathlib `OrderIso.arrowCongr` for μ_d⁻¹ and μ_e⁻¹ sends a monotone map p to μ_e⁻¹∘p∘μ_d (Mathlib `Equiv.arrowCongr_comp` for the composition of transports); 1^(d,d)(y) = (d·y)/d = y; (σ_x)^(d,d)(y) = (d·y + x)/d = y + x/d; fees place by place. (OAI26lib, W/Dilation.lean: Dilation, Dilation.ofPos, Dilation.deg_pole, Dilation.toll, Dilation.invToll, Dilation.fee, Dilation.invFee, Toll.rescale, Fee.rescale and their lemmas.)

**Checks.**

- The order of the two dilations, computed: for t = σ_1, d = 2 and e = 3, t^(2,3)(x) = (2x + 1)/3, so t^(2,3)(1) = 1; the reversed convention e·t(x/d) would give 3·(1/2 + 1) = 9/2. The reflection at 1 is −t^(2,3)(−1) = 1/3 = t°(2·1)/3.
- (σ_1)^(2,2)(5) = (2·5 + 1)/2 = 11/2 = σ_(1/2)(5).
- deg((1/2)·(δ_v(1) + δ_w(−3))) = −1 = (1/2)·(−2).

*Status:* definitions; T1.

*Needs:* §§1.1 and 1.2; Mathlib `OrderIso.mulLeft₀`, `OrderIso.divRight₀`, `OrderIso.arrowCongr`, `Equiv.arrowCongr_comp`, `Finsupp.sum_smul_index'`, `Finsupp.instPosSMulMono`, `smul_le_smul_of_nonneg_left`.

### Examples

Dilation tolls and fees (5.11(b)); the rescaled shift (σ_x)^(d,d) = σ_(x/d).

### Dependencies

5.11 needs 1.1, 1.2 and Mathlib.

## Worked examples

**The projective line with real poles.** Let K be a field, C the category of K-vector spaces, and V a nonempty subset of {0, ∞}, the two places of the projective line over K with coordinate x; the local parameter is x at 0 and t = 1/x at ∞, and the monomial x^j has order j at 0 and −j at ∞. For a real pole a put E(a) = the span of the monomials x^j with ⌈−a(0)⌉ ≤ j ≤ ⌊a(∞)⌋, the Laurent polynomials whose order at each place v ∈ V is at least ⌈−a(v)⌉, with the bound at a place outside V read as 0 (so for V = {∞}, E(a) is the polynomials of degree at most ⌊a(∞)⌋). Let B_v[k, l) be the span of the local monomials of order j with ⌈k⌉ ≤ j < ⌈max(k, l)⌉, the filtration band of 2.3 (Checks); ρ_v[a; k, l) sends x^j to its local monomial when its order is below ⌈max(k, l)⌉ and to 0 otherwise, the increases are inclusions, and the transitions are the induced partial identities. With c⁺ = #V − 2 and c⁻ = −1/2 this is a split wide system:

- the increase pair of 2.4(c)(ii) for a single-coordinate increase from a to b at v is short exact exactly when ⌊a(0)⌋ + ⌊a(∞)⌋ ≥ −1 (summing over the places of V) or ⌊b(v)⌋ = ⌊a(v)⌋, and deg a ≥ #V − 2 forces the first, since the sum of the floors exceeds deg a − #V;
- detection holds because deg a ≤ −1/2 < 0 forces E(a) = 0, the kernel of ρ_v[b; −a(v)) on E(b) being E(a);
- the threshold c⁺ cannot be lowered much: for V = {0, ∞} and a = δ_0(−1/4) + δ_∞(−1/4), of degree −1/2, the floors sum to −2, and the increase to a + δ_∞(3) gives dimensions 0, 2 and 3 and is not exact; whereas for a = δ_0(1/4) + δ_∞(−1/2), of degree −1/4 < c⁺, the floors sum to −1 and the same increase, with dimensions 0, 3 and 3, is exact, the rule being imposed only from c⁺ on.

All maps are partial identities on monomial bases, so the pairs split and the restrictions of (iii) are split monomorphisms. A direct computation over the poles with values in (1/4)ℤ ∩ [−3, 3] confirms the increase and detection rules, (2), (3) and 2.5(f) for the three choices of V.

**The projective line with integral poles** (2.14, Γ = ℤ). With the same objects restricted to integral poles, E(a) has dimension max(deg a + 1, 0); the increase pair is exact for deg a ≥ −1 and detection holds for deg a ≤ −1, so c⁺ = c⁻ = −1, and E(a) = 0 for deg a = −1, as 2.4 (Checks) requires when c⁺ ≤ c⁻.

## Downstream consumers

- The later parts of this roadmap: BandsAndRealizationOfWideSystemsPartII (preadditive categories of bands with toll-bounded morphisms, generalized elements as columns, matrix representations), BandsAndRealizationOfWideSystemsPartIII (the Laurent functor and the recovery of morphisms from sections at poles of large degree), BandsAndRealizationOfWideSystemsPartIV (tameness tests for systems, rescaling, transport along additive functors, global elements), BandsAndRealizationOfWideSystemsPartV (jets, Laurent objects, meromorphic sections and principal parts), BandsAndRealizationOfWideSystemsPartVI (approximation, excision and completeness, Laurent coordinates from frames) and BandsAndRealizationOfWideSystemsPartVII (images of strict idempotents, lifting to coefficient subrings, tameness of sums and images). They take the definitions and statements of this part, cited by the numbering of the Conventions.
- The family roadmaps that cite this part most often: ResidualQuotientsAndLaurentModels, ResidualQuotientsAndLaurentModelsPartII, RectangleLawsAndFilteredStarSystemsPartII, RectangleLawsAndFilteredStarSystemsPartVI, CoefficientSystemsAndLocalConditions, FiveLinkVanishingAndCoefficientExactnessPartII, WindowSectionsAndRestrictionMapsPartII and PlacePreservingMapsAndCompletionInRank.
- LeadingTermsOfLFunctionsOfAbelianVarieties, the end goal of the family.

## Scope and ownership

This roadmap owns tolls, fees, reflections, shifts, payments and back-payments; exact interval diagrams indexed by real depths (bands) and their frames; wide data, wide systems, split wide systems and their consequences for increases at several places, joint detection and epimorphic restrictions, over ℝ and over any linearly ordered abelian group (2.14); the weighted sizes of sets of places and of poles, small families, tame families of tolls and fees with their closure properties and the local criterion; and dilations with the rescaling of tolls and fees.

It leaves to named roadmaps and libraries:

- Kernel–cokernel pairs, their factorizations and their splittings from a section are Tau Ceti's (`TauCeti.IsKernelCokernelPair` and its lemmas), and the split conflations are Tau Ceti's `TauCeti.ConflationClass.split`; splittings of short complexes, split monomorphisms and epimorphisms and the splitting lemma are Mathlib's. 3.13(a)–(c) point to these declarations and state nothing of their own.
- Exact interval diagrams over a general linearly ordered set, the indexing of Waldhausen's S-construction, belong to GeneralAlgebraicKTheory, at the end of its Layer 5 (the section GeneralAlgebraicKTheory §5.15, which this roadmap adds; its statement is in the supplier contracts below). This roadmap proves that its bands restricted to k ≤ l are the case P = ℝ (2.3(b)) and the case P = Γ (2.14).
- The growth classes, polynomial bounds and moderate size, with their rules (G1)–(G4), are stated by GrowthBoundsAndRankEstimatesForDepthMatrices (its §§1 and 3). The tame families of 4.10 are families of tolls and fees; they are a different notion from the tame systems on categories of GrowthBoundsAndRankEstimatesForDepthMatrices §6, which this roadmap does not use.
- Tau Ceti `TauCeti.IntervalDiagram` (Pardon's interval diagrams over a partially ordered set, with maps to subintervals and no exactness) is a different object, used by ImplicitAtlases §0.11; bands are not an instance of it.
- Morphisms of bands and their matrices, the Laurent functor, tameness tests for systems, jets, meromorphic sections and principal parts, and images of idempotents and lifts to coefficient subrings are the subjects of BandsAndRealizationOfWideSystemsPartII to BandsAndRealizationOfWideSystemsPartVII.

## Exact supplier contracts

### From Mathlib

- Finitely supported functions (Mathlib/Data/Finsupp): `Finsupp`, `Finsupp.single`, `Finsupp.update`, `Finsupp.update_idem`, `Finsupp.degree` and `Finsupp.degree_single` (degree = sum of the values, additive; its monotonicity over ℝ is not `Finsupp.degree_mono`, which needs a canonically ordered coefficient monoid, but follows from `Finsupp.sum_le_sum_index`), `Finsupp.sum_le_sum_index`, `Finsupp.sum_smul_index'`, `Finsupp.instPosSMulMono`; `update_le_update_iff` (Order/Basic.lean, for `Function.update`, the coercion of `Finsupp.update`).
- Order maps: `OrderHom` with its monoid structure (`OrderHom.mul_eq_comp`, `OrderHom.one_eq_id`) and pointwise lattice, `OrderHom.comp_mono`, `OrderHom.dualIso` (an order isomorphism from α →o β to the dual of αᵒᵈ →o βᵒᵈ), `OrderHom.dual_comp`, `OrderIso.arrowCongr` (p ↦ g∘p∘f⁻¹), `Equiv.arrowCongr_comp`, `IsCofinal`, `IsCoinitial`, `OrderIso.addRight`, `OrderIso.mulLeft₀`, `OrderIso.divRight₀`, `smul_le_smul_of_nonneg_left`.
- `RestrictedProduct` (Topology/Algebra/RestrictedProduct/Basic.lean) with its monoid instance for submonoid classes, over `Filter.cofinite`.
- Category theory: `CategoryTheory.Preadditive`, `CategoryTheory.Functor`, `CategoryTheory.ShortComplex`, `CategoryTheory.Limits.IsZero`, `CategoryTheory.Limits.KernelFork.IsLimit.ofι`, `CategoryTheory.Limits.CokernelCofork.IsColimit.ofπ`, `CategoryTheory.Limits.KernelFork.IsLimit.lift'`, `CategoryTheory.Limits.isBilimitBinaryBiconeOfIsSplitEpiOfKernel` (a split epimorphism with a kernel gives a bilimit bicone), `CategoryTheory.SplitMono`, `CategoryTheory.IsSplitMono`, `CategoryTheory.IsSplitMono.mono`, `CategoryTheory.SplitEpi`, `CategoryTheory.ShortComplex.Splitting` with its fields r, s, `CategoryTheory.ShortComplex.Splitting.f_r`, `CategoryTheory.ShortComplex.Splitting.s_g`, `CategoryTheory.ShortComplex.Splitting.id` and the lemmas `CategoryTheory.ShortComplex.Splitting.s_r` and `CategoryTheory.ShortComplex.Splitting.ofIsZero`.
- Finite sums and witnesses: `Finset.induction_on`, `Finset.sum_le_sum_of_subset_of_nonneg`, `Finset.sum_union_inter` (additive form of `Finset.prod_union_inter`), `Finset.card_nsmul_le_sum` and `Finset.single_le_sum` (additive forms of `Finset.pow_card_le_prod` and `Finset.single_le_prod`), `Finset.abs_sum_le_sum_abs`, `Nat.find`, `Nat.find_spec`, `Nat.find_min'`, `Nat.find_le_iff`, `Nat.ceil_lt_add_one`, `LE.le.trans`, `Set.EqOn.trans`.
- Asymptotics: `Asymptotics.IsBigO`, `Asymptotics.isBigO_top`; ordered groups: `IsOrderedAddMonoid`.

### From Tau Ceti

- `TauCeti.IsKernelCokernelPair` (TauCeti/CategoryTheory/Exact/KernelCokernelPair.lean): a short complex whose first map is a kernel of the second and whose second map is a cokernel of the first, for a category with zero morphisms; with `TauCeti.IsKernelCokernelPair.mono_f`, `TauCeti.IsKernelCokernelPair.epi_g`, `TauCeti.IsKernelCokernelPair.lift`, `TauCeti.IsKernelCokernelPair.desc`, `TauCeti.IsKernelCokernelPair.of_splitting` (a split short complex in a preadditive category is a pair) and `TauCeti.IsKernelCokernelPair.splittingOfSection` (a pair whose second map has a section s splits, with section s and retraction the factorization of 1 − s∘p through the first map).
- `TauCeti.ConflationClass.split` (TauCeti/CategoryTheory/Exact/Split.lean): in a preadditive category, the short complexes admitting a splitting, each a kernel–cokernel pair.
- `Finsupp.sum_add_index_le` (TauCeti/Data/Finsupp/Order.lean): (f + g).sum h ≤ f.sum h + g.sum h when every h a vanishes at 0 and is subadditive.
- `TauCeti.leastENatBound_le_iff_of_monotone` (TauCeti/Data/ENat/LeastBound.lean): for a monotone predicate P on ℕ, the least bound is at most n exactly when P n.
- `TauCeti.IntervalDiagram` (TauCeti/Algebra/Homology/OrderedCech/IntervalDiagram.lean), cited only to say that bands are a different object.

### From TauCetiRoadmap.GeneralAlgebraicKTheory

A section this roadmap's package adds at the end of GeneralAlgebraicKTheory Layer 5 (Waldhausen filtrations and deloopings): **GeneralAlgebraicKTheory §5.15, Exact interval diagrams over a linearly ordered set.** Let P be a linearly ordered set and C a preadditive category, and let the pairs i ≤ j of P be ordered componentwise. An *exact interval diagram* over P with values in C is a functor A from these pairs to C such that every A(i, i) is a zero object and, for all i ≤ j ≤ k, the maps A(i, j) → A(i, k) → A(j, k), whose composite factors through the zero object A(j, j), form a kernel–cokernel pair (Tau Ceti `TauCeti.IsKernelCokernelPair`). These are the diagrams of Waldhausen's S-construction indexed by P, with kernel–cokernel pairs as the short exact sequences; for P = [n] = {0 < 1 < ⋯ < n} they are the diagrams A_(ij) ↣ A_(ik) ↠ A_(jk) of §5.2 with kernel–cokernel pairs in place of cofibrations with chosen quotients. Morphisms are natural transformations. API: restriction along an order embedding P′ → P gives an exact interval diagram over P′; for i ≤ j ≤ k the map A(i, j) → A(i, k) is a monomorphism and A(i, k) → A(j, k) an epimorphism; an additive functor that sends kernel–cokernel pairs to kernel–cokernel pairs sends exact interval diagrams to exact interval diagrams. Route: the composite factors through a zero object; restriction keeps the three conditions; the monomorphism and the epimorphism are the two maps of a pair (Tau Ceti `TauCeti.IsKernelCokernelPair.mono_f`, `TauCeti.IsKernelCokernelPair.epi_g`); an additive functor preserves identities, composites and zero objects (the identity of a zero object is the zero map), and the pairs by hypothesis. Checks: over P = {0 < 1} an exact interval diagram is a single object A(0, 1), the pairs with repeated indices, 0 → A(0, 1) → A(0, 1) and A(0, 1) → A(0, 1) → 0, being kernel–cokernel pairs automatically; over P = {0 < 1 < 2} in finite-dimensional vector spaces, dim A(0, 2) = dim A(0, 1) + dim A(1, 2), and the diagram is determined up to isomorphism by the monomorphism A(0, 1) → A(0, 2). Needs: Tau Ceti `TauCeti.IsKernelCokernelPair`, `TauCeti.IsKernelCokernelPair.mono_f`, `TauCeti.IsKernelCokernelPair.epi_g`; Mathlib `CategoryTheory.Functor`, `CategoryTheory.Limits.IsZero`; GeneralAlgebraicKTheory §5.2 for the comparison with the S-construction.

This roadmap uses it in 2.3(b) and 2.14, at P = ℝ and P = Γ, with A(i, j) = B[−j, −i).

### From GrowthBoundsAndRankEstimatesForDepthMatrices

- Its §1(a): allowances, polynomial boundedness f ≼ u and moderate size, uniformly over an index set, with their form as Landau bounds along the top filter.
- Its §1(b)(i)–(v): constants and the parameter pass, reindexing, domination, the arithmetic of the classes, and change of parameter; these are (G1)–(G3) of the Conventions.
- Its §3(a): sums of moderate size over finite fibres, the parameter pulled back along the projection; this is (G4).

Its §6 (tame systems on categories) is not used. On the lines of dependency these are cited as GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.3, in the reading of the Conventions.

## Comparison with the manuscript

The manuscript OAI26SAC3 introduces wide systems in its §40 (p. 276) and Definition 40.1 (p. 277), for families of finite projectives given by presentations, with matrix sizes bounded exponentially in a parameter and jointly tame entries. Its set S of places is finite with at least two elements, its poles are the a ∈ ℤ^S and w(a) = Σ_v a_v. A wide system (also called a wide bundle) there has one positive integral threshold A, polynomially bounded in the parameter; sections E(a) exist once w(a) ≥ A and are covariant for the coordinatewise order; bands B_v[k, l) exist for k ≤ l and map to one another when both endpoints are lowered; and E(a) restricts to B_v[k, l) once k ≤ −a_v. Its rules: (1) bands over two adjacent intervals and their union form a split exact sequence, suffix as subobject and prefix as quotient, and empty bands are zero; (2) for a ≤ a′ the increase E(a) → E(a′) and the restrictions E(a′) → B_v[−a′_v, −a_v), summed over v, form a split short exact sequence; (3) if c ≤ a and w(c) ≤ −A, the restrictions of E(a) to the B_v[−a_v, −c_v), jointly over v, form a split monomorphism into their sum. All maps and splittings lie in its category of families with bounds.

Here poles and depths are real (or lie in any linearly ordered abelian group, 2.14, which contains the manuscript's ℤ); V is any set and poles are finitely supported, with "V ≠ ∅" and "V has at least two elements" assumed only where used; sections E(a) are given for every pole; the thresholds c⁺ and c⁻ replace A and −A; C is any preadditive category, with no bounds on maps, Layer 4 controlling poles, sets of places, tolls and fees only. Increase and detection are imposed for single-coordinate increases only (2.4(c)), and splittings are a separate condition (2.4(d)) or separate data (3.7).

The manuscript remarks (after Definition 40.1, p. 277) that rule (2) need only be checked on single-coordinate increases, and rule (3) only for pairs c ≤ a differing at one place fixed in advance. For ordered poles with the matching degree bounds, (2) and (3) of 2.5 give the common-kernel and the joint-monicity forms, without sums or splittings; detection is assumed here at every place, and in (3) the order hypothesis drops out. The route is the manuscript's: raise at one place, use the kernel, detect there.

The manuscript's allowance is a vector s of nonnegative integers: the map lands in sections with pole larger by s and in bands with both endpoints moved by −s_v. Here it is the shift fee σ_s of 1.2(c), with pay_(σ_s)(b) = b + s and σ_(s_v)°(k) = k − s_v; a fee allows any toll at each place, with no sign condition. The manuscript asks allowances to be polynomially bounded; here (σ_(a_i)) is tame when (a_i) is small (4.10(d)).

The manuscript also remarks (p. 277) that bands and rules (1) and (2) can be recovered from split increases when the squares of increases at two different places are bicartesian and split. Here the bands are data.

## References

- [OAI26SAC3] OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, OpenAI Math Release preprint, December 25, 2026 edition, repository openai/math, folder preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026 (machine-written, not refereed). §40 and Definition 40.1 with the remarks after it, pp. 276–277.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory (Lean 4 with Mathlib; machine-written). Files under BirchSwinnertonDyer/BSD/P4: WideBasic.lean and Wide/Fee.lean, Wide/TreeWireFill.lean, Wide/Inc.lean, Wide/Frame.lean, Wide/Height.lean, Wide/FeeTame.lean and Wide/Dilation.lean, cited by file and declaration name.
