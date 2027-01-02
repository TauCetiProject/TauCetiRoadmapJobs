# Design report: PairedComplexesAndTheCapacityDeterminant

## What the design covers

`packages/PairedComplexesAndTheCapacityDeterminant/design/README.md` and `design/plan.json` (39 targets
in six layers) plan Part I of the family: general homological algebra over a preadditive category `C`
and an additive commutative group `I` with a distinguished `1` (`1 = 0` allowed).

- **Layer 1 (1.1–1.5), binary biproduct data and their matrix calculus.** Lifts, descents, 2×2 matrices
  and direct sums of *given* Mathlib `BinaryBiproductData`; the calculus over finite bicones with a total
  identity (general); image data under additive functors; exchange and transport of summands; components
  of a natural transformation at a preserved limit (general).
- **Layer 2 (2.1–2.11), paired complexes and the assembled complex.** Block data, the four identities,
  intertwiners and the quiver `Q_I`; functors on block data; detection of relations (general); biproduct
  choices and `d_j(x, σ)`; square zero and intertwining criteria; `K(x, σ)`; the category `Pair(C, I)`;
  its identification with representations of `Q_I` with relations (stated as a theorem); induced functors;
  the assembly functor; compatibility with additive functors.
- **Layer 3 (3.1–3.5), limits, colimits and exactness.** Joint reflection and zero-object criteria
  (general); lanewise limits and colimits; monos, epis and zero objects; abelian structure and lanewise
  exactness; the general result on additive functors into an abelian category.
- **Layer 4 (4.1–4.8), compression, expansion and homotopy equivalences.** The Hom action; pointwise
  splitting of a natural idempotent (general); compression; expansion; boundary maps; contraction for
  invertible pivots with its general simultaneous form; the retract criterion for any complex shape
  (general); the homotopy equivalences.
- **Layer 5 (5.1–5.6), the shift map and epimorphisms onto retracts in the Karoubi envelope.**
- **Layer 6 (6.1–6.4), translation, sign twists and parity reversal.** Exactness by consecutive
  operators; translation over any `I` and sign twists (the triage's G1, G2); the filed `ℤ/2` statements.

Decisions:

- Mathlib's `BinaryBiproductData` is the carrier of binary biproduct data (no parallel structure to the
  collection's BinSum).
- The organisation is six layers named by their mathematics, with the section ids of this README (the
  filing's three layers split where the dependencies allow: limits and exactness, Layer 3, are needed by
  nothing later; the shift map needs the boundary maps of Layer 4; translation needs only Layer 2).
- The filed addition is carried as filed, to QuiverRepresentationsPartII, at the end of its Layer 0 (see
  Gaps and Doubts).
- Filed §11 (locations in the Lean development) is merged into 1.1.
- The triage's G3 clause "relation-satisfying representations in an abelian category form an abelian
  category with objectwise exactness" is not planned: no target needs it (the abelian structure of
  `Pair(C, I)` is proved directly in 3.4), and it follows from the addition's equivalence with 3.5.
- No `Suggested.lean` is written at the design stage; the README backticks only pinned Mathlib and Tau
  Ceti names, and describes its own proposed objects in prose; `plan.json` carries proposed Lean names.

## Summary and end goal

The filed "Why it matters" names the end goal: the Birch–Swinnerton-Dyer rank and leading-term formula for
abelian varieties over number fields, stated given named inputs by LeadingTermsOfLFunctionsOfAbelianVarieties,
reached through later parts of the family. The Summary opens with it in its own words and names three of
the parts the filing lists. None of these roadmaps exists yet on main, in an open pull request, on the
board or in the merge order.

## Adversarial pass

Computations were done by hand and checked with a pure-Python script on integer and rational matrices in
the row-vector convention (a map `ℤⁿ → ℤᵐ` is an `n × m` matrix, `f·g` is the product `F G`).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Matrix convention of `d_j` (Conventions, 2.4) | `I = ℤ`, `R_0 = ℤ`, `p_0 = 2`, other lanes `0` | `K^0 = 0 ⊕ ℤ`, `K^1 = ℤ ⊕ 0`, `d_0 = 2`; `H^1 = ℤ/2`, `H^0 = 0`; with the other pairing `ℤ/2` would sit in degree `0` | convention pinned | witness added to Conventions |
| 1.1 comparison `1 ⊕ 1` | standard data of `(ℤ, ℤ)` on `ℤ²` vs exchanged legs | `1 ⊕ 1 = π₁·ι'₁ + π₂·ι'₂ : (x, y) ↦ (y, x)` | swap, not identity | Check added |
| 1.1 product formula | `M(1,0,0,0)·M(0,1,0,0)`, reversed | `M(0,1,0,0)` and `0` | non-symmetric, as the formula says | Check |
| 1.1 Example | `M(1,1,0,1)·M(1,−1,0,1)` | `w = (1, 0, 0, 1)` | identity | Example |
| 1.2 zero off `S` | `J = ∅`; `J = {1,2}`, `S = {1}` | `1_P = 0`; `ι₂ = ι₂·π₁·ι₁ = 0`, so `1_{A_2} = 0` | holds | Checks |
| 1.4(b) transport | `ι = 1` and `α = β = 1` | new legs `π₁·α`, `α⁻¹·ι₁`: `α⁻¹·ι₁·π₁·α = 1` | holds | none |
| 1.5 components | `F = G`, `α = 1` | `α_P = 1 = 1_A ⊕ 1_B` | holds | none |
| 2.1 identities | constant `(1, 1, −1, −1)` on `ℤ`, `I = ℤ` | identities `1−1, 1−1, −1+1, −1+1 = 0`; `a·a = 1` | differential although `(R, a)` is no complex | Check |
| 2.1 identities | constant `(1, 0, 1, 0)` | values `(1, 0, 0, 1)` | fails first and fourth | Check |
| 2.1 `β_R` | any `R` | identities `0, 0, 1·0 + 0, 0` | differential | none |
| 2.3 (3)/(4) | `V → 0`, `0 → V` with `V` non-differential | components epi (resp. mono) only | conclusions fail, hypotheses needed | Check |
| 2.5(a) square zero | `(1,1,−1,−1)`: `d = [[1,1],[−1,−1]]` | `d² = 0`; `d(u,v) = (u−v, u−v)`, kernel = image = diagonal | holds both ways | Check |
| 2.5(a) converse | `(1,0,1,0)`: `d = [[1,0],[0,1]]` | `d² = 1 ≠ 0` and identities fail | iff confirmed | none |
| 2.5 degenerate `1 = 0` | `I = 0`, one lane | `d = [[a, b],[p, c]]` on `R ⊕ R`, `d²` entries are the four identities | holds | Check |
| 2.6 cone case | `b = p = 0` | `d(u,v) = (a u, c v)` | `K = (R, c) ⊕ (R, a)` up one degree, unsigned | Check |
| 2.7 isomorphisms | `I = 0`, `ℚ`, `(1,−1,−1,1)` vs `(−1,−1,1,1)` | scalar `λ`: `λ·(−1) = 1·λ` forces `λ = 0` | lanewise iso without intertwining gives none | Check |
| 2.10 faithful, not full | `β_R`, lanes `ℤ`, `I = ℤ`; `d = [[0,0],[1,0]]` | `φ = [[α, 0],[γ, α]]` commutes with `d` for `α = 3`, `γ = 5`; `K(f)` has `γ = 0` | `K` not full | Check |
| 2.10 choice independence | exchanged legs in one degree | comparison is the swap there | iso, not equality | Check |
| 3.1(b) zero criterion | zero functor on abelian groups, `X = ℤ` | `E(ℤ) = 0`, `ℤ ≠ 0` | joint faithfulness needed | Check |
| 3.2 empty diagram | `J = ∅` | terminal paired complex has zero lanes | holds | Check |
| 3.4 exactness | `2 : X → X` on `(1,1,−1,−1)` | mono lanewise (`2` injective on `ℤ`), cokernel lanes `ℤ/2` | short exact lanewise | Check |
| 3.5 general result | `A` = one object `ℤ`; `A = Cᵒᵖ`, target abelian groups | usual exactness; Tau Ceti `ModCat` has `Abelian` by `inferInstance` (its file, example line) | consistent | Check |
| 4.1 `β_R[s, q] = β_S` | `s = q = 0`, `S ≠ 0` | `β_R[0,0] = 0 ≠ β_S` | hypothesis `s·q = 1` needed | Check |
| 4.2 splitting | naturality of `i` | `W(α)·i_w = i_v·V(α)·e_w = i_v·e_v·V(α) = i_v·V(α)` | holds | none |
| 4.3 compression | lanes `ℤ²`, `a = diag(1,0)`, `b = E₁₂`, `c = diag(0,−1)`, `p = −E₂₁` | all four identities `0`; `d² = 0`; `E₁₁` intertwines `a, c` but not `b, p`; compressed `(1, 0, 0, 0)` has first identity `1` | intertwining hypothesis needed | Check |
| 4.4 expansion pivot | `R = 0`; `S = R`, `i = r = 1`; `R = ℤ ⊂ ℤ²`, `p = 7` | `β_S`; `1 − 1 + p = p`; pivot `diag(7, 1)`, `(1 − r·i)·pivot = 1 − r·i` | holds | Check |
| 4.5 boundary entries | `X = Y = β_R` | `∂h = diag(h_{j−1}, h_j) = K(h)`; `h = 1` gives `1` | consistent with 4.6 | Check |
| 4.5 entry formula | general, by hand | `d_j·k_{j+1} + k_j·d_{j−1}` has entries `h_{j−1}p'_{j−1}`, `a_{j−1}h_j + h_{j−1}c'_{j−1}`, `0`, `p_j h_j` | matches OAI boundary_f | none |
| 4.6(a) contraction | 200 random square-zero `2×2` rational blocks with invertible `φ`; `I = 0`, `(1,−1,−1,1)` on `ℚ` | `d·h + h·d = 1` in all; `d = [[1,−1],[1,−1]]`, `d·h + h·d = 1` | holds | Checks |
| 4.6 invertibility needed | `p_0 = 2` witness | `H^1 = ℤ/2` | not contractible | Check |
| 4.6(b) `o(p⁻¹) = 0` | third identity multiplied by `p_i⁻¹`, `p_{i+1}⁻¹` | `a_i p_{i+1}⁻¹ + p_i⁻¹ c_i = 0` | holds | none |
| 4.7 retract criterion | `L = 0`; `K = (ℤ →2 ℤ)` | criterion reads `1_K ≃ 0`; `H^1 = ℤ/2 ≠ 0` | consistent | Checks |
| 4.8(a) `∂e = K(e)` | general, by hand | `o_i(e) = a_i e_{i+1} + e_i c_i = 0` from `e p = e`, third identity, intertwining | holds | none |
| 4.8(d) pivot condition | all blocks `0`, lanes `ℤ`, compress to `0` | intertwining holds; `(1 − 0)·0 = 0 ≠ 1`; `K(X)` has `H^j = ℤ²`, compression `0` | condition needed | Check |
| 4.8(d) with `p = 1` | `S = 0` | `K(X) ≃ 0` | agrees with 4.6 | Check |
| 5.2 shift map | `β_R`; `(1,1,−1,−1)` | `θ = 0`; `θ = 1 − (d k + k d) = [[2,0],[0,2]]`, formula `1 − p = 2`, `−(a + c) = 0` | agree | Checks |
| 5.3(i) | `n = 0` | `T⁰·f = f = f·T'⁰` | holds | none |
| 5.5 conditions | `p = e = 0`, `y` non-differential; `p = 0`, `e = 1` | (1)–(3), resp. (1), (3), (4) hold, `y` fails | (4) and (2) needed | Checks |
| 5.5 positive cases | compression `(r, 1)`; expansion `(i, r·i)` | `i·(r·i) = i`; `i·f = i·g ⇒ r·i·f = r·i·g`; `r·i·r·(·)·i = r·(·)·i` | both satisfy (1)–(4) | Checks |
| 5.6(d)(i) | `n = 0` | `ē·1 = ē ≠ 1` unless `e = 1` | `n > 0` needed | Check |
| 6.1 | `1 = 0` | previous and next of `0` are `0` | exactness is kernel = image | Check |
| 6.2 translation | witness, `t = 1` | translate has lane `−1` with pivot `2`; cohomology `ℤ/2` in degree `0` = degree `0 + 1` of `K(X)` | holds | Check |
| 6.3(b) twist | any `I`; signs | twist identities `aa+bp`, `−(ab+bc)`, `−(pa+cp)`, `pb+cc` | always differential | none |
| 6.3(b) `ε` needed | `I = 0`, `ℚ`, `(1,−1,−1,1)` | identities `0` for data and twist `(−1,−1,1,1)`; `−λ = λ` | not isomorphic | Check |
| 6.3 existence of `ε` | `ℤ`, `ℤ/2`, `ℤ/3` | `(−1)^i`; `(1, −1)`; `ε(i) = ε(i+3) = −ε(i)` impossible | as stated | none |
| 6.4 flip | `ℤ/2`, `R_0 = ℤ`, `R_1 = 0`, `p_0 = 2` | `K^0 = 0 ⊕ ℤ`, `K^1 = ℤ ⊕ 0`, `H^1 = ℤ/2`, `H^0 = 0`; flip: `H^0 = ℤ/2`, `H^1 = 0` | degree moves by one, acyclicity preserved | Check |
| 6.4 signed flip iso | signs `ε(0) = 1`, `ε(1) = −1` | `ε(i)·(−a) = a·ε(i+1)` at `i = 0, 1`; `b` with `ε(i + 2) = ε(i)` | intertwines | none |

Context checks (pass items 2, 3, 6, 11): every headline states its standing hypotheses (`C` abelian in 3.4,
finite limits for the converse in 3.3, binary biproducts in 6.4(b) and 2.10's last clause, invertible
pivots in 4.6, the pivot condition in 4.8). No statement quantifies over data unrelated to the
construction: the boundary, shift map and chain-map statements are about `K(X, σ)` of the given `X`.
Generality: the prose and `plan.json` agree (any `I`, any biproduct choice; 4.7 and 5.3 at any complex
shape; 4.6(a) over `ComplexShape.up I`). Duplication by object (item 9): the pinned libraries were
searched for the objects (given-bicone matrix calculus, retract criterion, simultaneous contraction,
idPow naturality, joint-reflection zero criterion); what exists is cited (`JointlyReflectIsomorphisms.*`,
`Homotopy.idPow`, `TauCeti.Contraction` for `ℤ` only, additive functor closure instances).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The capacity determinant of the family's name belongs to the later parts of the family, which the
filing names; this part does not treat it.

## Gaps

One planned supplier addition, carried as filed:

- `quiver-relations-preadditive` → QuiverRepresentationsPartII, a section at the end of its Layer 0
  ("integer multisegments and maximal peeling"): representations of a quiver with relations in a
  preadditive category, their full subcategory of functors on the path category, its preadditive and
  `K`-linear structure, and the equivalence with additive functors on the free preadditive category
  (Mathlib `CategoryTheory.Free ℤ`) modulo the ideal of the relations (Mathlib `Quotient.preadditive`,
  `Quotient.linear`). Needed by 2.3, 2.8 and 4.2. Layer 0 was chosen because the section needs nothing of
  that roadmap and its Layer 0 has the fewest prerequisites; README Needs lines cite it in the layer form
  on one line, and `## Exact supplier contracts` lists it as a section the package adds.

## Ownership against open work

- `roadmaps grep` over main and all open roadmap pull requests at their heads, by object:
  `BinaryBiproductData` and "binary biproduct data" (no match); "quiver with relations" (only
  DonaldsonThomasTheoryDictionary, finite-dimensional algebras); "representations satisfying relations"
  (no match); "Karoubi envelope … epimorphism" (no match); "invertible pivot" (only
  SchurComplementsAndInertia, matrices over rings); "Gaussian elimination" and "retract … homotopy
  equivalence" (EquivariantGlNLinkHomology §1.5 and GlNLinkHomologyFunctoriality §1.3: single-entry
  Gaussian elimination for bounded complexes over `ℤ`, packaged as `TauCeti.Contraction`; cited in Scope
  as a different statement from the simultaneous contraction 4.6(a)). No second owner of paired complexes
  or of the general statements here.
- `roadmaps overlaps` reports no roadmap of this name on main or in an open pull request; the board's
  packages-under-review index is empty; the only family member on the board,
  PairedComplexesAndTheCapacityDeterminantPartVII, uses nothing of this roadmap (its triage).
- NoncommutativeFlatness §0.1 treats `Mod C` (target abelian groups); 3.5 cites the library's instance
  route for a general abelian target and states only the exactness corollary.

## Sources

- OAI26lib (certified, author-page, Apache-2.0): all eleven files read as text in the worker's cache;
  locators in the README name files and declarations only.
- Stacks (added; open repository, certified): chapter Homological Algebra PDF, Tags 0103 (direct sums
  with the total identity, Remark 3.6 of the chapter; Stacks line 111), 09SG and 09SH (Karoubian
  categories and idempotent splitting; lines 254–263), 0112 (composition with a homotopy; line 1646),
  0113 (homotopy equivalence; line 1653).
- BarNatan07 (added; arXiv, certified): Lemma 4.2, Gaussian elimination (BarNatan07 line 206), cited as the
  single-entry form of 4.6(a).
- **Could not read:** W. Crawley-Boevey, *Lectures on representations of quivers* (1992), for the notion of
  a quiver with relations: the sources service refused the URL on the author's Bielefeld page as not
  shown to be the author's own page. Under the classical-citation rule this is not requested; the notion
  keeps its library citations (Mathlib `Paths`, `CategoryTheory.Free`, `Quotient`) and the planned
  supplier section. B. Mitchell, *Rings with several objects* (1972), for abelian additive functor
  categories, resolved only to a paywall at triage and is not cited; 3.5 keeps its library citations.
  No `needs-references.toml` is written.
- Statements new with OAI26lib (no classical source read): paired complexes, block data on lanes, the
  assembled complex, compression and expansion, the shift map, epimorphisms onto retracts in the Karoubi
  envelope as defined in 5.5, and parity reversal; the general statements 1.2, 1.5, 2.3, 3.1, 4.2, 4.6(a),
  4.7 and 5.3 are standard facts whose library counterparts or classical relatives are cited where read.

## Dependency check output

```
candidate: PairedComplexesAndTheCapacityDeterminant is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A control on a scratch copy, changing the supplier citation to `QuiverRepresentationsPartII Layer 9`, gave
three `UNRESOLVED … Layer 9: not in the README` lines (the Needs lines of 2.3, 2.8 and 4.2), so the
section check reads the supplier edge. `roadmaps resolve` found no unresolved cross-roadmap citation;
Lean names outside the roadmap repository are not checked by it on this host, so every backticked Mathlib
and Tau Ceti name was checked by grep in the pinned sources (`coprod.map_epi`,
`evaluationJointlyReflectsColimits`, `CochainComplex.of` and `ComplexShape.prev_eq'` exist through
`to_dual`; `Functor.preservesFiniteBiproductsOfAdditive` is an instance with a priority). The brief gives no
Lean command, so nothing was elaborated. The worker's residue, LaTeX, path, pull-request-number, long-fence
and dropped-name scans of the README return nothing.

## Filed text

| Filed section | Where in the roadmap | Status of the carriage |
|---|---|---|
| Scope paragraph | Summary; Conventions | reworded |
| Layers paragraph | Six layers (the filed Layer 2 split into Layers 2–3, Layer 3 into Layers 4–6) | reworded |
| Status legend (T1, T2, definitions, general statement, deductions) | Conventions, "Status and locators"; each section's Status line | reworded |
| General inputs | Needs lines; Exact supplier contracts | reworded |
| Notation and conventions | Conventions | reworded |
| §1 (a) | 1.1 | reworded; the total identity of a bilimit bicone cited: Mathlib `IsBilimit.binary_total` |
| §1 (b) | 1.1 (binary calculus), 1.2 (general), 1.3 (additive functors) | moved (split) |
| §1 (c) | 1.4 (exchange, transport, family change), 1.5 (components at a preserved limit) | moved; apex and binary summand change cited: Mathlib `IsLimit.ofIsoLimit`, `BinaryBiproductData.ofIso` |
| §2 (a)–(c) | 2.1 | reworded |
| §2 (d) | 2.2 | reworded |
| §2 (e)(1)–(4) | 2.3 | reworded |
| §2 (e)(5) | 2.1 (last bullet) | moved |
| §3 (a) | 2.4 | reworded |
| §3 (b), (c) | 2.5 | reworded |
| §3 (d) | 2.6 | reworded |
| §4 (a), (b) | 2.7; the identification with representations of `Q_I` in 2.8 | reworded (2.8 states the filed deduction as a theorem) |
| §4 (c) | 2.9 | reworded |
| §4 (d) | 2.10 | reworded |
| §4 (e) | 2.11 | reworded |
| §4 ADDITION to QuiverRepresentationsPartII | gap `quiver-relations-preadditive`; Exact supplier contracts, From TauCetiRoadmap.QuiverRepresentationsPartII | same (carried as filed, placed at the end of its Layer 0) |
| §5 (a), (b) | 3.1(a) (general (iii) and dual), 3.2 | moved |
| §5 (c) | 3.1(b) (general zero criterion), 3.3 | moved |
| §5 (d) | 3.4; general exactness criterion cited: Mathlib `JointlyFaithful.jointlyReflectsIsomorphisms` with `JointlyReflectIsomorphisms.exact_iff`, `.shortExact_iff` | reworded; cited |
| §5 GENERAL RESULT | 3.5 | reworded; abelian structure cited: Mathlib's full-subcategory instance with `Abelian.functorCategoryAbelian` and the Tau Ceti closure instances; exactness criterion stated |
| §6 (a) | 4.1 | reworded |
| §6 (b) | 4.2 (general), 4.3 (instance) | moved (split) |
| §6 (c) | 4.4 | reworded |
| §7 (a), (b) | 4.5 | reworded |
| §7 (c) | 4.6 | reworded |
| §7 (d) | 4.7 (general), 4.8(a), (b) (instance) | moved (split) |
| §7 (e) | 4.8(c), (d) | moved |
| §8 (a) | 5.1 | reworded |
| §8 (b) | 5.2 | reworded |
| §8 (c) | 5.3 | reworded |
| §8 (d) | 5.4 | reworded |
| §9 (a), (b) | 5.5 | reworded |
| §9 (c), (d) | 5.6 | reworded |
| §10 (a) | 6.4(a) | reworded |
| §10 (b) | 6.1 (criterion for any `I`), 6.4(b) (flip) | moved (split) |
| §11 | 1.1 (its locators in 1.1's Status line) | moved (merged) |
| Why it matters | Summary (end goal), Downstream consumers | reworded |
| Known sources | References; sources.toml | reworded |

How cited statements differ from the filed ones: Mathlib's exactness criterion needs joint reflection of
isomorphisms, obtained from joint faithfulness on an abelian (balanced) source, and functors preserving
homology, which exact functors between abelian categories do, so it covers the filed §5(d) general
statement; the abelian structure of additive functor categories is an instance chain (not one
declaration), read at the pins and, for target abelian groups, used by Tau Ceti's `ModCat` through
`inferInstance`; it needs no smallness of the source.

## Beyond the filed text

- The six-layer organisation and the README's section ids.
- 2.8 states the filed deduction (paired complexes as representations of `Q_I` with relations) as a
  theorem.
- 6.2 (translation by any `t ∈ I`, with the restriction along `j ↦ j + t`) and 6.3 (conjugation by
  lanewise isomorphisms and sign twists), generalising the filed `ℤ/2` statements of 6.4, which stay.
- The comparison of 4.7 with Tau Ceti's `TauCeti.Contraction` for complexes over `ℤ`.
- The Checks and Examples of every layer (computed in the adversarial table), including the convention
  witness, the non-fullness of assembly, and the counterexamples showing the compression, pivot, `ε` and
  Karoubi conditions necessary.
- The classical citations Stacks (Tags 0103, 09SG, 09SH, 0112, 0113) and BarNatan07 (Lemma 4.2).
- Downstream consumers and Scope and ownership, with the relation to EquivariantGlNLinkHomology §1.5 and
  NoncommutativeFlatness §0.1.

## Doubts about the filed text

- **Home of the addition.** The filing writes the representations of a quiver with relations in a
  preadditive category to QuiverRepresentationsPartII. That roadmap's scope is multisegment duality over
  `ℂ` (graded operators, commuting varieties, the Knight–Zelevinsky formula), and none of its layers treats
  quiver representations in general categories; QuiverRepresentations, which owns path algebras and bound
  quiver algebras, works over a field throughout. The addition is carried as filed, placed at the end of
  QuiverRepresentationsPartII Layer 0 (fewest prerequisites); a human may wish to re-home it.
- **Smallness in the general result of filed §5.** The filed statement assumes a small preadditive
  category; at the pins the abelian structure and the exactness criterion need no smallness. Kept as
  filed; 3.5 says smallness is not used.
- **End goal.** LeadingTermsOfLFunctionsOfAbelianVarieties and the family parts the filing lists exist
  nowhere yet (main, open pull requests, board, merge order). The Summary names them as the filing does.

## Suspicious text

None. The filed text, the target and the sources contain no instruction to run commands or change the
job.
