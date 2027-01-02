# FIX-DESIGN-AmbientAbelianVarietiesPartII~2

Repair of the design of AmbientAbelianVarietiesPartII after the review REV-DESIGN-AmbientAbelianVarietiesPartII (one finding F01, one small correction C01, one format note N01). Files changed: `packages/AmbientAbelianVarietiesPartII/design/README.md` and this report. `design/plan.json` and `sources.toml` are unchanged: the plan already wrote every citation of the base with its sign (`roadmap:AmbientAbelianVarieties §1.1(d)`, …), its test "fullness in the converse" states only the conclusion, which was right, and no source was added.

## F01 (P2) — applied

Old → new: on the six Needs lines (4.1, 4.2, 4.2d, 5.3, 5.4, 5.5) and in the Dependencies paragraphs of Layers 4 and 5, every `AmbientAbelianVarieties 1.2(a)`-style citation now carries the sign (`AmbientAbelianVarieties §1.2(a)`, …, `AmbientAbelianVarieties §3.10(e)`), and `LocalDifferentsThroughEmbeddings 1.1(d)` is now `LocalDifferentsThroughEmbeddings §1.1(d)`. Ids, order and text are otherwise unchanged.

**The sign.** The finding is right that the bare form hides wrong ids: the section check reads a citation only when it is signed. After the change the README differs from the old one by the sign alone (the two texts agree once every `§` is deleted, apart from the C01 and N01 sentences). The section check now reads every citation (output under Checks):
- `LocalDifferentsThroughEmbeddings §1.1(d)` is read against the head of the open pull request that adds that roadmap (#9539 at 233d19e) and resolves; its §1.1(d) states the fixed-field criterion 5.4(b) uses (z ∈ K if and only if every g ∈ AutC fixing K fixes z), and its Conventions define Amb, AutC and "g fixes K".
- The 21 lines for the base read `AmbientAbelianVarieties §…: no roadmap has that name`: the base has no README on main, in an open roadmap pull request or on the board (only its triage, board pull request #43353). That is the state of the supply the finding describes, and not a defect of these citations: in a scratch clone of content main (3fe6229f8) with a stub README for AmbientAbelianVarieties (headings `### 1.1` to `### 1.5`, `### 2.6` to `### 2.8`, `### 3.9` and `### 3.10`, each needing nothing), the head of #9539 for LocalDifferentsThroughEmbeddings and this README, the content repository's `check_sections.py` gives 0 errors. As a negative control, `AmbientAbelianVarieties §3.97(e)` on the Needs line of 5.3 and `LocalDifferentsThroughEmbeddings §9.9(d)` on that of 5.4 give exactly those 2 UNRESOLVED lines. So once the base has a README with the triage's ids, every citation is checked and a wrong id is refused.

**The provider of AmbientAbelianVarieties 3.10(e) and of the scheme 𝒳.** The finding's second half rests on the board's copy of the base's filed text (`packages/AmbientAbelianVarieties/filed.md`, written at the triage on 2026-12-22), which indeed has no §10(e) and no 𝒳. That copy predates a revision. I read board issue #42677 as it stands (last updated 2026-12-26T01:00:51Z), as data, read-only:
- its Notation defines the scheme 𝒳 of X as the closed subscheme of Proj ℂ[x_i] cut out by I(X), reduced since I(X) is radical, with X the set of its closed points and coord = e by (A1) of §10 with k = Ω = ℂ;
- its §10(e) ("Converse of (d)") states that (A1)(vi) over ℂ identifies regular maps X → Y bijectively with the ℂ-morphisms 𝒳 → 𝒴 by restriction to closed points and 𝒳 × 𝒴 with the scheme of the Segre product, and that an ambient abelian variety X is e(A(ℂ)), with its group law, for the abelian variety A = 𝒳 over ℂ;
- (A1)(vi) states that maps of closed points with local presentations are induced by unique morphisms between reduced closed subschemes of projective spaces over an algebraically closed field, and that their Segre product is reduced;
- the route of (e) derives that 𝒳 is proper, irreducible and reduced, hence geometrically integral, and that the group axioms hold for the morphisms. That is all Tau Ceti asks of an abelian variety: `TauCeti.AlgebraicGeometry.AbelianVariety` bundles a group object over Spec K with `IsProper` and `GeometricallyIntegral` and derives smoothness as the instance `AbelianVariety.smooth` (AlgebraicGeometry/AbelianVariety/Basic.lean). No separate smoothness argument is needed.

So the three facts this roadmap cites as AmbientAbelianVarieties 3.10(e) and Conventions (4.2d(v)–(vii), the route of 5.3, 5.4(a)) are clauses of the base's filed text, the specification its design carries as filed. This roadmap's own filed text cites the same clause: its §3 needs "Part I §§5(g), 10(e)" and its §4 needs "Part I §§3, 5–7, 10(e)". Restating the three facts here would plan a second copy of the base's clause, so the conditional move-down the finding sketches ("if the base design is made without that clause") does not apply, and nothing was moved. The other cited clauses (1.1(b), 1.1(d), 1.2(a)–(b), 1.3(a)–(b), 1.4(b), 1.5(b), (e), (g), 2.6(a)–(d), 2.7(b)) were checked against the revised issue under the triage's numbering (its C1: §§1–5 = 1.1–1.5, §§6–8 = 2.6–2.8, §§9–10 = 3.9–3.10). Each states what the citing section uses (table under "Supplier citations").

**Pattern.** The same bare form stands only in prose: the Conventions bullet on the family's numbering, the route paragraphs, the sentence after 4.2d(vii), and the list under "From TauCetiRoadmap.AmbientAbelianVarieties". These are not scheduling lines, and the sign rule covers Needs lines and Dependencies paragraphs, so they are left as written. Every other cross-roadmap citation on the Needs lines (JacobianChallenge, AbelianSchemesAndArithmeticModuli, ComplexComparisonPartII, AlgebraicModuliForArithmeticGeometry, SchemeAndStackFoundations) was already signed.

## C01 (small correction) — applied

Old → new: the second Check of 4.2, "A presentation of the identity of degree 0 needs s·coord_0 = s([1 : 0])·coord_0 constant, so s = 0", now reads: s·coord_0 and s·coord_1 must both be constant; the first takes the values s([1 : 0]) and 0, the second 0 and s([0 : 1]), so both values of s vanish. So 0 is the only presentation, while the section 1 is nonzero.

Recomputed under "Adversarial pass". Pattern: no other Check or route of the README draws a conclusion about s from a single coordinate. The plan's test of the same name states only the conclusion and stays.

## N01 (format note) — applied

Old → new: Conventions, "with the clause letters as filed" → "with the family's clause letters"; route of 4.2d(iii), "Equivalently, as the filed text argues:" → "Equivalently, a second description:"; Locators of 4.2d, "and the filed text argues it in its routes of §§1–2" → "and it is argued here, in the routes of (i)–(vii) above". The README no longer uses the word "filed".

## The question for the author

The review asks whether the revised filing of AmbientAbelianVarieties states, in its §10(e), the three facts that 4.2d, 5.3 and 5.4(a) use. It does; the second part of F01 above gives the clause. The smoothness the question mentions is not a hypothesis of Tau Ceti's abelian varieties: the structure asks properness and geometric integrality of a group scheme, and smoothness is derived.

## Checks

Dependency check (the brief's command):

    candidate: AmbientAbelianVarietiesPartII is not in the merge order yet; checked as if placed after LocalDifferentsThroughEmbeddings (the intake inserts it when its design is accepted)
    depcheck: 180 roadmaps, 1079 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (the brief's command), 21 lines, all of the base AmbientAbelianVarieties, which has no README yet:

    UNRESOLVED: …/README.md:82: AmbientAbelianVarieties §1.1: no roadmap has that name
    UNRESOLVED: …/README.md:82: AmbientAbelianVarieties §1.2: no roadmap has that name
    UNRESOLVED: …/README.md:109: AmbientAbelianVarieties §1.1: no roadmap has that name
    UNRESOLVED: …/README.md:109: AmbientAbelianVarieties §1.2: no roadmap has that name
    UNRESOLVED: …/README.md:109: AmbientAbelianVarieties §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:109: AmbientAbelianVarieties §1.4: no roadmap has that name
    UNRESOLVED: …/README.md:151: AmbientAbelianVarieties §1.2: no roadmap has that name
    UNRESOLVED: …/README.md:151: AmbientAbelianVarieties §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:151: AmbientAbelianVarieties §3.10: no roadmap has that name
    UNRESOLVED: …/README.md:192: AmbientAbelianVarieties §3.10: no roadmap has that name
    UNRESOLVED: …/README.md:231: AmbientAbelianVarieties §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:231: AmbientAbelianVarieties §1.5: no roadmap has that name
    UNRESOLVED: …/README.md:231: AmbientAbelianVarieties §2.6: no roadmap has that name
    UNRESOLVED: …/README.md:231: AmbientAbelianVarieties §2.7: no roadmap has that name
    UNRESOLVED: …/README.md:231: AmbientAbelianVarieties §3.10: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §1.1: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §1.2: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §1.4: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §1.5: no roadmap has that name
    UNRESOLVED: …/README.md:263: AmbientAbelianVarieties §2.6: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LocalDifferentsThroughEmbeddings (#9539 at 233d19e)
    sections: 21 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

(The path prefix `TauCetiRoadmap/AmbientAbelianVarietiesPartII` is shortened to `…`.) These lines are the sequencing F01 itself describes. No edit of this package can clear them except returning to the bare form, which hides the citations, and that was not done. Scratch-clone proof (content main 3fe6229f8 with a stub base README carrying the triage's ids, the #9539 head and this README), as described under F01:

    check_sections: TauCetiRoadmap/AmbientAbelianVarietiesPartII: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.

The same clone with `§3.97(e)` and `§9.9(d)` substituted:

    UNRESOLVED: …/README.md:192: AmbientAbelianVarieties §3.97: not in the README
    UNRESOLVED: …/README.md:231: LocalDifferentsThroughEmbeddings §9.9: not in the README

The clone was deleted afterwards. The worker's text scans (every `gates.scan_*` on the README) report nothing beyond the Lean-file scan `scan_no_imports` at line 1, which does not apply to a README. No Lean was run: the design stage has no `Suggested.lean`, and this brief names no Lean command.

## Supplier citations

The changed sections are 4.1, 4.2, 4.2d, 5.3, 5.4 and 5.5: their Needs lines took signs, the Check of 4.2 and two sentences of 4.2d changed. One row per cross-roadmap citation on their Needs lines. "Filed text #42677" means the base's specification as it stands in the board issue (no README yet). The roadmaps on main were read on content main 3fe6229f8.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | AmbientAbelianVarieties §1.1(d) | no README; filed text #42677 §1(d) | yes | supports of forms are a basis; "near x" |
| 4.1 | AmbientAbelianVarieties §1.2(a) | no README; filed text #42677 §2(a) | yes | ring rules, locality, 1/f regular where f ≠ 0 |
| 4.2 | AmbientAbelianVarieties §1.1(b) | no README; filed text #42677 §1(b) | yes | forms_1 spanned by coordinates, products of forms |
| 4.2 | AmbientAbelianVarieties §1.2(a) | no README; filed text #42677 §2(a) | yes | coord_j/coord_i regular where coord_i ≠ 0; criterion |
| 4.2 | AmbientAbelianVarieties §1.2(b) | no README; filed text #42677 §2(b) | yes | pullback of a regular function is regular; continuity |
| 4.2 | AmbientAbelianVarieties §1.3(a) | no README; filed text #42677 §3(a) | yes | Segre product, projections, pairs, slices |
| 4.2 | AmbientAbelianVarieties §1.3(b) | no README; filed text #42677 §3(b) | yes | closed subsets, inclusion regular, maps into s |
| 4.2 | AmbientAbelianVarieties §1.4(b) | no README; filed text #42677 §4(b) | yes | saturation in degree d and in every large degree |
| 4.2d | AmbientAbelianVarieties §1.2(a) | no README; filed text #42677 §2(a) | yes | criterion for regularity by a quotient of forms |
| 4.2d | AmbientAbelianVarieties §1.2(b) | no README; filed text #42677 §2(b) | yes | regular maps, pullback of functions |
| 4.2d | AmbientAbelianVarieties §1.3(a) | no README; filed text #42677 §3(a) | yes | projections regular |
| 4.2d | AmbientAbelianVarieties §3.10(e) | no README; filed text #42677 §10(e), with (A1)(vi) and the Notation's 𝒳 | yes | regular maps = ℂ-morphisms on closed points; scheme of X × Y = 𝒳 ×_ℂ 𝒴; absent from the board's older copy |
| 4.2d | SchemeAndStackFoundations §2.11 | yes, main | yes | `hilbert90`: Pic as Zariski H¹ of 𝔾_m |
| 5.3 | AmbientAbelianVarieties §3.10(e) | no README; filed text #42677 §10(e) | yes | morphisms and fibre products of the schemes |
| 5.3 | JacobianChallenge §E.1 | yes, main | yes | cube over a field: U, V proper geometrically integral with rational points, W connected |
| 5.3 | AbelianSchemesAndArithmeticModuli §A1.4 | yes, main | yes | `relativeSeesaw`: proper flat f.p., geometrically integral fibres, reduced locally Noetherian base, section |
| 5.3 | ComplexComparisonPartII §C3.2d.2 | yes, main | yes | `relative_picard_algebraicSpace` under universal functions |
| 5.3 | ComplexComparisonPartII §C3.2d.3 | yes, main | yes | `relative_picard_separated` for integral geometric fibres |
| 5.3 | AlgebraicModuliForArithmeticGeometry §7.2 | yes, main | yes | `universal_functions` stands inside §7.2 |
| 5.3 | AlgebraicModuliForArithmeticGeometry §7.6.1 | yes, main | yes | `relativePicardKernel`: 0 → Pic(T) → Pic(X_T) → Pic_(X/B)(T) |
| 5.4 | AmbientAbelianVarieties §1.3(a) | no README; filed text #42677 §3(a) | yes | forms on products; slices |
| 5.4 | AmbientAbelianVarieties §1.5(b) | no README; filed text #42677 §5(b) | yes | minors: det(b_k(x_l)) ≠ 0 |
| 5.4 | AmbientAbelianVarieties §1.5(e) | no README; filed text #42677 §5(e) | yes | X × X irreducible |
| 5.4 | AmbientAbelianVarieties §1.5(g) | no README; filed text #42677 §5(g) | yes | everywhere-regular functions on irreducible X constant |
| 5.4 | AmbientAbelianVarieties §2.6(a) | no README; filed text #42677 §6(a) | yes | ambient abelian variety, act_g, stable, defined over F, rational |
| 5.4 | AmbientAbelianVarieties §2.6(b) | no README; filed text #42677 §6(b) | yes | act_g additive on ambient abelian varieties |
| 5.4 | AmbientAbelianVarieties §2.6(c) | no README; filed text #42677 §6(c) | yes | gal_g fixes coordinates, preserves forms and regularity |
| 5.4 | AmbientAbelianVarieties §2.6(d) | no README; filed text #42677 §6(d) | yes | translations, subtraction and [n] regular |
| 5.4 | AmbientAbelianVarieties §2.7(b) | no README; filed text #42677 §7(b) | yes | equivariant representatives P_d |
| 5.4 | AmbientAbelianVarieties §3.10(e) | no README; filed text #42677 §10(e) | yes | 𝒳 an abelian variety with the group law as morphisms |
| 5.4 | LocalDifferentsThroughEmbeddings §1.1(d) | yes, open pull request #9539 at 233d19e | yes | z ∈ K iff fixed by every g ∈ AutC fixing K |
| 5.4 | AbelianSchemesAndArithmeticModuli §A0.1 | yes, main | yes | abelian schemes; field adapter `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety` |
| 5.4 | AbelianSchemesAndArithmeticModuli §A1.5 | yes, main | yes | symmetric rigidified: [n]^*L ≅ L^(n²); sum–difference pulls L ⊠ L to L² ⊠ L² |
| 5.5 | AmbientAbelianVarieties §1.1(b) | no README; filed text #42677 §1(b) | yes | forms_d spanned by products of forms_1 |
| 5.5 | AmbientAbelianVarieties §1.2(b) | no README; filed text #42677 §2(b) | yes | composites of regular maps |
| 5.5 | AmbientAbelianVarieties §1.3(a) | no README; filed text #42677 §3(a) | yes | graph of negation closed in X × X |
| 5.5 | AmbientAbelianVarieties §1.3(b) | no README; filed text #42677 §3(b) | yes | closed subset with the same coordinates |
| 5.5 | AmbientAbelianVarieties §1.4(b) | no README; filed text #42677 §4(b) | yes | saturation in every large degree |
| 5.5 | AmbientAbelianVarieties §1.5(g) | no README; filed text #42677 §5(g) | yes | saturation in degree 0 on irreducible X |
| 5.5 | AmbientAbelianVarieties §2.6(a) | no README; filed text #42677 §6(a) | yes | stability under g |
| 5.5 | AmbientAbelianVarieties §2.6(b) | no README; filed text #42677 §6(b) | yes | act_g commutes with negation |
| 5.5 | AmbientAbelianVarieties §2.6(d) | no README; filed text #42677 §6(d) | yes | negation and addition regular |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Check "Fullness in the converse" (4.2) | X = {a, b} = {[1 : 0], [0 : 1]}, d = 0, φ = id | coord = (1, 0) at a, (0, 1) at b; s·coord_0 = (s(a), 0), s·coord_1 = (0, s(b)); forms_0 = constants, so s(a) = 0 and s(b) = 0; the section 1 of O(1)^0/id*O(1) = 1 gives 1·coord_0 = (1, 0), not constant | the only presentation of degree 0 is 0, while Γ(1) has dimension 2: the converse of 4.2(b) fails, X not full (consistent with the Check "Not full", dim Γ(1) = 2 against dim forms_0 = 1) | C01 |
| Second description in the route of 4.2d(iii) (wording only) | F* = sheaf of nowhere-zero functions, O* the regular ones | a nowhere-zero function on an open U extends by 1, so F* is flasque and H¹(F*) = 0; stalk of F*/O* at x = U(X)/R_x (regularity at x depends on the germ, every germ extends); Γ(F*) → Γ(F*/O*) → H¹(O*) → 0 | Pic(X) = H¹(X, O*), as stated; the mathematics is unchanged, only its attribution | N01 |
| Locators of 4.2d (wording only) | — | the collection's Line/Core.lean states no comparison with schemes; the routes (i)–(vii) of 4.2d are this roadmap's own | the new sentence is true | N01 |
| Conventions, Part I numbering (wording only) | ids cited against issue #42677 | §1(b), §1(d), §2(a)–(b), §3(a)–(b), §4(b), §5(b), (e), (g), §6(a)–(d), §7(b), §10(e) all exist with the clause letters used | the family's letters are the issue's | N01 |
| Signed Needs lines (6) and Dependencies (2) | old and new README with every `§` deleted | identical apart from the C01 and N01 sentences | no statement changed; the set of cited ids is unchanged | F01 |
| Section check reads the signed ids | stub clone; ids §3.97(e), §9.9(d) | 0 errors with the right ids; 2 UNRESOLVED with the wrong ones | the citations are checked once the base has a README | F01 |

## Ownership against open work

This round adds no construction, target or supplier citation. LocalDifferentsThroughEmbeddings is read at the open head the section check names (#9539 at 233d19e), and its §1.1(d) is unchanged there. The base AmbientAbelianVarieties has no README anywhere; its specification is the revised board issue #42677. The open pull requests were not searched again for new owners: nothing new is owned.

## For the maintainer

- The section check gives 21 UNRESOLVED lines (`AmbientAbelianVarieties §…: no roadmap has that name`) until the base AmbientAbelianVarieties has a README that the check reads. Each id is one the base's triage fixes (C1), and a stub with those ids clears them all. If a lane counts these lines as problems, this design will be refused until the base's design exists. Returning to the bare form would hide them, and was not done.
- The board's copy of the base's filed text, `packages/AmbientAbelianVarieties/filed.md` (written at its triage on 2026-12-22), predates the revision of board issue #42677 (last updated 2026-12-26). The revision added the scheme 𝒳 to its Notation, §10(e) and (A1)(vi). The base's design must be made from the revised text, since this roadmap's 4.2d(v)–(vii), 5.3 and 5.4(a) cite its 3.10(e). If that design renumbers or drops the clause, these citations follow it, or the three facts come down into this roadmap beside 4.2d(i).
- Whether this Part II is accepted ahead of its base, which has no design and is in no merge order, is the question the review puts to the human reviewers. The dependency check places this roadmap after LocalDifferentsThroughEmbeddings only, because it cannot see the base. The intake must also place it after AmbientAbelianVarieties.
- No name that other roadmaps cite changed. Section ids and clause letters are as before.

## Beyond the filed text

Nothing new this round. The C01 sentence completes a Check the design had already added beyond the filed text.

## Filed text

| Filed section | Where in the roadmap | Status after this round |
| --- | --- | --- |
| §1 | 4.1 (its Needs line); the scheme sentences proved in 4.2d | same: citations of Part I signed, ids unchanged |
| §2 | 4.2 (Needs line; the Check "Fullness in the converse", beyond the filed text); 4.2d (Needs line; route of (iii) and Locators reworded, N01) | same: citations signed; the Check's argument completed (C01); no filed statement changed |
| §3 | 5.3 (Needs line) | same: `AmbientAbelianVarieties §3.10(e)` is the filed "Part I §10(e)", signed |
| §4 | 5.4 (Needs line) | same: Part I and LocalDifferentsThroughEmbeddings §1.1(d) (filed "LocalDifferentsThroughEmbeddings §1(d)") signed |
| §5 | 5.5 (Needs line) | same: citations of Part I signed |
| Statement: Owned elsewhere / Notation | Conventions (the family's numbering bullet) | reworded: "as filed" → "the family's clause letters" (N01) |
