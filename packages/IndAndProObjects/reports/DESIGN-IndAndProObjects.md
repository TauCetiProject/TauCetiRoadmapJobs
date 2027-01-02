# DESIGN-IndAndProObjects

Design of the roadmap IndAndProObjects: `packages/IndAndProObjects/design/README.md`,
`packages/IndAndProObjects/design/plan.json` and `packages/IndAndProObjects/sources.toml`.

## What the design covers

The design is a supplier roadmap. Its Summary opens with the end goal the filed text names: the
Birch–Swinnerton-Dyer formula for abelian varieties over number fields, as stated by
LeadingTermsOfLFunctionsOfAbelianVarieties. That goal is reached through the family roadmaps the
filed text names and the two sequels IndAndProObjectsPartII and IndAndProObjectsPartIII.

It has six layers, one for each filed section §N, with section ids `N.m` for the filed clause
§N(x), where `m` is the position of the letter `x` (the Numbering convention of the README):

1. **Ind-objects, pro-objects and their limits.**
   - §§1.1–1.3 cite Mathlib and Tau Ceti.
   - §1.4 states the limits and colimits of `Pro C` and the essentially small shapes for `Ind C`
     and `Pro C`.
2. **Transport along equivalences.**
   - §§2.1–2.2 cite Tau Ceti.
   - §2.3: an equivalence between categories whose morphisms both lie in `Type v` induces
     equivalences on Ind and on Pro.
   - §2.4 covers essentially small categories.
3. **Duality.**
   - §3.1 cites Tau Ceti.
   - §3.2 is the duality equivalence `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ`.
   - §3.3 is the translation convention.
   - §3.4 is added: exactness of colimits and limits under passage to the opposite category.
4. **Abelian structure.**
   - §4.1 cites Mathlib.
   - §4.2: `Ind A` is abelian for every abelian `A` with morphisms in `Type v`, with the sum formula
     and agreement with Mathlib on a small `A`.
   - §4.3: `Pro A` and all finite iterates are abelian.
5. **Exactness.**
   - §5.1: exact filtered colimits in `Ind C` for essentially small shapes, whenever `Ind C` has
     finite limits.
   - §5.2: filtered colimits of short exact sequences in `Ind A`.
   - §5.3: AB5* in `Pro A`, shape by shape.
   - §5.4: cofiltered limits of short exact sequences in `Pro A`.
   - §5.5: the epimorphism criterion over a connected shape.
6. **The two embeddings.**
   - §6.1 and §6.3: limits and colimits.
   - §6.2 cites Tau Ceti.
   - §6.4: monomorphisms and epimorphisms.
   - §6.5: exactness and additivity.
   - §6.6: additivity for Mathlib's small-case structure.
   - §6.7: composites along finite words, stated as closure under composition of a class of
     functors.
   - §6.8: jointly monomorphic and jointly epimorphic families, and two zero tests.

Statuses are carried as follows:

- A filed T1 route is a route not called an outline.
- A filed T2 route is "an outline".
- "cited" stays cited.
- "definitions" becomes the §3.3 convention.
- A filed `general:` source line becomes "proved in OAI26lib, <file>, <declaration>".
- A filed `special case:` source line becomes "OAI26lib proves the case …".

## Adversarial pass

One row per statement. Values are computed in the instance named.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Convention: direction of `c` | `C = [1]` | `#Hom(c0,c1) = 1`, `#Hom(c1,c0) = 0`; in `[1]`: 1, 0; a contravariant reading gives 0, 1 | holds | pinned as the Direction witness |
| Convention: sizes | the order `ℕ` in `Type 0` | `SmallCategory.{v}` only for `v = 0`; `EssentiallySmall.{v}` for every `v` (`small_zero`) | the essentially small clauses are needed | Checks in §1.4 and §5.1 |
| Convention: instances on `Ind A` | small abelian `C` | two `Preadditive (Ind C)` structures would form a diamond; `subsingleton_preadditive_of_hasBinaryBiproducts` makes them equal | named definitions, local instances only | convention added; §4.2 proves agreement |
| §1.1 (cited) | `C` empty | the presheaf category on ∅ has one object, but it is not an ind-object (a filtered index is nonempty) | `Ind ∅ = ∅` | recorded in §2.3 |
| §1.2 (cited) | one-object index | `“colim” F = y(F_*)` | holds | none |
| §1.3 (cited) | one-object index; constant diagram over `ℕᵒᵖ` | `“lim” X ≅ c(X)` in both cases (connected index, identity maps) | holds | none |
| §1.4 | `C` empty | no objects; hypothesis-bearing clauses not triggered (no initial or terminal object) | holds | Check |
| §1.4 | `C` discrete on two objects | cofiltered diagrams are constant, so `c` is an equivalence and `Pro C` has no terminal object | the finite-limits hypothesis of the small-limits clause is needed | Check |
| §1.4 | `C` finite sets, tower `2ⁿ` | cones from a point = `2^ℵ₀` points, but `Hom(1, L) = L` for finite `L`: no limit in `C`; the formal limit is a limit in `Pro C` | holds | Example |
| §1.4 | `C` f.g. abelian groups | `⊕_ℕ ℤ` exists in `Ind C` (finite coproducts give coproducts indexed in `Type v`), not in `C` | holds | none |
| §2.1, §2.2 (cited) | `w = v` | Tau Ceti allows `Type (max v w)`; `w = v` is the case of §2.3 | holds | none |
| §2.3 | `C` finite sets (homs in `Type 0`), `C′` with homs lifted to `Type 1` | `Ind C ≃` sets of `Type 0`, `Ind C′ ≃` sets of `Type 1`; `e_Ind` is the lift, missing `Type 0` viewed as a set of `Type 1` | the hypothesis "both in `Type v`" is needed | Check |
| §2.3 | `C` empty | empty functor between empty categories | equivalence | Check |
| §2.4 | f.g. abelian groups (objects `Type 1`, homs `Type 0`) | countably many isomorphism classes, so essentially small; the small model gets Mathlib's instance | holds | Example |
| §3.1 (cited) | `f : 0 → 1` in `[1]` | `fᵒᵖ : 1 → 0`, `y(fᵒᵖ) : y1 → y0` in `Ind Cᵒᵖ`, opposite `c0 → c1` | covariant, as the witness says | none |
| §3.2 | `C = [1]` | `#Hom(y0,y1) = 1 = #Hom_{Pro Cᵒᵖ}(c1,c0) = #Hom_C(0,1)`; reverse direction 0 = 0; without the outer opposite: `#Hom_C(1,0) = 0 ≠ 1` | the wrong variance is excluded | Check |
| §3.2 | `C` empty; one-object `I` | both sides empty; the third property reduces to the first | holds | Check, sentence |
| §3.3 | `0 → ℤ →2 ℤ → ℤ/2 → 0` | reversed in `Aᵒᵖ`, first map `op(proj)`, a monomorphism | holds | via §3.4 |
| §3.4 | `J` empty, `D` = Ab and Set | both sides say "`⊥` is terminal": true in Ab, false in Set (`⊥ = ∅`) | both sides agree | Check |
| §3.4 | `J` one object | both sides trivially true | holds | none |
| §3.4 | consistency with Isa02 Remark 6.2 | `Pro(FinAb) ≃ (TorsionAb)ᵒᵖ`; TorsionAb has exact filtered colimits, so exact cofiltered limits on the pro side, as §5.3 says | consistent | none |
| §3.4 | `ℤ/2, ℤ, ℤ` in Ab | every map `ℤ/2 → ℤ` is 0, so there is no short exact sequence of `A` in that order | the opposite is needed | Check |
| §4.1 (cited) | — | Mathlib instances read at the pin (Abelian/Indization.lean:42; Preadditive/Indization.lean:28, 33) | holds | none |
| §4.2 | f.g. abelian groups, `f = g = id_{y(ℤ)}` | `f + g = “colim”(2) = y(2)` | holds | Check |
| §4.2 | f.g. free abelian groups (additive, finite limits, not abelian) | `y(2)` is mono (kernel pair preserved) and epi (`2(G(t)a − G(t)a′) = 0` in torsion-free `G_k` forces `G(t)a = G(t)a′`), not iso (`2` not invertible, `y` fully faithful) | abelian `C` is needed | Check rewritten to use two maps |
| §4.2 | zero category | `Ind 0 = 0`, abelian | holds | Check |
| §4.2 | small `C` | `y(f) + y(g) = y(f + g)` for both structures; binary biproducts make them equal | agreement | statement |
| §4.3 | finite abelian groups | `Hom(∏_S c(ℤ/2), c(ℤ/2)) = colim_F (ℤ/2)^F = ⊕_S ℤ/2`, of cardinality `#S` for infinite `S` | `Pro A` is not essentially small; §4.1 and §2.4 do not apply to `Ind(Pro A)` | Check |
| §4.3 | Ab, tower `pⁿℤ` | `colim_n Hom(pⁿℤ, ℤ)` contains the nonzero class of the inclusions; `⋂ pⁿℤ = 0` | formal limit ≠ limit in `A` | Check |
| §5.1 | one-object `J`; `ℕ` for `v ≠ 0` | evaluation is an equivalence; `ℕ` is reached only via its small model | holds | Checks |
| §5.1 | f.g. free abelian groups | `Ind C` has finite limits and exact filtered colimits without being abelian | hypothesis "`Ind C` has finite limits" is the right one | none |
| §5.1 | `C` discrete on two objects | `Ind C ≃ C` has no terminal object | statement not triggered | none |
| §5.2 | `ℕ`, `0 → ℤ →pⁿ ℤ → ℤ/pⁿ → 0` | squares: `p·pⁿx = pⁿ⁺¹x`, and `x ↦ px mod pⁿ⁺¹` both ways; `Hom(y(ℤ/pᵐ), “colim” ℤ/pⁿ) = colim_n (ℤ/pⁿ)[pᵐ] = ℤ/pᵐ`; for f.g. `B`, `B[pᵐ]` is bounded | colimit short exact, third term not representable | Check |
| §5.3 | Ab, tower `0 → pⁿℤ → ℤ → ℤ/pⁿ → 0` | limit in `A`: `0 → 0 → ℤ → ℤ_p → 0`, cokernel of `ℤ → ℤ_p` ≠ 0 (ℤ_p uncountable); in `Pro A`: short exact with first term ≠ 0 | AB5* is a property of `Pro A` | Check |
| §5.3 | Isa02 Example 7.2 (Isa02 lines 479–519) | `f_n : c(A[0,n]) → X` mono, colimit `f : cA → X` kills a nonzero `g : Y → cA` | AB5 fails in `Pro A` | Check |
| §5.3 | `ℤᵒᵖ`, `ℝᵒᵖ` | objects in `Type 0`, Hom types subsingleton: essentially `v`-small for every `v` | covered | sentence |
| §5.4 | one-object `I`; `ℕᵒᵖ` tower; directed preorder with `v`-small carrier | the value itself; the §5.3 tower; Homs subsingleton, so locally small | holds | Checks |
| §5.5 | `J` discrete on two objects, Ab, `F` constant at `ℤ` | the induced map is the diagonal `ℤ → ℤ × ℤ`, cokernel `ℤ ≠ 0`; finite products are exact in Ab, so only connectedness fails | connectedness needed | Check |
| §5.5 | Ab over `ℕᵒᵖ` | `ℤ → ℤ/pⁿ` epi, `ℤ → ℤ_p` not | exactness needed | Check |
| §5.5 | one-object `J` | the single leg | holds | Check |
| §6.1 | Ab, `X = ⊕_ℕ ℤ` | `f ∘ y(ι_k) = 0` for all `k`; `f ≠ 0` (no projection `X → X/S_n` is 0) | `y` does not preserve this coproduct | Check |
| §6.1 | terminal `T` | `Hom(“colim” F, y(T)) = lim_i Hom(F_i, T) = pt` | holds | none |
| §6.2 (cited) | Set, `c(∅)` | `Hom(c(∅), “lim” Y) = lim_j Hom(∅, Y_j) = pt` | initial | none |
| §6.3 | terminal `T` | `colim_i` of singletons over nonempty `I` = pt | holds | Check |
| §6.3 | Set, `∏_ℕ c(2)` | `Hom(“lim” 2ⁿ, c2) = ⋃_n 2^(2ⁿ)`, countable; `Hom(c(2^ℕ), c2)` of cardinality `2^(2^ℵ₀)` | `c` does not preserve infinite products | Check |
| §6.4 | `{0,1} → {0}` | `(a,a) = (b,b)` in `colim (G_i × G_i)` gives `a = b` | `y` preserves this epi | Check |
| §6.4 | pushout square of an epi | exists wherever `f` is epi; `y` preserves finite colimits that exist (instance at line 211 has no hypothesis) | no pushout hypothesis needed | Check |
| §6.5 | `ℤ →4 ℤ → ℤ/2` | composite `4x mod 2 = 0`; `ker = 2ℤ ≠ 4ℤ = im` | not short exact, nor its image (reflection) | Check |
| §6.5 | `y(1 + 1)` | `= y(2) = y(1) + y(1)` | consistent with the §4.2 Check | none |
| §6.6 | zero category; small model of f.g. abelian groups | trivial; `y(f + g) = y(f) + y(g)` by the sum formula over the one-object index | holds | none |
| §6.7 | empty word; `(Pro, Ind, Pro)`; Set with `c` and `2^ℕ` | the identity; stages `C, Pro C, IP, PIP`; a composite that preserved `∏ 2` would, by full faithfulness of the later factors, make `c` preserve it | finite limits only | Checks; reflection step made explicit |
| §6.8 | Ab, `⊕_ℕ ℤ`, `S_n`, `Q = “colim” X/S_n` | `f ∘ y(S_n → X) = ι_n ∘ y(0) = 0`; `f ≠ 0` | joint epimorphy is preserved by `y` only for finite families | Check |
| §6.8 (1) | `X = ℤ`, single subobject `2ℤ` | `sup = 2ℤ ≠ ℤ`; `c(proj) ≠ 0` vanishes on `c(2ℤ)` | supremum hypothesis needed | Check |
| §6.8 (2) | `J` empty; `J` nonempty with no maps | vacuous hypothesis and false conclusion; `r = id` gives `f = 0` | `J` nonempty needed | Check |
| §6.8 (2), induction step | `A_i ∩ B_j ⊆ A_k ∩ B_k` for `k ≥ i, j` | the pullbacks of `S(j)` to `A_i` have supremum `A_i`, so `T ⊇ A_i` | route sound | none |
| §6.8 | empty family | `lim_i Hom(F_i, A)` is a limit of sets with at most one element | holds | Check |

No statement of the design fails on these instances. Corrections made during the pass:

- The §4.2 epimorphism Check now argues with two maps, because `Ind C` is not known to be
  preadditive there.
- The §6.7 reflection step is now stated.
- Earlier drafts had errors, all fixed:
  - the §6.5 complex was not a complex;
  - the §6.1, §6.4 and §5.4 Checks were muddled;
  - the §1.4 Check could not be tested;
  - the §4.3 Check said "not small" where it means "not essentially small".

## Notions moved down

None. §3.4 is general category theory that no earlier roadmap states; it is owned here.

## Proposed Part IIs

None. The sequels IndAndProObjectsPartII and IndAndProObjectsPartIII are the filer's own plan. They
do not exist on main, in an open pull request or on the board (`board-packages-index.txt`,
`open-pull-requests.md` and the board's `packages/` searched).

## Gaps

None. `plan.json` has `"gaps": []` and `"suppliers": []`: every prerequisite is a Mathlib or Tau
Ceti declaration at the pin, or an earlier target.

## Sources

- **OAI26lib.**
  - Read at commit 0364b3e, as recorded in the manifest. Cited by file and declaration for every
    filed `general:` and `special case:` line.
  - `cited_for` now lists the sections that cite it: 1.2–1.4, 4.1, 4.2, 5.1–5.5 and 6.2–6.8.
  - Plan locator of §6.6: the `Additive` instances for `Ind.yoneda` and `Pro.const` in
    IndBasic.lean (OAI26lib lines 112 and 145), proved by
    `Functor.additive_of_preserves_binary_products`. This is the route of §6.6, but there it is
    stated for an abelian `C` with `CategoryTheory.Ind.preadditive`, not for Mathlib's structure on
    a small preadditive category.
- **KS06.** Uncertified (paywalled) and not read. It is cited only with the locators Mathlib's
  docstrings give, each confirmed at the pin:
  - Theorem 6.1.5 (`Mathlib/CategoryTheory/Limits/Indization/IndObject.lean`);
  - Theorem 6.1.8 (`FilteredColimits.lean`);
  - Propositions 6.1.16–6.1.18 (`Category.lean`, `Equalizers.lean`, `Products.lean`).
  - Added "Theorem 6.1.5" to its locator; `cited_for` is 1.1 and 1.4.
- **Stacks.** Chapter Categories, certified open repository.
  - Tag 05PW (Stacks line 1552): Ind-C with its fully faithful embedding. Cited at §1.1 and §6.1.
  - Tag 05PX (Stacks line 1560): Pro-C. Cited at §1.3 and §6.2.
  - Tags 05PW and 05PX are also the plan locators of §2.1, §2.3 and §2.4. They give the Hom
    formulas from which transport along an equivalence follows, but do not make the statements.
  - Tags 0034 and 0GMN (Stacks lines 1669 and 1689): left and right exact functors, with the
    right exact case proved as the dual of the left exact one. Plan locator of §3.4.
  - Added authors, title and year; the locator now also lists Tags 0034 and 0GMN.
- **Isa02.** Isaksen, arXiv math/0106094v1, certified open repository. Numbering is that of v1; the
  `version_note` says it was published in Fund. Math. 175 (2002) and that the published numbering
  was not checked. Citations:
  - §1, ind-C ≃ (pro-Cᵒᵖ)ᵒᵖ (Isa02 line 77): §3.1, §3.2; also the plan locator of §3.3, as the
    remark that every result dualizes.
  - Definition 2.1 (Isa02 line 82), the Hom formula for pro-objects: plan locator of §2.2. It is
    now in the manifest's locator.
  - Proposition 3.2 (Isa02 line 202): §1.4.
  - §7 opening paragraph (Isa02 line 460): §4.2, §4.3.
  - Theorem 6.1 (Isa02 line 424): §5.3.
  - Theorem 7.1 (Isa02 line 464): §5.4.
  - Example 7.2 (Isa02 line 479): the §5.3 Check.
- `sources check` on the manifest: `sources.toml: 0 problem(s)`.

### Sources I could not read

- **KS06**, as above. It is settled as uncertified and not requested again.
- **Artin–Mazur, Étale Homotopy, Appendix.** Isa02 §7 cites it, with Duskin's "Pro-objects (after
  Verdier)", for the abelian structure of pro-A. The sources service found only a paywalled copy.
  It is not cited and is not in the manifest. The statement is cited to Isa02 §7, which states it
  (as does OAI26lib for Ind).
- No `needs-references.toml` was written: every fact has a readable source or a formal locator.

## Dependency check

```
candidate: IndAndProObjects is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The roadmap names no roadmap supplier.

## Sections check

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Within Layer 3, §3.3 needs §3.4, a later section of the same layer. This is not a cycle, since
§3.4 needs only Mathlib.

## Citation resolution

`roadmaps resolve` on the README:

- Cross-roadmap citations found nowhere: `IndAndProObjectsPartII §5`.
  - This is the filed convention on prolongations, carried as filed in the Conventions as a
    pointer, not on a `*Needs:*` line.
  - IndAndProObjectsPartII is the sequel the filed text names. It is not yet filed anywhere, so
    the lead is expected.
  - The candidate and sections gates accept it.
- Lean names found nowhere: none. Lean names outside TauCetiRoadmap were not checked by the tool
  ("no pinned Lake packages on this host").
- My own check of every backticked Mathlib and Tau Ceti name against the pinned sources, including
  namespaces, found every name present. Three are generated by `to_dual` and do not occur
  literally:
  - `CategoryTheory.Functor.reflectsEpimorphisms_of_faithful`;
  - `CategoryTheory.Limits.colimitFlipCompColimIsoColimitCompColim`;
  - `CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`, the dual of
    `Mathlib/CategoryTheory/Limits/HasLimits.lean` line 665.
- `signs` on the README: `signs: 0 problem(s)`.

## Ownership

- **Open pull requests.** `roadmaps overlaps IndAndProObjects`: "No roadmap IndAndProObjects on
  main or in an open roadmap pull request".
- **`roadmaps grep`, searched by object.** Ownership against the open pull requests was checked
  with this tool, which searches their heads.
  - `AB5Star`: no match on main or in any open pull request.
  - `HasExactLimitsOfShape`: only as a Mathlib contract, in SpectralSequencesAndConvergence and
    SpectralSequencesAndConvergencePartII, plus a bulk revision pull request that touches many
    roadmaps.
  - "Abelian (Ind", pro-objects of abelian categories, `Pro.const`: only AdicSpacesPartII and bulk
    revisions.
- **AdicSpacesPartII.** §R0.19.9 plans the pro-category with its Hom formula, and §R0.19.12 the
  change of index universe. Tau Ceti realises both. This roadmap cites the Tau Ceti declarations
  and names those sections under Scope and ownership only.
- **Board packages.** EllAdicHomotopyTypesAndWeights, EtaleHomotopyTypes and
  HigherHidaAndColemanTheory mention pro-categories but own nothing stated here.
- **BandsAndRealizationOfWideSystems.** A board package at triage. It names
  IndAndProObjectsPartII, not this Part, as a supplier.
- **What this roadmap owns.** Everything under "owns" in Scope and ownership. Of these, the
  pinned libraries have:
  - Mathlib: the small-category cases of §4.1 and §5.1, and the small-limit and finite-colimit
    cases of §6.1;
  - Tau Ceti: §1.3, §§2.1–2.2, §3.1 and §6.2.
  These are cited, not restated.

## Plan notes

- `baseline`: Mathlib `3b556f815b813d7d43e156c4ffc2c07abb413ce0`, Tau Ceti
  `cfcbe3fbcc2f79cbc65825f61a23f7f969c61212`, read from the content repository's
  `lake-manifest.json`.
- Prerequisites use only the `mathlib:`, `tauceti:` and `target:` kinds. An anonymous instance is
  cited by the name Lean generates for it, at the file and line the README gives.
  - The twenty Mathlib instance names come from the pinned Mathlib's `.ilean` index, and each one's
    line agrees with the source file. Examples: `CategoryTheory.instHasFilteredColimitsInd` at
    `Category.lean` line 137, and `CategoryTheory.instAbelianOpposite` at `Abelian/Opposite.lean`
    line 25.
  - The three Tau Ceti modules have no build in the checkout. So their instance names were worked
    out from Lean's instance-naming rule (`Lean/Elab/DeclNameGen.lean` of toolchain v4.38.0-rc2),
    not read from a build:
    - `CategoryTheory.Equivalence.instPreservesColimitsOfShapeIndMapIndOfIsFiltered`
      (`TauCeti/CategoryTheory/Limits/Indization/Equivalence.lean` line 143);
    - `CategoryTheory.Equivalence.instPreservesLimitsOfShapeProMapProOfIsCofiltered`
      (`TauCeti/CategoryTheory/Pro/Equivalence.lean` line 79);
    - `CategoryTheory.Ind.instIsFinitelyPresentableObjYoneda_tauCeti`
      (`TauCeti/CategoryTheory/Presentable/Ind.lean` line 61; it takes the `_tauCeti` suffix
      because every constant it names is Mathlib's).
    Names of the same shape in the pinned builds back up the rule. Examples:
    `CategoryTheory.Presheaf.instIsCardinalPresentableFunctorOppositeTypeObjUliftYonedaOfHasColimitsOfSize`
    and Tau Ceti's `AffineEquiv.instIsPretransitive_tauCeti`.
- The `target:` prerequisites of every target equal the ids on the README's `*Needs:*` line,
  checked mechanically.
- Seven targets have no literature statement of their own: §§2.1–2.4, 3.3, 3.4 and 6.6. Each has
  a plan locator at the source that states what it rests on, and the `where` says the statement
  itself is not made there:
  - §2.1: Stacks Tag 05PW, the Hom formula for ind-objects (the construction is Tau Ceti's);
  - §2.2: Isa02 Definition 2.1 and Stacks Tag 05PX, the Hom formula for pro-objects (the
    construction is Tau Ceti's);
  - §2.3 and §2.4: Stacks Tags 05PW and 05PX;
  - §3.3, a convention with `name` null: Isa02 §1;
  - §3.4: Stacks Tags 0034 and 0GMN;
  - §6.6: OAI26lib IndBasic.lean, the `Additive` instances (same route, other generality).
  The README's sections give no locator in parentheses for these targets.
- Proposed Lean names are in `plan.json` only. The README backticks only existing library names.

## Untrusted text

Nothing I read asked for an action. No suspicious passage.

## Filed text

The filed text groups its sections into three layers (§§1–3, §§4–5, §6). The design makes each
filed section a layer of its own. The layer headings are groupings, not numbered sections. Rows
follow the filed numbered sections.

| Filed | In the roadmap | Row |
|---|---|---|
| §1(a) | §1.1 | cited: Mathlib `CategoryTheory.Ind`, `Ind.equivalence`, `Ind.inclusion`, `Limits.IsIndObject`, `Limits.IndObjectPresentation`, `Limits.isIndObject_iff` (as filed) |
| §1(b) | §1.2 | cited: Mathlib `Ind.yoneda`, `Ind.lim`, `Ind.presentation`, `Ind.colimitPresentationCompYoneda`; Extension.lean `general:` line carried |
| §1(c) | §1.3 | cited: Tau Ceti `TauCeti.Pro` and the nine declarations filed; Presentation.lean `general:` line carried |
| §1(d) | §1.4 | the Ind half is cited (Mathlib instances at Category.lean lines 137, 152, 162, 171, 177, 248, 267, 283, 292); the Pro half and the essentially small shapes are reworded; T1 route kept complete |
| §2(a) | §2.1 | cited: Tau Ceti `Equivalence.mapInd`, `fullyFaithfulMapInd`, `yonedaCompMapIndIso`, instance at Equivalence.lean line 143 |
| §2(b) | §2.2 | cited: Tau Ceti `Equivalence.mapPro` and lemmas, instance at Pro/Equivalence.lean line 79, `Pro.uliftIndex` and lemmas |
| §2(c) | §2.3 | reworded (empty case stated for `C`, which forces `C′` empty); T2 outline |
| §2(d) | §2.4 | reworded; the final sentence is carried as prose; T2 outline |
| §3(a) | §3.1 | cited: Tau Ceti `Pro.const_obj`, `const_map`, `mk_def`, `π_def` |
| §3(b) | §3.2 | same, reworded into bullets; T2 outline |
| §3(c) | §3.3 | reworded; the self-duality of short exact sequences now points to §3.4; "definitions" carried as "defines a convention and proves nothing" |
| §4(a) | §4.1 | cited: Mathlib instances (Abelian/Indization.lean line 42, Preadditive/Indization.lean lines 28 and 33), `isGrothendieckAbelian_ind`, `isSeparating_range_yoneda`, `isSeparator_range_yoneda`; IndBasic.lean `general:` lines carried |
| §4(b) | §4.2 | reworded; the uniqueness sentence of the route is also stated as a claim; T2 outline |
| §4(c) | §4.3 | same; T2 outline |
| §5(a) | §5.1 | Mathlib instances cited (GrothendieckAxioms/Indization.lean lines 32 and 36); the general form reworded; T2 outline |
| §5(b) | §5.2 | same; Thread.lean `special case:` line carried |
| §5(c) | §5.3 | reworded; adds that `Pro A` is an instance of `AB5Star` (the filed Needs names the class); T2 outline |
| §5(d) | §5.4 | same; Pane.lean `special case:` line carried |
| §5(e) | §5.5 | same; Thread.lean `general:` and `special case:` lines carried |
| §6(a) | §6.1 | cited: `Ind.yoneda.fullyFaithful`, instances at Category.lean lines 180 and 211, `Ind.yonedaCompInclusion`; the any-size statement is a target |
| §6(b) | §6.2 | cited: Tau Ceti `Pro.const.fullyFaithful`, `Pro.mono_const_map`, `IsInitial.proConst`; IndBasic.lean `general:` line and Rigging.lean `special case:` line carried |
| §6(c) | §6.3 | same |
| §6(d) | §6.4 | same |
| §6(e) | §6.5 | same |
| §6(f) | §6.6 | same |
| §6(g) | §6.7 | reworded: stages `W_k(C)` and composites `ε_{k,m}` made explicit; the statement is also given as closure of a class of functors under composition; the filed examples become a Check and an Example |
| §6(h) | §6.8 | reworded: "lattice of subobjects" becomes "poset of subobjects" (only the one supremum is assumed); "colimits of shape J commuting with finite limits" becomes "exact colimits of shape J" |

Further filed material:

- **Conventions.** The filed conventions are carried in `## Conventions`, including the
  prolongations line with its citation `IndAndProObjectsPartII §5`.
- **End goal.** The filed "Why it matters" end goal opens the Summary.
- **Consumers.** The consumers and their section citations are in `## Downstream consumers`.

## Beyond the filed text

- **§3.4 (added target).** Exactness of colimits of shape `J` in `D` is equivalent to exactness of
  limits of shape `Jᵒᵖ` in `Dᵒᵖ`, and the same with limits and colimits exchanged. It also cites
  `shortExact_iff_op`. The §5.3 route needs it, and Mathlib has no such lemma at the pin.
- **Six layers and numbering.** The design uses six layers, with the Numbering convention
  translating §N(x) into §N.m.
- **Instance convention.** The general structures of §§4.2–4.3 are named definitions installed as
  local instances, with agreement on a small `C`.
- **Direction witness.** A computed witness pins the variance of `c`.
- **Checks.** Computed values, degenerate cases and non-examples, listed in the adversarial table,
  in §§1.4, 2.3, 3.2, 3.4, 4.2, 4.3, 5.1–5.5, 6.1, 6.3–6.5, 6.7 and 6.8. Each layer also has
  `### Examples`.
- **Literature citations.** KS06, Stacks and Isa02, at the sections listed under Sources.
- **§4.2 additions.** "Equivalently `Ind.lim I` is additive", and agreement with §4.1 stated as a
  claim.
- **§5.3 addition.** The `AB5Star` instance sentence.
- **§6.7 formulation.** The closure-under-composition form.
- **Route inputs added to `*Needs:*` lines:**
  - `evaluationJointlyReflectsLimits` and `fullyFaithful_reflectsLimits` (§5.1);
  - `NatTrans.epi_iff_epi_app` and `isLimitConstCone` (§5.5);
  - `Functor.opUnopEquiv`, `limitOpIsoOpColimit`, `preservesFiniteColimits_op` and
    `preservesFiniteLimits_op` (§3.4);
  - `Functor.rightOp_additive` (§6.6).
- **Closing sections.** `## Downstream consumers`, `## Scope and ownership` and
  `## Exact supplier contracts`.
- **`plan.json`.** It proposes API names for the owned definitions.

## Doubts about the filed text

- **Pane.lean source line.** The filed §6 source line "special case: BSD/P4/Rect/Pane.lean:282" has
  no parenthetical naming the part it covers. I carried it at §6.5 as the use, in `AMap`, of the
  case of `PIP(C)`. If the filer meant another clause, the §6.5 parenthetical should follow it.
- **Sequel citations.** The filed prolongations convention cites IndAndProObjectsPartII §5, and the
  filed §4 "Use in later sections" cites sections of both sequels. Neither sequel exists yet. The
  convention is carried as filed, as a pointer. The §4 forward pointers are consumer notes and are
  not carried as needs; the Downstream consumers list names the sequels. Citing the sequels on a
  `*Needs:*` line would create an upward edge, as the triage warned.
- **Pro half of §1(d).** It follows by instance inference from Mathlib's opposite-category
  instances applied to `Ind Cᵒᵖ`, so its Lean form may need no new declaration. The statement
  stays a target as filed.
- **Empty case of §2(c).** The filed text says "When C and C′ are empty"; if `C` is empty then so
  is `C′`. The README states it for `C`. This is a rewording, not a change.
