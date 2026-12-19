# Roadmap: arithmetic Gaussian geometries

**Summary.** This roadmap builds the integral structure of a Gaussian model at a prime. Its setting is closed systems over a commutative ring: submodule systems with a unit lattice o, a real scaling flow scale_t and a log index. A closed subspace S ⊆ o^ι is pure when S ∩ scale_t(o^ι) = scale_t(S) for t ≥ 0; its local rank is lr(S) = rel(S, scale_1(o^ι)), and its saturation sat(S) is the least pure subspace containing it. A saturated realisation of a finite-mass system M in a closed system T sends each distinguished subspace of M to a pure subspace whose local rank is its rank, compatibly with the matrix operations up to saturation. On the Gaussian side the objects are normal represented models (J, Δ, M, F): a mass-one system M over ℚ, a map F from partition filtrations to L² filtrations of M whose integrated column ranks are J, prime-defect functionals Δ_ℓ ≤ J, and a Gaussian joint rank law for every pair F x, F x′.

The headline theorems:

- *Pure subspaces.* In a closed system over any commutative ring, the pure subspaces in ι coordinates, with meet ∩, join sat(S + S′) and rank lr, form a continuous rank lattice of total rank card ι.
- *Saturated realisations.* Let M, of mass 1, and T be systems over a commutative ring A, U_a one-coordinate subspaces of M whose generated family is dense, and V_a one-coordinate pure subspaces of T, with U_(a₀) = W and V_(a₀) = o. If lr(sat(Σ_i v_i·V_(α_i))) = rank(Σ_i v_i·U_(α_i)) for all matrices v over A, exactly one saturated realisation of M in T sends each U_a to V_a.
- *Local data.* Let (J, Δ, M, F) be a normal represented model and f a column functional with the column axioms, f ≤ J and J − f bounded for each fixed matrix, such as J itself and every Δ_ℓ. Then f(T(x, x′, ϑ)) = J(T(x, x′, ϑ)) = ϑ + E max(d(F x, F x′)·Z − ϑ, 0) on every two-column test, Z standard normal. In every closed realisation of f the asymptotic steps A_b(x) are pure of local rank P(‖x‖Z ≥ b), and exactly one saturated realisation of M sends each step (F x)_b to A_b(x); it commutes with the renaming group and is additive on two step subspaces.
- *Prime defect bound.* With local data of every Δ_ℓ, realisations r_ℓ and unit lattices o_ℓ, let U_j (j ∈ ρ) be steps of F and v an integer ρ × n matrix, with S_0 = ∏_j U_j, S_(i+1) = S_i + v_i·W and S_n = W^ρ. Some row allocation w of [1 | v], with column sums rank(U_j) and rank(S_(i+1)) − rank(S_i), satisfies Σ_ℓ log ℓ·Σ_i rel(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w), the sum running over all primes.

LatticeSystemsWithRealScalingAndPlaces supplies closed systems, purity and saturation; EntropyProfilesAndGaussianModelsPartII and RealisationOfMatrixRankFunctionalsPartII, closed realisations of column functionals and the represented models; EntropyProfilesAndGaussianModels, column systems and the axiom packages; ContinuousRankLatticesAndFiltrations and its Part II, rank lattices and the cube inequality.

Below, Layers 1–2 treat pure subspaces and saturated realisations, Layers 3–4 asymptotic steps and their identification at a normal represented model, Layer 5 local data and Layer 6 the prime defect bound.

## Conventions

- **Rings and matrices.** R and A are commutative rings, and ι, κ and ρ are finite types. A κ × ι matrix t acts on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions there); tS is an image, t⁻¹B a preimage and ker t = t⁻¹(0). An integer matrix acts through ℤ → R. v_i is the i-th column of v, v_i·U its column image (ContinuousRankLatticesAndFiltrations 9.2), and [1 | v] places the identity before v (Mathlib `Matrix.fromCols`).
- **Rank lattices.** On a real-valued lattice (ContinuousRankLatticesAndFiltrations 1.1), rel(a, b) = val(a) − val(a ⊓ b) and rd(a, b) = val(a ⊔ b) − val(a ⊓ b) = val(a) + val(b) − 2·val(a ⊓ b). A map f between real-valued lattices is *rd-nonexpanding* if rd(f a, f b) ≤ rd(a, b) for all a, b.
- **Finite-mass systems.** Finite-mass systems M over R, Sub_M(ι), rank, rel and mass are those of ContinuousRankLatticesAndFiltrations 10.1–10.2; each Sub_M(ι) with val = rank is a continuous rank lattice (10.3 there), whose finite joins are sums. A system over a commutative A-algebra K, read over A, is the same system with A-matrices acting through A → K (LatticeSystemsWithRealScalingAndPlaces 4.5); for M over ℚ read over ℤ these are the integer matrices.
- **Closed systems.** Closed systems T over R, with unit lattice o, lattices L(ι), closed subspaces C(ι), shift_s, scale_t, trunc_φ(S) = S + scale_φ(o^ι) and the log index ind, are those of LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2 and 4.1. Purity, local rank lr, the rate and the saturation sat are those of 4.2 there. For closed S ⊆ o^ι, N_S(φ) = rel(S, scale_φ(o^ι)), so lr(S) = N_S(1). The scalar condition at a prime ℓ is that of 4.2 there. A *least closed upper bound* of a family of subspaces is a closed upper bound contained in every closed upper bound; greatest closed lower bounds are dual. 𝒫_T(ι) is the set of pure subspaces in ι coordinates.
- **Direction of the flow.** On lattices scale_t = shift_(−t), so scale_t shrinks for t ≥ 0. Witness: in the ℚ system (the closed system of LatticeSystemsWithRealScalingAndPlaces 6.1 with E = ℚ, read over ℤ), o is ℚ on (−∞, 0] and 0 after, scale_1(o) is ℚ on (−∞, −1], ind(scale_1 o) = −1 and rel(o, scale_1 o) = 1.
- **Paths and column systems.** Coordinate alphabets, paths, finitely supported filtrations, zero, dilations D_ξ, sums, the renaming group 𝒢 with transport g·x, and the profile norm ‖x‖ are those of EntropyProfilesAndGaussianModels 1.1, 2.1–2.2, 4.1–4.2 and 5.4. Column systems s = (v, x, β), Q-admissibility, the two-column test T(x, x′, ϑ), D_ξ s, row allocations and E(v, w), shift subgradients, the column axioms CA, the prime-defect axioms PD with (prime), (le) and (star), the Gaussian functional axioms GF with pair and scale, and the closure conditions are those of 8.1–8.5 there. For a map U from paths to one-coordinate subspaces of a closed system, U[s] = Σ_i s.v_i·scale_(−s.β_i)(U(s.x_i)), as in RealisationOfMatrixRankFunctionalsPartII (Conventions).
- **Closed realisations.** A closed realisation (T, U) of a column functional f for a predicate Q is that of EntropyProfilesAndGaussianModelsPartII 6.4: T is a closed system over ℤ, U(zero) = o, each U(x) with Q(x) is closed with every scale_β(U(x)) a lattice, these lattices generate the lattices of T densely, and ind(U[s]) = f(s) for every Q-admissible s.
- **Models.** Represented Gaussian models (J, Δ, M, F), their axioms add, prod, lift and dist lift, (normal), the action of 𝒢 on M, and power-invariant functionals and models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 5.1, 8.5, 9.1, 11.3 and 11.4. They live on the mixed alphabet, and in Layers 4–6 Q is "finitely supported filtration", which satisfies the closure conditions (EntropyProfilesAndGaussianModels 8.5). The letter 𝔐 denotes a model; P is probability.
- **Gaussian quantities.** Z is a standard normal variable (Mathlib `ProbabilityTheory.gaussianReal` 0 1), and G(d, ϑ) = E max(dZ − ϑ, 0). For x = zero, ‖x‖ = 0 and P(‖x‖Z ≥ β) = 1_(β≤0). Witness: G(1, 0) = 1/√(2π) ≈ 0.399 and G(0, ϑ) = max(−ϑ, 0).
- **Sums over primes.** A sum Σ_ℓ over all primes of terms in [0, ∞] is the supremum of its finite partial sums (Mathlib `ENNReal.tsum_eq_iSup_sum`).
- **Lean.** The Lean names below are those of the file Suggested.lean of this folder, which states the headline theorems; the definitions of the supplier roadmaps that they need are restated there, with the body of a supplier's companion file where one declares them. Lattice words and dense generation (RealisationOfMatrixRankFunctionals 2.1, 3.4), the scaling flow on one-coordinate subspaces and morphisms of closed systems (RealisationOfMatrixRankFunctionalsPartII, Conventions and 3.1), and closed realisations (EntropyProfilesAndGaussianModelsPartII 6.4) are stated by those roadmaps in prose only, so they have no companion definition, and the file formalises them from that prose.
- **Partial objects.** Least closed upper bounds, greatest closed lower bounds, saturations, asymptotic steps and local data are asserted to exist, and to be unique where they are, under the hypotheses stated. A formalisation may give junk values outside them, and no statement depends on such values.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of the supplier roadmaps and earlier sections. The longest are the cube argument of 4.2 and the assembly of 6.3; each names its steps.
- **Generality.** Layer 1 holds in closed systems over every commutative ring, and Layer 2 for finite-mass and closed systems over every commutative ring A, M possibly over an A-algebra read over A, the source's case being A = ℤ with M over ℚ. Layer 3 holds for every column functional with the column axioms and pair. Layers 4–6 hold for every represented Gaussian model with (normal) for all pairs, and every column functional f below J with bounded defect; the prime-defect functionals Δ_ℓ and J itself are the instances.
- **Sources.** AAC26 locates statements and routes, in the folder projects/11-abc-roth-subspace-class-groups/src/, with FH = P/Framework/ArakelovDegreeBounds/FiltrationHeights, LSD = P/Framework/SubmoduleSystems/LatticeSystemsAndDegrees, CG = P/Framework/SubmoduleSystems/CAT0Geometry, SRI = P/Framework/GaussianModels/StepRankIntegrals and CLM = P/Framework/GaussianModels/CentralLimitModels. The terms closed system, pure subspace and prime defect are the source's; saturated realisation and local data are this roadmap's names for the structures of SRI/ClosedSubPurePureData.lean and SRI/Local.lean. None of the source's machine-made identifiers is used, and the statements here are self-contained.

## Layer 1: Rank lattices of pure subspaces

### 1.1 The extension lemma

Let L and L′ be real-valued lattices.

- (a) A monotone f : L → L′ with val(f a) − val(f b) ≤ val(a) − val(b) for all b ≤ a is rd-nonexpanding.
- (b) Two rd-nonexpanding maps L → L′ that agree on an rd-dense subset of L agree everywhere.
- (c) *Meet form.* Let R ⊆ L × L′ be a relation with val(a′) = val(a) for (a, a′) ∈ R, closed under (a, a′), (b, b′) ↦ (a ⊓ b, a′ ⊓ b′), and whose first components are rd-dense in L. Then exactly one rd-nonexpanding f : L → L′ has f(a) = a′ for (a, a′) ∈ R. It preserves val, ⊓ and ⊔, so it is an injective lattice homomorphism and an rd-isometry.
- (d) *Join form.* The same holds with R closed under (a, a′), (b, b′) ↦ (a ⊔ b, a′ ⊔ b′) in place of ⊓.

Route:

- (a) f(a) ⊔ f(b) ≤ f(a ⊔ b) and f(a ⊓ b) ≤ f(a) ⊓ f(b) by monotonicity, and val is monotone, so rd(f a, f b) ≤ val(f(a ⊔ b)) − val(f(a ⊓ b)) ≤ val(a ⊔ b) − val(a ⊓ b).
- (b) rd(f a, g a) ≤ rd(f a, f d) + rd(g d, g a) ≤ 2·rd(a, d) for d in the dense set, and rd is a metric (ContinuousRankLatticesAndFiltrations 1.2(b)).
- (c) For (a, a′), (b, b′) ∈ R, rd(a′, b′) = val(a′) + val(b′) − 2·val(a′ ⊓ b′) = rd(a, b), because (a ⊓ b, a′ ⊓ b′) ∈ R. So R is the graph of an rd-isometry from a dense subset D of L into L′, which is complete (1.3(c) there). It extends to an isometry f : L → L′ (Mathlib `uniformly_extend_spec`, `uniformly_extend_unique`), unique among rd-nonexpanding maps by (b). Both sides of val(f a) = val(a) and of f(a ⊓ b) = f(a) ⊓ f(b) are continuous, val by 1.2(b) and ⊓ jointly by 1.2(c) there; they agree on D, respectively on D × D because D is closed under ⊓. Then f(a) ⊔ f(b) ≤ f(a ⊔ b) have equal val by modularity, so they are equal by strict monotonicity (1.1 there).
- (d) (L^op, −val) is a real-valued lattice with the same rd: modularity and strict monotonicity pass to the dual, and axioms (iii) and (iv) of 1.1 there exchange. Apply (c) to the duals.

*Needs:* ContinuousRankLatticesAndFiltrations 1.1, 1.2, 1.3; Mathlib `uniformly_extend_spec`, `uniformly_extend_unique`, `OrderDual`.

**Checks.**

- *Monotonicity is needed in (a).* In the subspaces of K² for K = 𝔽₂, with lines ℓ₁, ℓ₂, ℓ₃ and val the dimension, let f send 0 to ℓ₁ and fix every other subspace. Every inequality val(f a) − val(f b) ≤ val(a) − val(b) for b ≤ a holds, but rd(f(0), f(ℓ₂)) = rd(ℓ₁, ℓ₂) = 2 > 1 = rd(0, ℓ₂).
- *The val condition is needed for existence in (c).* On [0, 1] with val the identity, R = {(q, min(2q, 1)) : q rational} is closed under ⊓ and has dense first components. No rd-nonexpanding extension exists: rd(f(0), f(1/4)) = 1/2 > 1/4.
- *Closure under ⊓ is needed for ⊓-preservation.* On the subspaces of K² for K = 𝔽₂, the relation fixing 0, K², ℓ₁, ℓ₃ and sending ℓ₂ to ℓ₁ preserves val and its first components are everything. The map it defines is rd-nonexpanding (all distances among its values are at most those among its arguments), but f(ℓ₁ ⊓ ℓ₂) = 0 ≠ ℓ₁ = f(ℓ₁) ⊓ f(ℓ₂).
- *Density is needed for uniqueness.* On [0, 1], R = {(0, 0)} is closed under ⊓; the identity and the zero map both extend it.
- *Degenerate.* L = L′ = [0, 1] and R the diagonal over the rationals give f the identity.

(AAC26, FH/AppEqRel.lean, for (a), (b) and the existence in (c), the meet form only.) This section belongs with ContinuousRankLatticesAndFiltrations Layer 1; it is stated here in a section of its own. The ⊔-preservation, the isometry and the join form (d) are this roadmap's.

### 1.2 The continuous rank lattice of pure subspaces

Let T be a closed system over R and ι finite.

- (a) 𝒫_T(ι), ordered by inclusion, is a lattice with S ⊓ S′ = S ∩ S′, S ⊔ S′ = sat(S + S′), least element 0 and greatest element o^ι. With val = lr it is a continuous rank lattice (ContinuousRankLatticesAndFiltrations 1.1) of total rank card ι.
- (b) An increasing sequence in 𝒫_T(ι) has a least closed upper bound, and a decreasing one a greatest closed lower bound. Each such bound S is pure, it is the join (respectively meet) of the sequence in 𝒫_T(ι), and lr(S) is the limit of the local ranks.
- (c) *Truncation identity.* For pure S ⊆ S′ and φ ≥ 0, rel(S′, trunc_φ S) = φ·(lr(S′) − lr(S)).
- (d) *Rank–nullity.* For a κ × ι matrix t over R and pure S, lr(S) = lr(sat(tS)) + lr(S ∩ ker t). The map S ↦ sat(tS) from 𝒫_T(ι) to 𝒫_T(κ) is monotone, preserves joins and is rd-nonexpanding; for pure B in κ coordinates, S ↦ S ∩ t⁻¹B preserves meets.
- (e) An action a of a group on T (LatticeSystemsWithRealScalingAndPlaces 8.1) acts on each 𝒫_T(ι) by lattice automorphisms that preserve lr.

Lean: `IsClosedSystem.exists_orderIso_pureSubspace`, for (a): a bounded lattice order-isomorphic to 𝒫_T(ι), whose meets are intersections and on which lr is a continuous rank of total rank card ι.

Route:

- (a) S ∩ S′ is pure (LatticeSystemsWithRealScalingAndPlaces 5.3(d)), and sat(S + S′) is the least pure subspace containing S and S′ (5.4(a) there); 0 and o^ι are pure with lr 0 and card ι (5.3(c)). Modularity of val: lr = rate on pure subspaces (5.3(b)), lr ∘ sat is modular (5.4(c)), and sat fixes S ∩ S′. Strict monotonicity: for pure S ⊆ S′, lr(S′) ≤ lr(S) forces S = S′ (5.3(e)). Axioms (iii) and (iv) of 1.1 there are (b).
- (b) LatticeSystemsWithRealScalingAndPlaces 5.1 gives the closed bound S, with bound o^ι for increasing sequences, and rel(A_n, trunc_φ S) → 0, respectively rel(S, trunc_φ A_n) → 0, for every φ. By the triangle inequality for rel, N_(A_n)(φ) → N_S(φ) for every φ ≥ 0. Each N_(A_n) is linear with slope lr(A_n) (5.3(a) there), so N_S is linear, S is pure (5.3(a)) and lr(S) = lim lr(A_n).
- (c) For S ⊆ S′ ⊆ o^ι, axiom (iii) of ContinuousRankLatticesAndFiltrations 10.1 along scale_φ(o^ι) ⊆ trunc_φ(S) ⊆ trunc_φ(S′) splits N_(S′)(φ) as rel(S′, trunc_φ S) + N_S(φ), the splitting of LatticeSystemsWithRealScalingAndPlaces 5.2; N is φ·lr on pure subspaces (5.3(b)).
- (d) LatticeSystemsWithRealScalingAndPlaces 5.4(c), with sat(S) = S and S ∩ ker t pure (5.3(d) with B = 0). Joins: sat(t·sat(S + S′)) = sat(tS + tS′) = sat(sat(tS) + sat(tS′)) by 5.4(b) there. The map is monotone, and by rank–nullity val(sat(tS)) − val(sat(tS′)) = lr(S) − lr(S′) − (lr(S ∩ ker t) − lr(S′ ∩ ker t)) ≤ lr(S) − lr(S′) for S′ ⊆ S, so 1.1(a) applies. Meets: (S ∩ S′) ∩ t⁻¹B = (S ∩ t⁻¹B) ∩ (S′ ∩ t⁻¹B).
- (e) a_g preserves purity, lr, saturation, ∩ and + (8.1 there).

*Needs:* 1.1; LatticeSystemsWithRealScalingAndPlaces 4.2, 4.3, 5.1–5.4, 8.1; ContinuousRankLatticesAndFiltrations 1.1, 10.1.

**Checks.**

- *Finite length.* In the closed system of a module E of finite positive length (LatticeSystemsWithRealScalingAndPlaces 6.1), the pure subspaces are the [V] with V a submodule of E^ι on (−∞, 0] and 0 after, with lr = len(V)/len(E) (6.1(c) there). So 𝒫_T(ι) is the submodule lattice of E^ι with normalised length, of total rank card ι. For E = K² over a field and distinct lines ℓ, ℓ′ in one coordinate, the join is sat([ℓ] + [ℓ′]) = o with lr 1 and the meet is 0, and modularity reads 1 + 0 = 1/2 + 1/2.
- *Truncation identity.* For S = 0 ⊆ S′ = o in one coordinate, rel(o, scale_φ(o)) = φ = φ·(1 − 0), axiom (L6).
- *Rank–nullity.* In the finite-length system of E = K, with ι = 2, S = o² and t = (1 1): sat(t·o²) = o has lr 1 and o² ∩ ker t, the antidiagonal of K² on (−∞, 0], has lr 1; 2 = 1 + 1, also in characteristic 2.
- *Saturation is needed for images.* In a closed system with the scalar condition at a prime ℓ, such as those of 5.1(c), ℓ·o = scale_1(o) is not pure: N(φ) = max(φ − 1, 0) is not linear. Its saturation is o, since rate(scale_1(o)) = rate(o) = 1 (LatticeSystemsWithRealScalingAndPlaces 5.2(d), 5.4(a)), so the map of (d) needs the saturation, and (d) gives lr(o ∩ ker ℓ) = lr(o) − lr(sat(ℓ·o)) = 0; o ∩ ker ℓ, pure of local rank 0, is 0 (5.3(e) there).
- *The join is a saturation, not a sum.* In such a system, in two coordinates, let S = o ⊕ 0 and S′ the image of o under the column (1, ℓ). Both are pure (S′ because scale_t commutes with integer images, LatticeSystemsWithRealScalingAndPlaces 4.4(b)), of local rank 1 (for S′ by 5.3(b) and the rank–nullity of 5.2(c) there, the column being injective), and S ∩ S′ = 0 because o ∩ ker ℓ = 0. Their sum o ⊕ ℓ·o = o ⊕ scale_1(o) has N(φ) = φ + max(φ − 1, 0), so it is not pure, and its local rank is 1. Their join in 𝒫_T(2) is its saturation o², of local rank 2, and modularity reads 2 + 0 = 1 + 1, which the sum, with 1 + 0, would violate.

(AAC26, LSD/SubCarrier.lean, for (a), (b) and (d), in closed systems over ℤ.) The truncation identity (c) and the action (e) are this roadmap's. This section belongs with LatticeSystemsWithRealScalingAndPlaces Layer 5; it is stated here in a section of its own.

### 1.3 The lattice of a decreasing family of pure subspaces

Let T be a closed system over R, ι finite, and (Y_β)_(β ∈ ℝ) a decreasing family in 𝒫_T(ι) with β ↦ lr(Y_β) − card ι·1_(β<0) Lebesgue integrable. Then:

- (a) *Windows.* For a ≤ c, scale_(−a)(o^ι) and the scale_(−b)(Y_b), b ≤ c, have a least closed upper bound N_a(c), which is a lattice with ind N_a(c) = a·card ι + ∫_a^c lr(Y_b) db.
- (b) The family scale_(−β)(Y_β), β ∈ ℝ, has a least closed upper bound n(Y). It is a lattice, n(Y) ∈ L(ι), and ind n(Y) = ∫ (lr(Y_β) − card ι·1_(β<0)) dβ.
- (c) Y ≤ Y′ pointwise implies n(Y) ⊆ n(Y′), and n(β ↦ Y_(β−c)) = scale_(−c)(n(Y)) for every real c.

Route:

- (a) The family is bounded by the lattice scale_(−c)(o^ι). Its finite sums containing scale_(−a)(o^ι) are closed subspaces between two lattices, hence lattices (LatticeSystemsWithRealScalingAndPlaces 4.3(c)), and they form a directed family with ind bounded above. ContinuousRankLatticesAndFiltrations 1.3(b), in the real-valued lattice L(ι) (LatticeSystemsWithRealScalingAndPlaces 3.2(c)), gives their least upper bound there. It is the least closed upper bound, because a closed upper bound meets scale_(−c)(o^ι) in a lattice upper bound. For a ≤ x ≤ y:
  - N_a(y) ⊇ scale_(−y)(Y_y) and N_a(x) ⊆ scale_(−x)(o^ι), so rel(N_a(y), N_a(x)) ≥ rel(Y_y, scale_(y−x)(o^ι)) = (y − x)·lr(Y_y), by purity (5.3(b) there);
  - N_a(y) ⊆ N_a(x) + scale_(−y)(Y_x), since Y_b ⊆ Y_x for b ≥ x, so rel(N_a(y), N_a(x)) ≤ rel(scale_(−y)(Y_x), scale_(−x)(Y_x)) = (y − x)·lr(Y_x).

  Since ind N_a(y) − ind N_a(x) = rel(N_a(y), N_a(x)) (3.2(a) there), these bounds squeeze ind N_a(c) − ind N_a(a) between the lower and upper Riemann sums of the decreasing function b ↦ lr(Y_b) on [a, c], so it is ∫_a^c lr(Y_b) db; and N_a(a) = scale_(−a)(o^ι), of log index a·card ι.
- (b) For a ≤ 0, N_a(c) increases with c, with ind bounded by integrability; its limit M_a in L(ι) (3.2(b) there) has ind M_a = ∫_a^∞ (lr(Y_β) − card ι·1_(β<0)) dβ. The M_a decrease as a decreases, with ind bounded below, and their limit n(Y) has the stated ind. It bounds every scale_(−β)(Y_β). For a closed upper bound V, V + scale_(−a)(o^ι) bounds the family defining M_a, so n(Y) ⊆ trunc_k(V) for every k ∈ ℕ, and n(Y) ⊆ V (4.3(b) there).
- (c) Monotonicity is clear from (b); scale_(−c) is an order automorphism of C(ι) (4.4(a) there) carrying the family of Y to that of its translate.

*Needs:* 1.2; LatticeSystemsWithRealScalingAndPlaces 3.2, 4.3, 4.4, 5.3; ContinuousRankLatticesAndFiltrations 1.3; Mathlib `Antitone.intervalIntegrable`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`.

**Checks.**

- *One coordinate.* For ι = 1 and Y_β = r(s(β)) with r a realisation of a continuous rank lattice of total rank 1 (LatticeSystemsWithRealScalingAndPlaces 11.1) and s decreasing with β ↦ val(s(β)) − 1_(β<0) integrable, (b) is LatticeSystemsWithRealScalingAndPlaces 11.2(a).
- *A step.* Y_β = o^ι for β ≤ c and 0 after gives n(Y) = scale_(−c)(o^ι) = shift_c(o^ι), of log index c·card ι. The integral is ∫_0^c card ι = c·card ι for c ≥ 0 and ∫_c^0 (−card ι) = c·card ι for c < 0. At c = 0 both sides are 0.
- *Integrability is needed.* For ι nonempty, the constant family o^ι has no closed upper bound: such a bound V would contain every shift_β(o^ι), while rel(V, o^ι) < ∞ (LatticeSystemsWithRealScalingAndPlaces 4.3(c)) and rel(shift_β(o^ι), o^ι) = β·card ι.
- *A window.* With Y_β = o^ι for β ≤ c and a ≤ c, N_a(c) = scale_(−c)(o^ι) and a·card ι + (c − a)·card ι = c·card ι.

(AAC26, SRI/AlgebraMapIff.lean, for (a) and (b), in closed systems over ℤ.) The monotonicity and translation (c) are this roadmap's. This section belongs with LatticeSystemsWithRealScalingAndPlaces Layer 11, of which it is the form in ι coordinates for families of pure subspaces given directly; it is stated here in a section of its own.

### Examples

The finite-length systems, whose pure subspaces are the submodule lattices with normalised length; the subspaces of 𝔽₂², on which the hypotheses of the extension lemma are tested; the step family o^ι up to c, whose lattice is shift_c(o^ι).

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §§1.1–1.3. 1.2 uses 1.1, LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.3, 5.1–5.4 and 8.1, and ContinuousRankLatticesAndFiltrations §§1.1 and 10.1. 1.3 uses 1.2, LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.3, 4.4 and 5.3, and ContinuousRankLatticesAndFiltrations §1.3.

## Layer 2: Saturated realisations

Throughout, A is a commutative ring, M is a finite-mass system over A with module W, and T is a closed system over A. Matrices are over A. The definition and the calculus of 2.1 apply verbatim to a finite-mass system M over a commutative A-algebra K read over A (Conventions), A-matrices acting on M through A → K; Layer 5 uses them with A = ℤ and K = ℚ.

### 2.1 Saturated realisations and their calculus

Define a saturated realisation of M in T as a family of monotone maps r = r_ι : Sub_M(ι) → C(ι), for finite ι, such that for all S ∈ Sub_M(ι), S′ ∈ Sub_M(κ), S″ ∈ Sub_M(κ) and κ × ι matrices t:

- (R1) r(S) is pure and lr(r(S)) = rank(S);
- (R2) r(S ⊕ S′) = r(S) ⊕ r(S′);
- (R3) r(S ∩ t⁻¹S″) = r(S) ∩ t⁻¹r(S″);
- (R4) t·r(S) ⊆ r(tS).

Prove, for S, S′ ∈ Sub_M(ι), a κ × ι matrix t and φ ≥ 0:

- (a) r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), r(S ∩ ker t) = r(S) ∩ ker t, r(tS) = sat(t·r(S)) and r(S + S′) = sat(r(S) + r(S′)).
- (b) r : Sub_M(ι) → 𝒫_T(ι) is an injective lattice homomorphism carrying rank to lr, hence an rd-isometry.
- (c) rel(r(S), trunc_φ r(S′)) ≤ φ·rel(S, S′).
- (d) If M has mass 1, then r(W^ι) = o^ι and r(t⁻¹B) = o^ι ∩ t⁻¹r(B) for B ∈ Sub_M(κ).
- (e) If a saturated realisation of M in T exists, the mass of M is at most 1.

Lean: `IsSaturatedRealisation`, for M over an A-algebra K read over A.

Route:

- (a) 0 ⊆ r(0) are pure with equal local rank 0, so 1.2(a) (strict monotonicity) gives r(0) = 0. (R3) with t = 1 gives meets, and with S″ = 0 kernels. For images, t·r(S) ⊆ r(tS) by (R4), so sat(t·r(S)) ⊆ r(tS), and by 1.2(d) and (R1) lr(sat(t·r(S))) = rank(S) − rank(S ∩ ker t), which is rank(tS) by rank–nullity (ContinuousRankLatticesAndFiltrations 10.2). Equal local ranks force equality. Sums: S + S′ = [1 1](S ⊕ S′), then (R2) and images.
- (b) By (a) r preserves ∩ and carries + to the join of 𝒫_T(ι); rank is val on both sides, and rd(r S, r S′) = rd(S, S′) (Conventions). Injectivity: rd is a metric.
- (c) rel(r S, trunc_φ r S′) ≤ rel(r S, trunc_φ r(S ∩ S′)) = φ·(rank(S) − rank(S ∩ S′)) by 1.2(c), and rel(S, S′) = rank(S) − rank(S ∩ S′) (10.2 there).
- (d) r(W^ι) ⊆ o^ι are pure with local ranks card ι·mass = card ι. Then (R3) with S = W^ι.
- (e) lr(r(W)) = mass and r(W) ⊆ o, a pure subspace of local rank 1.

*Needs:* 1.2; LatticeSystemsWithRealScalingAndPlaces 5.3, 5.4; ContinuousRankLatticesAndFiltrations 10.1–10.3.

**Checks.**

- *The finite-length realisation.* Let E be an A-module of finite positive length, T its closed system (LatticeSystemsWithRealScalingAndPlaces 6.1) and M the system of all submodules of the E^ι with rel(V, V′) = len(V/(V ∩ V′))/len(E), of mass 1 (ContinuousRankLatticesAndFiltrations 10.3, Checks). Then r(V) = [V on (−∞, 0], 0 after] is a saturated realisation: lr(r(V)) = len(V)/len(E) = rank(V) (6.1(c) there), and (R2)–(R4) hold level by level. Here r(tV) = t·r(V), so (R4) is an equality, and so is (c): rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len(E).
- *A realisation that is not saturated.* For E = K² and a fixed line ℓ₀, sending 0 to 0, K² to o and every line to [ℓ₀] is a realisation of the subspace lattice of K² in the sense of LatticeSystemsWithRealScalingAndPlaces 11.1 (Checks there), but (R3) fails: r(ℓ₁ ∩ ℓ₂) = 0 while r(ℓ₁) ∩ r(ℓ₂) = [ℓ₀].
- *Mass 2.* The field system of K with rel doubled has mass 2, and by (e) it has no saturated realisation in any closed system.

(AAC26, SRI/ClosedSubPurePureData.lean, for M over ℚ, T over ℤ and integer matrices.) The definition over a commutative ring A and the isometry in (b) are this roadmap's.

### 2.2 Existence and uniqueness from generators

Let M have mass 1. Let (U_a)_(a ∈ 𝒜) be one-coordinate distinguished subspaces of M and (V_a)_(a ∈ 𝒜) one-coordinate subspaces of T such that:

- (g1) the family generated by the U_a (ContinuousRankLatticesAndFiltrations 9.4, with matrices over A) is rd-dense in every Sub_M(ι);
- (g2) every V_a is pure, and U_(a₀) = W and V_(a₀) = o for some a₀;
- (g3) lr(sat(Σ_i v_i·V_(α_i))) = rank(Σ_i v_i·U_(α_i)) for every ρ × κ matrix v and every α : κ → 𝒜; equivalently rate(Σ_i v_i·V_(α_i)) = rank(Σ_i v_i·U_(α_i)), since lr ∘ sat is the rate (LatticeSystemsWithRealScalingAndPlaces 5.4(a)).

Prove:

- (a) There is exactly one saturated realisation r of M in T with r(U_a) = V_a for every a.
- (b) On the generated family, r is computed by r(0) = 0, r(U_a) = V_a, r(S ∩ S′) = r(S) ∩ r(S′), r(S + S′) = sat(r(S) + r(S′)), r(tS) = sat(t·r(S)) and r(t⁻¹B) = o^ι ∩ t⁻¹r(B).
- (c) *Fractions.* Let A be an integral domain with field of fractions K, and M a finite-mass system over K read over A. The family generated over A by a set of one-coordinate subspaces is the family generated over K, and Σ_i (d·v_i)·U_i = Σ_i v_i·U_i for d ∈ A ∖ {0} and v over K with dv over A. So (g1) may be checked over K, and the ranks on the right of (g3) are ranks of K-column spans; (g3) itself is asked for matrices over A.

Lean: `existsUnique_isSaturatedRealisation`, for (a), with (g3) in its rate form and uniqueness as equality on distinguished subspaces.

Route:

- *Candidate values.* Every member of the generated family in ι coordinates is p(1[U∘g] ∩ ker k) for normal-form data (g; k; p) over A with labels g_j ∈ 𝒜 (ContinuousRankLatticesAndFiltrations 9.4(a), with U_(a₀) = W for the label of W). Relate it to sat(p(1[V∘g] ∩ ker k)); the subspace p(1[V∘g] ∩ ker k) is closed and lies in o^ι (C1).
- *Values.* With X = 1[V∘g] = ∏_j V_(g_j), pure (LatticeSystemsWithRealScalingAndPlaces 5.3(d)), the rank–nullity of 1.2(d) applied three times gives lr(sat(p(X ∩ ker k))) = lr(sat([k; p]X)) − lr(sat(kX)). By (g3) this is rank([k; p][U∘g]) − rank(k[U∘g]), which is the rank of p(1[U∘g] ∩ ker k) (RealisationOfMatrixRankFunctionals 3.1).
- *Meets.* The data of an intersection give, at U and at V alike, the intersection of the two images (9.4(a) there), and sat commutes with ∩ (LatticeSystemsWithRealScalingAndPlaces 5.4(b)).
- So the relation is closed under ⊓ with dense first components (g1), and 1.1(c) gives a val-preserving lattice homomorphism r_ι : Sub_M(ι) → 𝒫_T(ι) with r(U_a) = sat(V_a) = V_a.
- *Images.* S ↦ r(tS) and S ↦ sat(t·r(S)) are rd-nonexpanding (ContinuousRankLatticesAndFiltrations 10.2, 1.2(d)) and agree on the generated family, since sat(t·sat(Y)) = sat(tY) (5.4(b) there). By 1.1(b) they agree, which gives (R4).
- *(R3).* r(S ∩ t⁻¹S″) ⊆ r(S) ∩ t⁻¹r(S″) by monotonicity and images, both sides pure. Rank–nullity (1.2(d)) for t on the right side P, with t(Y ∩ t⁻¹Y″) = tY ∩ Y″ and sat(tY ∩ Y″) = sat(tY) ∩ Y″ for pure Y″, gives lr(sat(tP)) = lr(r(tS) ∩ r(S″)) = rank(tS ∩ S″); and P ∩ ker t = r(S) ∩ ker t has local rank rank(S) − rank(tS) = rank(S ∩ ker t), by 1.2(d) for r(S). The sum is rank(S ∩ t⁻¹S″), by rank–nullity in M. Equal local ranks force equality.
- *(R2).* r(W^ι) = o^ι as in 2.1(d), and S ⊕ S′ is the meet of the preimages of S and S′ under the two projections.
- *Uniqueness and (b).* By 2.1(a) and (d), every saturated realisation is computed on the generated family by the rules of (b), so two of them with the same values on the U_a agree there; both are rd-nonexpanding (2.1(b)), so 1.1(b) concludes.
- (c) The A-family lies in the K-family. Conversely, a member over K has normal form p(∏_j U_j ∩ ker k) over K (9.4(a) there); with d ∈ A ∖ {0} clearing the denominators of k and p, ker(dk) = ker k and (dp)(Y) = p(Y) for K-subspaces Y, since d acts bijectively on W.

*Needs:* 1.1, 1.2, 2.1; ContinuousRankLatticesAndFiltrations 9.4, 10.2; RealisationOfMatrixRankFunctionals 1.3, 2.3, 3.1; LatticeSystemsWithRealScalingAndPlaces 4.1, 5.3, 5.4.

**Checks.**

- *One generator.* A = ℤ, M the field system of ℚ (all subspaces of every ℚ^ι, rank the dimension, mass 1) read over ℤ, T the ℚ system, 𝒜 = {a₀}, U = W and V = o. The family generated over ℤ by W is the least system, whose members are the ℚ-subspaces cut out by integer matrices, that is all of them, so (g1) holds. (g3) reads lr(sat(v·o^κ)) = dim(v·ℚ^κ), true since v·o^κ = [v·ℚ^κ on (−∞, 0]] is pure. The realisation is the finite-length realisation of 2.1, Checks, for E = ℚ.
- *(g3) is needed.* Add to the previous example a second index b with U_b = W and V_b = 0. Then (g1) and (g2) still hold, (g3) fails at v = (1) and α = b, since lr(0) = 0 ≠ 1 = rank(W), and indeed no saturated realisation sends W to 0 (2.1(d)).
- *Denominators.* Over A = ℤ, the column span of (1/2)·v at a family of ℚ-subspaces equals that of v (RealisationOfMatrixRankFunctionals 1.3, Checks).

(AAC26, SRI/ClosedSubPurePureData.lean for the statement, LSD/EvalEvalBound.lean for the inputs, M over ℚ and T over ℤ.) Uniqueness, (b), and the passage to a domain and its fractions in (c) are this roadmap's.

### 2.3 Equivariance

Let M have mass 1, r a saturated realisation of M in T, and Γ a group acting on M by rank-preserving morphisms (ContinuousRankLatticesAndFiltrations 12.1), γ ↦ φ_γ, and on T (LatticeSystemsWithRealScalingAndPlaces 8.1), γ ↦ a_γ. Let 𝒰 be a set of one-coordinate distinguished subspaces of M whose generated family is rd-dense in every Sub_M(ι). If a_γ(r(U)) = r(φ_γ(U)) for all γ ∈ Γ and U ∈ 𝒰, then a_γ(r(S)) = r(φ_γ(S)) for all γ and all S ∈ Sub_M(ι), for every ι.

Route: S ↦ a_γ(r(S)) and S ↦ r(φ_γ(S)) are rd-nonexpanding maps Sub_M(ι) → 𝒫_T(ι), by 2.1(b), 1.2(e) and the isometry of φ_γ (12.1 there). They agree on the generated family by induction along the rules of 2.2(b): a_γ fixes o^ι and commutes with sat, sums, images and S ∩ t⁻¹B (8.1 there), and φ_γ commutes with the operations of M. Then 1.1(b).

*Needs:* 1.1, 1.2, 2.1, 2.2; ContinuousRankLatticesAndFiltrations 9.3, 12.1; LatticeSystemsWithRealScalingAndPlaces 8.1.

**Checks.**

- *Automorphisms of E.* In the finite-length realisation of 2.1, Checks, an A-linear automorphism h of E acts on M by V ↦ hV and on T by a_h[V] = [hV] (LatticeSystemsWithRealScalingAndPlaces 8.1, Checks), and r(hV) = [hV] = a_h(r(V)).
- *The trivial group* gives a tautology.

(AAC26, SRI/ClosedSubPurePureData.lean.)

### 2.4 The lattice of a filtration through a realisation

Let 𝔏 be a continuous rank lattice of total rank 1, r a realisation of 𝔏 in a closed system T (LatticeSystemsWithRealScalingAndPlaces 11.1), and n(y) the lattice of an L² filtration y of 𝔏 (11.2(b) there), of log index m(y). For L² filtrations y, y′ write y ⊔ y′ and y ⊓ y′ for the levelwise join and meet, which are L² filtrations (2.4(a), (b) and 1.5(a) there). Prove:

- (a) n(y ⊔ const_0) = n(y) + o and ind(n(y) ∩ o) = m(y ⊓ const_0).
- (b) n(y) + n(y′) ⊆ n(y ⊔ y′) and n(y ⊓ y′) ⊆ n(y) ∩ n(y′); hence ind(n(y) + n(y′)) ≤ m(y ⊔ y′).
- (c) *Sum criterion.* If ind(n(y) + n(y′)) = m(y ⊔ y′), then n(y ⊓ y′) = n(y) ∩ n(y′), (n(y) ∩ o) + (n(y′) ∩ o) = n(y ⊔ y′) ∩ o, and r(y_0 ⊔ y′_0) ⊆ (n(y) ∩ o) + (n(y′) ∩ o).

Route:

- (a) The values of const_0 are ⊤ and ⊥, comparable with every value of y, so 11.3(c) there gives n(y ⊔ const_0) = n(y) + n(const_0) = n(y) + o. Modularity of ind and of m (m(y ⊔ z) + m(y ⊓ z) = m(y) + m(z), integrating the modularity of val) give the second identity.
- (b) 11.3(a) there.
- (c) ind(n(y) ∩ n(y′)) = m(y) + m(y′) − ind(n(y) + n(y′)) = m(y ⊓ y′) = ind n(y ⊓ y′), and ind is strictly increasing on lattices (3.2(b) there). Then (a) for y, y′ and y ⊓ y′, with (y ⊔ y′) ⊓ const_0 = (y ⊓ const_0) ⊔ (y′ ⊓ const_0), gives ind((n(y) ∩ o) + (n(y′) ∩ o)) = ind(n(y ⊔ y′) ∩ o), and the inclusion ⊆ becomes an equality. Finally r(y_0 ⊔ y′_0) is the term at β = 0 of the family whose least closed upper bound is n(y ⊔ y′), and lies in o.

*Needs:* LatticeSystemsWithRealScalingAndPlaces 1.5, 2.4, 3.2, 11.1–11.3; ContinuousRankLatticesAndFiltrations 3.1, 4.3.

**Checks.**

- *Comparable values.* If all values of y and y′ are comparable, n(y ⊔ y′) = n(y) + n(y′) (11.3(c) there), so the hypothesis of (c) holds; for y = y′ its last clause reads r(y_0) ⊆ n(y) ∩ o.
- *Without the hypothesis the conclusion fails.* For the non-exact realisation of 2.1, Checks, let y = shift_(−1/2)(1_(ℓ₁)) and y′ = shift_(−1/2)(1_(ℓ₂)). Then n(y) = n(y′) is K² on (−∞, −1/2], ℓ₀ on (−1/2, 1/2] and 0 after (11.3(b) and Checks there), of log index m(y) = 0, while m(y ⊔ y′) = m(shift_(−1/2)(const_1)) = 1/2. And r(y_0 ⊔ y′_0) = r(ℓ₁ + ℓ₂) = o is not contained in (n(y) ∩ o) + (n(y′) ∩ o), which is K² on (−∞, −1/2], ℓ₀ on (−1/2, 0] and 0 after.

(AAC26, SRI/InfMemTerm.lean, for saturated realisations of mass-one systems over ℚ.) This section belongs with LatticeSystemsWithRealScalingAndPlaces Layer 11; it is stated here in a section of its own, for every realisation.

### Examples

The finite-length realisation V ↦ [V on (−∞, 0]] of the submodules of E^ι, and its equivariance under the automorphisms of E; the non-saturated realisation through a fixed line; the field system of ℚ realised in the ℚ system from the single generator W ↦ o.

### Dependencies

2.1 uses 1.2, LatticeSystemsWithRealScalingAndPlaces §§5.3 and 5.4, and ContinuousRankLatticesAndFiltrations §§10.1–10.3. 2.2 uses 1.1, 1.2, 2.1, ContinuousRankLatticesAndFiltrations §§9.4 and 10.2, RealisationOfMatrixRankFunctionals §§1.3, 2.3 and 3.1, and LatticeSystemsWithRealScalingAndPlaces §§4.1, 5.3 and 5.4. 2.3 uses 1.1, 1.2, 2.1, 2.2, ContinuousRankLatticesAndFiltrations §§9.3 and 12.1, and LatticeSystemsWithRealScalingAndPlaces §8.1. 2.4 uses LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.4, 3.2 and 11.1–11.3, and ContinuousRankLatticesAndFiltrations §§3.1 and 4.3.

## Layer 3: Asymptotic steps of a closed realisation

Throughout, N is a coordinate alphabet, Q a predicate on paths with the closure conditions, f a column functional with CA(Q, f), and (T, U) a closed realisation of f for Q. In 3.2–3.5, f also satisfies pair for Q: f(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ) whenever Q(x), Q(x′) and x, x′ are on a common chain over I.

### 3.1 The realised paths as points of X

Suppose that f(T(x, x′, ϑ)) ≤ ϑ + G(d_I(x, x′), ϑ) whenever Q(x), Q(x′) and x, x′ are on a common chain over I. Then for Q(x), Q(x′) and real ϑ:

- (a) U(x) is a point of the space X of T (LatticeSystemsWithRealScalingAndPlaces 3.4), with ind U(x) = 0;
- (b) rel(U(x), scale_(−ϑ)(U(x′))) = f(T(x, x′, ϑ)) − ϑ;
- (c) d(U(x), U(x′))² = 2∫_0^∞ c_f(x, x′)(ϑ) dϑ, where c_f(x, x′)(ϑ) = (f(T(x, x′, ϑ)) − ϑ) + (f(T(x′, x, ϑ)) − ϑ) is decreasing and nonnegative in ϑ;
- (d) if f satisfies pair for Q, then d(U(x), U(x′)) = d_I(x, x′) for x, x′ on a common chain over I.

Route:

- (b) U(x) + scale_(−ϑ)(U(x′)) = U[T(x, x′, ϑ)] has log index f(T(x, x′, ϑ)), and scale_(−ϑ)(U(x′)) = U[Id((x′), (ϑ))] has log index ϑ by diag. Then rel(A, B) = ind(A + B) − ind(B) for lattices (LatticeSystemsWithRealScalingAndPlaces 3.2(a)).
- (a) ind U(x) = f(Id((x), (0))) = 0. U(x) is a lattice, and lattices of a closed system have chain (4.4(d) there). On lattices shift_r = scale_(−r), so the two integrands of X at U(x) are rel(U(x), shift_r(o)) = f(T(x, zero, r)) − r and rel(o, shift_r(U(x))) = f(T(zero, x, r)) − r, by (b) and U(zero) = o. x and zero are on a common chain with d_I(x, zero) = ‖x‖ (EntropyProfilesAndGaussianModels 5.3(d), 5.5), so both are at most G(‖x‖, r), which is integrable on (0, ∞); they are nonnegative by the diagonal bound (8.6 there).
- (c) The distance of LatticeSystemsWithRealScalingAndPlaces 1.4 with ρ_FG(r) = rel(F, shift_r G), and (b). ρ is decreasing (1.2(b) there).
- (d) pair turns c_f into 2G(d_I, ϑ), and 4∫_0^∞ G(d, ϑ) dϑ = 2E(max(dZ, 0)²) = d².

*Needs:* LatticeSystemsWithRealScalingAndPlaces 1.2, 1.4, 3.2, 3.4, 4.4; EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3, 8.6; EntropyProfilesAndGaussianModelsPartII 6.4.

**Checks.**

- *zero.* U(zero) = o, and c_f(zero, zero)(ϑ) = 2(f(T(zero, zero, ϑ)) − ϑ) = 2·max(−ϑ, 0) = 0 for ϑ ≥ 0 under pair, so d(o, o) = 0.
- *A path against zero.* Under pair, c_f(x, zero)(ϑ) = 2G(‖x‖, ϑ), and d(U(x), o)² = 4∫_0^∞ G(‖x‖, ϑ) dϑ = ‖x‖².

(AAC26, SRI/CoordLeWithZero.lean, SRI/NormIdentity.lean.)

### 3.2 Asymptotic steps

For Q(x) and reals β, t put V_t(x, β) = o ∩ scale_(e^t·β)(U(D_(e^t) x)), the *approximants*. Prove:

- (a) For φ ≥ 0, N_(V_t(x, β))(φ) = G(e^t‖x‖, e^t·β − φ) − G(e^t‖x‖, e^t·β).
- (b) t ↦ V_t(x, β) is decreasing. Its greatest closed lower bound A_β(x), the *asymptotic step*, is pure with lr(A_β(x)) = P(‖x‖Z ≥ β), and rel(V_t(x, β), trunc_φ A_β(x)) → 0 as t → +∞ for every φ.
- (c) β ↦ A_β(x) is decreasing; A_(ξβ)(D_ξ x) = A_β(x) for ξ > 0; A_β(x) ⊆ o ∩ scale_β(U(x)); and A_β(zero) = o for β ≤ 0 and 0 for β > 0.

Lean: `stepApproximant` for V_t(x, β), `IsAsymptoticStep` for the predicate "S is the greatest closed lower bound of the V_t(x, β)", and `Alphabet.IsColumnRealisation.exists_isAsymptoticStep` for (b), with ‖x‖ = ⟨x, x⟩_I^(1/2) for x a filtration on I.

Route:

- (a) By 3.1(b) with x′ = zero, rel(scale_c(U(y)), scale_φ(o)) = f(T(y, zero, c − φ)) − (c − φ) = G(‖y‖, c − φ), by pair. Axioms (ii) and (iii) of ContinuousRankLatticesAndFiltrations 10.1 along X ∩ scale_φ(o) ⊆ X ∩ o ⊆ X give N_(o∩X)(φ) = rel(X, scale_φ(o)) − rel(X, o). Take y = D_(e^t) x, with ‖y‖ = e^t‖x‖ (EntropyProfilesAndGaussianModels 5.5).
- (b) *Decrease.* For 0 < η ≤ ξ, the paths zero, D_η x and D_ξ x are pairwise on common chains, with d_I(D_η x, D_ξ x) = (ξ − η)‖x‖ (5.3, 5.5 there). By 3.1(d), U(D_η x) is at distances η‖x‖ and (ξ − η)‖x‖ from o and U(D_ξ x), which are ξ‖x‖ apart. In the CAT(0) space X it is the point at time η/ξ of the geodesic from o to U(D_ξ x) (Tau Ceti `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, LatticeSystemsWithRealScalingAndPlaces 2.2(b)). That point is the least upper bound of the shift_(τs)(o) ∩ shift_(−(1−τ)s)(U(D_ξ x)) (2.1(a) there); at s = ξβ and after applying scale_(ηβ), this reads o ∩ scale_(ξβ)(U(D_ξ x)) ⊆ scale_(ηβ)(U(D_η x)).
  *Limit.* LatticeSystemsWithRealScalingAndPlaces 5.1(a) gives A_β(x) and the convergence. Then N_(V_t)(φ) → N_(A_β(x))(φ), since N is monotone and rel(V_t, trunc_φ A) → 0. By (a) and G(e^t d, e^t c) = e^t·G(d, c), N_(V_t)(φ) = e^t·(G(‖x‖, β − e^(−t)φ) − G(‖x‖, β)), which tends to φ·P(‖x‖Z ≥ β) because the left derivative of ϑ ↦ G(d, ϑ) at β is −P(dZ ≥ β), also for d = 0. N_(A_β(x)) is linear, so A_β(x) is pure (5.3(a) there).
- (c) For β ≤ β′, V_t(x, β′) ⊆ V_t(x, β) because scale is decreasing in its parameter (4.4(a) there). The family for (D_ξ x, ξβ) is the family for (x, β) moved by log ξ in t. t = 0 gives the inclusion in scale_β(U(x)). For x = zero, U(zero) = o and D_ξ zero = zero, so V_t(zero, β) is o for β ≤ 0 and scale_(e^t β)(o) for β > 0, whose greatest closed lower bound is 0 (5.1, Checks there).

*Needs:* 3.1; LatticeSystemsWithRealScalingAndPlaces 2.1, 2.2, 4.4, 5.1, 5.3; EntropyProfilesAndGaussianModels 5.3, 5.5; ContinuousRankLatticesAndFiltrations 10.1; Tau Ceti `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`; Mathlib `ProbabilityTheory.gaussianReal`.

**Checks.**

- *A computed value.* For ‖x‖ = 1, β = 0, t = 0 and φ = 1, N_(V_0(x, 0))(1) = G(1, −1) − G(1, 0) = (φ_N(1) + Φ(1)) − φ_N(0) ≈ 1.0833 − 0.3989 = 0.6844, with φ_N and Φ the standard normal density and distribution function. It exceeds the limit N_(A_0(x))(1) = P(Z ≥ 0) = 1/2, as V_0 ⊇ A_0 requires.
- *At β = 0* the local rank is P(‖x‖Z ≥ 0) = 1/2 for x ≠ zero, and 1 for x = zero.
- *The convention for zero.* P(0·Z ≥ β) = 1_(β≤0) agrees with A_β(zero), of local rank 1 for β ≤ 0 and 0 after.

(AAC26, SRI/NormIdentity.lean, SRI/SubmoduleSystemIdentity2.lean, SRI/SubUZero.lean.) The source states these for a closed realisation of any column functional with the column axioms and pair, as here.

### 3.3 The realised paths from their asymptotic steps

For Q(x):

- (a) U(x) is the least closed upper bound of the scale_(−β)(A_β(x)), β ∈ ℝ: in the notation of 1.3, U(x) = n(β ↦ A_β(x)).
- (b) If a is an action of 𝒢 on T with a_g(U(y)) = U(g·y) for every y with Q(y), then a_g(A_β(x)) = A_β(g·x) for all g and β. Such an action exists and is unique (RealisationOfMatrixRankFunctionalsPartII 6.4), since Q is stable under 𝒢.

Route:

- (a) 1.3(b) gives n = n(β ↦ A_β(x)), with ind n = ∫ (P(‖x‖Z ≥ β) − 1_(β<0)) dβ = E(‖x‖Z) = 0 = ind U(x) (3.1(a)). Each scale_(−β)(A_β(x)) lies in U(x) by 3.2(c), so n ⊆ U(x), and equal log indices force equality (LatticeSystemsWithRealScalingAndPlaces 3.2(b)).
- (b) a_g fixes o, commutes with scale and ∩, and preserves greatest closed lower bounds (8.1 there); g·(D_ξ x) = D_ξ(g·x) (EntropyProfilesAndGaussianModels 4.5). So a_g carries V_t(x, β) to V_t(g·x, β).

*Needs:* 1.3, 3.1, 3.2; LatticeSystemsWithRealScalingAndPlaces 3.2, 8.1; EntropyProfilesAndGaussianModels 4.5; RealisationOfMatrixRankFunctionalsPartII 6.4.

**Checks.**

- *zero.* The family A_β(zero) is o up to 0 and 0 after, whose lattice is o = U(zero) (1.3, Checks).

(AAC26, SRI/SubmoduleSystemIdentity2.lean.)

### 3.4 Two-sided bounds for f

For a Q-admissible s of shape ρ × κ and real b put A_b[s] = Σ_i s.v_i·A_(b − s.β_i)(s.x_i), a closed subspace of o^ρ. Prove:

- (a) b ↦ A_b[s] is decreasing, A_b[D_ξ s] = A_(b/ξ)[s] for ξ > 0, and b ↦ lr(sat(A_b[s])) − card ρ·1_(b<0) and, for φ > 0, b ↦ N_(A_b[s])(φ)/φ − card ρ·1_(b<0) are integrable.
- (b) For every φ > 0,

      ∫ (N_(A_b[s])(φ)/φ − card ρ·1_(b<0)) db − card ρ·φ ≤ f(s) ≤ ∫ (lr(sat(A_b[s])) − card ρ·1_(b<0)) db.

Route:

- (a) Monotonicity and the dilation law come from 3.2(c). Integrability: lr ∘ sat is subadditive on sums and does not increase under images (1.2(d)), so lr(sat(A_b[s])) ≤ Σ_i P(‖s.x_i‖Z ≥ b − s.β_i), integrable on (0, ∞). For each row j, a column c(j) of s equal to e_j gives A_b[s] ⊇ ∏_j A_(b − s.β_(c(j)))(s.x_(c(j))) (5.3(d) of LatticeSystemsWithRealScalingAndPlaces), so card ρ − lr(sat(A_b[s])) ≤ Σ_j P(‖s.x_(c(j))‖Z < b − s.β_(c(j))), integrable on (−∞, 0). N(φ)/φ lies between the two (5.2(b) there).
- *Upper bound.* For each i and a, s.v_i·scale_(−s.β_i)(scale_(−a)(A_a(s.x_i))) ⊆ scale_(−c)(sat(A_(c)[s])) with c = a + s.β_i. So every generator of the least closed upper bound U(s.x_i) of 3.3(a), pushed by s.v_i·scale_(−s.β_i), lies in n(c ↦ sat(A_c[s])) of 1.3(b), and so does U[s], since a least closed upper bound passes through S ↦ S ∩ t⁻¹B (C1). Hence f(s) = ind U[s] ≤ ind n(c ↦ sat(A_c[s])), which is the right side by 1.3(b).
- *Lower bound.* U[s] ⊇ scale_(−c)(A_c[s]) for every c, by 3.2(c). For the grid c_k = kφ, |k| ≤ K, put H_k = Σ_(k′≤k) scale_(−k′φ)(A_(k′φ)[s]), which lies in scale_(−kφ)(o^ρ). Along the chain H_(k−1) + scale_ψ(o^ρ) ⊆ H_k + scale_ψ(o^ρ), axiom (iii) and rel(X + Y, Y) = rel(X, Y) give rel(H_K, scale_ψ(o^ρ)) ≥ Σ_k rel(scale_(−kφ)(A_(kφ)[s]), scale_(−(k−1)φ)(o^ρ)) = Σ_k N_(A_(kφ)[s])(φ), for ψ ≥ (K + 1)φ. So ind trunc_ψ(U[s]) ≥ −ψ·card ρ + Σ_(|k|≤K) N_(A_(kφ)[s])(φ). Take ψ = (K + 1)φ and let K → ∞; ind trunc_ψ(U[s]) → ind U[s] (4.3(c) of LatticeSystemsWithRealScalingAndPlaces). The right side becomes Σ_k (N_(A_(kφ)[s])(φ) − φ·card ρ·1_(k<0)) − φ·card ρ, and since b ↦ N_(A_b[s])(φ) decreases, each term is at least ∫_(kφ)^((k+1)φ) (N_(A_b[s])(φ)/φ − card ρ·1_(b<0)) db.

*Needs:* 1.2, 1.3, 3.2, 3.3; LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3, 5.2, 5.3; ContinuousRankLatticesAndFiltrations 10.1; EntropyProfilesAndGaussianModels 8.1.

**Checks.**

- *Identity system at zero.* s = Id((zero), (β)): A_b[s] is o for b ≤ β and 0 after, both integrals equal β, and f(s) = β by diag; the bounds read β − φ ≤ β ≤ β.
- *Identity system at x ≠ zero.* s = Id((x), (0)): A_b[s] = A_b(x) is pure, both integrands are P(‖x‖Z ≥ b) − 1_(b<0), with integral E(‖x‖Z) = 0, and f(s) = 0.

(AAC26, SRI/IdealBound.lean, for the statement; the grid route is this roadmap's account of it.)

### 3.5 Transport of local ranks

Let (x_a)_(a ∈ 𝒜) and (x′_a)_(a ∈ 𝒜) be families of paths with Q(x_a) and Q(x′_a), with x_(a₀) = x′_(a₀) = zero for some a₀, and let c > 0. Suppose that f(v, (D_(ξ_i) x′_(a_i))_i, c·β) = c·f(v, (D_(ξ_i) x_(a_i))_i, β) for every integer matrix v with the unit-column condition, every labelling a : κ → 𝒜, all ξ ∈ (0, ∞)^κ and β ∈ ℝ^κ. Then for every integer ρ × κ matrix v, a : κ → 𝒜, b ∈ ℝ^κ and φ ≥ 0,

    N_(Σ_i v_i·A_(c·b_i)(x′_(a_i)))(c·φ) = c·N_(Σ_i v_i·A_(b_i)(x_(a_i)))(φ).

Route:

- Consider the families of one-coordinate lattices V(a, ξ, β) = scale_β(U(D_ξ x_a)) and V′(a, ξ, β) = scale_(cβ)(U(D_ξ x′_a)). For a right-invertible integer matrix v, append unit columns labelled zero with shift −φ: the log indices of the truncated column spans are values of f at Q-admissible systems (EntropyProfilesAndGaussianModelsPartII 6.4), so the hypothesis gives ind(trunc_(cφ)(v[V′∘α])) = c·ind(trunc_φ(v[V∘α])). Letting φ → ∞ (LatticeSystemsWithRealScalingAndPlaces 4.3(c)) gives ind(v[V′∘α]) = c·ind(v[V∘α]).
- RealisationOfMatrixRankFunctionalsPartII 2.2, with this c and b = 0, gives rel(e(V′), e′(V′)) = c·rel(e(V), e′(V)) for all lattice words e, e′.
- o ∩ V, direct sums, and v·e + scale_φ(o^ρ) for an integer matrix v are values of lattice words at these families (RealisationOfMatrixRankFunctionals 2.2(c)), and N_S(φ) = ind(S + scale_φ(o^ρ)) + φ·card ρ for closed S ⊆ o^ρ. So N_(Σ_i v_i·V_t(x′_(a_i), c·b_i))(c·φ) = c·N_(Σ_i v_i·V_t(x_(a_i), b_i))(φ) for every t. Let t → ∞ (3.2(b)).

*Needs:* 3.2; RealisationOfMatrixRankFunctionalsPartII 2.2; RealisationOfMatrixRankFunctionals 2.2; LatticeSystemsWithRealScalingAndPlaces 4.3; EntropyProfilesAndGaussianModelsPartII 6.4.

**Checks.**

- *c = 1 and x′ = x* give a tautology.
- *Scaling.* If f satisfies scale for Q, the families x and x′_a = D_c x_a satisfy the hypothesis, and A_(cb)(D_c x) = A_b(x) (3.2(c)). So N_S(cφ) = c·N_S(φ) for every S = Σ_i v_i·A_(b_i)(x_i): S is pure (LatticeSystemsWithRealScalingAndPlaces 5.3(a)).

(AAC26, SRI/SubmoduleSystemIdentity2.lean, SRI/CoordLeWithZero.lean.)

### Examples

The ℚ system as the closed realisation of J for Q = {zero}, where every A_β(zero) is o or 0; the geodesic from o to U(D_ξ x) in X, along which the U(D_η x) lie; identity systems, for which the two bounds of 3.4 meet.

### Dependencies

3.1 uses LatticeSystemsWithRealScalingAndPlaces §§1.2, 1.4, 3.2, 3.4 and 4.4, EntropyProfilesAndGaussianModels §§5.3, 5.5, 8.1, 8.3 and 8.6, and EntropyProfilesAndGaussianModelsPartII §6.4. 3.2 uses 3.1, LatticeSystemsWithRealScalingAndPlaces §§2.1, 2.2, 4.4, 5.1 and 5.3, EntropyProfilesAndGaussianModels §§5.3 and 5.5, and ContinuousRankLatticesAndFiltrations §10.1. 3.3 uses 1.3, 3.1, 3.2, LatticeSystemsWithRealScalingAndPlaces §§3.2 and 8.1, EntropyProfilesAndGaussianModels §4.5, and RealisationOfMatrixRankFunctionalsPartII §6.4. 3.4 uses 1.2, 1.3, 3.2, 3.3, LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.3, 5.2 and 5.3, ContinuousRankLatticesAndFiltrations §10.1, and EntropyProfilesAndGaussianModels §8.1. 3.5 uses 3.2, RealisationOfMatrixRankFunctionalsPartII §2.2, RealisationOfMatrixRankFunctionals §2.2, LatticeSystemsWithRealScalingAndPlaces §4.3, and EntropyProfilesAndGaussianModelsPartII §6.4.

## Layer 4: Functionals below J at a normal represented model

Throughout, paths are on the mixed alphabet and Q is "finitely supported filtration".

### 4.1 Normal represented models and functionals with bounded defect

Define:

- a *normal represented model* as a represented Gaussian model 𝔐 = (J, Δ, M, F) (EntropyProfilesAndGaussianModelsPartII 9.1) that satisfies (normal) of 5.1 there for all pairs of finitely supported filtrations: for all such x, x′ there are reals p, q, r with rank((F x)_a ∩ (F x′)_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b) for all a, b;
- a column functional f to be *J-dominated with bounded defect* if CA(Q, f) holds, f(s) ≤ J(s) for every Q-admissible s, and for every integer matrix v with the unit-column condition there is B(v) with J(s) − f(s) ≤ B(v) for every Q-admissible s with s.v = v.

Prove:

- (a) Every power-invariant model (11.4 there) is a normal represented model, and every represented Gaussian model yields one (11.4 there).
- (b) J is J-dominated with defect 0.
- (c) For every prime ℓ, Δ_ℓ is J-dominated with bounded defect: J(s) − Δ_ℓ(s) ≤ Σ_j log(Σ_i abs(s.v_ji))/log ℓ.
- (d) If f is J-dominated with bounded defect, f(D_ξ s)/ξ → J(s) as ξ → +∞ for every Q-admissible s.
- (e) Every f with CA(Q, f) and f ≤ J on Q-admissible systems, in particular every f J-dominated with bounded defect, has a closed realisation for Q, unique up to a unique isomorphism matching the realising maps (EntropyProfilesAndGaussianModelsPartII 6.4, RealisationOfMatrixRankFunctionalsPartII 6.3).
- (f) Every f with CA(Q, f) satisfies f(T(x, x′, ϑ)) = ϑ + f(T(x′, x, −ϑ)) for Q(x), Q(x′).

Lean: `Alphabet.IsNormalRepresentedModel` and `Alphabet.IsDominatedWithBoundedDefect`.

Route:

- (a) The definition of 11.4 there contains (normal) for all pairs.
- (c) CA(Q, Δ_ℓ) and (le) are in PD. (star) for the set {ℓ} gives log ℓ·(J(s) − Δ_ℓ(s)) ≤ E(s.v, w) + ε for a row allocation w, and E(v, w) ≤ Σ_j log(Σ_i abs(v_ji)) by the Gibbs bound (EntropyProfilesAndGaussianModels 8.2). Let ε → 0.
- (d) D_ξ s has the matrix of s, so ξ·J(s) − B(s.v) = J(D_ξ s) − B ≤ f(D_ξ s) ≤ J(D_ξ s) = ξ·J(s), by scale (GF).
- (e) The closure conditions, pair for J (GF), CA(Q, f) and f ≤ J are the hypotheses of 6.4 there.
- (f) mono, with the permutation of the two columns, and raise by ϑ give each inequality (8.3 there).

*Needs:* EntropyProfilesAndGaussianModels 8.1–8.5; EntropyProfilesAndGaussianModelsPartII 5.1, 6.4, 9.1, 11.4; RealisationOfMatrixRankFunctionalsPartII 6.3.

**Checks.**

- *The defect is bounded per matrix only.* Let s have matrix (1 ℓ^k), labels zero, zero and shifts 0, k. By unit, J(s) = J(T(zero, zero, k)) = max(k, 0) = k; by (prime) applied k times, Δ_ℓ(s) = Δ_ℓ(T(zero, zero, 0)), which the diagonal bound and (le) pin to 0. The defect k lies within log(1 + ℓ^k)/log ℓ ∈ (k, k + 1], and grows with k.
- *The two-column bound.* For v = (1 1) the bound of (c) is log 2/log ℓ: 1 at ℓ = 2 and about 0.631 at ℓ = 3.
- *(f) for J.* J(T(x, x′, ϑ)) = ϑ + G(d, ϑ) and ϑ + J(T(x′, x, −ϑ)) = G(d, −ϑ) agree, since G(d, −ϑ) − G(d, ϑ) = E(dZ) + ϑ = ϑ.

(AAC26, CLM/DetGtFromBlocks.lean, for the defect bound in the form used, SRI/SubUZero.lean for functionals below J.) Normal represented models and J-dominated functionals with bounded defect are this roadmap's generalisation of the source's power-invariant models and prime functionals.

### 4.2 Two-column tests

Let 𝔐 = (J, Δ, M, F) be a normal represented model and f J-dominated with bounded defect. Then for all finitely supported x, x′ and real ϑ,

f(T(x, x′, ϑ)) = J(T(x, x′, ϑ)) = ϑ + G(d(F x, F x′), ϑ).

In particular f satisfies pair for Q, and so the results of 3.2–3.5 apply to its closed realisation.

Lean: `Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq`.

Route:

- *J.* By (normal) and EntropyProfilesAndGaussianModels 10.2, ν_(F x, F x′) = γ_(p,q,r), under which s − t has the law of dZ with d = d(F x, F x′). EntropyProfilesAndGaussianModelsPartII 8.1(a) gives J(T(x, x′, ϑ)) = ϑ + G(d, ϑ).
- *Reduction.* By 4.1(f) it suffices to take ϑ ≥ 0. Write c_f, c_J as in 3.1(c). Since f ≤ J, c_f ≤ c_J = 2G(d, ·); with B the defect bound of (1 1), c_J − 2B ≤ c_f.
- *The cube.* Fix a closed realisation (T, U) of f (4.1(e)); by 3.1, its points U(y) lie in the CAT(0) space X with d(U(y), U(y′))² = 2∫_0^∞ c_f(y, y′). Let x, x′ be filtrations on I, k ≥ 1 and q = k². Take mixed-alphabet copies C_1, …, C_q of I onto pairwise disjoint sets, each a transport by an element of 𝒢 (EntropyProfilesAndGaussianModels 4.7(a), (e)). For s ∈ {0, 1}^q put y_s = Σ_i C_i(x_(s_i)), with x_0 = x and x_1 = x′.
  - *Edges.* For s and s ⊕ e_i the labels differ in one copy. context removes the common summand on disjoint coordinates and move removes the transport, so c_f(y_s, y_(s⊕e_i)) = c_f(x, x′).
  - *Diagonals.* By add, prod and 7.3(b) there, with first moments 0 (EntropyProfilesAndGaussianModelsPartII 8.1(b)), d(F y_s, F y_s̄)² = Σ_i d(F(C_i x_(s_i)), F(C_i x_(1−s_i)))², and each term is d² because d(F(g·y), F(g·y′)) = d(F y, F y′) for g ∈ 𝒢, by 8.1(c) there and move. So d(F y_s, F y_s̄) = k·d and c_J(y_s, y_s̄) = 2G(k·d, ·).
  - The cube inequality in X (ContinuousRankLatticesAndFiltrationsPartII 5.1) gives Σ_s d(U(y_s), U(y_s̄))² ≤ Σ_s Σ_i d(U(y_s), U(y_(s⊕e_i)))² = 2^q·q·2∫_0^∞ c_f(x, x′).
  - For ξ > 0, d(U(y_s), U(y_s̄))² ≥ 2∫_0^(kξ) (c_J(y_s, y_s̄) − 2B) = 2(k²∫_0^ξ c_J(x, x′) − 2Bkξ), by G(kd, ku) = k·G(d, u).
  - Dividing by 2^q·2k²: ∫_0^ξ c_J(x, x′) − 2Bξ/k ≤ ∫_0^∞ c_f(x, x′). Let k → ∞, then ξ → ∞.
- *Conclusion.* So ∫_0^∞ c_J = ∫_0^∞ c_f with c_f ≤ c_J, c_f decreasing and c_J continuous, which forces c_f = c_J on [0, ∞). Each of the two summands of c_f is at most the corresponding summand of c_J, so both are equal.
- On a common chain, d(F x, F x′) = d_I(x, x′) (8.1(d) there), which is pair.

*Needs:* 3.1, 4.1; EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3, 8.3, 8.4, 10.2; EntropyProfilesAndGaussianModelsPartII 8.1, 9.1; ContinuousRankLatticesAndFiltrationsPartII 5.1; LatticeSystemsWithRealScalingAndPlaces 2.2, 3.4.

**Checks.**

- *x = x′.* Both sides are max(ϑ, 0), since G(0, ϑ) = max(−ϑ, 0).
- *x′ = zero.* d(F x, const_0) = ‖x‖ (8.1(b) there), and f(T(x, zero, ϑ)) = ϑ + G(‖x‖, ϑ); at ϑ = 0 and ‖x‖ = 1 this is 1/√(2π) ≈ 0.399.
- *For Δ_ℓ.* The defect of Δ_ℓ on two-column tests is 0, below the bound log 2/log ℓ of 4.1(c).
- *The cube at k = 1.* q = 1 and the inequality is the equality 2d(U(x), U(x′))² = 2d(U(x), U(x′))², which carries no information; the information comes from k → ∞.

(AAC26, CLM/DetGtFromBlocks.lean, CLM/InrBoundEqStep.lean, CLM/LimConstAddLe.lean, CG/DistLePow.lean.) The source proves this for the prime functionals of a power-invariant model, through the bound log 2/log ℓ on two-column tests.

### 4.3 Integrated saturated local ranks

Let 𝔐 and f be as in 4.2, (T, U) a closed realisation of f, and A_β(x) its asymptotic steps. For every Q-admissible s of shape ρ × κ:

- (a) ∫ (lr(sat(A_b[s])) − card ρ·1_(b<0)) db = J(s), the value of J and not of f.
- (b) If f satisfies scale for Q, in particular for f = J, every A_b[s] is pure, and ∫ (lr(A_b[s]) − card ρ·1_(b<0)) db = J(s).

Route:

- (a) Apply 3.4 to D_ξ s, with A_b[D_ξ s] = A_(b/ξ)[s], and divide by ξ: for φ > 0,
  ∫ (N_(A_b[s])(ξφ)/(ξφ) − card ρ·1_(b<0)) db − card ρ·φ ≤ f(D_ξ s)/ξ ≤ ∫ (lr(sat(A_b[s])) − card ρ·1_(b<0)) db.
  By 4.1(d) the middle tends to J(s) as ξ → ∞. N_S(ψ)/ψ increases to rate(S) = lr(sat(S)) as ψ → ∞ (LatticeSystemsWithRealScalingAndPlaces 5.2(b), 5.4(a)), so monotone convergence and then φ → 0 give equality.
- (b) 3.5, Checks.

*Needs:* 3.4, 3.5, 4.1, 4.2; LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4; Mathlib `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`.

**Checks.**

- *Identity systems.* s = Id((x), (β)): ∫ (P(‖x‖Z ≥ b − β) − 1_(b<0)) db = E(‖x‖Z) + β = β = J(s) by diag.
- *One row.* s = T(x, x′, ϑ): by 4.4 (a later section, used by this Check only), lr(sat(A_b(x) + A_(b−ϑ)(x′))) = rank((F x)_b + (F x′)_(b−ϑ)) = ν_(F x, F x′)({max(s, t + ϑ) ≥ b}), and the integral is E max(s, t + ϑ) = ϑ + G(d, ϑ) = J(s), consistent with 4.2.
- *For J itself* (b) is the purity of the asymptotic steps and the integral identity that the route of EntropyProfilesAndGaussianModelsPartII 7.2 uses in its steps 3 and 5.

(AAC26, CLM/AevalEqRange.lean, SRI/IdealBound.lean.)

### 4.4 Ranks of saturated column spans

In the setting of 4.3, for every integer ρ × κ matrix v, finitely supported x_i and reals b_i,

lr(sat(Σ_i v_i·A_(b_i)(x_i))) = rank(Σ_i v_i·(F x_i)_(b_i)).

The matrix need not have the unit-column condition.

Route:

- For real u put g₁(u) = lr(sat(Σ_i v_i·A_(u+b_i)(x_i))) and g₂(u) = rank(Σ_i v_i·(F x_i)_(u+b_i)), both decreasing.
- For δ real, the system s_δ = ([v | 1], (x_i)_i ⊔ (zero)_j, (−b_i)_i ⊔ (δ)_j) is Q-admissible. Its integrand in 4.3(a) is card ρ for u ≤ δ and g₁(u) after, since A_(u−δ)(zero) = o for u ≤ δ (3.2(c)). Its column filtration (EntropyProfilesAndGaussianModels 9.1) has rank card ρ for u ≤ δ and g₂(u) after, since (F zero)_(u−δ) = W. By representation both integrals are J(s_δ). So ∫_δ^∞ (g₁ − g₂) = 0 for every δ, and g₁ = g₂ almost everywhere.
- *Left continuity at 0.* lr ∘ sat is the rate, which is modular, increasing and satisfies rank–nullity (LatticeSystemsWithRealScalingAndPlaces 5.2(c), 5.4(a)); so enlarging one A_(b_i)(x_i) to A_(b_i−ε)(x_i) raises lr ∘ sat of the column span by at most lr(A_(b_i−ε)(x_i)) − lr(A_(b_i)(x_i)), and likewise for ranks in M. Hence g₁(−ε) − g₁(0) and g₂(−ε) − g₂(0) are at most Σ_i (P(‖x_i‖Z ≥ b_i − ε) − P(‖x_i‖Z ≥ b_i)), using lr(A_b(x)) = P(‖x‖Z ≥ b) = rank((F x)_b) (3.2(b), EntropyProfilesAndGaussianModelsPartII 8.1(b)). This tends to 0 as ε → 0⁺, also when some x_i = zero.
- Decreasing functions equal almost everywhere have equal left limits, so g₁(0) = g₂(0).

*Needs:* 1.2, 3.2, 4.3; EntropyProfilesAndGaussianModels 9.1, 9.2; EntropyProfilesAndGaussianModelsPartII 8.1, 9.1; LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4.

**Checks.**

- *v = (1).* lr(A_b(x)) = P(‖x‖Z ≥ b) = rank((F x)_b).
- *v = (0).* Both sides are 0.
- *A repeated column.* v = (1 1) with equal labels and levels: A_b(x) + A_b(x) = A_b(x), and both sides are P(‖x‖Z ≥ b).
- *Saturation is needed.* For f = Δ_2, whose closed realisation has the scalar condition at 2 (5.1(c), a later section, used by this Check only), and v = (2): 2·A_b(x) = scale_1(A_b(x)) has local rank rel(scale_1(A_b(x)), scale_1(o)) = rel(A_b(x), o) = 0, while rank(2·(F x)_b) = P(‖x‖Z ≥ b), M being over ℚ. Its saturation is A_b(x), pure of the same rate, with the right local rank.

(AAC26, CLM/AevalEqRange.lean, CLM/InrBoundEqStep.lean, CLM/LimConstAddLe.lean.)

### 4.5 Power invariance of local ranks

In the setting of 4.3, let f be power invariant (EntropyProfilesAndGaussianModelsPartII 11.3). For a power-invariant model, J and every Δ_ℓ, ℓ prime, are. Then for every block-copy datum c with m blocks I_0, …, I_(m−1) (EntropyProfilesAndGaussianModels 4.6), integer ρ × κ matrix v, filtrations x_ij on I_j, reals a_i and φ ≥ 0,

rel(Σ_i v_i·A_(a_i)(pow_c(x_i)), scale_φ(o^ρ)) = rel(Σ_i v_i·A_(a_i)(Σ_j x_ij), scale_φ(o^ρ)).

At φ = 1 the two sides are the local ranks of the two closed subspaces.

Route: 3.5 with c = 1, the index set of families (y_j) of filtrations on the I_j, x_y = Σ_j y_j, x′_y = pow_c(y) and the zero family at a₀. Power invariance of f, applied to the dilated families, is the hypothesis of 3.5, because pow_c and Σ_j commute with D_ξ and send the zero family to zero (4.6 there).

*Needs:* 3.5, 4.2; EntropyProfilesAndGaussianModels 4.6; EntropyProfilesAndGaussianModelsPartII 11.3, 11.4.

**Checks.**

- *The trivial datum.* All q_j = 1, g_j0 = 1 and I′_j0 = I_j give pow_c(x) = Σ_j x_j, and the identity is a tautology.
- *φ = 0.* Both sides are rel(S, o^ρ) = 0 for S ⊆ o^ρ.

(AAC26, SRI/SubmoduleSystemIdentity.lean.) The source states the case φ = 1; every φ ≥ 0 follows by the same route.

### Examples

The prime functionals Δ_ℓ of a power-invariant model, whose defect on (1 ℓ^k) with zero labels is k; J itself, for which the saturations in 4.3 are unnecessary; the cube of k² disjoint copies of a pair x, x′.

### Dependencies

4.1 uses EntropyProfilesAndGaussianModels §§8.1–8.5, EntropyProfilesAndGaussianModelsPartII §§5.1, 6.4, 9.1 and 11.4, and RealisationOfMatrixRankFunctionalsPartII §6.3. 4.2 uses 3.1, 4.1, EntropyProfilesAndGaussianModels §§4.7, 7.1, 7.3, 8.3, 8.4 and 10.2, EntropyProfilesAndGaussianModelsPartII §§8.1 and 9.1, ContinuousRankLatticesAndFiltrationsPartII §5.1, and LatticeSystemsWithRealScalingAndPlaces §§2.2 and 3.4. 4.3 uses 3.4, 3.5, 4.1, 4.2, and LatticeSystemsWithRealScalingAndPlaces §§5.2 and 5.4. 4.4 uses 1.2, 3.2, 4.3, EntropyProfilesAndGaussianModels §§9.1 and 9.2, EntropyProfilesAndGaussianModelsPartII §§8.1 and 9.1, and LatticeSystemsWithRealScalingAndPlaces §§5.2 and 5.4. 4.5 uses 3.5, 4.2, EntropyProfilesAndGaussianModels §4.6, and EntropyProfilesAndGaussianModelsPartII §§11.3 and 11.4.

## Layer 5: Local data

Throughout, 𝔐 = (J, Δ, M, F) is a normal represented model, f is J-dominated with bounded defect, and M, a mass-one system over ℚ, is read over ℤ.

### 5.1 Local data and their existence

Define local data of f as a quadruple (T, U, a, r):

- (T, U) is a closed realisation of f for Q, with asymptotic steps A_b(x);
- a is an action of 𝒢 on T with a_g(U(x)) = U(g·x) for every finitely supported x;
- r is a saturated realisation of M in T (2.1, with A = ℤ) with r((F x)_b) = A_b(x) for every finitely supported x and real b.

Prove:

- (a) Local data of f exist. For a given closed realisation (T, U), a and r are unique, and any two local data of f are isomorphic by a unique isomorphism of closed systems (RealisationOfMatrixRankFunctionalsPartII 3.1) matching U, a and r.
- (b) a_g(r(S)) = r(φ_g(S)) for every g ∈ 𝒢 and S ∈ Sub_M(ι), for every action φ of 𝒢 on M by rank-preserving morphisms with φ_g((F x)_b) = (F(g·x))_b for finitely supported x, such as the action of EntropyProfilesAndGaussianModelsPartII 8.5.
- (c) For f = Δ_ℓ, T satisfies the scalar condition at ℓ; for f = J, it satisfies the trivial scalar condition.
- (d) U(x) = n(F x) for the one-coordinate part of r (2.4, 1.3), and d(U(x), U(x′)) = d(F x, F x′) for finitely supported x, x′.

The local data of 𝔐 at a prime ℓ are the local data of Δ_ℓ; their unit lattice is written o_ℓ and their relative size rel_ℓ.

Lean: `Alphabet.IsLocalData`, with a an action by automorphisms of closed systems (RealisationOfMatrixRankFunctionalsPartII 3.1, 6.4); `Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData`, for the existence of a and r on every closed realisation (T, U) of f and their uniqueness; `Alphabet.IsLocalData.act_apply_eq_apply_action`, for (b).

Route:

- (a) (T, U) exists and is unique up to a unique isomorphism (4.1(e)). The action a exists and is unique (RealisationOfMatrixRankFunctionalsPartII 6.4), since Q is stable under 𝒢 and f satisfies move. For r apply 2.2 with the index set of pairs (x, b), U_(x,b) = (F x)_b and V_(x,b) = A_b(x):
  - (g1) is the generation of M by its steps up to closure (EntropyProfilesAndGaussianModelsPartII 9.1), over ℚ and so over ℤ by 2.2(c);
  - (g2): each A_b(x) is pure (3.2(b)), and (F zero)_0 = W, A_0(zero) = o;
  - (g3) is 4.4.
  Isomorphisms carry closed realisations, actions and saturated realisations to their images, and the uniqueness clauses force the matching.
- (b) 2.3 with Γ = 𝒢 and 𝒰 the steps, whose generated family is dense: a_g(r((F x)_b)) = a_g(A_b(x)) = A_b(g·x) (3.3(b)) = r((F(g·x))_b) = r(φ_g((F x)_b)), by the hypothesis on φ.
- (c) Δ_ℓ has the prime law at ℓ, so RealisationOfMatrixRankFunctionalsPartII 7.2(b) applies; J satisfies unit, so EntropyProfilesAndGaussianModelsPartII 6.5(c) applies.
- (d) U(x) is the least closed upper bound of the scale_(−β)(A_β(x)) = scale_(−β)(r((F x)_β)) (3.3(a)), which is n(F x). The distances: 3.1(c) and 4.2 give d(U(x), U(x′))² = 2∫_0^∞ c_J(x, x′) = d(F x, F x′)² (8.1(c) there).

*Needs:* 2.2, 2.3, 2.4, 3.1–3.3, 4.1, 4.2, 4.4; EntropyProfilesAndGaussianModelsPartII §§6.5, 8.1, 8.5 and 9.1; RealisationOfMatrixRankFunctionalsPartII §§3.1, 6.3, 6.4 and 7.2; ContinuousRankLatticesAndFiltrations §12.1.

**Checks.**

- *Scalar condition at ℓ.* For f = Δ_ℓ, ℓ·o = scale_1(o), and ℓ^k·o = scale_k(o); for f = J, q·o = o for every q ≠ 0.
- *The step at zero.* r((F zero)_b) = r(W) = o for b ≤ 0 and r(0) = 0 for b > 0, matching A_b(zero) (3.2(c)).

(AAC26, SRI/Local.lean.) The source builds local data for the prime functionals of a power-invariant model; uniqueness, (d) and the generality are this roadmap's.

### 5.2 The defect lattice of a column system

Let (T, U, a, r) be local data of f and s a Q-admissible system of shape ρ × κ, with column filtration D_b = Σ_i s.v_i·(F s.x_i)_(b − s.β_i) (EntropyProfilesAndGaussianModels 9.1). The family b ↦ r(D_b) is decreasing in 𝒫_T(ρ) with b ↦ lr(r(D_b)) − card ρ·1_(b<0) integrable; let B_s be its lattice (1.3(b)). Then:

- (a) ind B_s = J(s);
- (b) U[s] ⊆ B_s, and rel(B_s, U[s]) = J(s) − f(s);
- (c) in particular U[s] = B_s exactly when f(s) = J(s), as for f = J.

Route:

- (a) lr(r(D_b)) = rank(D_b) (R1), and ∫ (rank(D_b) − card ρ·1_(b<0)) db = icr_F(s) = J(s) (EntropyProfilesAndGaussianModels 9.2, representation).
- (b) For each i and a, s.v_i·A_a(s.x_i) = s.v_i·r((F s.x_i)_a) ⊆ r(s.v_i·(F s.x_i)_a) ⊆ r(D_(a + s.β_i)) by (R4) and monotonicity. So s.v_i·scale_(−s.β_i) carries every generator scale_(−a)(A_a(s.x_i)) of U(s.x_i) (3.3(a)) into B_s, hence U(s.x_i) too (a least closed upper bound passes through S ↦ S ∩ t⁻¹B, (C1)). Then rel(B_s, U[s]) = ind B_s − ind U[s] (LatticeSystemsWithRealScalingAndPlaces 3.2(a)).

*Needs:* 1.3, 2.1, 3.3, 5.1; EntropyProfilesAndGaussianModels 9.1, 9.2; LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1.

**Checks.**

- *A computed defect.* For f = Δ_ℓ and s with matrix (1 ℓ^k), labels zero, zero and shifts 0, k: U[s] = o + ℓ^k·scale_(−k)(o) = o by the scalar condition at ℓ, of log index 0 = Δ_ℓ(s). D_b = W for b ≤ k and 0 after, so B_s = scale_(−k)(o) = shift_k(o), of log index k = J(s), and rel(shift_k(o), o) = k (4.1, Checks).
- *Identity systems* have f(s) = J(s) by diag, so U[s] = B_s.

(AAC26, SRI/Low.lean.)

### 5.3 Two step subspaces

For local data (T, U, a, r) of f, finitely supported x, x′ and reals b, b′,

r((F x)_b + (F x′)_(b′)) = r((F x)_b) + r((F x′)_(b′)) = A_b(x) + A_(b′)(x′).

In particular A_b(x) + A_(b′)(x′) is pure. Nothing is asserted for three or more step subspaces, or in several coordinates.

Lean: `Alphabet.IsLocalData.apply_sup_step`.

Route:

- ⊇ by monotonicity. For ⊆, fix t, put ξ = e^t, y = shift_(−ξb)(F(D_ξ x)) and y′ = shift_(−ξb′)(F(D_ξ x′)). Since F(D_ξ x) = ξ·F x (EntropyProfilesAndGaussianModelsPartII 8.1(e)), y_0 = (F x)_b and y′_0 = (F x′)_(b′). By 5.1(d) and LatticeSystemsWithRealScalingAndPlaces 11.3(b), n(y) = scale_(ξb)(U(D_ξ x)), so n(y) ∩ o = V_t(x, b); likewise for y′.
- n(y) + n(y′) = U[s] for the one-row system s = ((1 1), (D_ξ x, D_ξ x′), (−ξb, −ξb′)), so ind(n(y) + n(y′)) = f(s). The levelwise join y ⊔ y′ is the column filtration of s, so m(y ⊔ y′) = J(s) (EntropyProfilesAndGaussianModels 9.2). By 4.2 and raise, f(s) = J(s).
- 2.4(c) gives r((F x)_b + (F x′)_(b′)) ⊆ V_t(x, b) + V_t(x′, b′) for every t. By 3.2(b) and rel(X + X′, trunc_φ(Y + Y′)) ≤ rel(X, trunc_φ Y) + rel(X′, trunc_φ Y′), the left side lies in trunc_φ(A_b(x) + A_(b′)(x′)) for every φ, hence in A_b(x) + A_(b′)(x′) (LatticeSystemsWithRealScalingAndPlaces 4.3(b)).

*Needs:* 2.4, 3.2, 4.2, 5.1; EntropyProfilesAndGaussianModels 9.2; EntropyProfilesAndGaussianModelsPartII 8.1; LatticeSystemsWithRealScalingAndPlaces 4.3, 11.3; ContinuousRankLatticesAndFiltrations 10.1.

**Checks.**

- *Comparable steps.* If (F x)_b ⊆ (F x′)_(b′), the statement is r of the larger step on both sides.
- *Consistency.* The statement is the hypothesis of LatticeSystemsWithRealScalingAndPlaces 11.4(b) for the filtrations F x, F x′ and the realisation r, which then gives d(n(F x), n(F x′)) = d(F x, F x′); this agrees with 5.1(d).
- *Two equal paths.* x = x′, b ≤ b′: A_b(x) + A_(b′)(x) = A_b(x), pure.

(AAC26, SRI/SubmoduleSystemIdentity.lean, SRI/InfMemTerm.lean.)

### Examples

The local data of J, in a closed system with the trivial scalar condition, where every defect lattice is U[s]; the local data of Δ_ℓ, whose defect lattice for (1 ℓ^k) with zero labels lies k above U[s].

### Dependencies

5.1 uses 2.2–2.4, 3.1–3.3, 4.1, 4.2, 4.4, EntropyProfilesAndGaussianModelsPartII §§6.5, 8.1, 8.5 and 9.1, RealisationOfMatrixRankFunctionalsPartII §§3.1, 6.3, 6.4 and 7.2, and ContinuousRankLatticesAndFiltrations §12.1. 5.2 uses 1.3, 2.1, 3.3, 5.1, EntropyProfilesAndGaussianModels §§9.1 and 9.2, and LatticeSystemsWithRealScalingAndPlaces §§3.2 and 4.1. 5.3 uses 2.4, 3.2, 4.2, 5.1, EntropyProfilesAndGaussianModels §9.2, EntropyProfilesAndGaussianModelsPartII §8.1, LatticeSystemsWithRealScalingAndPlaces §§4.3 and 11.3, and ContinuousRankLatticesAndFiltrations §10.1.

## Layer 6: The prime defect bound

### 6.1 A chain inequality for pure subspaces

Let T be a closed system over R, ρ finite, n ∈ ℕ, P_0 ⊆ P_1 ⊆ ⋯ ⊆ P_n pure in ρ coordinates, V_i closed with V_i ⊆ P_(i+1) for i < n, ϑ ≥ 0, and B closed with scale_(kϑ)(P_k) ⊆ B for k ≤ n. Put L = P_0 + Σ_(i<n) scale_((i+1)ϑ)(V_i) + scale_((n+1)ϑ)(o^ρ). Then

Σ_(i<n) rel(P_(i+1), trunc_ϑ(P_i + V_i)) ≤ rel(B, L).

Route:

- *One step.* For pure P, closed P′ ⊆ o^ρ, closed V ⊆ o^ρ and φ, ϑ ≥ 0: rel(P′, trunc_ϑ(P + V)) = rel(scale_φ(P′), P + scale_φ(V) + scale_(φ+ϑ)(o^ρ)). Indeed the modular law and P ∩ scale_φ(o^ρ) = scale_φ(P) give (P + scale_φ V + scale_(φ+ϑ) o^ρ) ∩ scale_φ(o^ρ) = scale_φ(trunc_ϑ(P + V)); scale_φ(P′) lies in scale_φ(o^ρ), and scale_φ preserves rel (LatticeSystemsWithRealScalingAndPlaces 4.4(c)).
- *Telescoping.* Put A_k = L + Σ_(i≤k) scale_(iϑ)(P_i), so A_0 = L ⊆ A_1 ⊆ ⋯ ⊆ A_n ⊆ B + L. Then rel(B, L) = rel(B + L, L) ≥ rel(A_n, L) = Σ_(k=1..n) rel(scale_(kϑ)(P_k), A_(k−1)), by axioms (iii) and (iv) of ContinuousRankLatticesAndFiltrations 10.1.
- *Each term.* A_(k−1) ⊆ P_(k−1) + scale_(kϑ)(V_(k−1)) + scale_((k+1)ϑ)(o^ρ): scale_(iϑ)(P_i) ⊆ P_(k−1) for i ≤ k − 1, scale_((i+1)ϑ)(V_i) ⊆ P_(k−1) for i ≤ k − 2, and the remaining terms lie in scale_((k+1)ϑ)(o^ρ). Since rel decreases in its second argument, the one-step identity with φ = kϑ bounds the k-th term below by rel(P_k, trunc_ϑ(P_(k−1) + V_(k−1))).

*Needs:* LatticeSystemsWithRealScalingAndPlaces 4.1, 4.4, 5.3; ContinuousRankLatticesAndFiltrations 10.1.

**Checks.**

- *n = 1* is the one-step identity: with B = P_0 + scale_ϑ(P_1) both sides equal rel(P_1, trunc_ϑ(P_0 + V_0)).
- *A computed case.* In the ℚ system in one coordinate, P_0 = P_1 = 0, P_2 = o, V_0 = V_1 = 0 and B = scale_(2ϑ)(o): the left side is rel(o, scale_ϑ(o)) = ϑ, L = scale_(3ϑ)(o), and rel(B, L) = ϑ.

(AAC26, SRI/Low.lean, in closed systems over ℤ.) The statement over a commutative ring R is this roadmap's, by the same route.

### 6.2 Shares of a shift subgradient

Let M be a mass-one system over R, v an integer ρ × κ matrix with the unit-column condition, y_i (i ∈ κ) L² filtrations of M, β ∈ ℝ^κ, D the column filtration (EntropyProfilesAndGaussianModels 9.1), and sh a shift subgradient of β′ ↦ icr(v, y, β′) at β. Let k ∈ κ, δ > 0, c real and g : ℝ → [0, ∞) decreasing, such that:

- (h1) v_k·(y_k)_(a−δ−β_k) ⊆ D_a for a ≤ c;
- (h2) rank(D_a + v_k·(y_k)_(a−δ−β_k)) − rank(D_a) ≤ g(a − δ) − g(a) for a > c.

Then sh_k ≤ g(c − δ).

Route: raise β_k by δ to β′. Then sh_k·δ ≤ icr(v, y, β′) − icr(v, y, β) = ∫ (rank D′_a − rank D_a) da, where D′ is the column filtration at β′ and D′_a ⊆ D_a + v_k·(y_k)_(a−δ−β_k). The integrand is at most 0 for a ≤ c, by (h1), and at most g(a − δ) − g(a) for a > c. Finally ∫_c^∞ (g(a − δ) − g(a)) da ≤ ∫_(c−δ)^c g ≤ δ·g(c − δ), since g is decreasing and nonnegative.

*Needs:* EntropyProfilesAndGaussianModels 8.2, 9.1, 9.2; ContinuousRankLatticesAndFiltrations 10.2; Mathlib `intervalIntegral.integral_comp_sub_right`.

**Checks.**

- *One column.* v = (1), y = const_0: icr(β′) = β′, so sh = 1. With c = β, g(a) = 1_(a≤β) and any δ > 0, (h1) holds since D_a = W for a ≤ β, (h2) holds with equality, and the bound is g(β − δ) = 1 = sh.

(AAC26, SRI/IntervalIntegralHanti.lean, for systems over a field.) The statement over a commutative ring R is this roadmap's, by the same route, which uses only the monotonicity of rank and an integral inequality. This section belongs with EntropyProfilesAndGaussianModels Layer 9; it is stated here in a section of its own.

### 6.3 The prime defect bound

Let 𝔐 = (J, Δ, M, F) be a normal represented model and, for every prime ℓ, (T_ℓ, U^ℓ, a_ℓ, r_ℓ) local data of 𝔐 at ℓ (5.1). Let ρ be finite and n ∈ ℕ; U_j = (F x_j)_(b_j), j ∈ ρ, step subspaces with x_j finitely supported; v an integer ρ × n matrix with columns v_0, …, v_(n−1); and S_0, …, S_n ∈ Sub_M(ρ) with S_0 = ∏_j U_j, S_(i+1) = S_i + v_i·W for i < n, and S_n = W^ρ. Prove:

- (a) Row allocations w of [1 | v] (EntropyProfilesAndGaussianModels 8.2) with column sum rank(U_j) on the identity column j and rank(S_(i+1)) − rank(S_i) on the column i of v exist. Their set is compact, so E([1 | v], ·) attains a maximum E_max on it.
- (b) Σ_ℓ log ℓ·Σ_(i<n) rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E_max. One allocation, a maximiser, serves every prime, and the left side is finite.
- (c) *Shape.* Each such w has w_jj = rank(U_j) and zero off-diagonal entries on the identity block, row j of the v block sums to 1 − rank(U_j), and E([1 | v], w) = Σ_j η(rank U_j) + Σ (w_ji·log abs(v_ji) + η(w_ji)) ≥ 0, the second sum over the entries with v_ji ≠ 0, with η = `Real.negMulLog`. In particular the left side of (b) is at most Σ_j log(1 + Σ_i abs(v_ji)).

The left side of (b) does not depend on the choice of local data, since isomorphisms preserve rel (5.1(a)).

Lean: `Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy`, for (a) and (b) in the form "some row allocation with the prescribed column sums bounds the left side", with ρ = {0, …, m − 1}, the sum over all primes in [0, ∞] and [1 | v] indexed by m + n columns.

Route:

- *Test systems.* For ϑ > 0 and real t, with ξ = e^t, let s_t be the system with matrix [1 | v], labels D_ξ x_j and zero, and shifts −ξ·b_j and −(i + 1)ϑ. It is Q-admissible. Its column filtration D^t contains S_k at every level a ≤ −kϑ, since (F(D_ξ x_j))_(a+ξb_j) ⊇ (F x_j)_(b_j) for a ≤ 0 and (F zero)_(a+(i+1)ϑ) = W for i < k.
- *Per prime.* Fix ℓ and apply 6.1 in T_ℓ with P_k = r_ℓ(S_k), V_i = v_i·o_ℓ ⊆ r_ℓ(v_i·W) ⊆ P_(i+1) (R4) and B = B_(s_t) ∩ o^ρ_ℓ (5.2), which contains scale_(kϑ)(P_k). The lower subspace of 6.1 is L = P_0 + Σ_i scale_((i+1)ϑ)(v_i·o_ℓ) + scale_((n+1)ϑ)(o^ρ_ℓ). Then rel(B, L) ≤ rel(B_(s_t), U^ℓ[s_t]) + rel(U^ℓ[s_t] ∩ o^ρ_ℓ, L), where the first term is J(s_t) − Δ_ℓ(s_t) (5.2(b)). By the modular law, U^ℓ[s_t] ∩ o^ρ_ℓ = ⊕_j V_t(x_j, b_j) + Σ_i scale_((i+1)ϑ)(v_i·o_ℓ), and L contains ⊕_j trunc_((n+1)ϑ)(A_(b_j)(x_j)), since P_0 = ⊕_j A_(b_j)(x_j) by (R2). By RealisationOfMatrixRankFunctionalsPartII 1.1 the second term is at most Σ_j rel(V_t(x_j, b_j), trunc_((n+1)ϑ)(A_(b_j)(x_j))), which tends to 0 as t → ∞ (3.2(b)).
- *Finitely many primes.* For a finite set 𝒫 of primes and ε > 0, (star) gives a shift subgradient sh of J at s_t and a row allocation w of ([1 | v], sh) with Σ_(ℓ∈𝒫) log ℓ·(J(s_t) − Δ_ℓ(s_t)) ≤ E([1 | v], w) + ε.
- *Shares.* By 6.2, with representation J = icr_F: on the identity column j, sh_j ≤ rank((F x_j)_(b_j − (nϑ+1)/ξ)), which tends to rank(U_j) as t → ∞ by left continuity; on the column i of v, sh_i ≤ rank(S_(i+1)) − rank(S_i), with g a step of height rank(S_(i+1)) − rank(S_i) at −(i + 1)ϑ.
- *Compactness.* Row allocations with column sums at most the targets plus ε form a compact set on which E([1 | v], ·) is continuous (Mathlib `Real.continuous_negMulLog`, `IsCompact.tendsto_subseq`). The targets sum to rank(S_n) = card ρ, since rank(∏_j U_j) = Σ_j rank(U_j) (ContinuousRankLatticesAndFiltrations 10.2), so a limit point has column sums exactly the targets; this gives (a), and Σ_(ℓ∈𝒫) log ℓ·Σ_i rel_ℓ(P^ℓ_(i+1), trunc_ϑ(P^ℓ_i + v_i·o_ℓ)) ≤ E_max (`IsCompact.exists_isMaxOn`).
- *ϑ → ∞.* rel(P, trunc_ϑ(X)) increases to rel(P, X) (LatticeSystemsWithRealScalingAndPlaces 4.3(a)); then take the supremum over 𝒫.
- (c) Row allocations vanish where [1 | v] does and have row sums 1; E is the Gibbs functional of EntropyProfilesAndGaussianModels 8.2, nonnegative since η ≥ 0 on [0, 1] (Mathlib `Real.negMulLog_nonneg`) and log abs(v_ji) ≥ 0 for nonzero integers, and bounded by its Gibbs bound.

*Needs:* 5.1, 5.2, 3.2, 6.1, 6.2; EntropyProfilesAndGaussianModels 8.2, 8.4, 9.1, 9.2; EntropyProfilesAndGaussianModelsPartII 8.1; RealisationOfMatrixRankFunctionalsPartII 1.1; LatticeSystemsWithRealScalingAndPlaces 4.3, 4.4; ContinuousRankLatticesAndFiltrations 10.2; Mathlib `Real.negMulLog`, `Real.continuous_negMulLog`, `IsCompact.tendsto_subseq`, `IsCompact.exists_isMaxOn`, `ENNReal.tsum_eq_iSup_sum`.

**Checks.**

- *One row.* ρ = {∗}, U = (F x)_b of rank u, n = 1 and v = (q) with q ≠ 0: S_1 = U + q·W = W, and the only allocation is (u, 1 − u). At ℓ, q·o_ℓ = scale_(v_ℓ(q))(o_ℓ) (5.1(c)), and the term is rel(o_ℓ, trunc_(v_ℓ(q)) r_ℓ(U)) = v_ℓ(q)·(1 − u) by 1.2(c). The left side is (1 − u)·log abs(q), and the right side η(u) + (1 − u)·log abs(q) + η(1 − u) exceeds it by the binary entropy of u. For u = 0 both sides are log abs(q).
- *Degenerate cases.* For ρ empty both sides are 0. For n = 0, S_0 = W^ρ forces every U_j = W, w is the identity and both sides are 0. A column with v_i·W ⊆ S_i has column sum 0 and contributes 0 on the left.
- *S_n = W^ρ is needed.* Without it the targets add up to rank(S_n) < card ρ, while the column sums of a row allocation add up to card ρ (EntropyProfilesAndGaussianModels 8.2), so no allocation exists.
- *A classical analogue, not an instance.* Over ℚ with ranks the dimensions, U_j = 0 and v square and nonsingular, the analogue of (b) reads log abs(det v) ≤ Σ w_ji·log abs(v_ji) + Σ η(w_ji) for some doubly stochastic w supported on v. It holds through the permanent of the matrix of absolute values (Mathlib `Matrix.permanent`) and subadditivity of entropy. For v = [[2, 1], [1, 3]]: det 5, permanent 7, w = [[6/7, 1/7], [1/7, 6/7]], Σ w·log abs(v) = (6/7)·log 6 ≈ 1.536 and Σ η(w) ≈ 0.820, total ≈ 2.356 ≥ log 7 ≈ 1.946 ≥ log 5 ≈ 1.609. For v = [[1, 1], [1, −1]] the entropy term cannot be dropped: Σ w·log abs(v) = 0 < log 2 for every w.

(AAC26, SRI/MatrixLeENNReal.lean for the statement; SRI/HpurePure.lean, SRI/Low.lean, SRI/IntervalIntegralHanti.lean, SRI/Matrix.lean for the route.) The bound by the maximum of E, which makes the choice of one allocation explicit, and the independence of the choice of local data are this roadmap's.

### Examples

One step subspace and v = (q), where the bound is sharp up to the binary entropy of its rank; v = (1 ℓ^k) at the single prime ℓ, through the defect lattice of 5.2.

### Dependencies

6.1 uses LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.4 and 5.3, and ContinuousRankLatticesAndFiltrations §10.1. 6.2 uses EntropyProfilesAndGaussianModels §§8.2, 9.1 and 9.2, and ContinuousRankLatticesAndFiltrations §10.2. 6.3 uses 3.2, 5.1, 5.2, 6.1, 6.2, EntropyProfilesAndGaussianModels §§8.2, 8.4, 9.1 and 9.2, EntropyProfilesAndGaussianModelsPartII §8.1, RealisationOfMatrixRankFunctionalsPartII §1.1, LatticeSystemsWithRealScalingAndPlaces §§4.3 and 4.4, and ContinuousRankLatticesAndFiltrations §10.2.

## Downstream consumers

- ArithmeticGaussianGeometriesPartII is planned to use the join form of the extension lemma (1.1(d)), saturated realisations and their calculus (2.1, 2.2), the asymptotic steps and their power invariance (3.2, 4.5), local data (5.1), two step subspaces (5.3) and the prime defect bound (6.3).
- ArakelovDegreesOnArithmeticGaussianGeometries is planned to use the prime defect bound (6.3).
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry is planned to use saturated realisations over the ring of integers of a number field (2.1, 2.2, with A = 𝓞_L and K = L in 2.2(c)), and two step subspaces through ArithmeticGaussianGeometriesPartII.

## Scope and ownership

This roadmap owns:

- the extension lemma for rd-nonexpanding maps between real-valued lattices, in its meet and join forms (1.1);
- the continuous rank lattice of pure subspaces of a closed system, and the lattice of a decreasing integrable family of pure subspaces in several coordinates (1.2, 1.3);
- saturated realisations of finite-mass systems in closed systems over a commutative ring: calculus, existence and uniqueness from generators, fractions, equivariance (2.1–2.3), and the sum criterion for the lattice of a filtration through a realisation (2.4);
- asymptotic steps of a closed realisation of a column functional with the column axioms and pair, the two-sided bounds and the transport of local ranks (Layer 3);
- normal represented models, functionals below J with bounded defect, and their two-column tests, integrated saturated local ranks, ranks of saturated column spans and power invariance (Layer 4);
- local data, the defect lattice and two step subspaces (Layer 5);
- the prime defect bound with its chain inequality and the shares of shift subgradients (Layer 6).

Placed here, with their natural home elsewhere: 1.1 belongs with ContinuousRankLatticesAndFiltrations Layer 1; 1.2 with LatticeSystemsWithRealScalingAndPlaces Layer 5; 1.3 and 2.4 with Layer 11 of that roadmap, whose 11.2(a) is the one-coordinate case of 1.3(b) and is used here as a Check only; 6.2 with EntropyProfilesAndGaussianModels Layer 9. Each is stated here in a section of its own and uses nothing of this roadmap but its earlier sections.

Stated elsewhere and used here, not restated:

- LatticeSystemsWithRealScalingAndPlaces: lattice and closed systems, purity, local rank, rate, saturation and scalar conditions (3.1–3.4, 4.1–4.5, 5.1–5.4), the Hadamard space X (1.4, 2.1–2.2, 3.4), actions (8.1), the finite-length system (6.1), and the lattice of a filtration (11.1–11.4).
- EntropyProfilesAndGaussianModelsPartII: representing pairs (3.1), closed realisations of a column functional and their existence (6.4), the trivial scalar condition under unit (6.5), laws of a representing map (8.1), the action of 𝒢 on M (8.5), represented and power-invariant models (9.1, 11.3, 11.4), and (normal) (5.1).
- RealisationOfMatrixRankFunctionalsPartII: additivity of rel on direct sums (1.1), morphisms of closed systems (3.1), rigidity of log indices (2.2), uniqueness of closed realisations (6.3), the action of 𝒢 on them (6.4), and the scalar condition at ℓ (7.2).
- RealisationOfMatrixRankFunctionals: column spans, normal forms and the rank formula (1.3, 2.2, 2.3, 3.1).
- EntropyProfilesAndGaussianModels: paths, copies, norms, column systems, row allocations and the axiom packages, column filtrations, box sums and the Gaussian quadrant law (Layers 4, 5, 7–10).
- ContinuousRankLatticesAndFiltrations: real-valued lattices (1.1–1.3), generated families (9.4), finite-mass systems (10.1–10.3) and rank-preserving actions (12.1); ContinuousRankLatticesAndFiltrationsPartII: the cube inequality (5.1).

Not in this roadmap:

- base change of Gaussian geometries, residue geometries, arithmetic Gaussian geometries with a local system at every prime, their existence and Frobenius rank invariance, which belong to ArithmeticGaussianGeometriesPartII;
- Arakelov degrees, heights of filtered binary forms and prime-power filtration systems, which belong to later roadmaps of the family;
- the existence of a represented Gaussian model, which is the existence chain of EntropyProfilesAndGaussianModelsPartII from a binary seed model;
- statements about tensors. Primes enter only through the scalar condition of closed systems and the prime-defect axioms.

Boundaries with neighbours:

- *The route of EntropyProfilesAndGaussianModelsPartII 7.2* uses asymptotic steps and two-sided bounds for J in its steps 3 and 5 without stating them. 3.2–3.4 and 4.3(b) with f = J state them in general; no statement is shared.
- *LatticeSystemsWithRealScalingAndPlaces 11.4(b)* takes r(y_a ⊔ y′_b) = r(y_a) + r(y′_b) as a hypothesis; 5.3 proves it for the steps of a normal represented model and its local data, and 5.1(d) records the resulting equality of distances.
- *Nearby names.* "Local data" in BelyiMaps and GeometricTopology, and "asymptotic step" in YangMillsConnectionsAndCaloricGauge, name other objects.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/UniformSpace/UniformEmbedding.lean`: `uniformly_extend_spec`, `uniformly_extend_unique`; used in 1.1.
- `Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`: `Real.negMulLog`, `Real.negMulLog_nonneg`, `Real.continuous_negMulLog`; used in 6.3.
- `Mathlib/Topology/Sequences.lean`: `IsCompact.tendsto_subseq`; `Mathlib/Topology/Order/Compact.lean`: `IsCompact.exists_isMaxOn`; used in 6.3.
- `Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean`: `ENNReal.tsum_eq_iSup_sum`; used in the Conventions and 6.3.
- `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`: `padicValInt`, `padicValInt.mul`; used in the Checks of 6.3.
- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal`; used in the Conventions and 3.2.
- `Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`: `Antitone.intervalIntegrable`, `intervalIntegral.integral_comp_sub_right`; `Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean`: `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`; `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`; used in 1.3, 4.3 and 6.2.
- `Mathlib/Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromCols`; `Mathlib/LinearAlgebra/Matrix/Defs.lean` and `Mathlib/Logic/Equiv/Fin/Basic.lean`: `Matrix.reindex`, `finSumFinEquiv`; used for [1 | v].
- `Mathlib/Data/Nat/Prime/Defs.lean`: `Nat.Primes`; used for the sum over all primes in 6.3.
- `Mathlib/Order/Hom/Basic.lean`: `OrderIso`; used for the lattice of 1.2.
- `Mathlib/LinearAlgebra/Matrix/Permanent.lean`: `Matrix.permanent`; used in a Check of 6.3 only.
- `Mathlib/Order/OrderDual.lean`: `OrderDual`; used in 1.1(d).
- `Mathlib/Algebra/Algebra/Defs.lean`: `algebraMap`; used for A-matrices acting on a system over an A-algebra (2.1).

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`: `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, uniqueness of geodesic segments in a CAT(0) metric space; used in 3.2.
- `TauCeti/Topology/MetricSpace/CATZero.lean`: `TauCeti.IsCATZeroSpace`, through LatticeSystemsWithRealScalingAndPlaces 2.2; used in 3.2 and 4.2.

No pinned Tau Ceti declaration states any target here: it has no closed systems, saturated realisations, row allocations or rank lattices of pure subspaces.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.1–1.3: real-valued lattices, rel, rd, its completeness, directed least upper bounds and the joint Lipschitz inequality; used in 1.1 and 1.3.
- 3.1, 4.3: L² filtrations and their first moments; used in 2.4.
- 9.2–9.4: column images, morphisms, generated families and their normal form; used in 2.2 and 2.3, and 9.3 in 5.1(b).
- 10.1–10.3: measured and finite-mass systems, rank–nullity, the lattices Sub_M(ι); used in Layers 2, 5 and 6.
- 12.1: rank-preserving morphisms and actions; used in 2.3 and 5.1(b).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- 5.1: the cube inequality in a CAT(0) space; used in 4.2.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- 1.2, 1.4, 2.1, 2.2, 3.4: L² points, their distance, geodesic points as least upper bounds of shifted meets, and the Hadamard space X; used in 3.1, 3.2 and 4.2.
- 1.5(a), 2.4(a), (b): meets and joins of L² points, and the L² filtrations as the L² points of the shift lattice of filtrations; used in 2.4.
- 3.1–3.3: lattice systems and the log index; used throughout.
- 4.1–4.5: closed systems, purity, local rank, rate, saturation, scalar conditions, truncation, the scaling flow and restriction of scalars; used throughout.
- 5.1–5.4: monotone families, the rate, purity and saturation; used in Layers 1–3.
- 6.1: the finite-length system; used in the Checks.
- 8.1: actions; used in 1.2, 2.3 and 3.3.
- 11.1–11.4: realisations, the lattice of a filtration, its monotonicity, translation and joins, and the comparison with filtrations; used in 1.3 (Check), 2.4, 5.1 and 5.3.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 1.3, 2.2, 2.3, 3.1: column spans, values of lattice words, normal-form data and the rank formula; used in 2.2 and 3.5.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII

- 1.1: additivity of rel on direct sums; used in 6.3.
- 2.2: rigidity of log indices of lattice words, with c > 0 and b = 0; used in 3.5.
- 3.1: morphisms and isomorphisms of closed systems; used in 5.1.
- 6.3, 6.4: uniqueness of closed realisations of a column functional, and the action of 𝒢 on them; used in 3.3, 4.1 and 5.1.
- 7.2(b): the scalar condition at ℓ for closed realisations with the prime law; used in 5.1.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 4.1–4.7: paths, finitely supported filtrations, zero, dilations, sums, transport, block copies and the mixed-alphabet copies; used in Layers 3–4.
- 5.3–5.5: common chains, d_I and the norm; used in 3.1 and 3.2.
- 7.1, 7.3: closed classes and box sums with independent steps; used in 4.2.
- 8.1–8.6: column systems, row allocations and the Gibbs bound, CA, PD with (star), GF with pair and scale, the closure conditions and the diagonal bound; used in Layers 3, 4 and 6.
- 9.1, 9.2: column filtrations and the integrated column rank; used in 4.4, 5.2, 5.3, 6.2 and 6.3.
- 10.2: Gaussian quadrant ranks and their distances; used in 4.2.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII

- 3.1: representing pairs, add and prod; used in the Conventions and 4.2.
- 5.1: (normal); used in 4.1.
- 6.4: closed realisations of a column functional and their existence; used in Layers 3–5.
- 6.5(c): the trivial scalar condition under unit; used in 5.1.
- 8.1: laws and distances of a representing map; used in 4.2, 4.4, 5.1 and 5.3.
- 8.5: the action of 𝒢 on a step-generated system; used in 5.1.
- 9.1: represented Gaussian models; used in Layers 4–6.
- 11.3, 11.4: power-invariant functionals and models; used in 4.1 and 4.5.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders FH, LSD, CG, SRI and CLM of the Conventions. Locators for statements and proof routes only.
