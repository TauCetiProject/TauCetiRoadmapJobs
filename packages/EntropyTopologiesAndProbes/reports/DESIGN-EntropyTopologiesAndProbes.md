# Design report: EntropyTopologiesAndProbes

## What the design covers

`packages/EntropyTopologiesAndProbes/design/README.md` and `design/plan.json` plan Part I of the two-part family as
filed: five layers, sixteen sections, 34 Checks (`design_summary`: "design of EntropyTopologiesAndProbes: 5 layers,
16 targets, 34 tests, 0 gaps"). The section ids keep the family's item numbers as minor numbers, as the triage
recommended (C1): 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.15, 5.16. The headline labels (1)–(12) are kept. The
Conventions publish the map from item number to section id.

- **Layer 1, probes.** §1.1 probe kits (K1)–(K6), the API (a)–(d) and the general statement (e) on N-kernels as
  pullbacks and the coreflection onto N-trivial objects. §1.2 probes with (L1)–(L3) and weighted categories. §1.3
  saturation (definition only).
- **Layer 2.** §2.4 cost, with the general statement on distance to a set and directed Hausdorff excess in
  Lawvere metric spaces. §2.5 local conditions (a)–(i). §2.6 the entropy topology, headline (1), with (b) and the
  added general statement (c) for weighted categories with a closed ideal. §2.7 the sheaf criterion (2) and
  reduced sheaves.
- **Layer 3.** §3.8 sheafification and quotients. §3.9 limits, colimits, sectionwise products, additivity. §3.10
  headline (3), the mono/epi/iso criteria, and the added general statement (c) on sheaves vanishing where only the
  maximal sieve covers.
- **Layer 4.** §§4.11–4.13, the general statements on any site: the frame of subsheaves, images and inverse images,
  regularity of sheaves of sets, pointed subsheaves, sums, products and the projection formula. §4.14 excess and
  entropy with (4)–(6). §4.15 the product, shear and complement statements (7)–(10).
- **Layer 5.** §5.16 real dimensions and headlines (11), (12).
- A provenance section carries the filed §17 comparison, and `## Downstream consumers` names Part II and the two
  board targets that use this part.

### How the triage's constraints were settled

- **C1 (ids).** As recommended; see above.
- **C2 (general statements).** G1 is §2.6(c) and G2 is §3.10(c), each a target beside the filed statement, whose
  route is the filed one read at that generality. G3 (the excess in the setting of G1), which the triage marked
  optional, is not planned: §4.14 is stated for probes, as filed, and no consumer asks for the wider setting.
- **C3 (route for (3)).** The route is Mathlib's instance making a full subcategory of an abelian category abelian
  when it contains zero and is closed under kernels, cokernels and finite products
  (Mathlib/CategoryTheory/Abelian/Subcategory.lean, read at the pin), fed by §3.9(a). The filed coimage–image route
  is named in the provenance section as the formal library's route. (3) is a Prop-valued statement.
- **C4 (foundations).** The frame on subfunctors is in §4.11(a) (Mathlib's complete lattice with
  `CategoryTheory.Subfunctor.iSup_min`, through `Order.Frame.ofMinimalAxioms`). The regularity of sheaves of sets is
  in §4.11(c), stated and routed; no instance exists at the pin (RegularCategory/Basic.lean has the class and
  Frobenius reciprocity only). Lawvere metric spaces are defined in §2.4(b) and used in §4.14(6).
- **C5 (no sorry'd data).** The Conventions fix the carriers: the entropy topology is the `sInf` of the topologies
  containing the covering sieves, and (1) identifies its covering sieves; cost is defined for any function on
  arrows; (11) is the four properties of λ.
- **C6 ((K1)).** Kept in the kit, not assumed in §2.6(c) or §3.10(c).
- **C7 (names).** The pointed subsheaves' carrier is not named `Part` (Conventions, Homonyms); the formal library is
  cited by file and declaration name, never by line.

### Routes changed from the filed ones (statements unchanged)

- (3): Mathlib's closure instance instead of the coimage–image comparison (C3).
- (1): the entropy topology is defined as an infimum, so (1) reads "the J_P-covering sieves are exactly the
  covering sieves; so the covering sieves form a Grothendieck topology". The content is the filed one; the
  route (§2.5(a), (c), (g)) is unchanged, with `CategoryTheory.GrothendieckTopology.mem_sInf` added.

## Adversarial pass

Notation: V = the vector-space probe (finite-dimensional spaces over k, zero maps null, kernels, loss = dim coker);
F = the finite-abelian-group probe (loss = log of the order of the cokernel); O = the one-object probe.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (K1)–(K6) | V; O; category W→V→U with N = {h, h∘g} | V: Z(f) = ker f, qX = 0, id_0 null; O: all arrows null; W→V→U: no null identity, h not factorable through an N-trivial object | axioms consistent; closedness fails in the third | added the third as a non-example Check |
| §1.1(a) pairing null iff components null | V, f = id_k, g = 0 | ⟨id, 0⟩ nonzero, id nonzero: both sides false; ⟨0, 0⟩ = 0 with both null | holds both ways | none |
| §1.1(b) null iff factors through N-trivial; closedness iff (K6) | V; reproved (K6) from closedness | ι_X = b∘a through Q, b = ι_X∘c, c∘a = id_(qX) null | holds | none |
| §1.1(c) ι_f∘a null iff a null | V, f = 0 : k → k, a = id_k | ι_f = id_k, ι_f∘a = id nonzero, a nonzero | holds | none |
| §1.1(d) N-monic maps have N-trivial Z(f) | V, f injective vs f = 0 : k → k | injective: ker = 0 N-trivial; 0-map: 1 ↦ v gives a ≠ 0 with f∘a = 0, so not N-monic | holds; N-monic = injective in V | Check added |
| §1.1(e) N-kernels are pullbacks of ι_Y; coreflection | zero morphisms of vector spaces; O | pullback of 0 → Y along f is ker f; O: ι = id invertible at the N-trivial object | holds in both directions | none |
| §1.2 (L1)–(L3) and the weighted-category statement | V with f = g = id_k; O | ⟨id, id⟩ = diagonal, dim coker 1 = 0 + loss(0 → k) = 0 + 1; variant loss(f) + loss(g) = 0; O: 0 = 0 + 0 | (L3) holds; variant refuted | Check added |
| (L3) symmetry under swapping the factors | V, f : A → X, g : A → Y | loss(f) + loss(g∘ι_f) and loss(g) + loss(f∘ι_g) both equal dim X + dim Y − dim A + dim(ker f ∩ ker g) | consistent with the swap isomorphism and (L1), (L2) | none |
| §1.3 (S1), (S2) | O; V with X_n = k | O: T_n = 1, p_n = id, loss 0 ≤ B; V: dim T_0 = dim T_n + n for all n, impossible | O saturated, V not | two Checks added |
| §2.4(a) cost as infimum | empty condition; full condition in V | cost(∅) = ∞; full: loss(id) = 0 | holds | Check added |
| §2.4(b) Lawvere triangle bounds for d(x, B), H | B = ∅, A ≠ ∅; A = ∅; V arrows into k | H(A, ∅) = ∞; H(∅, B) = 0; d(id_k, 0_k) = 1, d(0_k, id_k) = ∞ | bounds hold in the empty cases; d is asymmetric, so the symmetric Mathlib bound is weaker | asymmetry Check added |
| §2.4(b) instance d(f, p) = cost(f*p) | V, U = k, p = null arrows, f = id | d(id, p) = cost(p) = 1 = loss(0 : 0 → k) | holds | Check "cost of nullity" (n for kⁿ) |
| §2.4(c) cost(p) ≤ cost(q) + r | V, q = full condition, p = null arrows, r = 1 | cost(f*p) ≤ 1 for f into k; cost(p) = 1 ≤ 0 + 1 | holds | none |
| §2.5 locality (i), (ii) | V, condition "f surjective" into k | cost 0 via id; null arrow 0 → k not surjective | cost zero without locality | non-example Check added |
| §2.5(e) local at N-trivial U contains id_U | V, U = 0 | every arrow into 0 is null, so local conditions at 0 are all arrows into 0 | holds | Check added (corrected an earlier draft claiming "contains id_0" suffices) |
| §2.5(g) local character | W→V→U with N = {h, h∘g}, weights 0 | see §2.6(c) row | fails without closedness, which (g) uses through §1.1(b) | recorded in §2.6(c) |
| §2.5(i) finite I; cardinal form | I = ∅; I finite | I = ∅: empty conjunction = all arrows, local by (a); κ⁺ = 1, "fewer than 1" = empty family | consistent at the degenerate index | none |
| §2.6 (1) topology | V; F | V: cost 0 forces a surjection (integer losses), which splits, so id_U lies in the sieve: chaotic topology; F: sieves containing a surjection; sieve generated by ℤ/4 → ℤ/2 covers ℤ/2, omits id (maps ℤ/2 → ℤ/4 land in 2ℤ/4ℤ) | topology axioms hold in both; non-trivial in F | two Checks added |
| §2.6(a) wrong variant "contains the null arrows" only | V, U = k², sieve of zero maps | contains all null arrows; cost = dim U = 2 ≠ 0 | variant accepts a non-covering sieve | recorded in the Check |
| §2.6(b) local iff contains a covering sieve; null id_U | V, U = 0; lower-set statement with I = ∅ | only the maximal sieve covers 0; empty intersection = whole set in both families | holds | none |
| §2.6(c) weighted category with closed ideal | W→V→U, N = {h, h∘g}, weights 0 | S = ⟨h⟩ covers U; R = ⟨h∘g⟩: h*R = ⟨g⟩ covers V, (h∘g)*R maximal, R omits null h | transitivity fails without closedness; closedness is the needed hypothesis | hypothesis kept; non-example Check added |
| §2.7 (2) sheaf criterion | O (only maximal sieve); F with Hom(−, ℤ/2) | O: every presheaf a sheaf, (sep) and (glue) trivial at id; F: matching family on ⟨g⟩, g surjective, descends along the coequaliser g | holds | Check added |
| §2.7(b) reduced sheaves; essential image | V constant presheaf ℤ; O | ℤ at 0 nonzero: sheaf, not reduced; O: only 0 reduced | reducedness is a real condition | Check added |
| §3.8(a) maps out of a locally surjective π | F, π = reduction mod 2 on Hom(−, ℤ/4) | kernel pair maps; a map constant on fibres factors through Hom(−, ℤ/2) | holds | none |
| §3.8(b) surjective over N-trivial objects | V and F at 0 | sections at 0 are 0 on both sides | holds | none |
| §3.8(c) quotient by k | F, X = Hom(−, ℤ/4), k = maps into 2ℤ/4ℤ | k(0) = X(0) = 0; (X/k)(ℤ/2) = 0; quotient sheaf at ℤ/2 = ℤ/2 | quotient sheaf differs from sectionwise quotient, as the statement allows | Check added |
| §3.8(c) equivalence of the two forms of π | same | π x = 0 iff x ∈ k sectionwise; locally surjective | both forms hold | none |
| §3.9 limits, products | I = ∅ product | value one-element group everywhere: zero object | holds | Check added |
| §3.10 (3) abelian | F short sequence | 0 → Hom(−, ℤ/2) → Hom(−, ℤ/4) → Hom(−, ℤ/2) → 0 exact in reduced sheaves | consistent | Check added |
| §3.10(b) epi iff locally surjective | F, reduction mod 2 | locally surjective; over ℤ/2 the identity is not in the image | the variant "surjective on sections" fails | non-example Check added |
| §3.10(c) sheaves vanishing on Q | Q = N-trivial objects of V or F | recovers (3) | holds | none |
| §4.11(a) nucleus; idempotence on any presheaf | transitivity argument | S(x, cl G) = {f : f*S(x, G) covers}; local character gives S(x, G) covering | holds without F a sheaf (Mathlib states idempotence for sheaves; noted in the supplier contract) | none |
| §4.11(b) image sheaf vs presheaf image | F, reduction mod 2 | presheaf image omits id_(ℤ/2); closure = everything | φ_* must close the image | Check added |
| §4.11(c) regular; regular epi = locally surjective | F, reduction mod 2 | kernel pair coequaliser is the map (Stacks Lemma 7.11.3) | holds | none |
| §4.12(b) φ⁻¹ preserves nonempty joins only | F, φ = reduction mod 2 | φ⁻¹{0} = maps into 2ℤ/4ℤ, nonzero at ℤ/2 (1 ↦ 2) | empty join not preserved, as stated | Check added |
| §4.12(c) negation | V, A = Hom(−, L) | −A = A for a subgroup | involution holds | none |
| §4.13(a) sums | V, X = Hom(−, k²), two lines | sum = X, meet = {0}; A + {0} = A vs empty join {0} | holds; only nonempty joins preserved | two Checks added |
| §4.13(b) projection formula | groups, A subgroup, B trivial | φ⁻¹φ_*A = A·ker φ (Subgroup.comap_map_eq) | agrees with the library | none |
| §4.13(d) products, finite I | I = ∅ | empty product of parts = top, empty intersection of sieves = maximal sieve | equality case holds | none |
| §4.14(a) membership criterion | reduced X vs non-reduced constant ℤ on V | reduced: the restriction of x along a null f is 0, so the sieve contains the null arrows and covers; for the non-reduced constant ℤ on V, x = 1 over 0 restricts to 1 ≠ 0 along the null id_0, which is why reducedness is assumed | reducedness used exactly there | none |
| §4.14 entropy values | V: Hom(−, kᵐ); F: Hom(−, ℤ/2) | c_0(x) = rank x, ent = m; ent = log 2 | finite, as expected | two Checks added |
| §4.14 (4) | V, lines L₁ ≠ L₂ | H(Hom(−, L₁), Hom(−, L₂)) = 1, not ≤ | vanishing detects inclusion | Check added |
| §4.14 (5) | V, X ⊇ Hom(−, L) ⊇ {0} | 2 ≤ 1 + 1 (equality) | holds | none |
| §4.14 (6) | φ = −id; φ = reduction mod 2 | H(−A, −B) = H(A, B); H(φ_*X, {0}) = H(X, φ⁻¹{0}) = log 2 on both sides for F (sections of ℤ/4 reduce to 0 along arrows into their mod-2 kernel: cost log 2 when nonzero mod 2) | equality holds in the tested case | none |
| §4.14(c) joins | empty family | H({0}, B) = 0 = sup ∅ | holds | none |
| §4.15 (7) | V, X = Y = Hom(−, k), C = A′ × B′ | reduces to (8) | holds | none |
| §4.15 (8) | V: Hom(−, k) × Hom(−, k) | ent = 2 = 1 + 1; maximum would give 1 | additivity holds, maximum refuted | Check added |
| §4.15 (9) | V: A = X = Hom(−, k²), B = Hom(−, L), C = {0}; A = {0}; B = {0}; C = X | 1 + 1 ≤ 2; 0 + H(B, C) ≤ H(B, C); H(A, C) + 0 ≤ H(A, C); 0 ≤ 0 | holds, with equality in the first | Check added |
| §4.15(b) | empty family | H({0}, {0}) = 0 ≤ 0 | holds | none |
| §4.15 (10) | V, X = Hom(−, k²), B = Hom(−, L) | H(X, B) = 1, H(B, {0}) = 1, ent(X) = 2 | equality holds | Check added |
| §5.16 (D1)–(D5), λ | V with dim; F with log of order | (D5) is rank–nullity; order(X) = order(im f)·order(ker f); λ = dim coker, log order coker | real dimensions | Checks added |
| §5.16(a) δZ⟨f, g⟩ = δZ(g∘ι_f) | V, f = g = id_k | Z⟨id, id⟩ = 0; g∘ι_f = 0 → k with Z = 0 | 0 = 0 | none |
| §5.16 (11) pairing law | V, f : A → X, g : A → Y | δX + δY − δA + δZ(g∘ι_f) on both sides | holds | none |
| §5.16 (11) λ(f) = δY for null f; λ(ι_f) | V, f = 0 : k → k²; ι_f for f = 0 : k² → k | λ = 2 = δY; λ(ι_f) = 2 − 2 = 0 (ι_f = id) | holds | none |
| §5.16 wrong variant δY − δX | V, k → 0 | −1 < 0; λ = 0 − 1 + 1 = 0 | variant refuted | non-example Check added |
| §5.16 (12) | V, f = 0 : k² → k; f = id_(k²) | 2 − 2 = 0 attained by a = id; 2 attained by 0 → k² | holds | Check added |
| Convention witnesses | V | loss⟨id_k, id_k⟩ = 1; d(id_k, 0) = 1, d(0, id_k) = ∞ | pin composition order, direction of ι_f and of d | stated in Conventions |

Context check (item 2 of the pass): every statement of Layers 2–5 carries its standing hypothesis in its section
opening ("P is a probe", "X, Y reduced sheaves of abelian groups on J_P"); the general statements §§4.11–4.13 state
their site and universe; §2.6(c) and §3.10(c) state their own hypotheses. Generality (item 3): §3.9(b) states the
universe condition on index types; §4.11 allows sheaves of sets in any universe, which the Mathlib carriers
(`CategoryTheory.Sheaf.image` for `Sheaf J (Type w)`) allow. Duplication (item 9): every library fact is cited, not
restated; the only claims of absence are the frame on `CategoryTheory.Subfunctor` and `CategoryTheory.Regular` for
sheaves of sets, checked by grep over the pinned Mathlib and Tau Ceti (no `Frame (Subfunctor …)` and no `Regular`
instance for sheaves).

## Notions moved down from later roadmaps

None. The roadmap has no roadmap supplier.

## Proposed Part IIs

EntropyTopologiesAndProbesPartII is the family's filed Part II (weighted ultrapowers, transfer of excess,
saturation of non-principal ultrapowers, the sequential cost bound, countable products and coproducts). No other
extension is proposed. The wider setting of §4.14 (the excess for a weighted category with a closed ideal, G3 of the
triage) could be stated later at no cost to this plan; no consumer needs it.

## Gaps

None. Every prerequisite is a pinned Mathlib or Tau Ceti declaration or an earlier section; `plan.json` has an
empty `gaps` list and `validate_plan` returns no problems.

## Sources

- OAI26SAC1 (SAC I), OAI26SAC2 (SAC II), OAI26SAClib: recorded by the triage (author-page, certified, commit
  a2bbc6f). I read SAC I §47 (OAI26SAC1 lines 18106–18200, pp. 354–356) and SAC II §§9.1–9.2 (OAI26SAC2 lines
  2437–2562, pp. 50–52) and the fifteen library files in the cache. Page markers equal printed pages in both
  manuscripts (running heads at OAI26SAC1 line 18124 and OAI26SAC2 line 2435). No `sorry`, `admit`, `axiom` or
  `native_decide` occurs in the fifteen files (grep -w).
- Stacks (new key): fetched through the service (open-repository, certified) at Tag 00ZG, the chapter Sites and
  Sheaves. SAC I cites it as its reference [57] (OAI26SAC1 line 22582) for sheafification (the citation at
  OAI26SAC1 line 18196). Locators checked in the extraction: Lemma 7.10.1 (Tag 00W2) at line 717, p. 16;
  Lemma 7.10.15 (00WJ) line 904, p. 20; Lemmas 7.11.2 (00WN) and 7.11.3 (086K) lines 951, 955, p. 21;
  Definition 7.47.6 (00Z4) and Lemma 7.47.9 (00Z7) lines 4939, 4968, p. 106; Section 7.49 (00ZG) line 5124,
  p. 110; Theorem 7.49.3 (00ZJ) line 5172, p. 111. Printed running heads equal page positions (line 942: p. 21).
- Could not read: F. W. Lawvere, *Metric spaces, generalized logic, and closed categories* (1973), the classical
  source of Lawvere metric spaces (§2.4(b), §4.14(6)). The service resolved it only to the paywalled publisher DOI
  (recorded as uncertified); since I did not read it, I removed the entry and cite nothing for the two elementary
  general statements, which are proved in place (the classical-citation rule: fact and work named here). The open
  reprint in Theory and Applications of Categories, Reprints 1, is on a host the service does not know; the triage
  recorded the same refusal.
- Statements I take to be new with the collection (SAC I, SAC II and the formal library), not classical: probe kits
  and probes with (L1)–(L3), the entropy topology, reduced sheaves on it, the excess and entropy of reduced sheaves
  with (4)–(10), real dimensions with (11), (12), and saturation. Classical and cited to Mathlib or Stacks: sites,
  sheafification, the abelian category of sheaves, epimorphisms of sheaves, regularity facts, frames and nuclei.
- No `needs-references.toml` is submitted: nothing the design depends on is missing.

## Ownership against open work

- `roadmaps grep -i --fixed` at the open heads and on main, one phrase per call: "Lawvere metric" (only
  InjectiveMetricSpacesAndTightSpans, which says the directed tight span of a Lawvere metric space is not treated
  there), "quasi-metric", "quasimetric" (other notions), "Hausdorff excess", "directed Hausdorff", "weighted
  categor", "null morphism", "Regular (Sheaf", "frame of subsheaves", "hemimetric", "asymmetric distance",
  "generalized metric" (no match anywhere), "regular categor" (BicategoriesOfRelations: relations in a regular
  category and `Regular (Type u)`; nothing on sheaves), "Subfunctor.sheafify" (SemiringSchemes, images only),
  "ideal of morphisms" (quotients by ideals in DGAInfinity and SoergelBimodules, other objects), "infEDist"
  (symmetric uses), "probe" (unrelated uses). EnrichedCategories on main does not treat `[0, ∞]`-enriched
  categories.
- A grep of every board package's README, design README and target for the same objects found nothing outside this
  package. The board package index lists no package under review.
- This roadmap owns the Lawvere-metric excess, the frame and regularity of sheaves of sets and the pointed-subsheaf
  calculus because no roadmap on main, open pull request or package states them; BicategoriesOfRelations (open) is
  not cited, and this roadmap uses only Mathlib's `CategoryTheory.Regular`.
- `roadmaps overlaps` refuses a name not yet in a pull request; with no roadmap supplier there is no cited id that an
  open revision could drop.
- There is no `Suggested.lean` at the design stage, so no declaration name is at stake.

## Dependency check

```
candidate: EntropyTopologiesAndProbes is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

No UPWARD or CYCLE line. With no roadmap supplier the roadmap can be placed before its consumers anywhere in the
order.

## Section check

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other mechanical checks: the design lane's scans (residue, latex, PR numbers, private paths, layer ids, target ids)
report 0 hits; `gates.readme_targets` finds 16 sections; `validate_plan` returns `[]`; `sources check` reports 0
problems; `roadmaps resolve` finds no unresolved citation or name. It does not check Mathlib names on this host, so
every backticked name was checked by a scan of declarations in the pinned Mathlib and Tau Ceti: all resolve except
the formal library's own declarations (cited by file), Mathlib's `Part` (a `structure Part.{u}`, missed by the scan's
pattern) and `Set.add_image_prod`, `Set.image_add`, `Set.preimage_add_preimage_subset`, which are generated by
`to_additive` from `Set.image_mul_prod`, `Set.image_mul` and `Set.preimage_mul_preimage_subset`
(Mathlib/Algebra/Group/Pointwise/Set/Basic.lean, attributes checked).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 probe kits | §1.1 | reworded |
| §2 probes and loss | §1.2 | reworded |
| §3 saturated probes | §1.3 | reworded |
| §4 cost of a condition | §2.4 | reworded |
| §5 local conditions | §2.5 | reworded |
| §6 entropy topology, (1) | §2.6 | reworded: J_P is defined as an infimum of topologies and (1) identifies its covering sieves with the filed ones (C5); (c) added beside it |
| §7 sheaves, (2) | §2.7 | reworded |
| §8 sheafification and quotients | §3.8 | reworded; the declaration name of Mathlib's colimit statement corrected (see Doubts) |
| §9 limits, colimits, products | §3.9 | reworded |
| §10 abelian category, (3) | §3.10 | reworded; route through Mathlib's closure instance; (c) added beside it |
| §11 subsheaves on any site | §4.11 | reworded |
| §12 pointed subsheaves | §4.12 | reworded |
| §13 sums and products | §4.13 | reworded |
| §14 excess and entropy, (4)–(6) | §4.14 | reworded (the top pointed subsheaf is written X, the zero one {0}) |
| §15 products, shear, complements, (7)–(10) | §4.15 | reworded |
| §16 real dimensions, (11), (12) | §5.16 | reworded |
| §17 comparison with the manuscripts | Provenance section, "Comparison with the manuscripts" | moved (a comparison, no statement); the manuscripts' claims beyond this part keep the form "the manuscript states" |

The filed "General inputs" are the supplier contracts (From Mathlib, From Tau Ceti); "Notation and conventions" and
"What the statuses mean" are the Conventions (Statuses, Homonyms); the end goal of "Why it matters" opens the
Summary; the consumers it names are under `## Downstream consumers`. Every filed status is carried: T1, definition
and general statement on each section's Status line, and the list of deductions in the Conventions and at the items
("deduced here").

## Beyond the filed text

- §2.6(c): the entropy topology of a small weighted category with a closed two-sided ideal (triage G1), with the
  non-example showing closedness is needed.
- §3.10(c): the abelian subcategory of sheaves vanishing on objects covered only by their maximal sieve (triage G2).
- The probe of finite abelian groups with δ the logarithm of the order, used in Checks of §§2.6, 2.7, 3.8, 3.10,
  4.11, 4.12, 4.14 and 5.16; the Checks throughout and the two convention witnesses.
- Stacks citations for the classical sheaf-theoretic facts (§§2.6, 3.8–3.10, 4.11).
- `## Downstream consumers`: OperatorCostsGaugesAndLogVolume and PairedComplexesAndTheCapacityDeterminantPartVII,
  from the triage's reading of their board targets.

## Doubts about the filed text

- Plain slip corrected: the filed `CategoryTheory.isColimitSheafifyCocone` (§§8, 9) is
  `CategoryTheory.Sheaf.isColimitSheafifyCocone` at the pin (Mathlib/CategoryTheory/Sites/Limits.lean, inside
  `namespace Sheaf`, line 209).
- The filed manuscript line numbers ("l.17411…", "l.2341…") match neither the PDF text's positions nor anything in
  the extractions (as the triage found); the README cites definition, proposition and printed page numbers only.
- No filed statement is believed false. Each headline was recomputed (table above).

## Untrusted text

Nothing in the filed text, the manuscripts, the library files or the Stacks chapter is addressed to the agent; no
passage was acted on as an instruction.
