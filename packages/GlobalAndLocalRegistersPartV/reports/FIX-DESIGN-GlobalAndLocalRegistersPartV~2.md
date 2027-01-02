# FIX-DESIGN-GlobalAndLocalRegistersPartV~2

Repair of the design (`packages/GlobalAndLocalRegistersPartV/design/README.md`) after REV-DESIGN-GlobalAndLocalRegistersPartV (head bf6613a). Only the README changed; `design/plan.json` and `sources.toml` are unchanged.

## F01 (P2) — applied differently

Old → new: GlobalAndLocalRegisters and RestrictionSpacesOfStations, which now have open roadmap pull requests, are cited with `§`/`§§` on every *Needs:* line and in every Dependencies paragraph. The seven roadmaps with no roadmap text anywhere are cited with `§`/`§§`, section by section, in each layer's Dependencies paragraph. Each *Needs:* line names them and points there. The Conventions numbering sentence was rewritten to match.

Why "differently", with the evidence (all runs are `gate --sections` on a scratch copy against content main f4e66f8):

| form | findings | suppliers read against an open head |
| --- | --- | --- |
| bare (the reviewed head) | 0 | SimultaneousFeasibilityOfPrices only |
| every citation signed on the *Needs:* lines and in Dependencies, as asked | 119 `UNRESOLVED … no roadmap has that name`: GlobalAndLocalRegistersPartII 8, PartIII 33, PartIV 32, HyperfiniteLengthCategories 11, PartII 11, PartIII 20, PartV 4; none for GlobalAndLocalRegisters or RestrictionSpacesOfStations | GlobalAndLocalRegisters (#9167 at 53ac7d2), RestrictionSpacesOfStations (#9131 at 6d21986), SimultaneousFeasibilityOfPrices (#8975 at a3ca37f) |
| this repair | 0 | the same three |

- **What now resolves.** The finding is right that the bare form kept these edges away from the section check. Since the review, GlobalAndLocalRegisters (#9167) and RestrictionSpacesOfStations (#9131) have opened roadmap pull requests. Both are now signed on the *Needs:* lines, so the check reads them at their heads and certifies those edges.
- **Ids at the heads.** I opened both heads and confirmed every id and clause letter cited:
  - GlobalAndLocalRegisters: §1.3(a)–(c), §1.4, §2.5(c), §2.6, §§3.7–3.10, §4.11, §4.12(a)–(f), §5.13 (i)–(vi), §5.14 (i)–(x), §5.15(a)–(d);
  - RestrictionSpacesOfStations: §2.8(a), §2.9(a) and (d), §5.17(a)–(b) and Checks.
- **What cannot resolve.** Signing the other seven on a *Needs:* line gives a blocking `UNRESOLVED` line, which the brief counts as a README defect. These are HyperfiniteLengthCategories and its Parts II, III and V (accepted board designs, in ORDER.txt, no roadmap pull request) and GlobalAndLocalRegistersPartII–IV (triage only, see F02). No form of citation lets the section check certify them while no text of theirs exists to read against.
- **Where the edges now stand.** They are signed in the Dependencies paragraphs, and the *Needs:* lines name the roadmaps without ids, so a reader sees them and the dependency check counts them.
- **The same form elsewhere.** The board accepted it in REV-PKG-RestrictionSpacesOfStationsPartII~3.

Nothing was dropped:
- A script compared, for each of the 16 sections, the set of (roadmap, id) needs before and after. The Dependencies sets are identical: 177 cross-roadmap citations, 0 differences. Every item taken off a *Needs:* line is in that section's Dependencies list.
- `depgraph.supplier_edges` gives the same supplier roadmaps before and after: 7 with ORDER.txt and main known; 10 once GlobalAndLocalRegistersPartII–IV are known too.
- `depgraph.sign_problems` returns `[]` before and after.

**A correction to the finding's premise.** The dependency check never ignored the bare citations: `supplier_edges` reads a roadmap's name wherever it stands. Only the section check missed them.

**Every occurrence.** Every *Needs:* line (1.1–5.15; 6.16 cites no family supplier), every Dependencies paragraph of Layers 1–6, and the Conventions sentence that stated the bare form. Citations in prose already carried the sign. A script did the rewrite, and its one slip was corrected by hand: "§1.1 and Mathlib" in the Layer 4 Dependencies paragraph.

## F02 (P1) — not actionable in this package: it asks for the designs of GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII and GlobalAndLocalRegistersPartIV to be written, accepted and placed in the merge order before this roadmap, which is a staging and merge-order decision; the design already keeps their ownership and filed citations, at the ids their triages fix, as the finding asks

The facts of the finding are right:
- On board main each of the three packages holds only `filed.md`, `target.md`, `sources.toml` and a TARGET report.
- The jobs board has only their merged target submissions (#42942, #42954, #42965) and no design pull request.
- None of the three is in ORDER.txt, on main, or in the open-pull-request list.

The finding's own repair ("retain their ownership and the filed citations … resolve this design against the three suppliers' actual designs after those are available and ordered earlier … do not duplicate their theory in Part V") describes the state the design is already in, plus a wait that no edit of this package can shorten.

- **Moving the notions down is ruled out.** Stating the models, reads and labs here would re-plan three filed roadmaps, against the filed text (Part V's Scope assigns them to Parts II–IV) and against the finding itself.
- **No `gaps` entry is called for.** The finding plans an addition only "if a particular needed statement is absent once a supplier is available". Every statement this design takes from the three is in their filed texts:
  - **Part II.** Its triage's layers put §3 → 1.3 and §§14–16 → 5.14–5.16. Cited and present: §3(b), §15(a) and (c), §16.
  - **Part III.** G1 of its triage: §§1–4 → 1.1–1.4, §§5–8 → 2.5–2.8, §§9–13 → 3.9–3.13. Cited and present: §1(a)–(d), §2(b)–(c), §3, §4(b), §6(b), §7(a)–(b), §8(a)–(d), §11, §13.
  - **Part IV.** C1 of its triage: 1.1–1.2, 2.3–2.5, 3.6–3.10, 4.11–4.12, 5.13–5.17, 6.18–6.20. Cited and present: §1(b), §3(b), §9(c), §10(c), §11(a)–(c), §12(d), §15, §16(b)–(c), §18(a)–(c), §19(b), §20(b)–(c). Its §19(b) holds the stage, readiness, load, probe and read of a batch that 1.1(b) and 1.3(d) use.
- **Their edges are already written.** When the intake orders the three, the dependency check will see the edges already in the README: `supplier_edges` with the three names known gives 10 suppliers. The design's place in the order then follows them.

## C01 (small correction) — applied

Conventions, "The direction of the leakage". Old: "the change bound of 2.4(c) at U = ⊥ gives ht(V) ≤ ht(⊥) + lip·dim V". New: "at V = ⊥ gives ht(U) ≤ ht(⊥) + lip·(dim U + 0) = lip·dim U, as ht(⊥) = 0 (2.4, Checks), while at U = ⊥ it gives only 0 ≤ ht(V) + lip·dim V". Two other places use the same substitution, and both were already right: the 2.4 Check "The height of ⊥" substitutes V = ⊥, and the 3.11 Check "The zero zone" substitutes U = ⊥ into the cash inequality, where it is correct.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Leakage witness, V = ⊥ | U arbitrary, V = ⊥; scalars dim U = 3, lip = 2, ht(⊥) = 0 | leak(U, ⊥) = dim U − dim(U ⊓ ⊥) = 3, leak(⊥, U) = dim(⊥ ⊔ U) − dim U = 0; bound ht(U) ≤ 0 + 2·(3 + 0) = 6 | upper bound lip·dim U, agreeing with the 2.4 Check 0 ≤ ht ≤ lip·dim | substitution corrected |
| Leakage witness, U = ⊥ (the old reading) | same scalars, h = ht(V) | ht(⊥) = 0 ≤ h + 2·(0 + 3) = h + 6 | no upper bound on ht(V); with h ≥ 0 it says nothing | kept as the contrast clause |
| Change bound at U = V | dim U = 3 | leak(U, U) = 0 both ways; ht(U) ≤ ht(U) + 0 | equality, consistent with "equal cold panes give equal amounts" (2.4(b)) | none |
| Leakage direction | U a line, V = ⊥ in a plane | leak(U, ⊥) = 1, leak(⊥, U) = 0 | leak measures the part of the first argument outside the second, as the convention says | none |
| Citation rewrite (no mathematical content) | 16 sections, before and after | 177 (roadmap, id) needs before, 177 after; 0 differences per section | dependencies unchanged | form only |

## Checks

Dependency check on the final README:

```text
candidate: GlobalAndLocalRegistersPartV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 149 roadmaps, 768 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The baseline run on the reviewed head gave the same totals, 149 roadmaps and 768 edges. An intermediate run gave 143 and 738, because the totals drift as the open-head index refreshes. So the supplier edges of this roadmap were also compared with `supplier_edges`, and they are the same (above).

Section check on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); RestrictionSpacesOfStations (#9131 at 6d21986); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `depgraph.sign_problems`: `[]`.
- `design/plan.json` is unchanged. Its prerequisites already record every supplier need in signed form (`roadmap:GlobalAndLocalRegistersPartIII §2.7`).
- No Lean file at the design stage; nothing to elaborate.

Ownership against open pull requests: no construction was added or moved, so no new ownership question arises. The supplier heads read this round are the GlobalAndLocalRegisters, RestrictionSpacesOfStations and SimultaneousFeasibilityOfPrices pull requests. No passage of the review read as an instruction.

## For the maintainer

- **When a supplier gains a roadmap pull request.** HyperfiniteLengthCategories, its Parts II, III and V, and GlobalAndLocalRegistersPartII–IV each sit in a layer's Dependencies list for now. When one of them opens a roadmap pull request (or reaches main), copy its signed ids from those lists back onto the *Needs:* lines. Drop its name from the pointer clause, and rerun `gate --sections`.
- **Parts II–IV.** They are triage targets only. This roadmap must merge after them, and its place in ORDER.txt has to follow theirs once their designs are accepted. The design cites them by the section schemes their triages recommend. If a design of theirs numbers differently, every citation here must follow: the Conventions table, the routes, the Dependencies lists, the supplier contracts and the plan's prerequisites.
- **Ids.** No section id, clause letter or name of this roadmap changed, so no other roadmap's citation is affected.

## Filed text

None touched. The repair changes the form of the supplier citations and one convention witness. No filed statement, status or citation of the filed text changed.

## Beyond the filed text

Nothing new: the corrected witness restates the existing convention, and the Conventions sentence describes the citation form.
