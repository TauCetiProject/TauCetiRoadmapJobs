# Roadmap: paired complexes and the capacity determinant, part I: paired complexes and their assembled cochain complexes

**Summary.** The result this roadmap serves is the rank and leading-term formula of Birch and
Swinnerton-Dyer for abelian varieties over number fields: the order of vanishing of the L-function of
an abelian variety at `s = 1` equals the rank of its group of rational points, and the leading
coefficient is the predicted one. LeadingTermsOfLFunctionsOfAbelianVarieties states that formula given
named inputs, and the later roadmaps of this family stand between, among them
DyadicGermsAndRelativeTorsion, PropagationAndResidueComplexesPartII and
RestrictionOfPairedComplexesAtFixedGrowth. What they take from this roadmap is a piece of general
homological algebra: paired complexes over a preadditive category and the cochain complexes they
assemble into.

Fix a preadditive category `C` and an additive commutative group `I` with a distinguished element `1`;
nothing else is assumed, and `1 = 0` is allowed. A *paired complex* has objects `R_i` of `C`, its
*lanes*, for `i ∈ I`, and maps `a_i, c_i : R_i → R_{i+1}`, `b_i : R_i → R_{i+2}` and pivots
`p_i : R_i → R_i` satisfying four quadratic identities; its morphisms are lanewise families commuting
with all four blocks. Given binary biproducts `σ_j` of consecutive lanes, it assembles into a cochain
complex `K(X, σ)` indexed by `I`, with `R_{j−1} ⊕ R_j` in degree `j` and the 2×2 matrix of blocks as
differential. The main theorems are these.

- Paired complexes form a preadditive category, linear over `K` when `C` is, and abelian when `C` is
  abelian; limits, colimits, monomorphisms, epimorphisms and exactness are computed lane by lane
  whenever `C` has the lanewise ones.
- For every choice of biproducts, the assembled operator squares to zero exactly when the four
  identities hold, and a lanewise family is a morphism exactly when its diagonal maps commute with the
  operators. Assembly is a faithful additive functor to cochain complexes, independent of the choice up
  to natural isomorphism and compatible with additive functors.
- If every pivot is an isomorphism, `K(X, σ)` is contractible. If `Y` is a retract of `X` through `i`
  and `r` with `(1 − r·i)·p = 1 − r·i` in every lane, then `K(r)` and `K(i)` are inverse homotopy
  equivalences; enlarging the lanes by basic blocks always gives one.
- The shift map `θ = 1 − ∂(1)` of `K(X, σ)` is homotopic to the identity, and so is each of its powers,
  naturally in `X`; translating the lanes by `t ∈ I` reindexes `K(X, σ)` by `t`.

Mathlib supplies binary biproducts, homological complexes and their homotopies, and the joint
reflection of limits and exactness; Tau Ceti supplies iterated homotopies and the closure of additive
functors under limits and colimits. QuiverRepresentationsPartII receives the general notion of which
paired complexes are an instance: representations of a quiver with relations in a preadditive
category.

Layer 1 below builds the matrix calculus of given (not chosen) binary biproduct data. Layer 2 defines
block data, paired complexes and the assembled complex, and proves square zero and functoriality.
Layer 3 computes limits, colimits and exactness lane by lane. Layer 4 builds compression and expansion
along lanewise retracts, boundary maps and the homotopy equivalences. Layer 5 treats the shift map and
epimorphisms onto retracts in the Karoubi envelope. Layer 6 treats translation of lanes, sign twists and
parity reversal over `ℤ/2`.

## Conventions

- **Categories and composition.** `C` and `D` are preadditive categories; where stated, they are
  linear over a semiring `K` (Mathlib `CategoryTheory.Linear`) and functors are additive or `K`-linear.
  Composition is diagrammatic: `f·g` is first `f`, then `g` (Lean's `≫`).
- **Degrees.** `I` is an additive commutative group with a distinguished element `1` (in Lean
  `[AddCommGroup I] [One I]`); `1 = 0` and `I = 0` are allowed, and no statement assumes `1 ≠ 0`.
  `i + 2` means `(i + 1) + 1`. `ℤ/2` is Mathlib's `ZMod 2`. When `1 = 0` the shape `ComplexShape.up I`
  has an edge from each degree to itself.
- **Lanes and tags.** Lanes are families `R = (R_i)_{i∈I}`, `S = (S_i)` of objects of `C`. The four
  tags `a, b, c, p` have targets `p(i) = i`, `a(i) = c(i) = i + 1` and `b(i) = i + 2`.
- **Block data.** Block data `x` on `R` are maps `x_{t,i} : R_i → R_{t(i)}`: `a_i, c_i : R_i → R_{i+1}`,
  `b_i : R_i → R_{i+2}` and pivots `p_i : R_i → R_i`. The *differential identities*, in this order, are
  `a_i·a_{i+1} + b_i·p_{i+2} = 0`, `a_i·b_{i+1} + b_i·c_{i+2} = 0`, `p_i·a_i + c_i·p_{i+1} = 0` and
  `p_i·b_i + c_i·c_{i+1} = 0`, for all `i`. The *basic* block data `β_R` have `a = b = c = 0` and
  `p = 1`.
- **Biproduct data and matrices.** Binary biproduct data of `(A, B)` are Mathlib's
  `CategoryTheory.Limits.BinaryBiproductData A B`: an apex `P` with `π₁ : P → A`, `π₂ : P → B`,
  `ι₁ : A → P`, `ι₂ : B → P`, `ι_k·π_l = δ_{kl}`, and a bilimit proof, equivalently (in preadditive
  `C`) the total identity `π₁·ι₁ + π₂·ι₂ = 1_P`. `A ⊕ B` denotes the apex of given data and `A ⊞ B`
  Mathlib's chosen biproduct. A map `A ⊕ B → X ⊕ Y` is listed by its components
  `A → X, A → Y, B → X, B → Y`; rows are source summands, so composition multiplies matrices in the
  diagrammatic order, `(u·v)_{kl} = u_{k1}·v_{1l} + u_{k2}·v_{2l}`. `f ⊕ g` is the diagonal matrix.
- **Biproduct choices.** A biproduct choice `σ` for `R` is binary biproduct data `σ_j` of
  `(R_{j−1}, R_j)` for every `j ∈ I`; the standard choice, when `C` has binary biproducts, is
  `σ_j = R_{j−1} ⊞ R_j`. The operator `d_j(x, σ) : σ_j → σ_{j+1}` has components `a_{j−1}`, `b_{j−1}`,
  `p_j`, `c_j` (composed with the identifications along `(j − 1) + 1 = j`), and `K(X, σ)` is the cochain
  complex for the shape `j → j + 1`; `K(X)` uses the standard choice.
- **Witness of the conventions.** Take `I = ℤ`, `C` abelian groups, `R_0 = ℤ`, `R_i = 0` for `i ≠ 0`,
  `p_0 = 2` and all other blocks zero. Then `K(X)` is `ℤ` in degrees `0` (as the summand `R_0` of
  `R_{−1} ⊕ R_0`) and `1` (as the summand `R_0` of `R_0 ⊕ R_1`), with differential `2`, so its only
  cohomology is `ℤ/2` in degree `1`. Pairing `R_j` with `R_{j+1}` in degree `j` instead would put it in
  degree `0`.
- **Homotopy.** Homotopies, homotopy equivalences, exactness and homology of complexes are Mathlib's
  (`Homotopy`, `HomotopyEquiv`, `HomologicalComplex.ExactAt`, `HomologicalComplex.Acyclic`).
- **Retracts.** Retract data are Mathlib's `CategoryTheory.Retract X Y`: `i : X → Y`, `r : Y → X` with
  `i·r = 1_X`.
- **Status and locators.** Every section records the status of its statements. *Proved in OAI26lib*
  means that the file and declarations named contain a proof that Lean accepts, by the repository's own
  account; nothing was built for this roadmap. T1 marks a section whose route is complete from the
  inputs named; T2 one whose statement is exact and whose route outlines the formal proof's steps in
  order. A *general statement* states a known result at its natural generality, of which OAI26lib proves
  the instance named. A *deduction* is a statement of this roadmap with no declaration in OAI26lib.
  Paths of OAI26lib locators are relative to the folder `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD`
  of the repository at the commit the references give, with Paired standing for P3/Paired;
  declaration names follow the path.
- **Names.** Lean names in backticks are declarations of the pinned Mathlib or Tau Ceti. The objects
  this roadmap proposes are described in prose.

## Layer 1: Binary biproduct data and their matrix calculus

### 1.1 Lifts, descents and 2×2 matrices of given binary biproduct data

Work with given binary biproduct data (Mathlib `BinaryBiproductData`) rather than chosen biproducts,
since the assembled complex uses a choice in every degree. In preadditive `C` a binary bicone is bilimit
if and only if it satisfies the total identity (Mathlib `isBinaryBilimitOfTotal`,
`IsBilimit.binary_total`), and then `A` and `B` have a binary biproduct (`hasBinaryBiproduct_of_total`);
compare Stacks, Tag 0103. The standard data of `A, B` with a binary biproduct are Mathlib's
`getBinaryBiproductData`.

For data `s` of `(A, B)` with apex `P` and `t` of `(X, Y)` with apex `Q`, define the *lift*
`⟨f, g⟩ = f·ι₁ + g·ι₂ : W → P` of `f : W → A` and `g : W → B`, the *descent*
`[h; k] = π₁·h + π₂·k : P → W`, the *matrix* `M(u) : P → Q` of components `u₁₁ : A → X`, `u₁₂ : A → Y`,
`u₂₁ : B → X`, `u₂₂ : B → Y` (the unique map with `ι_k·M(u)·π'_l = u_{kl}`), and the *direct sum*
`f ⊕ g = M(f, 0, 0, g)`. Prove:

- `⟨f, g⟩` is the unique map `m` with `m·π₁ = f` and `m·π₂ = g`, and `[h; k]` the unique map `m` with
  `ι₁·m = h` and `ι₂·m = k`; maps into or out of `P` are equal once they agree after both projections or
  before both injections.
- `⟨f, g⟩·[h; k] = f·h + g·k`, `m·⟨f, g⟩ = ⟨m·f, m·g⟩` and `[h; k]·m = [h·m; k·m]`.
- `⟨f, g⟩·M(u) = ⟨f·u₁₁ + g·u₂₁, f·u₁₂ + g·u₂₂⟩` and `M(u)·[h; k] = [u₁₁·h + u₁₂·k; u₂₁·h + u₂₂·k]`.
- `M(u)·M(v) = M(w)` with `w_{kl} = u_{k1}·v_{1l} + u_{k2}·v_{2l}`; `M(1, 0, 0, 1) = 1_P` when the source
  and target data agree; `M` is a bijection from 2×2 matrices of maps to maps `P → Q`.
- Lifts, descents, matrices and direct sums are additive in their entries, and `K`-linear when `C` is
  `K`-linear.
- For isomorphisms `i : A ≅ X` and `j : B ≅ Y`, `i ⊕ j` is an isomorphism with inverse `i⁻¹ ⊕ j⁻¹`; for
  two data `s, s'` of the same `(A, B)`, `1 ⊕ 1 : s → s'` is an isomorphism commuting with all four legs,
  and for standard data it is Mathlib's `biprod.uniqueUpToIso`.
- On standard data the lift, descent and direct sum are Mathlib's `biprod.lift`, `biprod.desc` and
  `biprod.map` (`biprod.lift_eq`, `biprod.desc_eq`, and the projection formulas of `biprod.map` with the
  total identity); when `C` has binary biproducts, the matrix is `Biprod.ofComponents`, and the product
  formula is `Biprod.ofComponents_comp`; `1 ⊕ 1` with isomorphisms is `biprod.mapIso`.

Status: definitions, and the formulas T1 (OAI26lib,
BinSum.lean: BinSum, lift, desc, mat, map, mapIso, iso, lift_desc, mat_mat, mat_inj, map_map, std,
std_lift, std_desc, std_map). That a bilimit bicone satisfies the total identity is a deduction, cited
from Mathlib.

**Checks.**
- In abelian groups take `P = ℤ²` with the standard data `s` of `(ℤ, ℤ)` and the data `s'` on the same
  apex with the legs exchanged (`π'₁ = π₂`, `π'₂ = π₁`, `ι'₁ = ι₂`, `ι'₂ = ι₁`), again data of `(ℤ, ℤ)`.
  The comparison `1 ⊕ 1 : s → s'` sends `(x, y)` to `(y, x)`: it is the swap, not the identity of the
  apex, so a definition that compares two data by the identity of a common apex is wrong.
- With `u = (1, 0, 0, 0)` and `v = (0, 1, 0, 0)` on `(ℤ, ℤ)`, `M(u)·M(v) = M(0, 1, 0, 0)` while
  `M(v)·M(u) = 0`: the product formula is not symmetric in the two factors.

*Needs:* Mathlib `BinaryBicone`, `BinaryBiproductData`, `getBinaryBiproductData`,
`isBinaryBilimitOfTotal`, `IsBilimit.binary_total`, `hasBinaryBiproduct_of_total`, `biprod.lift`,
`biprod.desc`, `biprod.lift_eq`, `biprod.desc_eq`, `biprod.map`, `biprod.mapIso`,
`biprod.uniqueUpToIso`, `Biprod.ofComponents`, `Biprod.ofComponents_comp`,
`CategoryTheory.Preadditive.add_comp`, `CategoryTheory.Preadditive.comp_add`.

### 1.2 Matrix calculus over finite bicones with a total identity

Let `(A_j)_{j∈J}` and `(B_k)_{k∈K'}` be families of objects, `P` a bicone over the first and `Q` a bicone
over the second (Mathlib `Bicone`), and `S ⊆ J`, `T ⊆ K'` finite subsets with `Σ_{j∈S} π_j·ι_j = 1_P` and
`Σ_{k∈T} π_k·ι_k = 1_Q`. Prove:

- `A_j` is a zero object for `j ∉ S` and `B_k` for `k ∉ T` (since `ι_j = ι_j·Σ_{i∈S} π_i·ι_i = 0`); for
  finite families one takes `S = J` and `T = K'`.
- `φ ↦ (ι_j·φ·π_k)_{j,k}` is a bijection from maps `P → Q` to matrices of maps `A_j → B_k`, with inverse
  `u ↦ Σ_{j∈S, k∈T} π_j·u_{jk}·ι_k`; it is additive, `K`-linear when `C` is, sends `1_P` to the Kronecker
  matrix when `Q = P`, and sends a composite `P → Q → Q'` (with `Q'` a further such bicone) to the matrix
  product `(u·v)_{jl} = Σ_{k∈T} u_{jk}·v_{kl}`.
- `P` is a coproduct of the `A_j` and `Q` a product of the `B_k`; composing their universal properties
  (Mathlib `IsColimit.homIso`, `IsLimit.homIso`), the bijection holds for any product `Q` of the `B_k`,
  with inverse sending `u` to the map whose `k`-th projection is `Σ_{j∈S} π_j·u_{jk}`.
- `Σ_{k∈T} g_k·ι_k` is the unique `f : W → Q` with `f·π_k = g_k` for all `k`, and dually
  `Σ_{j∈S} π_j·h_j` is the unique `f : P → W` with `ι_j·f = h_j` for all `j`.
- For `J = K'` and `S = T`, the direct sum `Σ_{j∈S} π_j·f_j·ι_j` has entries `δ_{jk}·f_j`; when every
  `f_j` is invertible it is invertible, with inverse the direct sum of the `f_j⁻¹`.
- On chosen finite biproducts the bijection is Mathlib's `biproduct.matrixEquiv`, the inverse is
  `biproduct.matrix`, and the lift, descent and composition formulas are `biproduct.lift_matrix`,
  `biproduct.matrix_desc`, `biproduct.matrix_map` and `biproduct.map_matrix`.

The binary calculus of 1.1 is the case `J = K' = {1, 2}`.

Status: general statement; OAI26lib proves the binary case (BinSum.lean: mat_inj, mat_eta, mat_mat,
lift_mat, mat_desc, mapIso). Route T1: extensionality from the total identity; injectivity by
extensionality, surjectivity through `Σ π_j·u_{jk}·ι_k`; the formulas by bilinearity and the bicone
identities.

**Checks.**
- For `J = ∅` the total identity reads `1_P = 0`, so `P` is a zero object, and maps `P → Q` form a
  single point, matching the single empty matrix.
- With `J = {1, 2}` and `S = {1}`, the total identity `π₁·ι₁ = 1_P` forces `A_2` to be zero:
  `ι₂ = ι₂·π₁·ι₁ = 0` since `ι₂·π₁ = 0`, so `1_{A_2} = ι₂·π₂ = 0`. In abelian groups the apex `ℤ` with
  `π₁ = ι₁ = 1` is such a bicone over `(ℤ, 0)` and over no `(ℤ, A_2)` with `A_2` nonzero.

*Needs:* 1.1; Mathlib `Bicone`, `isBilimitOfTotal`, `IsBilimit.total`, `IsColimit.homIso`,
`IsLimit.homIso`, `biproduct.matrix`, `biproduct.matrixEquiv`, `biproduct.lift_matrix`,
`biproduct.matrix_desc`, `biproduct.matrix_map`, `biproduct.map_matrix`.

### 1.3 Image data under additive functors

Let `F : C → D` be additive. Prove that `F` carries binary biproduct data `s` of `(A, B)` to binary
biproduct data `F(s)` of `(F A, F B)` (Mathlib `Functor.mapBinaryBicone`, with
`isBinaryBilimitOfPreserves` and `Functor.preservesFiniteBiproductsOfAdditive`), and carries lifts,
descents, matrices and direct sums entrywise: `F⟨f, g⟩ = ⟨F f, F g⟩`, `F[h; k] = [F h; F k]`,
`F M(u) = M(F u)` and `F(f ⊕ g) = F f ⊕ F g`, each computed with the image data. On chosen biproducts
these are Mathlib's `biprod.map_lift_mapBiprod` and `biprod.mapBiprod_hom_desc`, and the comparison
`F(A ⊞ B) ≅ F A ⊞ F B` of `Functor.mapBiprod` is `1 ⊕ 1` from the image data to the standard data.

Status: T1 (OAI26lib, BinSum.lean: image, image_lift, image_desc, image_mat, image_map).

*Needs:* 1.1; Mathlib `Functor.mapBinaryBicone`, `isBinaryBilimitOfPreserves`,
`Functor.preservesFiniteBiproductsOfAdditive`, `Functor.mapBiprod`, `biprod.map_lift_mapBiprod`,
`biprod.mapBiprod_hom_desc`.

### 1.4 Exchange of summands and transport along isomorphisms

Prove, for data `s` of `(A, B)` with apex `P`:

- (a) *Exchange.* `(P; π₂, π₁, ι₂, ι₁)` is binary biproduct data of `(B, A)`: the two terms of the total
  identity commute. For limit cones this is `IsLimit.whiskerEquivalence` along the exchange of the two
  indices, and for chosen biproducts Mathlib's `biproduct.reindex`.
- (b) *Transport.* For isomorphisms `α : A ≅ X`, `β : B ≅ Y` and `ι : P ≅ Z`,
  `(Z; ι⁻¹·π₁·α, ι⁻¹·π₂·β, α⁻¹·ι₁·ι, β⁻¹·ι₂·ι)` is binary biproduct data of `(X, Y)`. The summand case
  (`ι = 1`) is Mathlib's `BinaryBiproductData.ofIso` and the apex case (`α = β = 1`) follows from
  `IsLimit.ofIsoLimit` and its dual; with zero morphisms, a binary bicone isomorphic in summands and apex
  to a bilimit one is bilimit.
- (c) *Change of summands over a family* (general statement). With zero morphisms, a bicone
  `(T; π_x, ι_x)` over a family `(X_x)` and isomorphisms `α_x : X_x ≅ Y_x` give the bicone
  `(T; π_x·α_x, α_x⁻¹·ι_x)` over `(Y_x)` with the same idempotents `π_x·ι_x`; so in preadditive `C` a total
  identity `Σ_{x∈S} π_x·ι_x = 1_T` over a finite `S` persists.

Status: T1 (OAI26lib, BinSum.lean: swap, changeLegs, changePt). The family version (c) is a general
statement; the exchange (a) is direct from the total identity; the apex change and the binary summand
change are cited from Mathlib.

*Needs:* 1.1; Mathlib `Bicone`, `BinaryBiproductData.ofIso`, `BinaryBicone.ofIso`,
`IsLimit.ofIsoLimit`, `IsLimit.whiskerEquivalence`, `biproduct.reindex`.

### 1.5 Components of a natural transformation at a preserved limit

Let `F, G : C → D` be functors, `α : F → G` a natural transformation, and `s` a cone with apex `P` over
`L : J → C` such that `G(s)` is a limit cone. Prove that `α_P` is the unique `u : F(P) → G(P)` with
`u·G(s_j) = F(s_j)·α_{L(j)}` for all `j`, that is, the map of limit cones given by Mathlib
`IsLimit.map` from `F(s)` and the whiskering of `α`. Instance: for additive `F` and `G` and data `s` of
`(A, B)`, `α_P = α_A ⊕ α_B` from the image data `F(s)` to `G(s)` (1.3).

Status: general statement; OAI26lib proves the binary instance (BinSum.lean: image_naturality). Route
T1: naturality makes `α_P` a cone map, then uniqueness.

*Needs:* 1.1, 1.3; Mathlib `IsLimit.map`, `IsLimit.hom_ext`.

### Examples

- The standard data `ℤ ⊞ ℤ` in abelian groups and the exchanged data on the same apex (1.1, Checks).
- The matrix `M(1, 1, 0, 1)` on `ℤ ⊞ ℤ` is invertible with inverse `M(1, −1, 0, 1)`: by the product
  formula their product is `M(1, 0, 0, 1) = 1`.

### Dependencies

1.1 needs Mathlib only. 1.2 and 1.4 need 1.1. 1.3 needs 1.1. 1.5 needs 1.1 and 1.3.

## Layer 2: Paired complexes and their assembled cochain complexes

### 2.1 Block data, the differential identities and intertwiners

Define block data on lanes `R` as in the Conventions. Block data on `R` form an abelian group
componentwise, and a `K`-module when `C` is `K`-linear. A lanewise family `f_i : R_i → S_i`
*intertwines* block data `x` on `R` with `y` on `S` if `f_i·y_{t,i} = x_{t,i}·f_{t(i)}` for every tag
`t` and every `i`.

Let `Q_I` be the quiver with vertex set `I` and arrows `a_i, c_i : i → i + 1`, `b_i : i → i + 2` and
`p_i : i → i`. Block data on `R` are the same as representations of `Q_I` with vertex objects `R_i`,
that is prefunctors `Q_I → C`, equivalently functors from the path category `Paths(Q_I)` to `C` (Mathlib
`Paths.lift`, `Paths.lift_unique`); the differential identities are the four relations
`ρ_I` given at each `i` by the combinations of parallel paths `a_i a_{i+1} + b_i p_{i+2}`,
`a_i b_{i+1} + b_i c_{i+2}`, `p_i a_i + c_i p_{i+1}` and `p_i b_i + c_i c_{i+1}`; and intertwiners are the
natural transformations, checked on arrows (Mathlib `Paths.liftNatTrans`). Prove:

- identities and composites of intertwiners intertwine; intertwiners from `x` to `y` form an abelian
  group, a `K`-module when `C` is `K`-linear;
- `β_R` satisfies the differential identities, and every lanewise family intertwines `β_R` with `β_S`;
- a family intertwining `x` with `y` and `x'` with `y'` intertwines `x ± x'` with `y ± y'`;
- if `f` intertwines `x` with `y` and every `f_i` is invertible, `(f_i⁻¹)` intertwines `y` with `x` (a
  natural transformation with invertible components has the natural inverse, Mathlib
  `NatIso.isIso_of_isIso_app`).

Status: definitions, and the rest T1 (OAI26lib, Blocks.lean:
Blocks, IsDiff, Inter, Inter.id, Inter.comp, Inter.add, Inter.smul, Inter.inv; Tag.lean: Tag, get, Inter.get,
Inter.of_get; Sandwich.lean: basic, basic_isDiff, basic_inter, Inter.add_blocks, Inter.sub_blocks). The
description as functors on a path category with natural transformations is a deduction.

**Checks.**
- On `I = ℤ` with every lane `ℤ` in abelian groups, the constant block data `a = 1`, `b = 1`, `c = −1`,
  `p = −1` satisfy all four identities (`1 − 1`, `1 − 1`, `−1 + 1`, `−1 + 1`), although `a_i·a_{i+1} = 1`:
  a definition asking `(R, a)` to be a complex on its own is wrong.
- The constant data `a = c = 1`, `b = p = 0` on the same lanes fail the first identity (`a·a = 1`), and
  the data `a = c = b = 0`, `p` arbitrary, satisfy all four.

*Needs:* Mathlib `CategoryTheory.Preadditive`, `CategoryTheory.Linear`, `Pi.commGroup`, `Pi.module`,
`Paths.lift`, `Paths.lift_unique`, `Paths.liftNatTrans`, `CategoryTheory.NatTrans`,
`NatIso.isIso_of_isIso_app`, `NatIso.isIso_inv_app`, `cancel_epi`.

### 2.2 Block data under functors

For a functor `F : C → D`, let `F(x)` be the block data `(F x_{t,i})` on the lanes `F(R_i)`. Prove:

- `F` carries intertwiners to intertwiners, and conversely when `F` is faithful;
- for `D` preadditive and `F` additive, `F(β_R) = β_{F R}`, `x ↦ F(x)` is additive, and `F(x)` satisfies
  the differential identities when `x` does, conversely when `F` is faithful;
- for `C`, `D` and `F` linear over `K`, `F(λ·x) = λ·F(x)`.

Status: T1 (OAI26lib, Blocks.lean: Blocks.map, map_add, map_smul, IsDiff.map, isDiff_map_iff,
Inter.map, inter_map_iff; Sandwich.lean: map_basic).

*Needs:* 2.1; Mathlib `Functor.Additive`, `Functor.Linear`, `Functor.map_injective`,
`Functor.map_comp`.

### 2.3 Detection of relations in quiver representations

Let `Q` be a quiver, `C` preadditive and `ρ` a set of relations, finite `ℤ`-linear combinations of
parallel paths, with the notion of a representation satisfying `ρ` of
QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations). For a representation `V` of `Q` in `C`
prove (general statement):

- (1) If, for every vertex `w` and every `u : A → V(w)`, `u·f_w = 0` for all natural `f : V → W` with `W`
  satisfying `ρ` implies `u = 0`, then `V` satisfies `ρ`.
- (2) Dually, if for every vertex `v` and every `u : V(v) → A`, `f_v·u = 0` for all natural `f : W → V`
  with `W` satisfying `ρ` implies `u = 0`, then `V` satisfies `ρ`.
- (3) If `W` satisfies `ρ` and a natural `f : V → W` has monic components, then `V` satisfies `ρ`.
- (4) If `W` satisfies `ρ` and a natural `f : W → V` has epic components, then `V` satisfies `ρ`.

The instance used below is `Q_I` with the relations `ρ_I` of 2.1: block data `x` satisfy the
differential identities as soon as the intertwiners from `x` to paired complexes are jointly monic at
every lane, or the intertwiners into `x` jointly epic.

Status: T1; (1)–(4) general statement, of which OAI26lib proves the instance (Sandwich.lean:
IsDiff.of_jointly_mono, IsDiff.of_jointly_epi, IsDiff.of_mono, IsDiff.of_epi). Route: for a relation
`r` from `v` to `w`, `u = r(V)` satisfies `r(V)·f_w = f_v·r(W) = 0`; (2) is dual; (3) and (4) cancel.

**Checks.**
- In abelian groups, the map from any representation `V` to the zero representation has epic components
  and the zero representation satisfies every relation; so (3) fails with "monic" replaced by "epic", and
  dually (4) fails for `0 → V`. Block data violating the differential identities (the second example of
  2.1) witness both.

*Needs:* 2.1; QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); Mathlib `cancel_epi`, `cancel_mono`.

### 2.4 Biproduct choices and the assembled operator

For block data `x` on `R`, indices with `i + 1 = j`, `j = j'`, `j + 1 = k`, and data `s` of `(R_i, R_j)`
and `t` of `(R_{j'}, R_k)`, define the *matrix of `x` from `s` to `t`*: the matrix (1.1) with components
`a_i`, `b_i`, `p_j`, `c_j`, each composed with the lane identifications along these equalities. For a
biproduct choice `σ`, the *assembled operator* `d_j(x, σ) : σ_j → σ_{j+1}` is the matrix from `σ_j` to
`σ_{j+1}` at `i = j − 1`. Prove that it is additive in `x`, `K`-linear when `C` is, and that its
components are `a_{j−1}`, `b_{j−1}`, `p_j`, `c_j` in the listing of the Conventions.

Status: a definition, with additivity and linearity T1 (OAI26lib,
Blocks.lean: Sums, std, block, block', d, add_d, smul_d).

**Checks.**
- The witness of the Conventions: with `R_0 = ℤ`, `p_0 = 2` and all other lanes zero, the only nonzero
  operator is `d_0`, whose component from the summand `R_0` of `σ_0` to the summand `R_0` of `σ_1` is
  `2`.

*Needs:* 1.1, 2.1; Mathlib `BinaryBiproductData`, `getBinaryBiproductData`, `eqToHom`.

### 2.5 Square zero and intertwining

Let `x` be block data on `R` and `σ` any biproduct choice. Prove:

- (a) `x` satisfies the differential identities if and only if `d_j(x, σ)·d_{j+1}(x, σ) = 0` for every
  `j`. More finely, for data `s, t, u` of consecutive pairs (`i + 1 = j`, `j + 1 = k`, `k + 1 = l` up to
  equalities), the composite of the matrices of `x` from `s` to `t` and from `t` to `u` vanishes if and
  only if `a_i·a_{i+1} + b_i·p_{i+2}`, `a_i·b_{i+1} + b_i·c_{i+2}`, `p_j·a_j + c_j·p_{j+1}` and
  `p_j·b_j + c_j·c_{j+1}` vanish.
- (b) Let `y` be block data on `S`, `τ` a choice for `S` and `f_i : R_i → S_i`. Then `f` intertwines `x`
  with `y` if and only if `(f_{j−1} ⊕ f_j)·d_j(y, τ) = d_j(x, σ)·(f_j ⊕ f_{j+1})` for every `j`. More
  finely, for single matrices `M` of `x` (from `s` to `t`) and `N` of `y` (from `s'` to `t'`),
  `(f_i ⊕ f_j)·N = M·(f_{j'} ⊕ f_k)` if and only if `f_i·a'_i = a_i·f_{i+1}`, `f_j·p'_j = p_j·f_j`,
  `f_i·b'_i = b_i·f_{i+2}` and `f_j·c'_j = c_j·f_{j+1}`.

Status: T1 (OAI26lib, Blocks.lean: block'_sq_iff, IsDiff.d_sq, isDiff_iff, block'_inter_iff, Inter.d,
inter_iff). Route: substitute the index equalities, then compare entries (1.1); for the converses, the
identities with first index `i` come from `j = i + 1` and those with `p` first from `j = i`.

**Checks.**
- For the constant data `(1, 1, −1, −1)` of 2.1 on `I = ℤ`, `d_j(u, v) = (u − v, u − v)` and
  `d_{j+1}(u − v, u − v) = (0, 0)`; its cohomology vanishes (kernel and image are both the diagonal).
- For `I = 0` the single operator on `R ⊕ R` has components `a, b, p, c`; its square vanishes exactly
  when the four identities hold for the single lane, with `a` and `c` loops.

*Needs:* 1.1, 2.1, 2.4; Mathlib `biproduct.map_matrix`, `biproduct.matrix_map`.

### 2.6 The assembled cochain complex of block data

For block data `x` satisfying the differential identities and a biproduct choice `σ`, define `K(x, σ)`:
the cochain complex over `ComplexShape.up I` with the apex of `σ_j` in degree `j` and differential
`d_j(x, σ)` from `j` to `j + 1`, zero between other degrees (Mathlib `CochainComplex.of`, with classical
decidable equality on `I`); `K(x)` uses the standard choice when `C` has binary biproducts. Prove that
the differential of `K(x, σ)` from `j` to `j + 1` is `d_j(x, σ)`, and that the term of `K(x)` in degree
`j` is `R_{j−1} ⊞ R_j`.

Status: a definition, with the differential formula T1 (OAI26lib, Complex.lean:
Blocks.complex', complex'_d, Blocks.complex, complex_X, complex_d).

**Checks.**
- If `b = 0` and `p = 0`, the identities say that `(R, a)` and `(R, c)` are complexes, and `K(x, σ)` is
  the direct sum of `(R, c)` (the summands `R_j` in degree `j`) and of `(R, a)` moved up one degree (the
  summands `R_{j−1}` in degree `j`), without signs.
- If `1 = 0`, `K(x, σ)` is a single object `σ_0` with an endomorphism of square zero, and `K(x, σ)` is
  exact at `0` exactly when the kernel of `d_0` equals its image.

*Needs:* 2.4, 2.5; Mathlib `CochainComplex.of`, `ComplexShape.up`, `BinaryBiproduct.bicone`.

### 2.7 The category of paired complexes

A *paired complex* `X` over `(C, I)` consists of lanes `R(X)` and block data `x(X)` on them satisfying
the differential identities; a morphism `X → Y` is an intertwiner, determined by its components `f_i`.
Prove:

- paired complexes form a category `Pair(C, I)`, preadditive with componentwise operations and
  `K`-linear when `C` is `K`-linear;
- each lane evaluation `ev_i : Pair(C, I) → C` is additive, and `K`-linear when `C` is;
- a morphism is an isomorphism if and only if every component is, the inverse having components
  `f_i⁻¹`; isomorphisms `e_i : R_i(X) ≅ R_i(Y)` whose forward maps intertwine `x(X)` with `x(Y)` give an
  isomorphism `X ≅ Y` with components `e_i`.

Status: T1 (OAI26lib, Pair.lean: Pair, Hom, hom_ext, the Preadditive and Linear instances, eval,
isIso_of_components, isoOfComponents).

**Checks.**
- For `I = 0`, `Pair(C, 0)` is the category of objects `R` with four endomorphisms `a, b, c, p`
  satisfying the four identities, and morphisms commuting with all four.
- Lanewise isomorphisms that do not intertwine give no isomorphism: on one lane `ℚ` over `I = 0`, the
  data `a = 1, b = −1, c = −1, p = 1` and `a = −1, b = −1, c = 1, p = 1` are both paired complexes (the
  Check of 6.3), and no nonzero scalar `λ` intertwines them, since `λ·(−1) = 1·λ` forces `λ = 0`.

*Needs:* 2.1; Mathlib `CategoryTheory.Preadditive`, `CategoryTheory.Linear`,
`NatIso.isIso_of_isIso_app`.

### 2.8 Paired complexes as representations of a quiver with relations

Prove that `Pair(C, I)` is equivalent to the full subcategory of `Paths(Q_I) ⥤ C` on the
representations satisfying the relations `ρ_I` of 2.1, by an equivalence that commutes with the
evaluations at the vertices and is additive, and `K`-linear when `C` is. Consequently the preadditive and
linear structures of 2.7 are those of the full subcategory of the functor category (Mathlib
`functorCategoryPreadditive`, `functorCategoryLinear`), and general results on representations with
relations apply to paired complexes.

Status: deduction (no declaration in OAI26lib). Route T1: a functor on `Paths(Q_I)` is determined by its
values on arrows (Mathlib `Paths.lift`, `Paths.lift_unique`), natural transformations by their
components (`Paths.liftNatTrans`), and the relations are the differential identities (2.1).

*Needs:* 2.1, 2.7; QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); Mathlib `Paths.lift`, `Paths.lift_unique`, `Paths.liftNatTrans`, `ObjectProperty.FullSubcategory`, `functorCategoryPreadditive`, `functorCategoryLinear`.

### 2.9 Induced functors and transformations

For `D` preadditive and `F : C → D` additive, define `F_* : Pair(C, I) → Pair(D, I)` by lanes
`F(R_i(X))`, blocks `F(x(X))` (2.2) and components `F(f_i)`. Prove: `F_*` is additive, `K`-linear when
`D` and `F` are, faithful if `F` is, and full if `F` is full and faithful; `(1_C)_* = 1` and
`(F ⋙ H)_* = F_* ⋙ H_*`. For additive `F, G`, a natural transformation `α : F → G` gives
`α_* : F_* → G_*` with components `α` at the lanes, invertible with inverse `(α⁻¹)_*` when `α` is.

Status: T1 (OAI26lib, Pair.lean: map, mapHom, mapFunctor, mapNatTrans, mapNatIso and the instances
Additive, Linear, Faithful, Full).

*Needs:* 2.2, 2.7; Mathlib `Functor.whiskeringRight`, `Functor.FullyFaithful.whiskeringRight`,
`NatIso.ofComponents`.

### 2.10 The assembly functor

For a paired complex `X` and a choice `σ` for `R(X)`, let `K(X, σ) = K(x(X), σ)` (2.6). For
`f : X → Y` and a choice `τ` for `R(Y)`, define the chain map `K(f) : K(X, σ) → K(Y, τ)`, equal to
`f_{j−1} ⊕ f_j : σ_j → τ_j` in degree `j` (a chain map by 2.5(b)). Prove:

- `K(1_X) = 1` for equal choices, `K(f)·K(g) = K(f·g)`, and `f ↦ K(f)` is injective;
- `X ≅ Y` gives `K(X, σ) ≅ K(Y, τ)`; in particular `K(X, σ) ≅ K(X, σ')` with components `1 ⊕ 1`;
- choices `s(X)` for all `X` give a faithful additive functor `K_s : Pair(C, I) → CochainComplex C I`,
  `K`-linear when `C` is `K`-linear, and any two families of choices give naturally isomorphic functors,
  with components `1 ⊕ 1`;
- with binary biproducts in `C`, `K` uses the standard choice and `K(f)_j = biprod.map f_{j−1} f_j`.

Status: T1 (OAI26lib, Complex.lean: complexMap', complexMap'_comp, complexMap'_injective,
complexMapIso', changeSums, complexFunctor', complexFunctor, complexFunctor_map_f and the instances
Faithful, Additive, Linear).

**Checks.**
- `K` is not full. For `X = β_R` with every lane `ℤ` over `I = ℤ`, `d_j(u, v) = (v, 0)`, and
  `(u, v) ↦ (α_j u + γ_j v, α_{j+1} v)` is a chain map for all integers `α_j, γ_j`; for `γ_j ≠ 0` it is
  not of the form `K(f)`, whose degree-`j` component is `(u, v) ↦ (f_{j−1} u, f_j v)`.
- For the two data of `(ℤ, ℤ)` of the Checks of 1.1, used in one degree of two choices for lanes `ℤ`,
  the comparison `K(X, σ) ≅ K(X, σ')` is the swap in that degree, not an equality.

*Needs:* 1.1, 2.5, 2.6, 2.7; Mathlib `CochainComplex.ofHom`, `HomologicalComplex.Hom.isoOfComponents`,
`biprod.map`.

### 2.11 Assembly and additive functors

Let `F : C → D` be additive, `σ` a choice for `R(X)` and `τ` a choice for `R(F_* X)`. Prove that `F`
applied degreewise to `K(X, σ)` (Mathlib `Functor.mapHomologicalComplex`) is isomorphic to
`K(F_* X, τ)`, in degree `j` by `1 ⊕ 1` from the image data `F(σ_j)` (1.3) to `τ_j`, and that for
`f : X → Y` and choices on `R(X)`, `R(Y)`, `R(F_* X)`, `R(F_* Y)` these isomorphisms carry `F(K(f))` to
`K(F_* f)`. With binary biproducts in `C` and `D`, this gives a natural isomorphism
`K ⋙ F.mapHomologicalComplex ≅ F_* ⋙ K`, whose degree-`j` forward component has components `F(π₁)`,
`F(π₂)` into `F R_{j−1} ⊞ F R_j` (`biprod.lift`) and whose inverse is `biprod.desc` of `F(ι₁)`, `F(ι₂)`.

Status: T1 (OAI26lib, Complex.lean: complexCompare', complexCompare'_naturality, complexCompare,
complexCompare_hom_app_f, complexCompare_inv_app_f).

*Needs:* 1.3, 1.5, 2.9, 2.10; Mathlib `Functor.mapHomologicalComplex`,
`HomologicalComplex.Hom.isoOfComponents`, `NatIso.ofComponents`, `biprod.lift`, `biprod.desc`.

### Examples

- The basic paired complex `β_R` on any lanes, with `K(β_R, σ)` contractible (4.6).
- Zero pivots with `b = 0`: two complexes `(R, a)` and `(R, c)` side by side (2.6, Checks).
- Over `I = 0`: one object with four endomorphisms satisfying the four identities.

### Dependencies

2.1 needs Mathlib only; 2.2 needs 2.1; 2.3 needs 2.1 and QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); 2.4 needs 1.1 and 2.1;
2.5 needs 1.1, 2.1 and 2.4; 2.6 needs 2.4 and 2.5; 2.7 needs 2.1; 2.8 needs 2.1, 2.7 and
QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); 2.9 needs 2.2 and 2.7; 2.10 needs 1.1, 2.5, 2.6 and
2.7; 2.11 needs 1.3, 1.5, 2.9 and 2.10.

## Layer 3: Limits, colimits and exactness of paired complexes

### 3.1 Joint reflection of limits and detection of zero objects

Prove (general statements):

- (a) Let functors `E_i : A → B_i` jointly reflect limit cones of shape `J'`: a cone `c` over a diagram
  `J' → A` is a limit cone whenever every `E_i(c)` is. Then for every functor `G : D → A` and every
  diagram `L : J' → D`, if every `G ⋙ E_i` preserves the limit of `L`, so does `G`. Dually for colimits.
  The evaluations of a functor category jointly reflect limits and colimits (Mathlib
  `evaluationJointlyReflectsLimits`, `evaluationJointlyReflectsColimits`).
- (b) Let `A` and every `B_i` be preadditive and the `E_i` additive and jointly faithful. Then `X` is a
  zero object if and only if every `E_i(X)` is; no zero object is assumed. When `A` has a zero object and
  the `E_i` jointly reflect isomorphisms this is Mathlib's `JointlyReflectIsomorphisms.isZero_iff`.

Status: general statements; OAI26lib proves the instances for the lane evaluations (Pair/Limits.lean:
preservesLimit_of_eval, preservesColimit_of_eval, isZero_iff). Route T2: for (a), each `E_i(G(c))` is a
limit; for (b), `1_X = 0` if and only if every `E_i(1_X) = 0`.

**Checks.**
- Joint faithfulness in (b) is needed: the zero functor from abelian groups to abelian groups sends `ℤ`
  to a zero object, and `ℤ` is not zero.

*Needs:* Mathlib `evaluationJointlyReflectsLimits`, `evaluationJointlyReflectsColimits`,
`preservesLimit_of_preserves_limit_cone`, `IsZero.iff_id_eq_zero`,
`JointlyReflectIsomorphisms.isZero_iff`.

### 3.2 Limits and colimits are computed lane by lane

Let `F : J → Pair(C, I)` be a diagram. For each tag `t` and lane `i`, the blocks form a natural
transformation `ev_i → ev_{t(i)}` with components `x_{t,i}(X)`. Prove:

- (a) a cone `s` over `F` is a limit cone as soon as every `ev_i(s)` is; read through 2.8, this is
  Mathlib's `evaluationJointlyReflectsLimits` for a full subcategory of a functor category (a
  deduction);
- (b) given limit cones `s_i` over `F ⋙ ev_i`, the maps of limit points induced by the transformations of
  the tags whiskered by `F` (Mathlib `IsLimit.map`) are block data on the lanes `(apex of s_i)_i`
  satisfying the differential identities (2.3(1)); the legs of the `s_i` are intertwiners, and the cone
  so obtained is a limit cone by (a). Hence `F` has a limit when every `F ⋙ ev_i` has one, and each
  `ev_i` preserves it;
- (c) if `C` has limits of shape `J` (finite limits), so has `Pair(C, I)`, and every `ev_i` preserves
  them; if moreover `D` is preadditive and `G : C → D` is additive and preserves them, `G_*` (2.9)
  preserves them, by 3.1(a);
- (d) the duals of (a)–(c) for colimits, using 2.3(2) and Mathlib `evaluationJointlyReflectsColimits`.

Status: T2 (OAI26lib, Pair/Limits.lean: slot, isLimitOfEval, limBlocks, ofLimit, isLimitOfLimit, the
HasLimitsOfShape, HasFiniteLimits, PreservesLimitsOfShape and PreservesFiniteLimits instances for
Pair and mapFunctor, and their colimit duals). Route: lanewise lifts, as in Mathlib's
`HomologicalComplex.isLimitOfEval`; block equations by naturality of `x_{t,i}` after each leg;
factorisation and uniqueness lane by lane.

**Checks.**
- The empty diagram: a terminal paired complex has zero lanes, and every paired complex with zero lanes
  is terminal.

*Needs:* 2.3, 2.7, 2.9, 3.1; Mathlib `IsLimit.map`, `HomologicalComplex.isLimitOfEval`,
`HomologicalComplex.isColimitOfEval`, `evaluationJointlyReflectsLimits`,
`evaluationJointlyReflectsColimits`, `combinedIsColimit`, `preservesLimit_of_preserves_limit_cone`;
Tau Ceti `TauCeti.additiveFunctor_isClosedUnderLimitsOfShape`,
`TauCeti.additiveFunctor_isClosedUnderColimitsOfShape`.

### 3.3 Zero objects, monomorphisms and epimorphisms

Prove: a paired complex is zero if and only if every lane is (3.1(b)); a morphism with monic (epic)
components is monic (epic); and if `C` has finite limits (finite colimits), a morphism is monic (epic) if
and only if every component is (Mathlib `JointlyFaithful.jointlyReflectMonomorphisms`,
`JointlyReflectMonomorphisms.mono_iff` and their duals, the `ev_i` preserving pullbacks and pushouts by
3.2).

Status: T2; the zero-object criterion is a general statement (3.1(b)) (OAI26lib, Pair/Limits.lean:
isZero_iff, mono_of_lanes, mono_iff, epi_of_lanes, epi_iff).

*Needs:* 2.7, 3.1, 3.2; Mathlib `JointlyFaithful.jointlyReflectMonomorphisms`,
`JointlyFaithful.jointlyReflectEpimorphisms`, `JointlyReflectMonomorphisms.mono_iff`,
`JointlyReflectEpimorphisms.epi_iff`, `cancel_mono`, `cancel_epi`.

### 3.4 Abelian structure and lanewise exactness

Let `C` be abelian. Prove that `Pair(C, I)` is abelian: a monomorphism is the kernel of its cokernel and
an epimorphism the cokernel of its kernel, computed lane by lane (Mathlib
`Abelian.isLimitMapConeOfKernelForkOfι`, `Abelian.isColimitMapCoconeOfCokernelCoforkOfπ` with 3.2).
Prove that a short complex in `Pair(C, I)` is exact (short exact) if and only if its image under every
`ev_i` is. The general form is Mathlib's: if `𝒜` is abelian and functors `E_k` from `𝒜` to abelian
categories preserve finite limits and finite colimits and are jointly faithful, they jointly reflect
isomorphisms (`JointlyFaithful.jointlyReflectsIsomorphisms`), and a short complex is exact (short exact)
if and only if every `E_k` of it is (`JointlyReflectIsomorphisms.exact_iff`,
`JointlyReflectIsomorphisms.shortExact_iff`). Through 2.8, the abelian structure is also an instance of
3.5 (a deduction).

Status: T2; the exactness criterion in its general form is cited from Mathlib (OAI26lib,
Pair/Limits.lean: the IsNormalMonoCategory, IsNormalEpiCategory and Abelian instances, exact_iff,
shortExact_iff).

**Checks.**
- For `C` abelian groups and `I = ℤ`, the morphism `2 : X → X` on the paired complex with every lane `ℤ`
  and the constant data `(1, 1, −1, −1)` of 2.1 is a monomorphism whose cokernel has every lane `ℤ/2`
  with the reduced blocks; the short complex `X → X → X/2X` is short exact lane by lane.

*Needs:* 2.7, 3.2, 3.3; Mathlib `CategoryTheory.Abelian`, `Abelian.isLimitMapConeOfKernelForkOfι`,
`Abelian.isColimitMapCoconeOfCokernelCoforkOfπ`, `JointlyFaithful.jointlyReflectsIsomorphisms`,
`JointlyReflectIsomorphisms.exact_iff`, `JointlyReflectIsomorphisms.shortExact_iff`,
`ShortComplex.exact_iff_isZero_homology`.

### 3.5 Additive functors into an abelian category

For a small preadditive category `A` and an abelian category `𝒞`, the category `A ⥤+ 𝒞` of additive
functors is abelian, with kernels, cokernels and homology computed objectwise, and a short complex in it
is exact (short exact) if and only if its evaluation at every object of `A` is. The abelian structure is
the library's: Mathlib's abelian instance for a full subcategory closed under kernels and cokernels,
containing zero and closed under finite products (`CategoryTheory/Abelian/Subcategory.lean`), applied to
Mathlib's `additiveFunctor` inside `A ⥤ 𝒞` with `Abelian.functorCategoryAbelian` and the Tau Ceti
closure instances for `additiveFunctor` (zero, kernels, cokernels, finite products,
`TauCeti.additiveFunctor_isClosedUnderLimitsOfShape`,
`TauCeti.additiveFunctor_isClosedUnderColimitsOfShape`); no smallness of `A` is used. State and prove the
exactness criterion: the evaluations at the objects of `A`, composed with the inclusion into `A ⥤ 𝒞`,
preserve finite limits and finite colimits and are jointly faithful, so Mathlib's
`JointlyReflectIsomorphisms.exact_iff` and `JointlyReflectIsomorphisms.shortExact_iff` apply; for the
whole functor category the exactness criterion is Tau Ceti's `ShortComplex.exact_iff_evaluation`.

Status: general statement (no declaration in OAI26lib); the abelian structure is cited, the exactness
criterion is the corollary stated here.

**Checks.**
- For `A` the one-object category of the ring `ℤ`, additive functors into abelian groups are abelian
  groups, and the criterion is the usual exactness of abelian groups; Tau Ceti's
  `TauCeti.ModCat` with its abelian instance is the case of `Aᵒᵖ` and target abelian groups.

*Needs:* Mathlib `Abelian.functorCategoryAbelian`, `additiveFunctor`,
`JointlyFaithful.jointlyReflectsIsomorphisms`, `JointlyReflectIsomorphisms.exact_iff`,
`JointlyReflectIsomorphisms.shortExact_iff`; Tau Ceti
`TauCeti.additiveFunctor_isClosedUnderLimitsOfShape`,
`TauCeti.additiveFunctor_isClosedUnderColimitsOfShape`, `ShortComplex.exact_iff_evaluation`.

### Examples

- Abelian groups with `I = ℤ`: kernels, cokernels and images of morphisms of paired complexes are formed
  lane by lane with the induced blocks.

### Dependencies

3.1 needs Mathlib only; 3.2 needs 2.3, 2.7, 2.9 and 3.1; 3.3 needs 2.7, 3.1 and 3.2; 3.4 needs 2.7, 3.2
and 3.3; 3.5 needs Mathlib and Tau Ceti only.

## Layer 4: Compression, expansion and homotopy equivalences

### 4.1 The Hom action on block data

For block data `x` on `R` and lanewise maps `s_j : S_j → R_j`, `q_j : R_j → S_j`, let `x[s, q]` be the
block data on `S` whose `t`-block at `j` is `s_j·x_{t,j}·q_{t(j)}`; blockwise this is the action of the
Hom bifunctor (Mathlib `yoneda`, `coyoneda`), additive in `x` (`preadditiveCoyoneda`). Prove:

- `x[1, 1] = x`, `x[s, q][s', q'] = x[s'·s, q·q']` and `F(x[s, q]) = (F x)[F s, F q]` for every functor
  `F`;
- *transport*: if `f` intertwines `x` (on `R`) with `y` (on `S`), and `s_j : R'_j → R_j`,
  `q_j : R_j → R'_j`, `s'_j : S'_j → S_j`, `q'_j : S_j → S'_j`, `g_j : R'_j → S'_j` satisfy
  `g_j·s'_j = s_j·f_j` and `f_j·q'_j = q_j·g_j` for all `j`, then `g` intertwines `x[s, q]` with
  `y[s', q']`;
- `β_R[s, q] = β_S` when `s_j·q_j = 1` for all `j`, and `(x − x')[s, q] = x[s, q] − x'[s, q]`.

Status: T1 (OAI26lib, Sandwich.lean: sandwich, sandwich_id, sandwich_sandwich, add_sandwich,
sub_sandwich, basic_sandwich, sandwich_map, Inter.sandwich). Only the statements on `β`, sums and
differences use the preadditive structure.

**Checks.**
- `β_R[0, 0] = 0`, which differs from `β_S` unless `S` is zero: the hypothesis `s_j·q_j = 1` is needed.

*Needs:* 2.1; Mathlib `yoneda`, `coyoneda`, `preadditiveCoyoneda`, `CommSq.horiz_comp`.

### 4.2 Pointwise splitting of a natural idempotent

Let `V` be a representation of a quiver `Q` in a category, `e` a natural endomorphism of `V`, and at each
vertex `v` let `i_v : W_v → V(v)` and `r_v : V(v) → W_v` satisfy `i_v·r_v = 1` and `r_v·i_v = e_v`.
Prove (general statement) that `W(α) = i_v·V(α)·r_w` for `α : v → w` defines a representation `W`, that
`i : W → V` and `r : V → W` are natural with `i·r = 1`, and that, when the category is preadditive and
`V` satisfies relations `ρ` (2.3), so does `W`. This splits `e` in the Karoubi envelope (Mathlib
`Idempotents.Karoubi`; Stacks, Tags 09SG and 09SH).

Status: general statement, of which OAI26lib proves the instance 4.3. Route T1: `i·e = i` and `e·r = r`
give naturality; `W` satisfies `ρ` by 2.3(3) along the split monomorphism `i`.

*Needs:* 2.3; QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); Mathlib `Idempotents.Karoubi`, `CategoryTheory.Retract`.

### 4.3 Compression

Let `(i_j, r_j)` exhibit `S_j` as a retract of `R_j` (`i_j : S_j → R_j`, `r_j : R_j → S_j`,
`i_j·r_j = 1`), and suppose that the family `(r_j·i_j)` intertwines `x` with itself. The *compression* of
`x` is `x[i, r]` on `S`. Prove: the compression satisfies the differential identities if `x` does;
`i` intertwines the compression with `x` and `r` intertwines `x` with the compression; for a paired
complex `X` with such lanes, the compressed paired complex is a retract of `X` in `Pair(C, I)` through
`i` and `r`, splitting `(r_j·i_j)`. Without the intertwining hypothesis, compressing `x − β_R` gives the
compression of `x` minus `β_S`.

Status: T1; instance of 4.2 (OAI26lib, Sandwich.lean: compress, compress_sub_basic, compress_i,
compress_r, compress_isDiff, Pair.compress, compressRetract).

**Checks.**
- The intertwining hypothesis is needed. On `I = ℤ` in abelian groups, take every lane `ℤ²` with basis
  `e₁, e₂` and the constant block data `a(e₁) = e₁`, `a(e₂) = 0`; `b(e₁) = e₂`, `b(e₂) = 0`;
  `c(e₁) = 0`, `c(e₂) = −e₂`; `p(e₁) = 0`, `p(e₂) = −e₁`. All four identities hold (on `e₁`:
  `e₁ − e₁`, `e₂ − e₂`, `0`, `0`; on `e₂`: `0`, `0`, `−e₁ + e₁`, `−e₂ + e₂`). Compressing to the first
  coordinate gives `a' = 1`, `b' = c' = p' = 0` on `ℤ`, which fails the first identity.

*Needs:* 2.3, 2.7, 4.1, 4.2; Mathlib `CategoryTheory.Retract`.

### 4.4 Expansion

Let `(i_j, r_j)` exhibit `R_j` as a retract of `S_j` (`i_j : R_j → S_j`, `r_j : S_j → R_j`,
`i_j·r_j = 1`). The *expansion* of `x` on `R` is `β_S + (x − β_R)[r, i]` on `S`: its `t`-block at `j` is
`r_j·x_{t,j}·i_{t(j)}` for `t = a, b, c`, and its pivot is `1 − r_j·i_j + r_j·p_j·i_j`. Prove,
unconditionally: `i` intertwines `x` with the expansion, `r` intertwines the expansion with `x`, and
`(1 − r_j·i_j)` intertwines the expansion with `β_S`; compressing the expansion along `(i, r)` gives `x`;
the expansion satisfies the differential identities if `x` does (2.3(1), as `r` and `1 − r·i` are
jointly monic and `β_S` is differential). For a paired complex `X`, the expanded paired complex has `X`
as a retract in `Pair(C, I)` through `i` and `r`. Through Mathlib's `Idempotents.Karoubi.decomposition`,
the expansion is `x` on the summand of `r·i` plus basic blocks on the summand of `1 − r·i` (a deduction).

Status: T1 (OAI26lib, Sandwich.lean: expand, expand_i, expand_r, expand_complement, expand_isDiff,
compress_expand, Pair.expand, expandRetract).

**Checks.**
- For `R = 0` the expansion is `β_S`; for `S = R` with `i = r = 1` it is `x`, since its pivot is
  `1 − 1 + p = p`.

*Needs:* 2.3, 2.7, 4.1, 4.3; Mathlib `CategoryTheory.Retract`, `Idempotents.Karoubi.decomposition`.

### 4.5 Boundary maps

Let `X`, `Y` be paired complexes with lanes `R`, `S`, blocks `(a, b, c, p)` and `(a', b', c', p')`, and
choices `σ`, `τ`. For `h_i : R_i → S_i` let `o_i(h) = a_i·h_{i+1} + h_i·c'_i : R_i → S_{i+1}`, and let
`k_j : σ_j → τ_{j−1}` be the matrix whose only nonzero component is `h_{j−1}`, from the summand `R_{j−1}`
of `σ_j` to the summand `S_{j−1}` of `τ_{j−1}`. The *boundary* `∂h : K(X, σ) → K(Y, τ)` is the
null-homotopic map of `(k_j)` for the shape `j → j + 1` (Mathlib `Homotopy.nullHomotopicMap'`), equal
in degree `j` to `d_j(x, σ)·k_{j+1} + k_j·d_{j−1}(y, τ)`; it is homotopic to `0`
(`Homotopy.nullHomotopy'`). Prove that in degree `j` its components are `h_{j−1}·p'_{j−1}` from `R_{j−1}`
to `S_{j−1}`, `o_{j−1}(h)` from `R_{j−1}` to `S_j`, `0` from `R_j` to `S_{j−1}` and `p_j·h_j` from `R_j` to
`S_j`, and that `∂h` is additive in `h`. The off-diagonal terms, the maps `k_j` and the component formula
use no differential identities.

Status: T2 (OAI26lib, Homotopy.lean: off, backward, backward_formula, backwardMap, boundary,
nullHomotopy, boundary_f). Route: `Homotopy.nullHomotopicMap'_f` at `j − 1 → j → j + 1`, 2.4, 1.1.

**Checks.**
- For `X = Y = β_R` and `σ = τ`, `∂h` is the diagonal matrix of `h_{j−1}` and `h_j`, that is `K(h)`; for
  `h = 1` it is the identity, so `1 ≃ 0` on `K(β_R, σ)`.

*Needs:* 1.1, 2.4, 2.6, 2.10; Mathlib `Homotopy.nullHomotopicMap'`, `Homotopy.nullHomotopy'`,
`Homotopy.nullHomotopicMap'_f`.

### 4.6 Contraction when the pivots are invertible

(a) *General statement.* Let `K` be a cochain complex over `ComplexShape.up I` in a preadditive
category, with every term `K^j` given binary biproduct data of `(A^j, B^j)`, and suppose that the
component `φ_j : B^j → A^{j+1}` of the differential `d^j` is invertible for every `j`. Let
`h^j : K^j → K^{j−1}` be the matrix whose only nonzero component is `φ_{j−1}⁻¹ : A^j → B^{j−1}`. Prove
that `d^j·h^{j+1} + h^j·d^{j−1} = 1` for every `j`, so that `1_K` is homotopic to `0` and `K` is exact in
every degree where it has homology. This is the simultaneous form of Gaussian elimination
(BarNatan07, Lemma 4.2, eliminates one invertible component).

(b) *Instance.* If every pivot `p_i` of a paired complex `X` is an isomorphism, then for every choice `σ`,
`∂(p⁻¹) = 1` on `K(X, σ)` (4.5, with `A^j = R_{j−1}`, `B^j = R_j`, `φ_j = p_j`), so the identity of
`K(X, σ)` is homotopic to `0` and `K(X, σ)` is exact in every degree where it has homology.

Status: T2; (a) is a general statement, of which OAI26lib proves (b) (Homotopy.lean:
boundary_inv_p, contraction, acyclic). Route: by 1.1 the sum has components `1`, `0`, `1` and
`α_j·φ_j⁻¹ + φ_{j−1}⁻¹·δ_{j−1}` (with `α`, `δ` the diagonal components of `d`), which vanishes because
the component `B^{j−1} → A^{j+1}` of `d^{j−1}·d^j = 0` is `φ_{j−1}·α_j + δ_{j−1}·φ_j`; then Mathlib
`Homotopy.homologyMap_eq`, `IsZero.iff_id_eq_zero`, `HomologicalComplex.exactAt_iff_isZero_homology`.
In (b), `o(p⁻¹) = 0` by the third differential identity.

**Checks.**
- Invertibility is needed: for the witness of the Conventions (`p_0 = 2` on `ℤ`), `K(X)` has cohomology
  `ℤ/2` in degree `1`.
- The constant data `(1, 1, −1, −1)` of 2.1 have pivot `−1` and `K(X, σ)` has zero cohomology, as
  computed in 2.5; over `I = 0` the data `(1, −1, −1, 1)` on `ℚ` give `d(u, v) = (u + v, −u − v)` on `ℚ²`,
  with kernel equal to image.

*Needs:* 1.1, 4.5; Mathlib `Homotopy`, `Homotopy.ofEq`, `Homotopy.trans`, `Homotopy.homologyMap_eq`,
`IsZero.iff_id_eq_zero`, `HomologicalComplex.exactAt_iff_isZero_homology`,
`HomologicalComplex.Acyclic`.

### 4.7 The retract criterion for homotopy equivalences

Let `c` be any complex shape, `K`, `L` homological complexes of shape `c` in a preadditive category, and
`i : L → K`, `r : K → L` chain maps with `i·r = 1_L`. Prove (general statement): `r` and `i` form a
homotopy equivalence `K ≃ L` (Stacks, Tag 0113) whose homotopy from `i·r` to `1_L` is the equality
if and only if `1_K − r·i` is homotopic to `0` (Mathlib `Homotopy.equivSubZero`). For `c = ComplexShape.up ℤ` the data
`(i, r)` with a null-homotopy of `1_K − r·i`, as a cochain of degree `−1`, is a Tau Ceti
`TauCeti.Contraction` of `K` onto `L`, and the equivalence is `TauCeti.Contraction.homotopyEquiv`.

Status: general statement, of which OAI26lib proves the instance in 4.8 (Homotopy.lean:
retractEquiv). Route: both conditions say that `1_K − r·i = d·h + h·d`.

**Checks.**
- For `L = 0` the criterion says that `K` is homotopy equivalent to `0` exactly when `1_K ≃ 0`.
- In abelian groups, for `K` the complex `ℤ → ℤ` (multiplication by `2`) in degrees `0, 1` and `L = 0`,
  `1_K` is not null-homotopic, since the cohomology `ℤ/2` in degree `1` is nonzero; so `K` is not
  homotopy equivalent to `0`, as the criterion predicts.

*Needs:* Mathlib `Homotopy`, `HomotopyEquiv`, `Homotopy.equivSubZero`, `Homotopy.ofEq`; Tau Ceti
`TauCeti.Contraction`, `TauCeti.Contraction.homotopyEquiv`.

### 4.8 Homotopy equivalences from retracts, expansion and compression

Prove:

- (a) For an endomorphism `e` of a paired complex `X` with `e_i·p_i = e_i` for all `i`, `∂e = K(e)` on
  `K(X, σ)` (4.5, 2.10): `o(e) = 0` by `e·p = e`, the third differential identity and intertwining, and
  `p_j·e_j = e_j·p_j = e_j`.
- (b) If `(i, r)` exhibit `Y` as a retract of `X` in `Pair(C, I)` (Mathlib `Retract Y X`) with
  `(1 − r_k·i_k)·p_k = 1 − r_k·i_k` for every lane `k`, then for all choices `σ`, `τ`, `K(r) : K(X, σ) → K(Y, τ)`
  and `K(i)` form a homotopy equivalence with `K(i)·K(r) = 1`: `1 − K(r)·K(i) = K(1 − r·i) = ∂(1 − r·i)`
  is null-homotopic, and 4.7 applies.
- (c) *Expansion.* If `(i, r)` exhibit each `R_k` as a retract of `S_k` and `X'` is the expansion of
  `X` (4.4), then for all choices `τ` for `S` and `σ` for `R`, the maps `K(r)` and `K(i)` of the retract of
  4.4 form a homotopy equivalence `K(X', τ) → K(X, σ)`; the pivot hypothesis of (b) holds because
  `(1 − r·i)·(1 − r·i + r·p·i) = 1 − r·i` when `i·r = 1`.
- (d) *Compression.* If `(i, r)` exhibit each `S_k` as a retract of `R_k`, the family `(r_k·i_k)`
  intertwines `x` with itself and `(1 − r_k·i_k)·p_k = 1 − r_k·i_k` for all `k`, then for the compression
  `X''` (4.3) and all choices `σ` for `R` and `τ` for `S`, `K(r)` and `K(i)` form a homotopy equivalence
  `K(X, σ) → K(X'', τ)`.

Status: T2 (OAI26lib, Homotopy.lean: boundary_eq, retractEquiv, expandEquiv, compressEquiv).

**Checks.**
- The pivot hypothesis in (d) is needed: for the paired complex with every lane `ℤ` over `I = ℤ` and all
  blocks zero, compressing to `S = 0` (`i = r = 0`) satisfies the intertwining hypothesis, but
  `(1 − 0)·0 ≠ 1`; and indeed `K(X)` has cohomology `ℤ²` in every degree while the compression is zero.
- With `S = 0` and all pivots `1`, (d) says `K(X) ≃ 0`, agreeing with 4.6.

*Needs:* 2.7, 2.10, 4.3, 4.4, 4.5, 4.7; Mathlib `CategoryTheory.Retract`, `HomotopyEquiv`.

### Examples

- The expansion of a paired complex by basic blocks (4.4) and the compression of a paired complex whose
  pivot is the identity off a retract (4.8(d)).
- Gaussian contraction: a paired complex with invertible pivots is contractible (4.6).

### Dependencies

4.1 needs 2.1; 4.2 needs 2.3 and QuiverRepresentationsPartII Layer 0 (its section on representations of a quiver with relations); 4.3 needs 2.3, 2.7, 4.1 and 4.2; 4.4 needs 2.3, 2.7, 4.1 and 4.3; 4.5 needs 1.1, 2.4, 2.6 and
2.10; 4.6 needs 1.1 and 4.5; 4.7 needs Mathlib and Tau Ceti only; 4.8 needs 2.7, 2.10, 4.3, 4.4, 4.5 and
4.7.

## Layer 5: The shift map and epimorphisms onto retracts in the Karoubi envelope

### 5.1 Step blocks and their matrices

For lanes `R`, `S`, *step blocks* `d : R → S` are maps `d_{t,i} : R_i → S_{t(i)}` for every tag `t`;
block data on `R` are step blocks `R → R`. For choices `σ` of `R` and `τ` of `S`, let `M_j(d) : σ_j → τ_j`
be the matrix with components `−p_{j−1}` (from `R_{j−1}` to `S_{j−1}`), `−(a_{j−1} + c_{j−1})` (from
`R_{j−1}` to `S_j`, through `(j − 1) + 1 = j`), `0` and `−p_j`. Prove the *square lemma*: for step blocks
`d : R → S` and `d' : R' → S'`, choices `σ, σ', τ, τ'`, and families `f_i : R_i → R'_i`, `g_i : S_i → S'_i`
with `f_i·d'_{t,i} = d_{t,i}·g_{t(i)}` for all `t, i`, `(f_{j−1} ⊕ f_j)·M_j(d') = M_j(d)·(g_{j−1} ⊕ g_j)`
for all `j` (an instance of 1.1).

Status: T1 (OAI26lib, Step.lean: StepBlocks, stepX, stepX_square).

*Needs:* 1.1, 2.1.

### 5.2 The shift map and its homotopy to the identity

For a paired complex `X` and a choice `σ`, the *shift map* of `K(X, σ)` is `θ = 1 − ∂(1)` (4.5 with
`Y = X`, `τ = σ`, `h = 1`). Prove that `θ_j = M_j(x(X) − β_R)` for `σ, σ`, with components
`1 − p_{j−1}`, `−(a_{j−1} + c_{j−1})`, `0`, `1 − p_j`, and that the maps `k_j` of 4.5 for `h = 1` (zero off
the relation of the shape) form a homotopy `H` from the identity to `θ`.

Status: T1 (OAI26lib, Step.lean: shiftMap, shiftMap_f, shiftHomotopy, shiftHomotopy_hom).

**Checks.**
- For `X = β_R`, `θ = 0`, so `H` is a homotopy from `1` to `0`, agreeing with 4.6.
- For the constant data `(1, 1, −1, −1)` of 2.1, `θ = 2` in every degree, homotopic to `1` because
  `K(X, σ)` is contractible.

*Needs:* 4.5, 5.1; Mathlib `Homotopy`, `HomologicalComplex.sub_f_apply`.

### 5.3 Iterated homotopies and their naturality

Prove (general statement):

- (i) in any category, if `f : X → Y`, `T ∈ End X` and `T' ∈ End Y` satisfy `T·f = f·T'`, then
  `Tⁿ·f = f·T'ⁿ` for all `n ≥ 0`;
- (ii) for homological complexes of any shape in a preadditive category, if moreover `f`, `T`, `T'` are
  chain maps and `h`, `h'` are homotopies from `1` to `T` and `T'` with `f_i·h'(i, j) = h(i, j)·f_j` for
  all `i, j`, then `f_i·(h'_n)(i, j) = (h_n)(i, j)·f_j` for all `n, i, j`, where `h_n` is the iterated
  homotopy from `1` to `Tⁿ` with components `Σ_{k<n} (T^k)_i·h(i, j)` (Tau Ceti `Homotopy.idPow`,
  `Homotopy.idPow_hom`), built by composing homotopies with chain maps (Stacks, Tag 0112).

Instance: `θ⁰ = 1`, `θ^{n+1} = θⁿ·θ`, and `H_n` from `1` to `θⁿ` with `H_0 = 0` and
`H_{n+1}(i, j) = H_n(i, j) + θⁿ_i·H(i, j)`; this is `Homotopy.idPow` for `T = θ` and `h = H`, whose closed
formula `H_n = Σ_{k<n} θ^k·H` is a deduction.

Status: T1; (i) and (ii) are general statements, of which OAI26lib proves the instances of 5.4 (Step.lean:
shiftIter, shiftIterHomotopy, shiftIterHomotopy_succ_hom).

*Needs:* 5.2; Mathlib `CategoryTheory.End.monoid`, `Homotopy.comp`, `Homotopy.trans`; Tau Ceti
`Homotopy.idPow`, `Homotopy.idPow_hom`.

### 5.4 Naturality of the shift map

For a morphism `f : X → Y` of paired complexes and choices `σ`, `τ`, prove that
`K(f)·θⁿ_Y = θⁿ_X·K(f)` for all `n`, that `K(f)_i·H_Y(i, j) = H_X(i, j)·K(f)_j` for all `i, j`, and the same
for every `H_n`.

Status: T1 (OAI26lib, Step.lean: shiftMap_naturality, shiftHomotopy_naturality, shiftIter_naturality,
shiftIterHomotopy_naturality). Route: `f` intertwines `x(X)` with `x(Y)` and, like every lanewise family,
`β` with `β`, hence the differences; apply the square lemma 5.1 to `x(X) − β` and `x(Y) − β` with both
families the components of `f`; for `H`, 1.1 when `i = j + 1` and `0` otherwise; the rest by 5.3.

*Needs:* 2.10, 4.1, 5.1, 5.2, 5.3.

### 5.5 Epimorphisms onto retracts in the Karoubi envelope

Let `x` be block data on `R` and `y` on `S`, `p_i : R_i → S_i`, `e_i : S_i → S_i`, and `y° = y − β_S`.
Call `(p, e)` an *epimorphism onto a retract in the Karoubi envelope* from `x` to `y` if (1) `p`
intertwines `x` with `y`; (2) for all `i`, all objects `T` and all `f, g : S_i → T`, `p_i·f = p_i·g`
implies `e_i·f = e_i·g`; (3) `p_i·e_i = p_i`; (4) `e_i·y°_{t,i} = y°_{t,i}` for all tags `t` and all `i`.
Prove:

- (a) (i) `e_i`-fixed `f, g : S_i → T` (`e_i·f = f`, `e_i·g = g`) with `p_i·f = p_i·g` are equal;
  (ii) `e_i·e_i = e_i`; (iii) `y°_{t,i}·e_{t(i)} = y°_{t,i}`; (iv) `e` intertwines `y` with itself;
  (v) `1 − e` intertwines `β_S` with `y`. By (ii), `(S_i, e_i)` is an object of the Karoubi envelope
  (Mathlib `Idempotents.Karoubi`), and by (2) and (3) `p_i` is an epimorphism from `R_i` to it there (a
  deduction).
- (b) If `x` satisfies the differential identities, so does `y` (2.3(2), the intertwiners `p` and `1 − e`
  into `y` being jointly epic by (2)).

Status: T1 (OAI26lib, Cover.lean: Cover, cancel, idem, dst, inter_e, inter_compl, isDiff).

**Checks.**
- Compression is the case `e = 1`: if `S_j` is a retract of `R_j` through `(i, r)` and `(r·i)` intertwines
  `x`, then `(r, 1)` satisfies (1)–(4) from `x` to the compression, and (b) recovers 4.3.
- Expansion gives a case with `e ≠ 1`: for the retracts `(i, r)` of 4.4, `(i, r·i)` satisfies (1)–(4) from
  `x` to the expansion.
- Condition (4) is needed: `p = 0`, `e = 0` satisfy (1)–(3) for every `y`, including data violating the
  identities; condition (2) is needed: `p = 0`, `e = 1` satisfy (1), (3) and (4) for every `y`.

*Needs:* 2.1, 2.3, 4.1; Mathlib `Preadditive.sub_comp`, `Idempotents.Karoubi`.

### 5.6 Chain maps through epimorphisms onto retracts

Let `(p, e)` be as in 5.5, `σ`, `τ` choices for `R`, `S`, `p̄_j = p_{j−1} ⊕ p_j : σ_j → τ_j` and
`ē_j = e_{j−1} ⊕ e_j`. Prove:

- (a) for `f, g : τ_j → T`, `p̄_j·f = p̄_j·g` implies `ē_j·f = ē_j·g`, so `ē_j`-fixed `f, g` with
  `p̄_j·f = p̄_j·g` are equal (in the Karoubi envelope, an instance of Mathlib's `coprod.map_epi`; a
  deduction);
- (b) `ē_j·M_j = M_j` for the matrix `M_j` of 5.1 of the step blocks `y°` for `τ, τ`;
- (c) given objects `T_i`, maps `δ_i : T_i → T_{i+1}`, `f_i : σ_i → T_i` and `g_i : τ_i → T_i` with
  `f_i·δ_i = d_i(x, σ)·f_{i+1}`, `ē_i·g_i = g_i` and `p̄_i·g_i = f_i` for all `i`, then
  `g_i·δ_i = d_i(y, τ)·g_{i+1}` for all `i`;
- (d) for a morphism `p : X → Y` of paired complexes with `e` on the lanes of `Y` such that `(p, e)` is as
  in 5.5 from `x(X)` to `x(Y)`: (i) `ē_j·(θⁿ)_j = (θⁿ)_j` for every `n > 0` and every `j`, with `θ` the shift
  map of `K(Y, τ)`; (ii) for a cochain complex `T` over `I` in `C`, a chain map `φ : K(X, σ) → T` and maps
  `ψ_j : τ_j → T^j` with `ē_j·ψ_j = ψ_j` and `K(p)_j·ψ_j = φ_j` for all `j`, `ψ_j·d_T = d_j(Y, τ)·ψ_{j+1}`
  for all `j`, so `ψ` is a chain map `K(Y, τ) → T`.

Status: T1 (OAI26lib, Cover.lean: ontoTerm, cancelTerm, step, chain, Cover.shiftIter, chainMap).

**Checks.**
- `n > 0` is needed in (d)(i): `θ⁰ = 1` and `ē·1 = ē`, which differs from `1` unless `e = 1`.

*Needs:* 1.1, 2.5, 2.10, 5.1, 5.2, 5.3, 5.5; Mathlib `coprod.map_epi`, `HomologicalComplex.comp_f`.

### Examples

- For the basic paired complex, `θ = 0` and `H` contracts `K(β_R, σ)` (5.2).
- Compression and expansion as epimorphisms onto retracts (5.5, Checks).

### Dependencies

5.1 needs 1.1 and 2.1; 5.2 needs 4.5 and 5.1; 5.3 needs 5.2; 5.4 needs 2.10, 4.1, 5.1, 5.2 and 5.3; 5.5
needs 2.1, 2.3 and 4.1; 5.6 needs 1.1, 2.5, 2.10, 5.1, 5.2, 5.3 and 5.5.

## Layer 6: Translation, sign twists and parity reversal

### 6.1 Exactness of the assembled complex by consecutive operators

For any `I`, a paired complex `Y` and a choice `σ`, prove that `K(Y, σ)` is exact at `j + 1` if and only if
the short complex `σ_j → σ_{j+1} → σ_{j+2}` with maps `d_j`, `d_{j+1}` is exact, and hence that `K(Y, σ)`
is acyclic if and only if this holds for every `j` (Mathlib `HomologicalComplex.exactAt_iff'`, with the
previous degree of `j + 1` equal to `j` and the next equal to `j + 2`; acyclicity through
`(j − 1) + 1 = j`).

Status: T1 (OAI26lib, Flip.lean: exactAt_succ_iff, acyclic_iff).

**Checks.**
- If `1 = 0`, the short complex has the single operator in both places, and exactness is "kernel equals
  image" (2.6, Checks).

*Needs:* 2.6, 2.7; Mathlib `HomologicalComplex.exactAt_iff'`, `ComplexShape.prev_eq'`,
`ComplexShape.next_eq'`, `HomologicalComplex.Acyclic`.

### 6.2 Translation of lanes

For `t ∈ I` and a paired complex `X`, the *translate* `X(· + t)` has lanes `R_{i+t}` and at `i` the blocks
of `X` at `i + t`, composed with the identifications along `(i + t) + 1 = (i + 1) + t` and
`((i + t) + 1) + 1 = ((i + 1) + 1) + t`. Prove (beyond the case `I = ℤ/2`, `t = 1` of 6.4):

- `X(· + t)` is a paired complex, and translation by `t` is a functor `Pair(C, I) → Pair(C, I)` sending
  `f` to `(f_{i+t})`, an equivalence with quasi-inverse translation by `−t`;
- for choices `σ'` for the lanes of `X(· + t)` and `σ` for `R(X)`, `K(X(· + t), σ')` is isomorphic to the
  restriction of `K(X, σ)` along the embedding `j ↦ j + t` of `ComplexShape.up I` (Mathlib
  `ComplexShape.Embedding.embeddingUp'Add`, `HomologicalComplex.restriction`), in degree `j` by `1 ⊕ 1`
  through the lane identifications along `(j + t) − 1 = (j − 1) + t`;
- hence `K(X(· + t), σ')` is exact at `j` if and only if `K(X, σ)` is exact at `j + t`, and it is acyclic if
  and only if `K(X, σ)` is.

Nothing about `ℤ/2` is used.

Status: general statement (no declaration in OAI26lib; OAI26lib proves the case `I = ℤ/2`, `t = 1` of
6.4). Route T1: the identities of the translate at `i` are those of `X` at `i + t`; the isomorphism of
complexes by 2.5(b) and 1.1; exactness by 6.1.

**Checks.**
- For the witness of the Conventions (`R_0 = ℤ`, `p_0 = 2`, `I = ℤ`) and `t = 1`, the translate has its
  only nonzero lane at `−1` with pivot `2`, so its cohomology `ℤ/2` sits in degree `0`, where `K(X)` has it
  in degree `0 + 1 = 1`.

*Needs:* 1.1, 2.5, 2.7, 2.10, 6.1; Mathlib `ComplexShape.Embedding.embeddingUp'Add`,
`HomologicalComplex.restriction`, `HomologicalComplex.restrictionHomologyIso`, `eqToHom`.

### 6.3 Sign twists and conjugation by lanewise isomorphisms

Prove (beyond the signed flip of 6.4):

- (a) For a paired complex `X` and isomorphisms `u_i : S_i ≅ R_i`, the block data `x[u, u⁻¹]` on `S`
  (4.1), with `t`-block `u_i·x_{t,i}·u_{t(i)}⁻¹`, satisfy the differential identities, and `u` is an
  isomorphism from the resulting paired complex to `X` (2.7).
- (b) For any `I`, the *twist* `(−a, b, −c, p)` of `X` is a paired complex: its identities at `i` are those
  of `X` or their negatives. If `ε : I → {±1}` satisfies `ε(i + 1) = −ε(i)` for all `i`, the family
  `(ε(i)·1_{R_i})` is an isomorphism from `X` to its twist.

Such an `ε` exists for `I = ℤ` (`ε(i) = (−1)^i`) and `I = ℤ/2`, and for no `I` in which `1` has odd order.

Status: general statement (no declaration in OAI26lib; OAI26lib proves the signed flip of 6.4). Route T1:
(a) by 4.1 and 2.7; (b) by the intertwining equations `ε(i)·(−a_i) = a_i·ε(i + 1)`,
`ε(i)·b_i = b_i·ε(i + 2)`.

**Checks.**
- The hypothesis on `ε` is needed. Over `I = 0` in `ℚ`-vector spaces, the data `a = 1`, `b = −1`,
  `c = −1`, `p = 1` on `ℚ` satisfy the four identities (`1 − 1`, `−1 + 1`, `1 − 1`, `−1 + 1`), and their
  twist `(−1, −1, 1, 1)` is a paired complex not isomorphic to it: a scalar `λ` intertwining the `a`-blocks
  satisfies `−λ = λ`.

*Needs:* 2.7, 4.1.

### 6.4 Parity reversal over ℤ/2

Let `I = ℤ/2` and `X` a paired complex with lanes `R`. Its *flip* has lanes `R_{i+1}` and at `i` the blocks
`a_{i+1}, b_{i+1}, c_{i+1}, p_{i+1}`; its *signed flip* has the same lanes and the blocks
`−a_{i+1}, b_{i+1}, −c_{i+1}, p_{i+1}`. Prove:

- (a) both are paired complexes; the family given by `1` on `R_1` in place `0` and by `−1` on `R_0` in
  place `1` is an isomorphism from the signed flip to the flip in `Pair(C, ℤ/2)`. The flip is the
  translate by `1` (6.2), that is `X` precomposed with the translation `i ↦ i + 1` of the quiver with
  relations (Mathlib `Functor.comp`, `Equivalence.congrLeft`), and the signed flip is the twist (6.3) of
  the flip, with signs `+1` on lane `0` and `−1` on lane `1` (Mathlib `Functor.copyObj`,
  `NatIso.ofComponents`); these readings are deductions.
- (b) If `C` has binary biproducts, `K(flip X)` in degree `j` with its differential is `K(X)` in degree
  `j + 1` (unsigned; a deduction), and `K(flip X)` is acyclic if and only if `K(X)` is. With a zero object
  in `C`, this equivalence is also an instance of Mathlib's `HomologicalComplex.extend_exactAt_iff` for
  `j ↦ j + 1` on the cochain shape over `ℤ/2`, as `K(X)` extended along it is isomorphic to
  `K(flip X)`.

Status: T1 (OAI26lib, Flip.lean: flip, flipNeg, flipSign, flipNegIso, acyclic_flip_iff). Route: the
identities of the flip at `i` are those of `X` at `i + 1`, and the signs cancel in the signed flip; the sign
family intertwines at `0` and `1` (2.7); the standard choice for the flip at `j` is the chosen biproduct of
`(R_j, R_{j+1})`, the standard choice of `X` at `j + 1`, and both operators have components
`a_j, b_j, p_{j+1}, c_{j+1}`; then 6.1 and the bijection `j ↦ j + 1` of `ℤ/2`.

**Checks.**
- In abelian groups with `R_0 = ℤ`, `R_1 = 0`, `p_0 = 2` and all other blocks zero, `K(X)` has
  cohomology `ℤ/2` in degree `1` and `0` in degree `0`; the flip has lanes `R'_0 = 0`, `R'_1 = ℤ`,
  `p'_1 = 2`, and `K(flip X)` has `ℤ/2` in degree `0` and `0` in degree `1`. Both are non-acyclic, as the
  criterion requires.

*Needs:* 1.1, 2.5, 2.7, 6.1, 6.2, 6.3; Mathlib `HomologicalComplex.exactAt_iff'`, `Functor.comp`,
`Equivalence.congrLeft`, `Functor.copyObj`, `NatIso.ofComponents`,
`HomologicalComplex.extend_exactAt_iff`.

### Examples

- Over `ℤ` the twist by `(−1)^i` identifies a paired complex with its twist (6.3).
- Over `ℤ/2` the flip exchanges the two degrees of the assembled complex (6.4, Checks).

### Dependencies

6.1 needs 2.6 and 2.7; 6.2 needs 1.1, 2.5, 2.7, 2.10 and 6.1; 6.3 needs 2.7 and 4.1; 6.4 needs 1.1, 2.5,
2.7, 6.1, 6.2 and 6.3.

## Downstream consumers

- The later parts of this family, which build on paired complexes, their contractions and the shift
  map; the filing names among them DyadicGermsAndRelativeTorsion, PropagationAndResidueComplexesPartII,
  RestrictionOfPairedComplexesAtFixedGrowth, LatticeReadingsAndLocalLandingPartIV,
  FaceCompletionAndRecurrenceOnRootWindowsPartII, CollarsAndPairedDisksPartIV,
  ResidueRecurrenceAndMarkedQuotientsPartVI and TriangularArrangementsAndListBundlesPartV, on the way to
  LeadingTermsOfLFunctionsOfAbelianVarieties.
- Any roadmap needing the contraction of a complex with invertible connecting components over a general
  index group (4.6), or two-term complexes twisted by a pivot over a preadditive category.

## Scope and ownership

This roadmap owns block data on lanes indexed by an additive commutative group with a distinguished
element, paired complexes and their category `Pair(C, I)`, biproduct choices and the assembled complex
with its functoriality, the lanewise computation of limits, colimits and exactness in `Pair(C, I)`, the
Hom action, compression, expansion, boundary maps and the homotopy equivalences above, the shift map
with its iterated homotopies, epimorphisms onto retracts in the Karoubi envelope, translation, sign
twists and parity reversal. It also owns the general statements it needs: the matrix calculus of given finite bicones with a total identity (1.2), the family change of
summands and the components at a preserved limit (1.4(c), 1.5), detection of relations (2.3), the joint
reflection and zero-object criteria (3.1), the exactness criterion for additive functor categories
(3.5), pointwise splitting of a natural idempotent (4.2), the simultaneous contraction (4.6(a)), the
retract criterion for any complex shape (4.7), the naturality of iterated homotopies (5.3), and
translation and sign twists over any `I` (6.2, 6.3).

It leaves to others, by name:

- QuiverRepresentationsPartII states, as a section added to its Layer 0, the representations of a quiver
  with relations in a preadditive category: the full subcategory of functors on the path category
  satisfying the relations, its preadditive and linear structure, and its equivalence with additive
  functors on the free preadditive category modulo the ideal of the relations. 2.3, 2.8 and 4.2 cite it.
  Representations over a field, path algebras and bound quiver algebras are QuiverRepresentations' (§1.1,
  §3.2).
- The abelian structure of additive functor categories is already in the library (3.5);
  NoncommutativeFlatness §0.1 treats the case with target abelian groups, the category `Mod C`.
- Gaussian elimination of a single invertible component, for bounded complexes over `ℤ`, is
  EquivariantGlNLinkHomology §1.5, with Tau Ceti's `TauCeti.Contraction`; 4.6(a) is the simultaneous
  elimination of every connecting component over any `I`, which that section does not state.
- Homotopies, homotopy equivalences, homology, complex shapes and their embeddings are Mathlib's; the
  iterated homotopy `Homotopy.idPow` is Tau Ceti's.
- The capacity determinant of the family's name, and everything the later parts build on paired
  complexes, belongs to those parts; this roadmap does not treat the determinant.

## Exact supplier contracts

### From Mathlib

- Biproducts (Layer 1): `BinaryBicone`, `BinaryBicone.ofIso`, `BinaryBiproductData`,
  `BinaryBiproductData.ofIso`, `getBinaryBiproductData`, `isBinaryBilimitOfTotal`,
  `IsBilimit.binary_total`, `hasBinaryBiproduct_of_total`, `Bicone`, `isBilimitOfTotal`,
  `IsBilimit.total`, `biprod.lift`, `biprod.desc`, `biprod.lift_eq`, `biprod.desc_eq`, `biprod.map`,
  `biprod.mapIso`, `biprod.uniqueUpToIso`, `Biprod.ofComponents`, `Biprod.ofComponents_comp`,
  `biproduct.matrix`, `biproduct.matrixEquiv`, `biproduct.lift_matrix`, `biproduct.matrix_desc`,
  `biproduct.matrix_map`, `biproduct.map_matrix`, `biproduct.reindex`, `Functor.mapBinaryBicone`,
  `isBinaryBilimitOfPreserves`, `Functor.preservesFiniteBiproductsOfAdditive`, `Functor.mapBiprod`,
  `biprod.map_lift_mapBiprod`, `biprod.mapBiprod_hom_desc`, `IsLimit.ofIsoLimit`,
  `IsLimit.whiskerEquivalence`, `IsLimit.map`, `IsLimit.homIso`, `IsColimit.homIso`. Assumed: in
  preadditive `C` the bilimit binary bicones are exactly those with the total identity.
- Quivers and functor categories (Layer 2): `Paths.lift`, `Paths.lift_unique`, `Paths.liftNatTrans`
  (`Mathlib/CategoryTheory/PathCategory/MorphismProperty.lean`), `functorCategoryPreadditive`,
  `functorCategoryLinear`, `ObjectProperty.FullSubcategory`, `NatIso.isIso_of_isIso_app`,
  `NatIso.ofComponents`, `Functor.whiskeringRight`, `Functor.FullyFaithful.whiskeringRight`.
- Complexes (Layers 2, 4–6): `CochainComplex.of`, `CochainComplex.ofHom`, `ComplexShape.up`,
  `Functor.mapHomologicalComplex`, `HomologicalComplex.Hom.isoOfComponents`, `Homotopy`,
  `Homotopy.nullHomotopicMap'`, `Homotopy.nullHomotopy'`, `Homotopy.nullHomotopicMap'_f`,
  `Homotopy.equivSubZero`, `Homotopy.comp`, `Homotopy.trans`, `Homotopy.homologyMap_eq`, `HomotopyEquiv`,
  `HomologicalComplex.exactAt_iff'`, `HomologicalComplex.exactAt_iff_isZero_homology`,
  `HomologicalComplex.Acyclic`, `HomologicalComplex.extend_exactAt_iff`,
  `ComplexShape.Embedding.embeddingUp'Add`, `HomologicalComplex.restriction`,
  `HomologicalComplex.restrictionHomologyIso`. Assumed: `CochainComplex.of` needs decidable equality on
  `I`, supplied classically; for `1 = 0` the shape `ComplexShape.up I` relates each degree to itself.
- Limits and exactness (Layer 3): `evaluationJointlyReflectsLimits`, `evaluationJointlyReflectsColimits`
  (`Mathlib/CategoryTheory/Limits/FunctorCategory/Basic.lean`), `combinedIsColimit`,
  `HomologicalComplex.isLimitOfEval`, `HomologicalComplex.isColimitOfEval`,
  `preservesLimit_of_preserves_limit_cone`, `JointlyFaithful.jointlyReflectMonomorphisms`,
  `JointlyFaithful.jointlyReflectEpimorphisms`, `JointlyFaithful.jointlyReflectsIsomorphisms` (balanced
  source), `JointlyReflectMonomorphisms.mono_iff`, `JointlyReflectEpimorphisms.epi_iff`,
  `JointlyReflectIsomorphisms.isZero_iff`, `JointlyReflectIsomorphisms.exact_iff`,
  `JointlyReflectIsomorphisms.shortExact_iff` (`Mathlib/CategoryTheory/Functor/ReflectsIso/Exact.lean`),
  `Abelian.isLimitMapConeOfKernelForkOfι`, `Abelian.isColimitMapCoconeOfCokernelCoforkOfπ`,
  `Abelian.functorCategoryAbelian` (no smallness hypothesis), `additiveFunctor` with the abelian
  full-subcategory instance of `Mathlib/CategoryTheory/Abelian/Subcategory.lean`,
  `IsZero.iff_id_eq_zero`, `ShortComplex.exact_iff_isZero_homology`.
- Retracts and idempotents (Layers 4–5): `CategoryTheory.Retract`, `Idempotents.Karoubi`,
  `Idempotents.Karoubi.decomposition`, `coprod.map_epi`, `yoneda`, `coyoneda`, `preadditiveCoyoneda`,
  `CommSq.horiz_comp`.

### From Tau Ceti

- `TauCeti.additiveFunctor_isClosedUnderLimitsOfShape` and
  `TauCeti.additiveFunctor_isClosedUnderColimitsOfShape`, with the instances containing zero and closed
  under kernels, cokernels and finite products for `additiveFunctor`
  (`TauCeti/CategoryTheory/Preadditive/AdditiveFunctor/Basic.lean`); used in 3.2 and 3.5.
- `ShortComplex.exact_iff_evaluation` (`TauCeti/Algebra/Homology/ShortComplex/FunctorCategory.lean`):
  exactness in a functor category into an abelian category is objectwise; used in 3.5.
- `Homotopy.idPow` and `Homotopy.idPow_hom` (`TauCeti/Algebra/Homology/Homotopy.lean`): from a homotopy
  `h` from `1` to `s`, a homotopy from `1` to `sᵐ` with components `Σ_{k<m} (sᵏ)_i·h(i, j)`; used in 5.3.
- `TauCeti.Contraction` and `TauCeti.Contraction.homotopyEquiv`
  (`TauCeti/Algebra/Homology/Contraction/Basic.lean`), for cochain complexes over `ℤ`; used in the
  comparison of 4.7.
- `TauCeti.ModCat` (`TauCeti/CategoryTheory/Preadditive/ModCat/Basic.lean`), whose abelian instance is
  obtained by the route of 3.5; used in a Check of 3.5.

### From TauCetiRoadmap.QuiverRepresentationsPartII

- A section the package adds at the end of QuiverRepresentationsPartII Layer 0 (its section on
  representations of a quiver with relations): for a quiver `Q`, relations `ρ` (finite `ℤ`-linear
  combinations of parallel paths) and a preadditive category `C`, the representations of `Q` in `C`
  satisfying `ρ` form a full subcategory of the functors from the path category of `Q` to `C`,
  preadditive with pointwise operations and `K`-linear when `C` is, and equivalent to the additive
  functors to `C` from the free preadditive category on `Q` (Mathlib's `CategoryTheory.Free ℤ` of the path
  category) modulo the two-sided ideal generated by `ρ` (Mathlib's `Quotient.preadditive` and
  `Quotient.linear`). Used in 2.3, 2.8 and 4.2.

## References

- [OAI26lib] OpenAI, *Formal library accompanying the OpenAI Math Release preprints*, folder `lean/OAI`
  of the repository github.com/openai/math, 2026, at commit a2bbc6f (Apache License 2.0). Machine-written
  and not refereed; read as text, nothing built. The files BinSum.lean and P3/Paired/ (Blocks.lean,
  Tag.lean, Pair.lean, Complex.lean, Pair/Limits.lean, Sandwich.lean, Homotopy.lean,
  Step.lean, Cover.lean, Flip.lean) of `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD`, with the
  declarations cited in the sections.
- [Stacks] The Stacks project authors, *The Stacks project*, chapter Homological Algebra: Tag 0103
  (direct sums in a preadditive category and the total identity), Tags 09SG and 09SH (Karoubian
  categories and the splitting of idempotents), Tag 0112 (composition with a homotopy) and Tag 0113
  (homotopy equivalences of complexes).
- [BarNatan07] D. Bar-Natan, *Fast Khovanov homology computations*, J. Knot Theory Ramifications 16
  (2007), 243–255; arXiv:math/0606318 (version 1), Lemma 4.2 of the arXiv version (Gaussian elimination
  in an additive category).
