# Roadmap: entropy topologies and probes, part I: probes, the entropy topology, reduced abelian sheaves, directed Hausdorff excess and entropy

**Summary.** The result this roadmap serves is the statement, given named inputs, that for every abelian
variety over a number field the order of vanishing of its `L`-function at `s = 1` equals the rank of its group
of rational points and the leading coefficient is the predicted one, which
LeadingTermsOfLFunctionsOfAbelianVarieties states; it is reached through EntropyTopologiesAndProbesPartII and
the later parts of the family, which measure their sheaves by the entropy defined here. A *probe* is a
small category with nonempty hom-sets, a terminal object, chosen binary products, a two-sided ideal of *null*
arrows with monic kernels relative to it, and a *loss* on arrows, valued in `[0, ∞]`, that vanishes on
isomorphisms, is subadditive and satisfies `loss⟨f, g⟩ = loss(f) + loss(g∘ι_f)`. The cost of a condition on
arrows is the infimum of the losses of the arrows satisfying it; a sieve *covers* when it contains every null
arrow and keeps cost zero after every pullback. *Reduced sheaves* are the sheaves of abelian groups for this
topology that vanish where the identity is null. For pointed subsheaves `A`, `B` of a reduced sheaf `X`, the
*directed Hausdorff excess* `H(A, B)` is the supremum over the sections `x` of `A` of the cost of the sieve along
which `x` restricts into `B`, and the *entropy* of `X` is `H(X, 0)`.

The headline theorems are these.

- The covering sieves of a probe form a Grothendieck topology, the *entropy topology*; so do those of any small
  category with a subadditive weight and a two-sided ideal whose arrows factor through objects with null
  identity.
- The reduced sheaves of a probe form an abelian full subcategory of the abelian sheaves, closed under small
  limits and colimits, in which the monomorphisms are the maps injective on sections and the epimorphisms the
  locally surjective maps.
- For reduced sheaves `X`, `Y`, pointed subsheaves `A, B, C` of `X` and `A′, B′` of `Y`, and `φ : X → Y`:
  `H(A, B) = 0` exactly when `A ⊆ B`; `H(A, C) ≤ H(A, B) + H(B, C)`; `H(φ_*A, B′) = H(A, φ⁻¹B′)`;
  `H(A × A′, B × B′) = H(A, B) + H(A′, B′)`; `H(A, C − B) + H(B, C) ≤ H(A + B, C)`; and
  `H(X, B) + H(B, 0)` is the entropy of `X`.
- A *real dimension* `δ` (nonnegative, isomorphism-invariant, zero where the identity is null, additive on
  products, with `δX ≤ δY + δZ(f)` for the kernel `Z(f)` of `f : X → Y`) gives the loss
  `λ(f) = δY − δX + δZ(f)`, for which the cost of "`f∘a` is null" over arrows `a` into `X` is `δX − δZ(f)`.

Mathlib supplies sites, sheaves and sheafification, the abelian category of abelian sheaves, subfunctors and
their closure, nuclei, frames and regular categories; Tau Ceti supplies surjectivity and injectivity on sections
of locally surjective and locally injective maps over objects covered only by their maximal sieve.
EntropyTopologiesAndProbesPartII takes the topology, the abelian category, the excess and entropy, and
saturation, and transfers the excess to weighted ultrapowers.

Layers 1–5 below treat, in turn, probes and saturation; cost, locality, the topology and its sheaves; the
abelian category of reduced sheaves; pointed subsheaves on any site, then excess and entropy; real dimensions.

## Conventions

- **Arrows and sections.** For `f : X → Y` and `g : Y → Z` the composite is `g∘f : X → Z` (Mathlib's
  `f ≫ g`). `⟨f, g⟩ : A → X × Y` is the pairing of `f : A → X` and `g : A → Y`. For a presheaf `X`, a section
  `x ∈ X(U)` and `f : V → U`, `x|f ∈ X(V)` is the restriction, so `(x|f)|g = x|(f∘g)`.
- **The extended half-line.** `[0, ∞]` is Mathlib's `ENNReal`, with `inf ∅ = ∞`, `sup ∅ = 0` and `r + ∞ = ∞`.
- **Conditions.** A condition `p` on the arrows into `U` is a presieve on `U` (Mathlib
  `CategoryTheory.Presieve`); `p(f)` is membership, and `f*p` is `CategoryTheory.Presieve.pullback f p`, the
  condition `g ↦ p(f∘g)` on the arrows into `V` for `f : V → U`. "`p` implies `q`" means `p(f) ⟹ q(f)` for
  all `f`.
- **Universes.** The category `C` of a probe is a small category in a universe `u` (Mathlib `SmallCategory`).
  Its presheaves of sets and of abelian groups take values in `Type u` and `AddCommGrpCat.{u}`, and
  `Sh(J_P; Ab)` is Mathlib's `CategoryTheory.Sheaf` for the entropy topology `J_P` (§2.6) with values in
  `AddCommGrpCat.{u}`. Sections 4.11–4.13 are stated on any site, with sheaves of sets in any universe.
- **Names.** The objects of the category of a probe are also called probes. The manuscripts OAI26SAC1 and
  OAI26SAC2 are cited as SAC I and SAC II, and the Lean development OAI26SAClib as the formal library, its
  files named relative to its folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD. The formal library calls
  null arrows *silent*, N-trivial objects *quiet* and pointed subsheaves *parts*.
- **Numbering.** The minor number of each section is its number in the numbering the family's other parts cite
  (items 1–16): items 1–3 are §§1.1–1.3, items 4–7 are §§2.4–2.7, items 8–10 are §§3.8–3.10, items 11–15 are
  §§4.11–4.15 and item 16 is §5.16. The headline statements keep the labels (1)–(12): (1) is in §2.6, (2) in
  §2.7, (3) in §3.10, (4)–(6) in §4.14, (7)–(10) in §4.15, (11) and (12) in §5.16.
- **Statuses.** *T1* means that the route written in the section is complete from what is stated there, in
  earlier sections and in the declarations named. *Definition* marks a section, or part of one, that only
  defines. A *general statement* is a known result in its natural generality, followed by the instance used
  here. The formal library holds the definitions and proofs of §§1.1–3.10 and 4.14–5.16 in the files named at
  each statement; the general statements inside those sections (§1.1(e), the weighted categories of §1.2,
  §2.4(b), the lower-set interior of §2.5, §2.6(b) and (c), §3.8(a), §3.10(c), §4.14(6), §5.16(a)), the items
  marked *deduced here* and the comparisons are proved in this roadmap and not located in the formal library.
  Sections 4.11–4.13 are general statements deduced from the declarations named, with the formal library's
  pointed instances located separately. A statement that only a manuscript makes is introduced by "the
  manuscript states".
- **Homonyms.** The cost of a condition and the entropy of a sheaf are defined from the loss of a probe, and
  the covering sieves are those of a Grothendieck topology. The covering numbers of subsets of metric spaces
  (Mathlib `Metric.externalCoveringNumber`) and the entropy numbers of operators (Tau Ceti
  `ContinuousLinearMap.entropyNumber`, roadmap SNumbers, SN-D01) are other notions and are not used. Mathlib's
  root-level `Part` (partial values) is unrelated to pointed subsheaves, whose carrier takes another name.
- **Carriers of the formal statements.** A probe kit is a structure on a `SmallCategory` whose class of null
  arrows is a `CategoryTheory.MorphismProperty` stable under composition with all arrows on both sides
  (`CategoryTheory.MorphismProperty.Respects` against the class of all arrows), with a terminal object
  (`CategoryTheory.Limits.IsTerminal`) and chosen limiting binary fans. The cost of a condition is defined for
  any function from arrows to `[0, ∞]`. The entropy topology is the infimum, in Mathlib's complete lattice of
  Grothendieck topologies, of the topologies in which every covering sieve of §2.6 covers, so that its
  definition carries no proof obligation and headline (1) identifies its covering sieves. The reduced sheaves
  form a `CategoryTheory.ObjectProperty.FullSubcategory` of `Sh(J_P; Ab)`. The pointed subsheaves of a reduced
  sheaf are the closed subfunctors (`CategoryTheory.Subfunctor.sheafify`) of its underlying presheaf of sets
  that contain the zero sections. Headline (11) is stated as the four properties of `λ`.
- **Convention witnesses.** In the probe of finite-dimensional vector spaces (Checks of §§1.1 and 1.2), the
  pairing law at `f = g = id_k` reads `loss⟨id_k, id_k⟩ = 1 = loss(id_k) + loss(id_k∘ι_(id_k))`, the second term
  being the loss of the zero map `0 → k`, which pins the order of composition and the direction of `ι_f`. The
  distance of §2.4(b) on arrows into `k` has `d(id_k, 0) = 1` and `d(0, id_k) = ∞`, which pins its direction.

## Layer 1: Probes

This layer defines probe kits, probes and saturation, and proves the elementary facts on null arrows and
N-kernels that every later layer uses.

### 1.1 Probe kits: null arrows, N-kernels and N-trivial objects

Define a *probe kit* on a small category `C` as the following data, subject to the following axioms:

- (K1) every hom-set `Hom(X, Y)` is nonempty;
- (K2) a terminal object `1`;
- (K3) for all objects `X`, `Y` a chosen product `X × Y` with projections `pr₁`, `pr₂`, given as a limiting
  binary fan (Mathlib `CategoryTheory.Limits.BinaryFan.isLimitMk`), and the pairing `⟨f, g⟩`;
- (K4) a two-sided ideal `N` of arrows, called *null*, stable under composition with any arrow on either side
  (Mathlib `CategoryTheory.MorphismProperty.Respects`), closed under pairing (`⟨f, g⟩` is null when `f` and
  `g` are) and containing `id₁`;
- (K5) for every `f : X → Y` a monomorphism `ι_f : Z(f) → X`, the *N-kernel* of `f`, such that `f∘ι_f` is null
  and every `g : A → X` with `f∘g` null is `ι_f∘l` for a unique `l : A → Z(f)`;
- (K6) for every object `X` the identity of `Z(id_X)` is null.

An object `X` is *N-trivial* if `id_X` is null; write `qX = Z(id_X)` and `ι_X = ι_(id_X) : qX → X`. An arrow
`f` is *N-monic* if `f∘a` null implies `a` null (formal library, ProbeCore.lean, `Kit`, `Kit.quiet`;
Probe/Kit/RealDim.lean, `quiet_fiber`). The API, proved in ProbeCore.lean (`Kit.quiet_term`,
`Kit.silent_src`, `Kit.silent_tgt`, `Kit.comp_pair`, `Kit.silent_factors`, `Kit.silent_comp_ι_iff`) and
Probe/Kit/RealDim.lean:

- (a) `1` and every `qX` are N-trivial; every arrow from or to an N-trivial object is null;
  `⟨f, g⟩∘a = ⟨f∘a, g∘a⟩`; and `⟨f, g⟩` is null exactly when `f` and `g` are.
- (b) `f : X → Y` is null exactly when it factors through an N-trivial object, and then `f = ι_Y∘l` for a
  unique `l : X → qY`. Call `N` *closed* if every null arrow factors through an N-trivial object; given (K4)
  and (K5), closedness is equivalent to (K6) (deduced here).
- (c) For `f : X → Y` and `a : A → Z(f)`, `ι_f∘a` is null exactly when `a` is.
- (d) If `f` is N-monic, `Z(f)` is N-trivial. Every `ι_f` and every isomorphism is N-monic.
- (e) General statement. Let `N` be a two-sided ideal in a category with, for each object `Y`, a monomorphism
  `ι_Y : qY → Y` through which exactly the null arrows into `Y` factor. Call `i : K → X` an *N-kernel* of
  `f : X → Y` if `f∘i` is null and every `g` with `f∘g` null factors uniquely through `i`. Then `i` is an
  N-kernel of `f` exactly when, with some arrow `K → qY`, it is a pullback of `ι_Y` along `f`. If every `qY` is
  N-trivial, then for every N-kernel `i` of an arrow `f`, `i∘a` is null exactly when `a` is; if moreover `f`
  is N-monic, the source of `i` is N-trivial; every arrow from an N-trivial object to `X` factors uniquely
  through `ι_X`; and the `ι_X` are the counit of a coreflection onto the full subcategory of N-trivial objects,
  invertible exactly at them. In a category with zero morphisms, with `N` the zero morphisms, the N-kernels are
  the kernels (the limiting kernel forks, Mathlib `CategoryTheory.Limits.KernelFork`). In a probe kit `Z(f)` is
  the pullback `X ×_Y qY`, and `X` is N-trivial exactly when `ι_X` is invertible.

Route. (a) follows from (K3)–(K6). (b): for null `f`, `id_Y∘f` is null and (K5) at `id_Y` factors `f` through
`ι_Y`; the converse is (a). Closedness gives (K6): `ι_X` is null, so `ι_X = b∘a` through an N-trivial `Q`;
`b` is null, so `b = ι_X∘c`, and cancelling the monomorphism `ι_X` gives `c∘a = id`, which is null because `a`
ends at `Q`. (c): factor `ι_f∘a` through an N-trivial object by (b), lift the second factor through `ι_f` by
(K5) and cancel `ι_f`. (d): (c), and `a = e⁻¹∘(e∘a)` for an isomorphism `e`. (e): cancel the monomorphisms
`ι_Y` and `ι_X`; for the claims on N-kernels, repeat the arguments of (c) and (d) with `i` in place of `ι_f`.

*Needs:* Mathlib `CategoryTheory.Limits.IsTerminal`, `CategoryTheory.Limits.BinaryFan.isLimitMk`,
`CategoryTheory.Limits.prod.comp_lift`, `CategoryTheory.MorphismProperty.Respects`, `CategoryTheory.IsPullback`,
`CategoryTheory.Limits.KernelFork`.

**Checks.**

- *Finite-dimensional vector spaces.* On a skeleton of the category of finite-dimensional vector spaces over a
  field `k`, with `N` the zero maps and `Z(f)` the kernel of `f` (SAC I, remark after Definition 47.1,
  p. 355), (K1)–(K6) hold, the only N-trivial object is `0` and `qX = 0`. The N-monic maps are the injective
  maps: if `f(v) = 0` with `v ≠ 0`, the map `a : k → X`, `1 ↦ v`, is nonzero with `f∘a = 0`.
- *An ideal that is not closed* (non-example for (b)). In the category with objects `W`, `V`, `U` and
  non-identity arrows `g : W → V`, `h : V → U` and `h∘g`, the class `N = {h, h∘g}` is a two-sided ideal, and
  no identity is null, so the null arrow `h` factors through no N-trivial object.

Status. Definitions; T1 (in (b) the equivalence of closedness with (K6) is deduced here); (e) is a general
statement.

### 1.2 Probes, the loss and weighted categories

Define a *probe* `P` as a small category `C` with a probe kit (§1.1) and a function `loss` from the arrows of
`C` to `[0, ∞]` such that

- (L1) `loss(e) = 0` for every isomorphism `e`;
- (L2) `loss(g∘f) ≤ loss(f) + loss(g)` for `f : X → Y` and `g : Y → Z`;
- (L3) `loss⟨f, g⟩ = loss(f) + loss(g∘ι_f)` for `f : A → X` and `g : A → Y`.

The loss is data and may take the value `∞`; §5.16 constructs the losses that come from a real dimension
(formal library, ProbeCore.lean, `Probe`; SAC I, Definition 47.1, p. 355, and the product rule in the proof of
Proposition 47.4, p. 356).

General statement (weighted categories). A *weighted category* is a category with a weight `w` on arrows,
valued in `[0, ∞]`, with `w(id) = 0` and `w(g∘f) ≤ w(f) + w(g)`. Prove that composing on either side with an
isomorphism `e` such that `w(e) = w(e⁻¹) = 0` leaves weights unchanged. By (L1) and (L2) the loss makes `C` a
weighted category in which every isomorphism has weight `0`, so `loss(id) = 0` and
`loss(e∘f) = loss(f) = loss(f∘e)` for every isomorphism `e` (ProbeCore.lean, `Probe.loss_id`,
`Probe.loss_comp_iso`; the two-sided statement for weighted categories is deduced here).

Route. `w(e∘f) ≤ w(f) + 0`, and `f = e⁻¹∘(e∘f)` gives the reverse inequality; for `f∘e` use
`f = (f∘e)∘e⁻¹`. (L1) gives the hypotheses.

*Needs:* §1.1.

**Checks.**

- *The vector-space probe.* The kit of §1.1 with `loss(f) = dim coker f` satisfies (L1)–(L3) (§5.16 with
  `δ = dim`). At `f = g = id_k`, `⟨id_k, id_k⟩ : k → k²` is the diagonal, with cokernel of dimension `1`, and
  the pairing law gives `loss(id_k) + loss(0 → k) = 0 + 1`. The variant `loss⟨f, g⟩ = loss(f) + loss(g)`
  would give `0`.
- *The one-object probe.* The category with one object and one arrow, with `N` all arrows and loss `0`, is a
  probe whose only object is N-trivial.

Status. Definition; T1; the statement on weighted categories is general.

### 1.3 Saturated probes

Define a probe `P` with category `C` to be *saturated* if

- (S1) for every sequence `(X_n)`, `n ∈ ℕ`, of objects of `C` there is a sequence `(T_n)` of objects of `C`
  with `T_n ≅ T_(n+1) × X_n` for every `n`; and
- (S2) for every object `Y`, every sequence `(X_n)` of objects with arrows `f_n : X_(n+1) → X_n` and
  `g_n : X_n → Y` such that `g_n∘f_n = g_(n+1)` for all `n`, and every `B ∈ [0, ∞]` with `loss(g_n) ≤ B` for
  all `n`, there are an object `T` and arrows `p_n : T → X_n` with `f_n∘p_(n+1) = p_n` for all `n` and
  `loss(g_0∘p_0) ≤ B`

(formal library, ProbeCore.lean, `Probe.Saturated`). Neither a limit of the tower nor a countable product is
required to exist in `C`. EntropyTopologiesAndProbesPartII proves that the weighted ultrapowers of a probe
along a non-principal ultrafilter on `ℕ` are saturated, and states the results on saturated probes.

*Needs:* §1.2.

**Checks.**

- *The one-object probe is saturated:* `T_n = 1` and `p_n = id` satisfy (S1) and (S2), since `loss(id) = 0`.
- *The vector-space probe is not saturated* (non-example for (S1)): with `X_n = k` for all `n`,
  `T_n ≅ T_(n+1) × k` forces `dim T_0 = dim T_n + n` for every `n`, which no finite-dimensional `T_0` allows.

Status. Definition.

### Examples

The probe of finite-dimensional vector spaces over a field, with the zero maps as null arrows, kernels as
N-kernels and `loss(f) = dim coker f`, and the probe of finite abelian groups with `loss(f)` the logarithm of the
order of `coker f`, are the running examples; both come from real dimensions (§5.16). The one-object probe is
the degenerate case.

### Dependencies

§1.1 needs Mathlib only; §1.2 needs §1.1; §1.3 needs §1.2.

## Layer 2: Cost, local conditions, the entropy topology and its sheaves

`P` is a probe with category `C`, except in the general statements.

### 2.4 The cost of a condition

For a condition `p` on the arrows into `U`, define
`cost(p) = inf{loss(f) : f : V → U, p(f)} ∈ [0, ∞]`, so that the empty condition has cost `∞` (formal library,
Probe/Logic.lean, `cost`; SAC I, Definition 47.2, p. 355, for sieves). The API:

- (a) `cost(p) ≤ loss(f)` whenever `p(f)`; `cost(p)` is at least every common lower bound of these losses;
  `cost(p) < r` gives an `f` with `p(f)` and `loss(f) < r`; and `cost(q) ≤ cost(p)` when `p` implies `q`
  (Mathlib `iInf_le`, `le_sInf`, `sInf_le_sInf`, `sInf_lt_iff`; Probe/Logic.lean, `cost_le`, `le_cost`,
  `get_of_cost_lt`, `cost_mono`).
- (b) General statement (distance to a set in a Lawvere metric space). A *Lawvere metric* on a set `E` is a
  function `d : E × E → [0, ∞]` with `d(x, x) = 0` and `d(x, z) ≤ d(x, y) + d(y, z)`; it need not be symmetric,
  and `d(x, y) = 0` need not imply `x = y`. For `A, B ⊆ E` put `d(x, B) = inf over b ∈ B of d(x, b)` and
  `H(A, B) = sup over a ∈ A of d(a, B)`, the *directed Hausdorff excess* of `A` over `B`. Then
  `d(x, B) ≤ d(x, y) + d(y, B)`, `d(x, B) ≤ d(x, A) + H(A, B)` and `H(A, C) ≤ H(A, B) + H(B, C)`; `H`
  increases in `A` and decreases in `B`. For a symmetric extended metric, the weaker bound with
  `max(H(A, B), H(B, A))` in place of `H(A, B)` is Mathlib's `Metric.infEDist_le_infEDist_add_hausdorffEDist`.
  Instance (deduced here): on the arrows into `U`, `d(f, h) = inf{loss(g) : f∘g = h}` is a Lawvere metric by
  (L1) and (L2), with `d(id_U, h) = loss(h)`, `d(f, p) = cost(f*p)` and `cost(p) = d(id_U, p)`; hence
  `cost(p) ≤ loss(f) + cost(f*p)` for `f : V → U` (Probe/Logic.lean, `cost_le_restrict`).
- (c) If `r ∈ [0, ∞]` and `cost(f*p) ≤ r` for every `f` with `q(f)`, then `cost(p) ≤ cost(q) + r` (by (b), since
  `H(q, p) ≤ r`; Probe/Logic.lean, `cost_bind`).

Route. (b): the triangle inequality and the infimum over `b ∈ B` (Mathlib `ENNReal.iInf_add`) give the first
bound; put `y = a ∈ A`, use `d(a, B) ≤ H(A, B)` and take the infimum over `a ∈ A` for the second; the second at
`x = a ∈ A`, for the pair `B, C`, gives `d(a, C) ≤ d(a, B) + H(B, C) ≤ H(A, B) + H(B, C)`, and the supremum
over `a ∈ A` gives the third. Monotonicity is that of suprema and infima, and the empty cases follow from
`inf ∅ = ∞` and `sup ∅ = 0`. For the instance, `loss(g∘g′) ≤ loss(g) + loss(g′)`. (c): (b).

*Needs:* §1.2; Mathlib `iInf_le`, `le_sInf`, `sInf_le_sInf`, `sInf_lt_iff`, `ENNReal.iInf_add`.

**Checks.**

- *Asymmetry.* In the vector-space probe, for the zero map `0_k : k → k`, `d(id_k, 0_k) = loss(0_k) = 1`, while
  `d(0_k, id_k) = ∞` because no `g` has `0_k∘g = id_k`; a symmetric distance cannot take these values.
- *Empty and full conditions.* The empty condition has cost `∞`; the condition satisfied by every arrow into
  `U` has cost `loss(id_U) = 0`.
- *The cost of nullity.* In the vector-space probe the condition "`a` is null" on the arrows `a` into `kⁿ` has
  cost `n`, attained by the zero map `0 → kⁿ`, as (12) of §5.16 predicts for `f = id`.

Status. Definition; T1; the general part of (b) is a general statement.

### 2.5 Local conditions

Let `p`, `q` be conditions on the arrows into `U`. Say that `p` *persists* at `f : V → U` if `p(f∘g)` for every
`g : W → V`. General statement (lower-set interior): in a preorder, the elements `x` whose lower set `↓x` lies in
a set `S` form the largest lower set contained in `S`; the lower sets of the arrows into `U`, preordered by
factorisation, are the sieves, so `p` persists exactly on the largest sieve contained in `p`. Call `p` *local*
if

- (i) `p(f)` for every null arrow `f` into `U`, and
- (ii) for every `f : V → U`, the condition "`p` persists at `f∘g`" on the arrows `g` into `V` has cost `0`

(formal library, Probe/Logic.lean, `Persistent`, `Loc`). The API (Probe/Logic.lean, `Loc.pure`, `Loc.mono`,
`Loc.res`, `Loc.cost_zero`, `Loc.small`, `Loc.now_quiet`, `Loc.persistent`, `Loc.bind`, `Loc.and`;
Probe/PartProd.lean, `LocChoice`, for (i)):

- (a) if `p` holds for all arrows into `U`, `p` is local;
- (b) if `p` is local and `p` implies `q`, `q` is local;
- (c) if `p` is local and `f : V → U`, `f*p` is local;
- (d) if `p` is local, `cost(p) = 0`; so for each `r > 0` some `f` has `p(f)` and `loss(f) < r`;
- (e) if `p` is local and `U` is N-trivial, `p(id_U)`;
- (f) if `p` is local, so is "`p` persists at `f`";
- (g) if `p` is local and `f*q` is local for every `f` with `p(f)`, then `q` is local;
- (h) if `p` and `q` are local, so is "`p` and `q`";
- (i) by (a), (b) and (h) the local conditions at `U` form a filter on the set of arrows into `U`, the
  *covering filter* (Mathlib `Filter.inter_mem`). For a set `I`, the covering filters are *I-complete* if,
  for every object, each `I`-indexed family of local conditions has local conjunction. This holds in every
  probe for finite `I`, and is equivalent to closure of the covering filters under intersections of fewer than
  `κ⁺` members, where `κ` is the cardinality of `I` and `κ⁺` its successor (Mathlib
  `CardinalInterFilter.cardinal_sInter_mem`; for `2 < κ⁺` this is the hypothesis of
  `Filter.mem_ofCardinalInter`) (deduced here: the filter and the cardinal form).

Route. (a): the identity. (b): §2.4(a). (c) and (f): for (i), null arrows are stable under composition; for
(ii), §2.4(a), since `f*p` persists at `g` exactly when `p` persists at `f∘g`, and "`p` persists" persists
wherever `p` does. (d): (ii) at `id_U` and §2.4(a). (e): `id_U` is null. (g): for (i), a null arrow factors
through an N-trivial object (§1.1(b)), and the second factor satisfies `p`; for (ii), §2.4(c) with (c), (d) and
(f). (h): (g), (f), (c) and (b). (i): induction from (a) and (h) for finite `I`; the cardinal form by indexing a
family of at most `κ` members by `I`, with (a) for the empty family.

*Needs:* §§1.1, 1.2 and 2.4; Mathlib `Filter.inter_mem`, `CardinalInterFilter.cardinal_sInter_mem`,
`Filter.mem_ofCardinalInter`.

**Checks.**

- *Cost zero does not make a condition local* (non-example). In the vector-space probe, the condition "`f` is
  surjective" on the arrows into `k` has cost `0` (the identity) but fails (i): the null arrow `0 → k` is not
  surjective.
- *Local conditions on an N-trivial object.* Every arrow into the object `0` of the vector-space probe is
  null, so by (i) a local condition at `0` holds for every arrow into `0`; conversely such a condition is local
  by (a).

Status. Definitions; T1; the lower-set interior is a general statement.

### 2.6 The entropy topology

(a) Call a sieve `S` on `U` *covering* if `S` contains every null arrow into `U` and `cost(f*S) = 0` for every
`f : V → U`; equivalently, membership in `S` is a local condition, since a sieve persists exactly at its members
(formal library, Probe/Topology.lean, `top`, `mem_top`; SAC I, Definition 47.2, p. 355). Define the *entropy
topology* `J_P` as the infimum, in Mathlib's complete lattice of Grothendieck topologies on `C`, of the
topologies in which every covering sieve covers (Stacks, Lemma 7.47.9, Tag 00Z7, p. 106).

- (1) The `J_P`-covering sieves are exactly the covering sieves; so the covering sieves form a Grothendieck
  topology on `C` (SAC I, Proposition 47.4, p. 355).

(b) (Deduced here.) A condition `p` on the arrows into `U` is local exactly when it contains a covering sieve;
if `p` is local, the arrows at which `p` persists form the largest sieve contained in `p` (§2.5), and that sieve
covers. If `id_U` is null, only the maximal sieve covers `U`. General statement: in a preorder, let `𝒥` be a
family of lower sets containing every lower set that contains a member of `𝒥`, and `ℱ` the family of subsets
containing a member of `𝒥`; then `ℱ` is closed under `I`-indexed intersections exactly when `𝒥` is. Applied to
the arrows into `U` under factorisation, with `𝒥` the covering sieves and `ℱ` the local conditions: the covering
filters of `P` are I-complete exactly when every `I`-indexed intersection of covering sieves on each object
covers.

(c) General statement (the topology of a weighted category with a closed ideal). Let `C` be a small category
with a weight `w` (§1.2) and a two-sided ideal `N` that is closed: every arrow of `N` factors through an object
whose identity lies in `N`. Define the cost of a condition, persistence, local conditions and covering sieves
from `w` and `N` by the formulas of §2.4, §2.5 and (a). Then the covering sieves form a Grothendieck topology,
and a condition is local exactly when it contains a covering sieve. Headline (1) and the first statement of (b)
are the case of a probe: its loss is a weight by §1.2, and its ideal of null arrows is closed by §1.1(b).

Route. (1): the covering sieves contain the maximal sieves by §2.5(a), are stable under pullback by §2.5(c),
and have the local character by §2.5(g); so they form a Grothendieck topology, which belongs to the family
whose infimum is `J_P` and is contained in each member of it (Mathlib
`CategoryTheory.GrothendieckTopology.mem_sInf`). (b): §2.5(b), (f) and (e); for the general statement,
intersections of lower sets are lower sets, a lower set in `ℱ` lies in `𝒥`, and the intersection of sets
`F_i ∈ ℱ` contains the intersection of chosen members `j_i ⊆ F_i` of `𝒥`. (c): the routes of §2.4(a)–(c),
§2.5(a)–(h) and (1) use of the probe only `w(id) = 0`, subadditivity, that `N` is a two-sided ideal and, in
§2.5(g), that `N` is closed; they apply word for word. Products, N-kernels, (K1) and (L3) are not used.

*Needs:* §§1.1, 1.2, 2.4 and 2.5; Mathlib `CategoryTheory.GrothendieckTopology`,
`CategoryTheory.GrothendieckTopology.mem_sInf`.

**Checks.**

- *The vector-space probe carries the chaotic topology.* A covering sieve on `U` has cost `0`, and losses are
  integers, so it contains an arrow of loss `0`, a surjection; a section of it puts `id_U` in the sieve. Only
  the maximal sieves cover (SAC I, remark after Definition 47.3, p. 355), and every presheaf is a sheaf. The
  sieve of all zero maps into `U ≠ 0` contains every null arrow but has cost `dim U`; a definition asking only
  for the null arrows would make it cover.
- *Finite abelian groups.* In the probe of finite abelian groups (§5.16), `loss(f)` is the logarithm of the
  order of `coker f`, and the covering sieves are the sieves that contain a surjection (the pullback of a
  surjection along any arrow is a surjection). The sieve generated by the surjection `ℤ/4 → ℤ/2` covers `ℤ/2`
  without containing its identity: every map `ℤ/2 → ℤ/4` lands in `2ℤ/4ℤ`, which maps to `0`.
- *Closedness is needed in (c)* (non-example). Take objects `W`, `V`, `U` with non-identity arrows `g : W → V`,
  `h : V → U` and `h∘g`, all of weight `0`, and `N = {h, h∘g}`, a two-sided ideal that is not closed. The sieve
  generated by `h` covers `U`. For the sieve `R` generated by `h∘g`, `h*R` is generated by `g` and covers `V`
  (no null arrow ends at `V`, and `g` has weight `0`), and `(h∘g)*R` is maximal; yet `R` omits the null arrow
  `h`, so it does not cover, and transitivity fails.

Status. Definition; T1; the lower-set statement in (b) and the statement (c) are general statements.

### 2.7 Sheaves and reduced sheaves of abelian groups

Presheaves of sets and of abelian groups take values in the universe of `C`; `Sh(J_P; Ab)` is the category of
sheaves of abelian groups for `J_P` (Mathlib `CategoryTheory.Sheaf`).

- (2) A presheaf of sets `X` is a `J_P`-sheaf (Mathlib `CategoryTheory.Presieve.IsSheaf`) exactly when
  - (sep) `x = y` in `X(U)` whenever "`x|f = y|f`" is a local condition in `f`, and
  - (glue) for every family of predicates `p_f` on `X(V)`, indexed by the arrows `f : V → U`, that is stable
    (`p_f(x)` implies `p_(f∘g)(x|g)`), has at most one solution for each `f` (`p_f(x)` and `p_f(y)` imply
    `x = y`), and is locally solvable ("some `x` has `p_f(x)`" is local in `f`), there is `x ∈ X(U)` with
    `x|f = y` whenever `p_f(y)`.

  A presheaf of abelian groups is a `J_P`-sheaf exactly when its underlying presheaf of sets satisfies (sep)
  and (glue) (formal library, Probe/Sheaf.lean, `Pre.IsSheaf`; Probe/Topology.lean, `Pre.isSheaf_iff`,
  `PreAb.isSheaf_iff`).
- (b) A presheaf of abelian groups `X` is *reduced* if `X(U) = 0` for every N-trivial `U`; then `x|f = 0` for
  every null `f`. The *reduced sheaves* form the full subcategory of `Sh(J_P; Ab)` on the reduced objects, and
  `ev_U` is evaluation at `U`. The reduced presheaves of abelian groups satisfying (sep) and (glue), with
  additive natural maps, form a category, which embeds fully faithfully in `Sh(J_P; Ab)` with essential image
  the reduced sheaves (the essential image is deduced here) (Probe/Sheaf.lean, `PreAb.Reduced`,
  `Reduced.res_silent`, `RAb`; Probe/Topology.lean, `toSheaf`, `toSheafFullyFaithful`, `RAb.eval`;
  Probe/Limits.lean, `RAb.ofSheaf`; SAC I, Definition 47.3, p. 355).

Route. (2): the `J_P`-covering sieves are the sieves with local membership (§2.5(b), §2.6(b)). From (sep) and
(glue) to the sheaf condition: for a matching family `(x_f)` on a covering sieve `S`, apply (glue) to
`p_f(y)`: "`f ∈ S` and `y = x_f`"; uniqueness comes from (sep). From the sheaf condition to (sep): the local
condition "`x|f = y|f`" contains a covering sieve. To (glue): the arrows `f` for which `p_f` has a solution
form a sieve by stability, which covers by locality; amalgamate the unique solutions, which match by uniqueness
and stability. The passage uses Mathlib `CategoryTheory.isSheaf_iff_isSheaf_of_type` and, for abelian groups,
`CategoryTheory.Presheaf.isSheaf_iff_isSheaf_forget`. (b): a null `f` factors through an N-trivial object
(§1.1(b)). By (2) the category embeds in `Sh(J_P; Ab)` with the same morphisms; reducedness is invariant under
isomorphism, and a reduced object of `Sh(J_P; Ab)` satisfies (sep) and (glue) by (2), so it lies in the image.

*Needs:* §§1.1, 2.5 and 2.6; Mathlib `CategoryTheory.Presheaf.IsSheaf`, `CategoryTheory.Sheaf`,
`CategoryTheory.isSheaf_iff_isSheaf_of_type`, `CategoryTheory.Presheaf.isSheaf_iff_isSheaf_forget`,
`CategoryTheory.Presieve.IsSheaf`, `CategoryTheory.Presieve.IsSheafFor`,
`CategoryTheory.Presieve.isSeparatedFor_and_exists_isAmalgamation_iff_isSheafFor`,
`CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.ObjectProperty.ι`,
`CategoryTheory.ObjectProperty.fullyFaithfulι`.

**Checks.**

- *A reduced sheaf on a non-chaotic site.* In the probe of finite abelian groups (§2.6 Check), the presheaf
  `Hom(−, ℤ/2)` is a reduced sheaf: it vanishes at `0`, and a matching family on a sieve containing a
  surjection `g : V → U` descends along `g`, which is the coequaliser of its kernel pair.
- *Reducedness is a condition.* On the vector-space probe the constant presheaf `ℤ` is a sheaf (the topology is
  chaotic) but is not reduced, its value at `0` being `ℤ`. On the one-object probe every presheaf is a sheaf
  and the only reduced sheaf is `0`.

Status. Definitions; T1.

### Examples

In the vector-space probe the entropy topology is chaotic, so the reduced sheaves are the presheaves of abelian
groups vanishing at `0`, for instance `Hom(−, kᵐ)`. In the probe of finite abelian groups the covering sieves
are those containing a surjection, and `Hom(−, ℤ/2)` is a reduced sheaf that is not sectionwise a quotient of
`Hom(−, ℤ/4)` (Check of §3.10).

### Dependencies

§2.4 needs §1.2; §2.5 needs §§1.1, 1.2 and 2.4; §2.6 needs §§1.1, 1.2, 2.4 and 2.5; §2.7 needs §§1.1, 2.5 and
2.6.

## Layer 3: The abelian category of reduced sheaves

This layer proves that the reduced sheaves form an abelian full subcategory of `Sh(J_P; Ab)`, closed under
limits and colimits, with sheafification and quotients that keep reducedness.

### 3.8 Sheafification and quotient sheaves

(a) Local surjectivity and local injectivity for `J_P` are Mathlib's `CategoryTheory.Presheaf.IsLocallySurjective`
and `CategoryTheory.Presheaf.IsLocallyInjective`; a map is *locally bijective* if it is both. General statement:
for a left exact reflection `a ⊣ i` and an arrow `π : X → Y` with a kernel pair such that `aπ` is an effective
epimorphism, composition with `π` identifies the maps `Y → iZ` with the maps `X → iZ` that equalise the kernel
pair of `π` (Mathlib `CategoryTheory.EffectiveEpiStruct.isColimitCoforkOfIsPullback`). Instance, on any small
site (deduced here for an arbitrary small site) and so for `J_P`: for a sheaf `Z` and a locally surjective `π`, the maps `Y → Z` correspond to the maps
`g : X → Z` that are constant on the fibres of `π` (`π x = π x′` implies `g x = g x′` for sections over a
common object); for a locally bijective `π`, to all maps `g` (Mathlib
`CategoryTheory.GrothendieckTopology.W_iff_isLocallyBijective`). Every presheaf `X` of sets or of abelian
groups has a *sheafification* `η : X → aX`, a locally bijective map to a sheaf (Mathlib `CategoryTheory.toSheafify`
with its instances of local injectivity and local surjectivity; Stacks, Section 7.49, Tag 00ZG, and
Theorem 7.49.3, Tag 00ZJ, pp. 110–111).

(b) Over an N-trivial object a locally surjective (locally injective) map of presheaves is surjective
(injective) on sections (§2.6(b); Tau Ceti `CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective`,
`CategoryTheory.Presheaf.injective_app_of_isLocallyInjective`), so a locally surjective map from a reduced
presheaf has a reduced target. For reduced presheaves of abelian groups `X`, `X′`: `aX` is a reduced sheaf;
every map from `X` to a reduced sheaf factors uniquely through `η`; and every `f : X → X′` has a unique `af`
with `af∘η = η∘f` (formal library, Probe/Sheafify.lean, `LocSurj.surjective_quiet`, `LocInj.injective_quiet`,
`LocSurj.reduced`, `assoc`, `assocDesc`, `assocMap`; SAC I, Proposition 47.4, p. 355).

(c) Let `X` be a presheaf of abelian groups and `k ⊆ X` a subgroup presheaf with `k(U) = X(U)` for every
N-trivial `U`. The sectionwise quotient `X/k` (Mathlib `QuotientAddGroup.map` on restrictions) is reduced.
Deduced here: `a(X/k)` represents the maps from `X` to sheaves of abelian groups, reduced or not, that vanish on
`k` (Mathlib `CategoryTheory.sheafificationAdjunction`), and when `k` and `X` are sheaves it is the cokernel of
`k → X` in sheaves (Mathlib `CategoryTheory.Sheaf.isColimitSheafifyCocone`). Call `π : X → Y`, with `Y` a reduced
sheaf, a *quotient of `X` by `k`* if `π` vanishes on `k` and the induced map `X/k → Y` is locally bijective
(Tau Ceti `CategoryTheory.isIso_homMk_sheafifyLift`); equivalently (deduced here), `π` vanishes on `k`, `π` is
locally surjective, and `π x = 0` implies that "`x|a ∈ k`" is local in `a`. The composite `η∘q` of the quotient
map `q : X → X/k` with sheafification is a quotient of `X` by `k`. Every map from `X` to a reduced sheaf that
vanishes on `k` factors uniquely through a quotient `π`; deduced here: a quotient of `X` by `k` is unique up to
unique isomorphism under `X` (formal library, Probe/PreAb/Kernel.lean, `Kernel`, `Kernel.reduced`,
`IsProjection`, `exists_projection`, `desc`, `ext`).

Route. (a): a left exact `a` keeps the kernel pair of `π`, whose coequaliser is then `aπ`; transpose along
`a ⊣ i`. For the instance, a map `g` constant on the fibres of `π` defines a map on the image presheaf of `π`,
which extends uniquely to `Y` by gluing (Mathlib
`CategoryTheory.Presheaf.isLocallySurjective_iff_range_sheafify_eq_top`, `CategoryTheory.Subfunctor.sheafifyLift`,
`CategoryTheory.Subfunctor.to_sheafifyLift`, `CategoryTheory.Subfunctor.to_sheafify_lift_unique`); the extension
of an additive `g` is additive because `Z` is separated; for locally bijective `π` every `g` is constant on the
fibres, by local injectivity and separatedness. (b): §2.5(e) and (a). (c): since `q` is surjective on
sections, `X/k → Y` is locally surjective exactly when `π` is, and, applied to differences, locally injective
exactly when `π x = 0` implies `x|a ∈ k` locally; `X/k` is reduced because `k(U) = X(U)` on N-trivial `U`;
then (b). The map `η∘q` is locally surjective and vanishes on `k`, and `η(q x) = 0` implies `x|a ∈ k` locally
because `η` is locally injective; a map vanishing on `k` is constant on the fibres of `π` by separatedness;
then (a), with uniqueness from local surjectivity.

*Needs:* §§2.5, 2.6 and 2.7; Mathlib `CategoryTheory.Presheaf.IsLocallySurjective`,
`CategoryTheory.Presheaf.IsLocallyInjective`, `CategoryTheory.EffectiveEpiStruct.isColimitCoforkOfIsPullback`,
`CategoryTheory.GrothendieckTopology.W_iff_isLocallyBijective`, `CategoryTheory.presheafToSheaf`,
`CategoryTheory.toSheafify`, `CategoryTheory.sheafificationAdjunction`, `CategoryTheory.Sheaf.isColimitSheafifyCocone`,
`CategoryTheory.Presheaf.isLocallySurjective_iff_range_sheafify_eq_top`, `CategoryTheory.Subfunctor.sheafifyLift`,
`CategoryTheory.Subfunctor.to_sheafifyLift`, `CategoryTheory.Subfunctor.to_sheafify_lift_unique`,
`QuotientAddGroup.map`, and, for sets and abelian groups on a small site, the classes
`CategoryTheory.HasSheafify`, `CategoryTheory.GrothendieckTopology.HasSheafCompose`,
`CategoryTheory.GrothendieckTopology.PreservesSheafification` and
`CategoryTheory.GrothendieckTopology.WEqualsLocallyBijective`; Tau Ceti
`CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective`,
`CategoryTheory.Presheaf.injective_app_of_isLocallyInjective`, `CategoryTheory.isIso_homMk_sheafifyLift`.

**Checks.**

- *The quotient sheaf is not the sectionwise quotient.* In the probe of finite abelian groups, let
  `X = Hom(−, ℤ/4)` and `k ⊆ X` the maps landing in `2ℤ/4ℤ` (so `k(0) = X(0) = 0`). Reduction modulo `2`,
  `π : X → Hom(−, ℤ/2)`, vanishes on `k`, is locally surjective (a map `U → ℤ/2` lifts after the surjection
  `U ×_(ℤ/2) ℤ/4 → U`) and has kernel `k`, so it is a quotient of `X` by `k`. Over `ℤ/2` the sectionwise
  quotient `(X/k)(ℤ/2)` is `0`, since every map `ℤ/2 → ℤ/4` lands in `2ℤ/4ℤ`, while the quotient sheaf has
  value `Hom(ℤ/2, ℤ/2) = ℤ/2`.
- *The chaotic case.* In the vector-space probe only maximal sieves cover, `η` is an isomorphism and the
  quotient of `X` by `k` is the sectionwise quotient `X/k`.

Status. Definitions; T1; the general part of (a) is a general statement.

### 3.9 Limits, colimits, products and the additive structure

- (a) The reduced sheaves have the limits and colimits of all diagrams indexed by categories small relative to
  the universe of `C`; the inclusion into `Sh(J_P; Ab)` preserves them, and every `ev_U` preserves limits
  (formal library, Probe/Limits.lean).
- (b) Binary products `X × Y`, and products `∏ X_i` over an index type `I` whose universe is at most that of
  `C` (`I` in a universe `v` and `C` in `max u v`), are formed sectionwise: `(X × Y)(U) = X(U) × Y(U)` and
  `(∏ X_i)(U) = ∏ X_i(U)`. Restrictions, the projections `pr₁`, `pr₂`, `pr_i`, the pairings `⟨φ, ψ⟩`, `⟨φ_i⟩`
  and the maps `φ × ψ`, `∏ φ_i` are componentwise (Probe/Product.lean, `RAb.prod`, `RAb.fst`, `RAb.snd`,
  `RAb.pair`, `IsSheaf.pi`, `Reduced.pi`).
- (c) The reduced sheaves form a preadditive category, morphisms adding sectionwise as in `Sh(J_P; Ab)`
  (Mathlib `CategoryTheory.Sheaf.Hom.add_app`); the inclusion into `Sh(J_P; Ab)` and every `ev_U` are additive
  (Probe/Preadditive.lean; Probe/Abelian.lean).

Route. (a): Mathlib `CategoryTheory.Sheaf.createsLimits` and `CategoryTheory.Sheaf.isColimitSheafifyCocone`; at
an N-trivial `U` the presheaf limits and colimits are formed from zero groups and vanish, and §3.8(b) keeps the
colimit reduced after sheafification; full faithfulness gives preservation; limits of sheaves are formed in
presheaves (Stacks, Lemma 7.10.1, Tag 00W2, p. 16), so `ev_U` preserves them. (b): the case of discrete
diagrams: products of sheaves of abelian groups are formed in presheaves, hence sectionwise; a product of zero
groups is zero, so a product of reduced sheaves is reduced and, by full faithfulness, it is their product among
reduced sheaves, a morphism into it being the pairing of its projections. (c): sectionwise, finite sums
included.

*Needs:* §§2.7 and 3.8; Mathlib `CategoryTheory.Sheaf.createsLimits`, `CategoryTheory.Sheaf.isColimitSheafifyCocone`,
`CategoryTheory.Sheaf.Hom.add_app`.

**Checks.**

- *The empty product.* The product over `I = ∅` has the one-element group as value at every object, so it is
  the zero object of the reduced sheaves, and the terminal object is also initial.

Status. T1.

### 3.10 The abelian category of reduced sheaves

- (3) The reduced sheaves form an abelian category; hence they have finite biproducts (Mathlib
  `CategoryTheory.Abelian.hasFiniteBiproducts`) (formal library, Probe/Abelian.lean,
  `coimageImageComparison_iso` and the abelian instance; SAC I, Proposition 47.4, p. 356).
- (b) Let `φ : X → Y` be a morphism of reduced sheaves. It is a monomorphism exactly when it is injective on each
  `X(U)`; it is an epimorphism exactly when it is locally surjective (§3.8(a)), in particular when it is
  surjective on each `X(U)`; and it is an isomorphism exactly when it is bijective on each `X(U)`
  (Probe/Abelian.lean, `mono_iff`, `epi_iff`, `isIso_iff`; Stacks, Lemma 7.11.2, Tag 00WN, p. 21, for
  sheaves of sets).
- (c) General statement (sheaves vanishing where only the maximal sieve covers). Let `(C, J)` be a small site
  and `Q` a set of objects each covered only by its maximal sieve. The sheaves of abelian groups that vanish at
  every object of `Q` form a full subcategory of `Sh(J; Ab)` that contains `0` and is closed under kernels,
  cokernels, finite products and all small limits and colimits; it is abelian, and in it a morphism is a
  monomorphism exactly when it is injective on sections and an epimorphism exactly when it is locally
  surjective. Headline (3) and (b) are the case `J = J_P` with `Q` the N-trivial objects (§2.6(b)).

Route. (3): `Sh(J_P; Ab)` is abelian (Mathlib `CategoryTheory.sheafIsAbelian`); the reduced sheaves contain `0`
and are closed under kernels, cokernels and finite products (§3.9(a)); Mathlib's instance making such a full
subcategory of an abelian category abelian (Mathlib/CategoryTheory/Abelian/Subcategory.lean, under
`CategoryTheory.ObjectProperty.ContainsZero`, `CategoryTheory.ObjectProperty.IsClosedUnderKernels`,
`CategoryTheory.ObjectProperty.IsClosedUnderCokernels` and
`CategoryTheory.ObjectProperty.IsClosedUnderFiniteProducts`) applies. (b): a monomorphism is injective on
sections because the inclusion preserves kernels (§3.9(a)) and kernels of sheaves are formed sectionwise
(Mathlib `CategoryTheory.Sheaf.createsLimits`), so `ev_U` preserves monomorphisms (Mathlib
`AddCommGrpCat.mono_iff_injective`); conversely sectionwise injectivity gives left cancellation. An epimorphism
is locally surjective because the inclusion preserves cokernels (§3.9(a)), hence epimorphisms, and Mathlib
`CategoryTheory.Sheaf.isLocallySurjective_iff_epi'` applies under the hypotheses of §3.8; conversely
`ψ∘φ = ψ′∘φ` gives `ψ = ψ′` by §3.8(a). An isomorphism has a sectionwise inverse; a sectionwise bijection is a
monomorphism and an epimorphism, hence an isomorphism by (3). (c): the routes of §3.8(b), §3.9(a), (3) and
(b) use of N-triviality only that the maximal sieve alone covers the object (§2.6(b)); they apply to `Q` word
for word.

*Needs:* §§2.6, 2.7, 3.8 and 3.9; Mathlib `CategoryTheory.sheafIsAbelian`,
`CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.ObjectProperty.ContainsZero`,
`CategoryTheory.ObjectProperty.IsClosedUnderKernels`, `CategoryTheory.ObjectProperty.IsClosedUnderCokernels`,
`CategoryTheory.ObjectProperty.IsClosedUnderFiniteProducts`, `CategoryTheory.Abelian.hasFiniteBiproducts`,
`CategoryTheory.Sheaf.createsLimits`, `AddCommGrpCat.mono_iff_injective`,
`CategoryTheory.Sheaf.isLocallySurjective_iff_epi'`; Tau Ceti
`CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective`,
`CategoryTheory.Presheaf.injective_app_of_isLocallyInjective`.

**Checks.**

- *An epimorphism that is not surjective on sections.* In the probe of finite abelian groups, reduction modulo
  `2`, `Hom(−, ℤ/4) → Hom(−, ℤ/2)`, is locally surjective (Check of §3.8), hence an epimorphism of reduced
  sheaves, but over `ℤ/2` its image misses the identity of `ℤ/2`. A criterion "epimorphism exactly when
  surjective on sections" fails here. Its kernel, the maps landing in `2ℤ/4ℤ`, is a subsheaf isomorphic to
  `Hom(−, ℤ/2)`, giving a short exact sequence `0 → Hom(−, ℤ/2) → Hom(−, ℤ/4) → Hom(−, ℤ/2) → 0` of reduced
  sheaves.

Status. T1; (c) is a general statement.

### Examples

The short exact sequence of the Check of §3.10 lives in the probe of finite abelian groups; in the
vector-space probe, with the chaotic topology, the reduced sheaves are the presheaves of abelian groups
vanishing at `0`, and every epimorphism is surjective on sections.

### Dependencies

§3.8 needs §§2.5, 2.6 and 2.7; §3.9 needs §§2.7 and 3.8; §3.10 needs §§2.6, 2.7, 3.8 and 3.9.

## Layer 4: Pointed subsheaves, directed Hausdorff excess and entropy

Sections 4.11–4.13 are general statements on an arbitrary site; their instances on `J_P` close each section.
Sections 4.14 and 4.15 define the excess and entropy of reduced sheaves and prove headlines (4)–(10).

### 4.11 Subsheaves of a sheaf of sets on any site

Let `(C, J)` be a site. On the subfunctors of a presheaf of sets `F` (Mathlib `CategoryTheory.Subfunctor`), let
`cl` be Mathlib's `CategoryTheory.Subfunctor.sheafify`: a section `x` lies in `cl G` exactly when the sieve
`S(x, G)` of the arrows `f` with `x|f ∈ G` covers (Mathlib `CategoryTheory.Subfunctor.sieveOfSection`; Tau Ceti
`CategoryTheory.Subfunctor.mem_sheafify_iff`). For a sheaf `F`, a *subsheaf* is a subfunctor `G` with
`cl G = G`, equivalently a subfunctor that is a sheaf (Mathlib `CategoryTheory.Subfunctor.eq_sheafify_iff`).

- (a) The subfunctors of a presheaf form a frame (Mathlib's complete lattice with the distributive law
  `CategoryTheory.Subfunctor.iSup_min`, through `Order.Frame.ofMinimalAxioms`), and `cl` is a nucleus on it
  (Mathlib `Nucleus`). So the subsheaves of a sheaf form a frame, with meets sectionwise and joins the closures
  of sectionwise unions (Mathlib's frame on the fixed points of a nucleus, Mathlib/Order/Nucleus.lean).
- (b) For every map of presheaves `φ : F → F′` and subfunctor `B` of `F′`, `φ⁻¹(cl B) = cl(φ⁻¹B)` (for sieves,
  Mathlib `CategoryTheory.GrothendieckTopology.pullback_close`). For a map of sheaves `φ`, inverse image of
  subsheaves preserves all meets and joins; its left adjoint `φ_*` sends a subsheaf `A` of `F` to the closure of
  the presheaf image of `A` (Mathlib `CategoryTheory.Subfunctor.image`), which is the image sheaf (Mathlib
  `CategoryTheory.Sheaf.image`) of `φ` restricted to `A`, as a subsheaf of `F′`: for subsheaves `B` of `F′`,
  `φ_*A ≤ B` exactly when `A ≤ φ⁻¹B`, and `φ_*(A ⊓ φ⁻¹B) = φ_*A ⊓ B`.
- (c) In the category of sheaves of sets, sending a subsheaf to its inclusion is an order isomorphism onto the
  subobjects of `F` (for presheaves, Mathlib `CategoryTheory.Subfunctor.orderIsoSubobject`). The category of
  sheaves of sets is regular (Mathlib `CategoryTheory.Regular`), its regular epimorphisms are the locally
  surjective maps, and each map `φ` of sheaves is `CategoryTheory.Sheaf.toImage φ`, locally surjective and a
  coequaliser of the kernel pair of `φ`, followed by the monomorphism `CategoryTheory.Sheaf.imageι φ` (Stacks,
  Lemmas 7.11.2 and 7.11.3, Tags 00WN and 086K, p. 21). The order isomorphism carries `φ⁻¹` and `φ_*` to
  `CategoryTheory.Subobject.pullback` and `CategoryTheory.Subobject.exists`, so that (b) becomes
  `CategoryTheory.Subobject.existsPullbackAdj` and `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf`.

Route. (a): `f*S(x, G) = S(x|f, G)` and the local character of `J` give idempotence; `S(x, G ⊓ G′)` is
`S(x, G) ⊓ S(x, G′)`, and Mathlib `CategoryTheory.GrothendieckTopology.intersection_covering_iff` gives
preservation of meets; the fixed points of a nucleus on a frame form a frame. (b): `S(x, φ⁻¹B) = S(φx, B)`;
meets of subsheaves are sectionwise, so `φ⁻¹` preserves them, and it preserves joins because
`φ⁻¹(cl ⋃B_i) = cl(φ⁻¹⋃B_i) = cl(⋃φ⁻¹B_i)`; the adjunction follows from the universal properties of closure
and image; the inequality `≥` in the last identity uses local lifts in `A ⊓ φ⁻¹B`. (c): limits of sheaves are
sectionwise, so monomorphisms are injective on sections and their ranges are subsheaves; local lifts glue, so a
locally surjective map coequalises its kernel pair; the image factor is locally surjective; for a coequaliser
`φ` the monomorphism factor is a split epimorphism, hence an isomorphism; local lifts pull back, so regular
epimorphisms are stable under pullback; and `A → φ_*A → F′` is a regular epimorphism followed by a
monomorphism.

*Needs:* Mathlib `CategoryTheory.Subfunctor`, `CategoryTheory.Subfunctor.sieveOfSection`,
`CategoryTheory.Subfunctor.sheafify`, `CategoryTheory.Subfunctor.le_sheafify`,
`CategoryTheory.Subfunctor.sheafify_sheafify`, `CategoryTheory.Subfunctor.eq_sheafify_iff`,
`CategoryTheory.Subfunctor.sheafify_le`, `CategoryTheory.Subfunctor.sheafifyLift`,
`CategoryTheory.Subfunctor.to_sheafify_lift_unique`, `CategoryTheory.Subfunctor.iSup_min`,
`CategoryTheory.Subfunctor.image`, `CategoryTheory.Subfunctor.preimage`, `CategoryTheory.Subfunctor.image_le_iff`,
`CategoryTheory.Subfunctor.orderIsoSubobject`, `CategoryTheory.GrothendieckTopology.intersection_covering_iff`,
`CategoryTheory.GrothendieckTopology.pullback_close`, `Nucleus`, `Order.Frame.ofMinimalAxioms`,
`CategoryTheory.Sheaf.createsLimits`, `CategoryTheory.Presheaf.isLocallySurjective_iff_range_sheafify_eq_top`,
`CategoryTheory.Sheaf.image`, `CategoryTheory.Sheaf.toImage`, `CategoryTheory.Sheaf.imageι`,
`CategoryTheory.Regular`, `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf`,
`CategoryTheory.Subobject.pullback`, `CategoryTheory.Subobject.exists`, `CategoryTheory.Subobject.existsPullbackAdj`;
Tau Ceti `CategoryTheory.Subfunctor.mem_sheafify_iff`, `CategoryTheory.Subfunctor.mem_sieveOfSection_iff`.

**Checks.**

- *Presheaf image and image sheaf.* In the probe of finite abelian groups, the presheaf image of reduction
  modulo `2`, `Hom(−, ℤ/4) → Hom(−, ℤ/2)`, is not closed: it omits the identity of `ℤ/2`. Its closure is all of
  `Hom(−, ℤ/2)`, since every map `U → ℤ/2` lifts after a surjection onto `U`. So `φ_*` of the whole sheaf is the
  whole sheaf although the presheaf image is not.
- *The chaotic case.* When only maximal sieves cover, `cl` is the identity and every subfunctor of a sheaf is a
  subsheaf.

Status. General statement; T1.

### 4.12 Pointed subsheaves

Let `X` be a sheaf of sets on a site with a global section `0` (a *0-pointed* sheaf); the subfunctor `{0}` is a
subsheaf since `X` is separated. A *pointed subsheaf* of `X` is a subsheaf containing `{0}`; the pointed
subsheaves form the interval `Part(X)` above `{0}` in the frame of §4.11(a). General facts on frames: in a frame
`L` the interval `[a, ⊤]` is a frame, with the meets of `L`, the nonempty joins of `L` and `a` as the empty join;
an adjunction `f ⊣ g` between frames `L` and `M` with `f(a) = b` restricts to `[a, ⊤]` and `[b, ⊤]`, and keeps
the law `f(x ⊓ gy) = fx ⊓ y` where it holds.

- (a) `Part(X)` is a frame, with meets and nonempty joins as in §4.11 and empty join `{0}`. For a predicate `p` on
  sections that holds of `0` everywhere but need not be stable under restriction, the sections `x` for which
  `p(x|f)` holds for all `f` in some covering sieve form a pointed subsheaf, the closure of the set of sections
  all of whose restrictions satisfy `p`.
- (b) For a map `φ : X → Y` of 0-pointed sheaves that preserves `0`, the adjunction `φ_* ⊣ φ⁻¹` of §4.11(b) and
  its reciprocity law restrict to `Part(X)` and `Part(Y)`; `φ_*` preserves all joins, `φ⁻¹` all meets and
  nonempty joins, and both are functorial in `φ`.
- (c) In any category, pullback along an automorphism `α` sends the subobject given by a monomorphism `m` to the
  subobject given by `α⁻¹∘m`; it is an order automorphism of the subobjects, an involution when `α` is. If
  `φ∘T = S∘φ` for endomorphisms `T`, `S`, if `S` maps a subobject `B` into itself and `φ⁻¹B` exists, then `T`
  maps `φ⁻¹B` into itself; with pullbacks, `φ∘T_k = S_k∘φ` and `B ≤ S_k⁻¹B` for all `k` give
  `φ⁻¹B ≤ T_k⁻¹φ⁻¹B` for all `k`. With pullbacks and images (for instance in a regular category), for
  automorphisms `α`, `β` with `φ∘α = β∘φ`, `φ_*` and `φ⁻¹` intertwine `α_*` and `β_*`, also on the intervals
  above `A₀` and `B₀` when `α_*A₀ = A₀` and `φ_*A₀ = B₀`. For a sheaf of abelian groups `X`, pointed by `0`,
  `−A = (−id)⁻¹A` is an involutive frame automorphism of `Part(X)`, and for an additive `φ : X → Y`,
  `(−φ)_*A = φ_*(−A) = −φ_*A` and `(−φ)⁻¹B = φ⁻¹(−B) = −φ⁻¹B`.

Instance (§§2.6 and 2.7): for a reduced sheaf of abelian groups `X` on `J_P`, the pointed subsheaves are the
restriction-stable sets of sections that contain `0` and are closed under local membership (formal library,
Probe/Part.lean, `RAb.Part`, `Part.localize` and the complete lattice structure; Probe/RAb/Part/PartOps.lean,
the frame instance, `gc`, `image_inf_preimage`, `negOrderIso`, `image_neg`, `preimage_neg`).

Route. `[a, ⊤]` is a sublocale of `L`, being closed under all meets with `x ⇨ s ≥ s ≥ a` for `s ≥ a` (Mathlib
`Sublocale.carrier.instFrame`); `a ≤ g(b)` by the adjunction; `{0}` is closed because `X` is separated, and
`φ_*{0} = {0}`; uniqueness of adjoints; `T` composed with the inclusion of `φ⁻¹B` factors through it;
`−φ = (−id)∘φ = φ∘(−id)`.

*Needs:* §4.11; for the instance §§2.5, 2.6 and 2.7; Mathlib `Sublocale.carrier.instFrame`,
`CategoryTheory.Subfunctor.sheafify_isSheaf`, `CategoryTheory.Subfunctor.le_sheafify`,
`CategoryTheory.Subfunctor.isSheaf_iff`, `CategoryTheory.Subfunctor.preimage_id`,
`CategoryTheory.Subfunctor.preimage_comp`, `CategoryTheory.Subobject.mapIso`, `CategoryTheory.Subobject.exists`,
`CategoryTheory.Subobject.existsPullbackAdj`.

**Checks.**

- *Inverse image and the empty join.* The empty join in `Part(X)` is `{0}`, not the empty subfunctor. For
  reduction modulo `2`, `φ : Hom(−, ℤ/4) → Hom(−, ℤ/2)` (Check of §3.10), `φ⁻¹{0}` is the subsheaf of maps
  landing in `2ℤ/4ℤ`, not `{0}`; so `φ⁻¹` does not preserve the empty join, which is why only nonempty joins are
  claimed.

Status. General statement; T1.

### 4.13 Sums and products of pointed subsheaves

General statement, on any site, for sheaves of abelian groups, additive maps, the pointed subsheaves of §4.12
and small products.

- (a) For pointed subsheaves `A`, `B` of `X`, `A + B` is the closure of the sectionwise sums (pointwise sums of
  sets, Mathlib `Set.add_image_prod`), and equals `σ_*(A × B)` for `σ = pr₁ + pr₂ : X × X → X` and `A × B` as
  in (c); `A − B = A + (−B)`. For a pointed subsheaf `E`, `A + B ≤ E` (`A − B ≤ E`) exactly when `x + y ∈ E`
  (`x − y ∈ E`) for all sections `x` of `A` and `y` of `B` over a common object. `Part(X)` is an ordered
  commutative monoid under `+` with identity `{0}`; so `A ≤ A + B`, `A + X = X`, and `A + B = {0}` exactly when
  `A = B = {0}`. Negation distributes over `+`; `+` and `−` are monotone and preserve nonempty joins in each
  argument. These are the products, formed as images of products, of subobjects containing the unit of an
  internal commutative monoid in a regular category.
- (b) For an additive `φ : X → Y`, direct image preserves sums, differences, finite sums and natural multiples.
  Finite sums of sections of pointed subsheaves lie in their sum, and `x ∈ A` gives `n·x ∈ n·A` for natural `n`,
  where `n·A` is the `n`-fold sum and `0·A = {0}`. Projection formula: for a homomorphism `φ : G → H` of sheaves
  of groups, a subsheaf `A` of `G` and subsheaves `B`, `D` of `H`, the product of two subsheaves being the
  closure of their sectionwise product, `φ⁻¹B·φ⁻¹D ≤ φ⁻¹(B·D)` and `φ⁻¹(φ_*A·B) = A·φ⁻¹B` (for groups, with `A` a
  subgroup and `B` trivial, this is Mathlib `Subgroup.comap_map_eq`; the inequality of sets is
  `Set.preimage_mul_preimage_subset`). For pointed subsheaves `A` of `X` and `B`, `D` of `Y`:
  `φ⁻¹B + φ⁻¹D ≤ φ⁻¹(B + D)` and `φ⁻¹(φ_*A + B) = A + φ⁻¹B`; `B = {0}` gives `φ⁻¹φ_*A = A + φ⁻¹{0}`.
- (c) General statement: in a category with pullbacks, for an index category `𝒦` and a map `m : S → X` of
  `𝒦`-diagrams with monic components `m_j`, such that `lim S` and `lim X` exist, `lim m` is monic (Mathlib
  `CategoryTheory.Limits.limMap_mono`) and represents `⨅_j π_j⁻¹S_j`; so `T ≤ lim S` exactly when each `π_j`
  maps `T` into `S_j`. For `𝒦` discrete on a set `I`, possibly empty, the product of the inclusions
  `S_i ⊆ X_i` represents `⨅_i pr_i⁻¹S_i`, and `T ≤ ∏S_i` exactly when each `pr_i` maps `T` into `S_i`. Sheaves
  of sets satisfy this (§4.11(c)). So for pointed subsheaves `A` of `X` and `B` of `Y`,
  `A × B = pr₁⁻¹A ⊓ pr₂⁻¹B`, with projection images `A` and `B`; the product preserves and reflects order and
  respects bounds, negation, sums and differences; for `φ : X → X′` and `ψ : Y → Y′`, direct image by `φ × ψ`
  and inverse image of pointed subsheaves of the targets act componentwise.
- (d) For a small index set `I`, pointed subsheaves `A_i`, `B_i` of `X_i`, additive `φ_i : X_i → Y_i` and
  pointed subsheaves `D_i` of `Y_i`: `∏A_i = ⨅ pr_i⁻¹A_i` by (c), with containment tested on projection images;
  the indexed product preserves and reflects componentwise order, preserves bounds and negation, has projection
  images `A_i`, and `(∏φ_i)⁻¹(∏D_i) = ∏φ_i⁻¹D_i`, `∏A_i + ∏B_i ≤ ∏(A_i + B_i)` and
  `(∏φ_i)_*(∏A_i) ≤ ∏(φ_i)_*A_i`. If every `I`-indexed intersection of covering sieves on each object covers,
  the last two are equalities, also with differences for sums; every finite `I`, the empty set included,
  satisfies this hypothesis. Both inequalities are instances of the following: in a regular category with
  `I`-indexed products, the image of `∏f_i` lies in `∏ im f_i`, with equality for all `I`-families exactly when
  `I`-indexed products preserve regular epimorphisms. General statement: under the covering hypothesis,
  `I`-indexed products of locally surjective maps of presheaves of sets are locally surjective; so sheaves of
  sets qualify, their products being sectionwise and their regular epimorphisms the locally surjective maps
  (§4.11(c)).

Instance: on `J_P`, with §§3.9 and 4.12; by §2.6(b) the covering hypothesis of (d) is the I-completeness of
§2.5(i) (formal library, Probe/Part.lean, the additive monoid structure and `add_le_iff`;
Probe/RAb/Part/PartOps.lean, `image_add`, `add_preimage_le`, `preimage_image_add`, `add_eq_zero`,
`image_nsmul`, `mem_sum`; Probe/PartProd.lean, `LocChoice`, `Part.prod`, `image_fst`, `image_snd`,
`prod_add_prod`, `image_prodMap`, `preimage_prodMap`).

Route. (a): §4.11, since the sectionwise sum is stable under restriction and contains `0`; the laws hold on
sections; both bracketings of a triple sum are the closure of the sectionwise triple sums; joins by local
representatives in one summand; negation by §4.12(c). (b): for `⊇` in direct image, lift on a common covering
sieve and add; the rest by (a), §4.12(c) and induction; for `≤` in the projection formula, locally
`φ(z|a) = φ(u)·v` with `u` in `A` and `v` in `B`, so `z|a = u·(u⁻¹·z|a)` with `u⁻¹·z|a` in `φ⁻¹B`; the other
inclusions sectionwise by multiplicativity, then closure. (c) and (d): lifts of `π_j∘t` through `m_j` form a
cone, and the pullback property; order, bounds, negation, inverse images and the inequalities of (d) per
projection by (c) and §4.12(b); projection images by setting the other coordinates to `0`; the equalities of
(c) are the two-element case of (d); `∏f_i` factors through the product of the image inclusions, which is its
image when the product of the maps onto the images is a regular epimorphism; conversely take regular
epimorphisms `f_i`. For presheaves, given `y = (y_i)`, intersect the coordinate covering sieves and lift each
`y_i|a`; binary intersections always cover.

*Needs:* §§4.11 and 4.12; for the instance §§2.5, 2.6 and 3.9; Mathlib `CategoryTheory.Limits.limMap_mono`,
`CategoryTheory.Sheaf.createsLimits`, `CategoryTheory.GrothendieckTopology.intersection_covering_iff`,
`Set.add_image_prod`, `Set.image_add`, `Set.preimage_add_preimage_subset`.

**Checks.**

- *Two lines in the plane.* In the vector-space probe, for `X = Hom(−, k²)` and distinct lines `L₁`, `L₂`, the
  pointed subsheaves `Hom(−, L₁)` and `Hom(−, L₂)` have sum `X` (every map into `k² = L₁ ⊕ L₂` is a sum of maps
  into the two lines) and meet `{0}`.
- *Sums and the empty join.* `A + {0} = A`, while the join of the empty family is `{0}`; so `+` preserves the
  empty join only when `A = {0}`, which is why only nonempty joins are claimed.

Status. General statement; T1.

### 4.14 Directed Hausdorff excess and entropy

`X`, `Y` are reduced sheaves of abelian groups on `J_P`; `φ : X → Y`; `A`, `B`, `C` are pointed subsheaves of
`X` and `A′`, `B′` of `Y`.

Definitions. Let `E` be the set of pairs `(U, x)` with `x ∈ X(U)`, with the Lawvere metric (§2.4(b), by (L1) and
(L2)) `d((U, x), (V, y)) = inf{loss(f) : f : V → U, x|f = y}`. Read `B` as the set of pairs `(V, y)` with
`y ∈ B(V)`. For `x ∈ X(U)` put `c_B(x) = d((U, x), B)`, the cost (§2.4) of the sieve of arrows `f` with
`x|f ∈ B`; put `H(A, B)` for the supremum of `c_B` over the sections of `A`, the directed Hausdorff excess of
`A` over `B` (§2.4(b)); and `ent(X) = H(X, {0})`, the *entropy* of `X` (formal library, Probe/Part.lean,
`Part.cost`, `h`, `RAb.entropy`; SAC I, Definition 47.3, p. 355; the space `E` and its distance are deduced
here).

- (a) For `x ∈ X(U)`: `c_B ≤ c_A` if `A ≤ B`; `c_B(x) ≤ loss(f) + c_B(x|f)` for `f : V → U`; `c_A = 0` on `A`;
  `c_A(x) ≤ r` whenever "`c_A(x|f) ≤ r`" is local in `f`; `x ∈ A` exactly when `c_A(x|f) = 0` for every `f`;
  `c_B(x) ≤ c_A(x) + H(A, B)`; `c_(A⊓B)(x) = c_B(x)` if `x ∈ A`; `c_(φ⁻¹B′)(x) = c_B′(φx)`; and
  `c_(−A)(−x) = c_A(x)`.
- (b) `H(A, B) ≤ r` exactly when `c_B ≤ r` on `A`; `H` is monotone in `A` and antitone in `B`;
  `H(A, B) ≤ ent(X)`; and `H(A, X) = H({0}, A) = H(A, A) = 0`.
- (4) `H(A, B) = 0` exactly when `A ≤ B`.
- (5) `H(A, C) ≤ H(A, B) + H(B, C)`; `H(A, B ⊓ C) = H(A, C)` if `A ≤ B`; so `H(A, A ⊓ B) = H(A, B)`,
  `H(A, C) ≤ H(A ⊓ B, C) + H(A, B)` and `H(A, B ⊓ C) ≤ H(A, B) + H(A, C)`.
- (6) General statement: for Lawvere metric spaces `M` and `N`, maps `F : M → N` and `G : N → M` with
  `d(Fx, y) = d(x, Gy)` for all `x` and `y` are nonexpansive, and mutually inverse nonexpansive maps are
  isometries. `H(φ_*A, B′) = H(A, φ⁻¹B′)`; so `H(φ_*A, φ_*B) ≤ H(A, B)`, `H(φ⁻¹A′, φ⁻¹B′) ≤ H(A′, B′)` and
  `H(−A, −B) = H(A, B)`.
- (c) `H(⨆_i A_i, B) = sup_i H(A_i, B)` for every family, and `H(A ⊔ C, B) = max(H(A, B), H(C, B))`.

(Probe/Capacity.lean, `h_le_iff`, `cost_le_res`, `cost_eq_zero`, `cost_le_loc`, `mem_iff_cost`,
`cost_triangle`, `cost_inf`, `cost_preimage`, `h_mono_left`, `h_anti_right`, `h_le_entropy`, `h_triangle`,
`h_inf_of_le`, `h_triangle_inf`, `h_inf_le`, `h_image`, `h_image_le`, `h_preimage_le`, `h_iSup`, `h_sup`;
SAC I, Proposition 47.4, p. 355.)

Route. (a): §2.4(a)–(c), §2.5(d), §2.7(b) and locality; for the criterion of membership, the sieve of the `f`
with `x|f ∈ A` contains every null arrow, because `x|f = 0` for null `f` (`X` is reduced), and has cost zero after
every pullback, so it covers and `x ∈ A` because `A` is closed. (b)–(5): from (a). (6): for the general
statement, `d(Fx, Fx) = 0` gives `d(x, GFx) = 0`, so `d(Fx, Fx′) = d(x, GFx′) ≤ d(x, x′)`; likewise
`d(FGy, y) = d(Gy, Gy) = 0` gives `d(Gy, Gy′) = d(FGy, y′) ≤ d(y, y′)`; mutually inverse nonexpansive maps then
preserve `d`. For `H(φ_*A, B′) = H(A, φ⁻¹B′)`: each `x` in `A` has `φx` in `φ_*A` and
`c_B′(φx) = c_(φ⁻¹B′)(x)`, which gives `≥`; a section of `φ_*A` is locally of the form `φx` with `x` in `A`
(§4.12), so the local bound in (a) gives `≤`. By (4) and (5), `H` is a Lawvere metric on the pointed subsheaves
of `X` and of `Y`, so the general statement gives the two inequalities; negation is the case `φ = −id`.
(c): `≥` is monotonicity; for a nonempty family a section of the join is locally in some `A_i` (§4.12), and the
local bound in (a) gives `≤`; the empty join is `{0}`, and `H({0}, B) = 0`.

*Needs:* §§2.4, 2.5, 2.7 and 4.12.

**Checks.**

- *Entropy of `Hom(−, kᵐ)`.* In the vector-space probe, for `x : U → kᵐ`, the arrows `f` with `x∘f = 0` are those
  with image in `ker x`, and the least `dim coker f` among them is `dim U − dim ker x = rank x`; so
  `c_{0}(x) = rank x` and `ent(Hom(−, kᵐ)) = m`.
- *Vanishing detects inclusion.* For distinct lines `L₁`, `L₂` in `k²`, `H(Hom(−, L₁), Hom(−, L₂)) = 1`: a nonzero
  `x : U → L₁` restricts into `L₂` only along arrows into `ker x`, of loss at least `rank x = 1`. This is not
  `0`, as (4) requires since `Hom(−, L₁) ⊄ Hom(−, L₂)`.
- *A logarithmic value.* In the probe of finite abelian groups, `ent(Hom(−, ℤ/2)) = log 2`: for a nonzero
  `x : U → ℤ/2` the best arrow is the inclusion of `ker x`, whose cokernel has order `2`.

Status. Definitions; T1; the general part of (6) is a general statement.

### 4.15 Products, the shear inequality and complements

`X`, `Y` are reduced sheaves of abelian groups; `j = ⟨0, id⟩ : Y → X × Y`; `pr₁`, `pr₂` are the projections of
`X × Y`, and `pr_U`, `pr_V` those of `U × V` in `C`.

- (7) For `x ∈ X(U)`, `y ∈ Y(V)` and a pointed subsheaf `C` of `X × Y` with image `(pr₁)_*C` (§4.12(b)):
  `c_((pr₁)_*C)(x) + c_(j⁻¹C)(y) ≤ c_C((x|pr_U, y|pr_V))`. So `H(A, (pr₁)_*C) + H(B, j⁻¹C) ≤ H(A × B, C)` for
  pointed subsheaves `A` of `X` and `B` of `Y`.
- (8) `H(A × B, A′ × B′) = H(A, A′) + H(B, B′)` for `A, A′` in `X` and `B, B′` in `Y`; so
  `ent(X × Y) = ent(X) + ent(Y)`.
- (9) For `A, B, C` in `X`: `H(A, C − B) + H(B, C) ≤ H(A + B, C)`.
- (b) For `A, B, C, D` in `X`: `H(A + B, C + D) ≤ H(A, C) + H(B, D)` and `H(A − B, C − D) ≤ H(A, C) + H(B, D)`;
  `H(ΣA_i, ΣB_i) ≤ ΣH(A_i, B_i)` for finite families.
- (10) For `A, B` in `X`: `H(A, B) + H(B, {0}) ≤ H(A − B, {0})`; and `H(X, B) + H(B, {0}) = ent(X)`.

(Formal library, Probe/Capacity.lean, `cost_lower`, `h_lower`, `h_prod`, `RAb.entropy_prod`, `h_shear`,
`h_add_add_le`, `h_sub_sub_le`, `h_sum_sum_le`, `h_add_le_sub`, `h_add_top`; SAC I, Proposition 47.4,
pp. 355–356.)

Route. (7): for `a : W → U × V` with `(x|f, y|g) ∈ C`, where `f = pr_U∘a` and `g = pr_V∘a`, `a = ⟨f, g⟩` and
`loss(a) = loss(f) + loss(g∘ι_f)` by (L3); `x|f ∈ (pr₁)_*C`; restricting along `ι_f` gives
`(0, y|(g∘ι_f)) ∈ C`, since `f∘ι_f` is null and `X` is reduced (§2.7(b)); take infima over `a`, then suprema with
Mathlib `ENNReal.iSup_add`, the index sets being nonempty because `0` lies in `A` and `B` over `1`. (8): `≤` from
`A′ × B′ = pr₁⁻¹A′ ⊓ pr₂⁻¹B′`, the bound `H(E, F ⊓ G) ≤ H(E, F) + H(E, G)` of §4.14(5), then §4.14(6) and
§4.13(c); `≥` from (7) at `C = A′ × B′`, where `(pr₁)_*C = A′` (§4.13(c)) and `j⁻¹C = B′` because `0 ∈ A′`;
entropy is the case `A = X`, `A′ = {0}`, `B = Y`, `B′ = {0}`. (9): with `σ` the sum and
`D = (A × B) ⊓ σ⁻¹C`, `(pr₁)_*D ≤ C − B` and `j⁻¹D ≤ C`; `H(A + B, C) = H(A × B, D)` by §4.13(a), §4.14(6) and
§4.14(5); then (7) and antitonicity in the second argument. (b): `A + B = σ_*(A × B)` (§4.13(a)), §4.14(6) and
(8); `−id` for differences; induction for finite sums. (10): (9) at `(A, −B, {0})` with §4.14(6) for `−id`;
`A = X` gives `≤`, and §4.14(5) gives `≥`.

*Needs:* §§1.1, 1.2, 2.4, 2.7, 3.9, 4.11, 4.12, 4.13 and 4.14; Mathlib `ENNReal.iSup_add`.

**Checks.**

- *Additivity, not a maximum.* In the vector-space probe,
  `ent(Hom(−, k) × Hom(−, k)) = ent(Hom(−, k²)) = 2 = ent(Hom(−, k)) + ent(Hom(−, k))`; a maximum in place of the
  sum in (8) would give `1`.
- *The complement formula.* For `X = Hom(−, k²)` and `B = Hom(−, L)` with `L` a line: a section `x : U → k²`
  restricts into `B` along the arrows into `x⁻¹(L)`, of codimension at most `1`, so `H(X, B) = 1`;
  `H(B, {0}) = ent(Hom(−, L)) = 1`; and the sum is `ent(X) = 2`, as (10) asserts.
- *The shear inequality with equality.* With `A = X`, `B = Hom(−, L)` and `C = {0}`, `C − B = B`, and
  `H(X, B) + H(B, {0}) = 1 + 1 = 2 = H(X + B, {0}) = ent(X)`.

Status. T1.

### Examples

In the vector-space probe the entropy of `Hom(−, kᵐ)` is `m` and the excess of one subspace functor over
another is a codimension; in the probe of finite abelian groups entropies are logarithms of orders, as for
`ent(Hom(−, ℤ/2)) = log 2`.

### Dependencies

§4.11 needs Mathlib and Tau Ceti only; §4.12 needs §4.11 (and §§2.5–2.7 for its instance); §4.13 needs §§4.11
and 4.12 (and §§2.5, 2.6 and 3.9 for its instance); §4.14 needs §§2.4, 2.5, 2.7 and 4.12; §4.15 needs §§1.1, 1.2,
2.4, 2.7, 3.9 and 4.11–4.14.

## Layer 5: Losses from a real dimension

### 5.16 Real dimensions and their loss

For a probe kit on a small category `C` (§1.1), a *real dimension* is a function `δ` from the objects of `C` to
`ℝ` with (D1) `δX ≥ 0`; (D2) `δX = δY` if `X ≅ Y`; (D3) `δX = 0` for N-trivial `X`; (D4) `δ(X × Y) = δX + δY`;
(D5) `δX ≤ δY + δZ(f)` for every `f : X → Y` (formal library, ProbeCore.lean, `Kit.RealDim`; SAC I,
Definition 47.1, pp. 354–355).

- (a) For `f : X → Y`: if `f` is N-monic (§1.1(d)), `δX ≤ δY`; `δZ(f) ≤ δX`; if `g : W → X` is N-monic and
  `f∘g` is null, `δW ≤ δZ(f)`; if `f` is null, `δZ(f) = δX`. General statements (binary products, a two-sided
  ideal `N` and N-kernels as in §1.1(e)): (i) for `f : X → Y` and `g : X → Y′`, if `⟨u, v⟩ ∈ N` exactly when
  `u, v ∈ N` for all `u : W → Y` and `v : W → Y′`, then `ι_f∘ι_(g∘ι_f)` is an N-kernel of `⟨f, g⟩`; (ii) if all
  N-kernel inclusions are N-monic, then for `g : Y → Y′`, with `b : Z(g∘f) → Z(g)` and `k : Z(f) → Z(g∘f)`
  given by `ι_g∘b = f∘ι_(g∘f)` and `ι_(g∘f)∘k = ι_f`, `k` is an N-kernel of `b`. Hence `δZ⟨f, g⟩ = δZ(g∘ι_f)`
  for `g : X → Y′`, and `δZ(g∘f) ≤ δZ(g) + δZ(f)` for `g : Y → Y′`.
- (11) `λ(f) = δY − δX + δZ(f)` satisfies `λ ≥ 0`, `λ(e) = 0` for isomorphisms `e`,
  `λ(g∘f) ≤ λ(f) + λ(g)` and `λ⟨f, g⟩ = λ(f) + λ(g∘ι_f)`; with the loss `λ`, read in `[0, ∞]`, `C` and the kit
  form a probe `P_δ`. Also `λ(f) = δY` for null `f`, and `λ(ι_f) = δX − δZ(f)`.
- (12) In `P_δ` the cost of the condition "`f∘a` is null" on the arrows `a` into `X` is `δX − δZ(f)`; so the
  cost of "`a` is null" is `δX`.

(Probe/Kit/RealDim.lean, `quiet_fiber`, `δ_le`, `δ_fiber_le`, `δ_le_fiber`, `δ_fiber_silent`,
`δ_fiber_pair`, `δ_fiber_comp_le`, `loss`, `loss_nonneg`, `loss_comp`, `loss_pair`, `loss_iso`,
`loss_silent`, `loss_ι`, `probe_loss`, `cost_silent_comp`, `cost_silent`; SAC II, proof of Proposition 9.8,
p. 51, for the loss `δU` of a null arrow into `U`.)

Route. (a): `ι_f` is N-monic (§1.1(d)); N-monic arrows have N-trivial N-kernels, then (D3) and (D5);
`g = ι_f∘l` with `l` N-monic; for null `f` take `g = id_X`. (i) and (ii) by lifting through N-kernels; a probe
kit satisfies the hypothesis of (i) (projections give one direction, closure of `N` under pairing the other)
and that of (ii) (§1.1(d)); then (D2) and (D5). (11): (D5); (D2) and (D3); (a) and (D4); the passage to
`[0, ∞]` by Mathlib `ENNReal.ofReal`, `ENNReal.ofReal_add` and `ENNReal.ofReal_le_ofReal`. (12): `ι_f` attains
the value, and for `a` with `f∘a` null, `λ(f∘a) = δY ≤ λ(a) + λ(f)`; for the second statement take
`f = id_X`.

*Needs:* §§1.1, 1.2 and 2.4; Mathlib `ENNReal.ofReal`, `ENNReal.ofReal_add`, `ENNReal.ofReal_le_ofReal`.

**Checks.**

- *Vector spaces.* On the kit of §1.1 with `δ = dim`, (D1)–(D5) hold ((D5) is rank–nullity) and
  `λ(f) = dim coker f` (SAC I, remark after Definition 47.1, p. 355). For `f = 0 : k² → k`, (12) gives
  `2 − 2 = 0`, attained by `a = id`; for `f = id_(k²)` it gives `2`, attained by the zero map `0 → k²`.
- *Finite abelian groups.* On a skeleton of the category of finite abelian groups, with the zero maps as null
  arrows and kernels as N-kernels, `δ = log` of the order is a real dimension ((D5): the order of `X` is the
  order of the image of `f` times that of the kernel) and `λ(f)` is the logarithm of the order of `coker f`.
- *The kernel term is needed* (non-example). The variant `δY − δX` takes the value `−1` on the zero map
  `k → 0` of the vector-space kit, while `λ = 0 − 1 + 1 = 0` there.

Status. Definition; T1; (a)(i) and (ii) are general statements.

### Examples

The two running probes of Layer 1 are the probes `P_δ` of `δ = dim` on finite-dimensional vector spaces and of
`δ = log` of the order on finite abelian groups.

### Dependencies

§5.16 needs §§1.1, 1.2 and 2.4.

## Downstream consumers

- **EntropyTopologiesAndProbesPartII** takes the entropy topology (§2.6), the abelian category of reduced
  sheaves (Layer 3), the excess and entropy (§§4.14 and 4.15) and the definition of saturation (§1.3). It
  treats weighted ultrapowers of probes, which transfer directed Hausdorff excesses, and, on saturated probes,
  the sequential cost bound, which gives exact countable products and identifies countable coproducts with
  products for summable entropy; in the family's numbering its items 3, 9–13 and 16 rest on §1.3.
- **OperatorCostsGaugesAndLogVolume** puts gauges on reduced abelian sheaves (Layer 3) and Haar log volume on a
  saturated probe (§1.3).
- **PairedComplexesAndTheCapacityDeterminantPartVII** uses test sites whose reduced sheaves are those of §2.7.
- Other parts of the family that use this one most often: LatticeRealizationsRelationsAndJetsPartIII,
  SpectralExtensionForCommutingOperatorsPartII, OperatorCostsDisplacementAndDescentPartII,
  SheavesOfLabelsAndPatternLawsPartII, DyadicGermsAndRelativeTorsionPartII,
  IntegralSectionLatticesAndScalarFrames, BanachRankAndIntegralFormsPartII and
  OperatorCostsDisplacementAndDescentPartV.

## Provenance: the formal library and the manuscripts

The formal library is OAI26SAClib at commit a2bbc6f of openai/math; its files, relative to the folder
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, carry the sections as follows: ProbeCore.lean (§§1.1–1.3 and
5.16); Probe/Logic.lean (§§2.4–2.6); Probe/Topology.lean (§§2.6 and 2.7); Probe/Sheaf.lean (§2.7);
Probe/Sheafify.lean and Probe/PreAb/Kernel.lean (§3.8); Probe/Limits.lean (§§2.7 and 3.9); Probe/Product.lean
and Probe/Preadditive.lean (§3.9); Probe/Abelian.lean (§§3.9 and 3.10); Probe/Part.lean (the pointed instances
of §§4.12 and 4.13, and §4.14); Probe/RAb/Part/PartOps.lean (the pointed instances of §§4.12 and 4.13);
Probe/PartProd.lean (§§2.5 and 4.13); Probe/Capacity.lean (§§4.14 and 4.15); Probe/Kit/RealDim.lean (§§1.1 and
5.16). The formal library works with presheaves given as families of sets with restriction maps and with its
own structure of pointed subsets, and compares them with Mathlib's sheaves (Probe/Topology.lean); every
statement here is made on Mathlib's sheaves. Its proof of (3) goes through the coimage–image comparison
(Mathlib `CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`); §3.10 uses Mathlib's closure criterion for
abelian full subcategories instead.

Comparison with the manuscripts.

- SAC I, Definition 47.1 (pp. 354–355), takes a small category with finite products, a monomorphism `qU → U`
  for each object, the objects with `qU ≅ U` closed under finite products, maps from them into `U` factoring
  through `qU`, the zero fibre `V_f = V ×_U qU` of `f : V → U`, and a nonnegative real `δ`, zero on those objects
  and additive on products, with loss `δU − δV + δV_f ≥ 0`. Here null arrows and N-kernels are data,
  `qU = Z(id_U)`, the zero fibre is the pullback of §1.1(e), the loss is a primitive in `[0, ∞]` with (L1)–(L3),
  and a real dimension is separate data whose loss satisfies (L1)–(L3) by (11); (K1) has no counterpart there.
  The manuscript states that on its ultrapower probes losses are standard parts, possibly `+∞` (p. 355).
- SAC I, Definition 47.2 (p. 355), is §2.6(a): a sieve contains `qU → U` exactly when it contains every null
  arrow into `U` (§1.1(b)); conditions that are not sieves (§2.5) enter through §2.6(b).
- SAC I, Definition 47.3 (p. 355), defines a relative cost `e(A : B)` and the entropy `δA = e(A : 0)` for
  reduced subobjects of a reduced presheaf; here these are `H(A, B)` for pointed subsheaves of reduced sheaves
  and `ent(X)`, and the set of arrows along which a section restricts into `B` is the sieve `S(x, B)` of §4.11.
- SAC I, Proposition 47.4 (pp. 355–356): the topology is (1); that `e(A : B)` depends only on `A` and `A ∩ B`,
  and the triangle inequality through `A ∩ B`, are (5); vanishing exactly on inclusion, for reduced sheaves, is
  (4); that maps do not raise the cost and that the cost takes nonempty unions in its first argument to
  suprema are (6) and §4.14(c), joins being local closures of unions; additivity of entropy on finite products
  is (8) for binary products; that reduced abelian sheaves form an abelian category is (3); the inequality
  `e(A : B) + δB ≤ δ(A − B)` is (10); that sheafification keeps reducedness is §3.8(b), for abelian groups. The
  manuscript states, for real `δ` and a sieve `S` containing `qU → U`, a formula for the entropy of the pushout
  of `S` and the terminal presheaf along `qU`; of it, (12) keeps only the cost, the sieve of null arrows into
  `X` having cost `δX`. The opening of its proof (p. 356) is subadditivity and the product rule of the loss,
  which are (L2), (L3) and part of (11). The manuscript states further that sheafification preserves entropy,
  relative cost and the fibre inequality, that entropy is additive on short exact sequences, that the relative
  cost of a subgroup is the entropy of the quotient, and that the reduced abelian sheaves of finite entropy form
  an essentially small category; none of these is stated here.
- SAC II, Definitions 9.5 and 9.7 (p. 50), take probes, quiet parts, losses and covers as SAC I does; in the
  proof of Proposition 9.8 (pp. 51–52) a null arrow into `U` receives the loss `δU`, as `λ` does by (11);
  Definition 9.9 (p. 52) calls the common setting of Proposition 9.8 the saturated site, while §1.3 states the
  two conditions (S1) and (S2).

## Scope and ownership

This roadmap owns: probe kits, probes and saturated probes (Layer 1); weighted categories to the extent of
§1.2; the distance to a set and the directed Hausdorff excess in Lawvere metric spaces, with adjoint maps
between them (§§2.4(b) and 4.14(6)); the cost of a condition, local conditions and the entropy topology of a
probe, and of a weighted category with a closed ideal (§§2.4–2.6); the sheaf condition for it and reduced
sheaves (§2.7); sheafification and quotients of reduced sheaves, their limits and colimits and their abelian
structure, and the abelian subcategory of sheaves vanishing where only the maximal sieve covers (Layer 3); the
frame of subsheaves of a sheaf of sets with its direct and inverse images, the regularity of the category of
sheaves of sets, pointed subsheaves and their sums and products on any site (§§4.11–4.13); the excess and
entropy of reduced sheaves with headlines (4)–(10) (§§4.14 and 4.15); and real dimensions with their losses
(§5.16).

- Grothendieck topologies, sheaves, sheafification and its exactness, locally surjective and locally injective
  maps, the abelian category of sheaves of abelian groups, the closure criterion for abelian full subcategories,
  subfunctors and their closure, images of maps of sheaves, nuclei and frames, sublocales, subobject lattices
  and regular categories are already in the library (Mathlib), and this roadmap uses them as stated in the
  supplier contracts below.
- Surjectivity and injectivity on sections of locally surjective and locally injective maps over an object
  covered only by its maximal sieve, the identification of a locally bijective map to a sheaf with
  sheafification, and the membership criteria for the closure of a subfunctor are already in the library
  (Tau Ceti).
- EntropyTopologiesAndProbesPartII owns the weighted ultrapowers of probes and the transfer of excesses, the
  saturation of non-principal ultrapowers, the sequential cost bound, exact countable products and the
  comparison of countable coproducts with products for summable entropy. This roadmap states only the
  definition of saturation.
- This roadmap does not treat the covering numbers of metric spaces or the entropy numbers of operators, nor the
  statements of the manuscripts listed as "the manuscript states" in the provenance section above.

## Exact supplier contracts

### From Mathlib

- Categories (Mathlib/CategoryTheory): `CategoryTheory.Limits.IsTerminal` (Limits/Shapes/IsTerminal.lean),
  `CategoryTheory.Limits.BinaryFan.isLimitMk` (Limits/Shapes/BinaryProducts/BinaryFan.lean),
  `CategoryTheory.Limits.prod.comp_lift` (Limits/Shapes/BinaryProducts/BinaryProducts.lean),
  `CategoryTheory.IsPullback` (Limits/Shapes/Pullback/IsPullback/Defs.lean),
  `CategoryTheory.MorphismProperty.Respects` (MorphismProperty/Basic.lean; a class `P` respects `Q` when `P`
  is stable under composition on both sides with arrows of `Q`; a two-sided ideal respects the class of all
  arrows), `CategoryTheory.Limits.KernelFork` (Limits/Shapes/Kernels.lean), `CategoryTheory.Limits.limMap_mono`
  (Limits/HasLimits.lean), `CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.ObjectProperty.ι`,
  `CategoryTheory.ObjectProperty.fullyFaithfulι` (ObjectProperty/FullSubcategory.lean).
- Order, filters and `[0, ∞]`: `iInf_le`, `le_sInf`, `sInf_le_sInf`, `sInf_lt_iff` (Mathlib/Order);
  `Filter.inter_mem` (Order/Filter/Defs.lean); `Filter.mem_ofCardinalInter`,
  `CardinalInterFilter.cardinal_sInter_mem` (Order/Filter/CardinalInter.lean); `ENNReal.iInf_add`,
  `ENNReal.iSup_add` (Mathlib/Basic/ENNReal/Operations.lean; `ENNReal.iSup_add` asks for a nonempty index);
  `ENNReal.ofReal`, `ENNReal.ofReal_add` (for nonnegative arguments), `ENNReal.ofReal_le_ofReal`
  (Mathlib/Basic/ENNReal); `Metric.infEDist_le_infEDist_add_hausdorffEDist`
  (Topology/MetricSpace/HausdorffDistance.lean), for symmetric extended metrics only, used as a comparison.
- Sites: `CategoryTheory.Presieve.pullback` (Sites/Sieves/Presieve.lean); `CategoryTheory.GrothendieckTopology`
  with its complete lattice, `CategoryTheory.GrothendieckTopology.mem_sInf` and
  `CategoryTheory.GrothendieckTopology.intersection_covering_iff` (Sites/Grothendieck.lean);
  `CategoryTheory.GrothendieckTopology.pullback_close` (Sites/Closed.lean); `CategoryTheory.Presheaf.IsSheaf`,
  `CategoryTheory.Sheaf` (a full subcategory of presheaves), `CategoryTheory.isSheaf_iff_isSheaf_of_type`,
  `CategoryTheory.Presheaf.isSheaf_iff_isSheaf_forget`, `CategoryTheory.Sheaf.Hom.add_app` (Sites/Sheaf.lean);
  `CategoryTheory.Presieve.IsSheaf` (Sites/SheafOfTypes.lean); `CategoryTheory.Presieve.IsSheafFor` and
  `CategoryTheory.Presieve.isSeparatedFor_and_exists_isAmalgamation_iff_isSheafFor` (Sites/IsSheafFor.lean).
- Sheafification: `CategoryTheory.presheafToSheaf`, `CategoryTheory.sheafificationAdjunction`,
  `CategoryTheory.toSheafify`, `CategoryTheory.HasSheafify` (Sites/Sheafification.lean and
  Sites/ConcreteSheafification.lean); `CategoryTheory.GrothendieckTopology.HasSheafCompose`
  (Sites/Whiskering.lean); `CategoryTheory.GrothendieckTopology.PreservesSheafification`
  (Sites/PreservesSheafification.lean); `CategoryTheory.Presheaf.IsLocallySurjective` and
  `CategoryTheory.Presheaf.isLocallySurjective_iff_range_sheafify_eq_top` (Sites/LocallySurjective.lean);
  `CategoryTheory.Presheaf.IsLocallyInjective` (Sites/LocallyInjective.lean);
  `CategoryTheory.GrothendieckTopology.W_iff_isLocallyBijective` and
  `CategoryTheory.GrothendieckTopology.WEqualsLocallyBijective` (Sites/LocallyBijective.lean);
  `CategoryTheory.EffectiveEpiStruct.isColimitCoforkOfIsPullback` (Limits/Shapes/RegularMono.lean);
  `CategoryTheory.Sheaf.createsLimits` and `CategoryTheory.Sheaf.isColimitSheafifyCocone` (Sites/Limits.lean);
  `CategoryTheory.Sheaf.isLocallySurjective_iff_epi'` (Sites/EpiMono.lean).
- Abelian structure: `CategoryTheory.sheafIsAbelian` (Sites/Abelian.lean); the instance of
  Abelian/Subcategory.lean making `P.FullSubcategory` abelian when the ambient category is abelian and `P`
  satisfies `CategoryTheory.ObjectProperty.ContainsZero` (ObjectProperty/ContainsZero.lean),
  `CategoryTheory.ObjectProperty.IsClosedUnderKernels` and `CategoryTheory.ObjectProperty.IsClosedUnderCokernels`
  (ObjectProperty/Kernels.lean) and `CategoryTheory.ObjectProperty.IsClosedUnderFiniteProducts`
  (ObjectProperty/FiniteProducts.lean); `CategoryTheory.Abelian.hasFiniteBiproducts` (Abelian/Basic.lean);
  `AddCommGrpCat.mono_iff_injective` (Mathlib/Algebra/Category/Grp/EpiMono.lean); `QuotientAddGroup.map`
  (Mathlib/GroupTheory/QuotientGroup/Defs.lean).
- Subfunctors, frames and subobjects: `CategoryTheory.Subfunctor` with its complete lattice and
  `CategoryTheory.Subfunctor.iSup_min` (Subfunctor/Basic.lean); `CategoryTheory.Subfunctor.image`,
  `CategoryTheory.Subfunctor.preimage`, `CategoryTheory.Subfunctor.preimage_id`,
  `CategoryTheory.Subfunctor.preimage_comp`, `CategoryTheory.Subfunctor.image_le_iff` (Subfunctor/Image.lean);
  `CategoryTheory.Subfunctor.sieveOfSection` (Subfunctor/Sieves.lean); `CategoryTheory.Subfunctor.orderIsoSubobject`
  (Subfunctor/Subobject.lean); `CategoryTheory.Subfunctor.sheafify`, `CategoryTheory.Subfunctor.le_sheafify`,
  `CategoryTheory.Subfunctor.sheafify_isSheaf`, `CategoryTheory.Subfunctor.sheafify_sheafify`,
  `CategoryTheory.Subfunctor.eq_sheafify_iff`, `CategoryTheory.Subfunctor.isSheaf_iff`,
  `CategoryTheory.Subfunctor.sheafify_le`, `CategoryTheory.Subfunctor.sheafifyLift`,
  `CategoryTheory.Subfunctor.to_sheafifyLift`, `CategoryTheory.Subfunctor.to_sheafify_lift_unique`,
  `CategoryTheory.Sheaf.image`, `CategoryTheory.Sheaf.toImage`, `CategoryTheory.Sheaf.imageι`
  (Sites/Subsheaf.lean; the idempotence and sheaf statements there assume the ambient presheaf a sheaf);
  `Nucleus` and the frame on the fixed points of a nucleus (Mathlib/Order/Nucleus.lean);
  `Order.Frame.ofMinimalAxioms` (Mathlib/Order/CompleteBooleanAlgebra.lean); `Sublocale.carrier.instFrame`
  (Mathlib/Order/Sublocale.lean); `CategoryTheory.Subobject.pullback`, `CategoryTheory.Subobject.exists`,
  `CategoryTheory.Subobject.existsPullbackAdj`, `CategoryTheory.Subobject.mapIso` (Subobject/Basic.lean);
  `CategoryTheory.Regular` and `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf`
  (RegularCategory/Basic.lean; no instance for sheaves of sets is provided there, and §4.11(c) supplies it).
- Pointwise operations: `Set.add_image_prod`, `Set.image_add`, `Set.preimage_add_preimage_subset`,
  `Set.preimage_mul_preimage_subset` (Mathlib/Algebra/Group/Pointwise/Set/Basic.lean); `Subgroup.comap_map_eq`
  (Mathlib/Algebra/Group/Subgroup/Ker.lean), used as a comparison.

### From Tau Ceti

- `CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective` and
  `CategoryTheory.Presheaf.injective_app_of_isLocallyInjective` (TauCeti/CategoryTheory/Sites/LocallyBijective.lean):
  at an object whose only covering sieve is the maximal sieve, a locally surjective (locally injective) map of
  presheaves of types is surjective (injective) on sections; §3.8(b) applies them to the underlying presheaves of
  sets.
- `CategoryTheory.isIso_homMk_sheafifyLift` (same file): a locally bijective map from a presheaf to a sheaf
  induces an isomorphism from the sheafification.
- `CategoryTheory.Subfunctor.mem_sheafify_iff` and `CategoryTheory.Subfunctor.mem_sieveOfSection_iff`
  (TauCeti/CategoryTheory/Sites/Subsheaf.lean): a section lies in the closure of a subfunctor exactly when its
  sieve in the subfunctor covers, and an arrow lies in that sieve exactly when the section restricts into the
  subfunctor along it.

## References

- [OAI26SAC1] OpenAI, *Synthetic arithmetic cohomology I. Construction and Riemann–Roch*, OpenAI Math Release
  preprint, December 25, 2026 edition, repository openai/math (cited as SAC I): Definitions 47.1–47.3,
  pp. 354–355; Proposition 47.4, pp. 355–356.
- [OAI26SAC2] OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, OpenAI Math Release
  preprint, December 25, 2026 edition, repository openai/math (cited as SAC II): Definitions 9.5 and 9.7, p. 50;
  Proposition 9.8, pp. 51–52; Definition 9.9, p. 52.
- [OAI26SAClib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math,
  folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD (cited as the formal library): ProbeCore.lean and the
  files of Probe/ named above.
- [Stacks] The Stacks project authors, *The Stacks project*, chapter Sites and Sheaves: Lemma 7.10.1 (Tag 00W2),
  p. 16; Lemmas 7.11.2 and 7.11.3 (Tags 00WN and 086K), p. 21; Lemma 7.47.9 (Tag 00Z7), p. 106; Section 7.49
  (Tag 00ZG), p. 110; Theorem 7.49.3 (Tag 00ZJ), p. 111.
