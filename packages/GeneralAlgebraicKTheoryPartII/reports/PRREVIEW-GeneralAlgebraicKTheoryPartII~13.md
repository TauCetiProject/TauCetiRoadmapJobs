# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 40 lines changed since `a493cbc`. All twenty changed lines are Needs lines whose supplier citations were re-pointed to ids that resolve (BordismFormalGroups "Layers 1–3" for "F1–F3", GeneralizedCohomology "Layer 2", "§G2.5" and "G3.8", ModularCurves "§§7.1, 7.3" for "§7E"); they arrive with the merge of `main`, each new id names the section the old one named, and no statement, route or Lean declaration changes. No finding. Two small corrections (the description still omits §6.3's use of BordismFormalGroups F6.4; the fifteen supplier gaps inherited from `main`) and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

## C01 — The description does not say that §6.3's route and Needs rest on BordismFormalGroups F6.4 and on §§4.4, 4.19 and 4.24

The note "Two inputs that GeneralAlgebraicKTheoryPartII §6.3 now states itself" lists the changes to §6.3 down to the entries of its Needs line, but not the last step of the route. At this head the route of §6.3 ends "T(n)- and K(n)-localization agree on p-local complex-orientable rings (BordismFormalGroups F6.4 with §4.19)", its Needs line names §4.24, §4.4, §4.19 and BordismFormalGroups F6.4, and Layer 6's Dependencies read "BordismFormalGroups F1–F3, F6.2 and F6.4". F6.4 is a section of BordismFormalGroups that Layer 6 did not use on `main`, and a reader of the description does not learn of it.

A sentence at the end of that note would do: "The last step of the route, from purity's `T(n)`-localization of the strict henselization to its `K(n)`-localization, cites BordismFormalGroups F6.4 with §4.19; §6.3's Needs line gains §§4.4, 4.19, 4.24 and F6.4, and Layer 6's Dependencies gain F6.4." The rest of what the title and description say of this folder agrees with the head (rows under Verified sound).

## C02 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 4, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts` (two of the re-pointed lines, the Needs of §4.39 and §4.40, carry gap:multiplicative-postnikov as before). The fifteen tokens were on `main` and this pull request leaves them as they were (it closes six others). For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it (as the description explains for the level-three Galois extension), and cite that section.

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout (for example "(lmmt line 734, Remark 3.11, p.1026.)" in §6.6). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem or remark and the printed page, so dropping "line N" loses nothing.

## Previous findings

- The previous report (at `a493cbc`) had no finding (R); its other remarks:
- C01 (description omits §6.3's use of F6.4 and §§4.4, 4.19, 4.24) — not repaired: the note on §6.3 in the description is unchanged; C01 above.
- C02 (fifteen inherited supplier gaps) — not repaired: untouched text; C02 above.
- N01 (line numbers of extractions in locators) — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.6, both heights necessary (Needs changed; in the seeded sample) | n=1: M=S/p; n≥2: M a finite type-n complex | M connective, T(n−1)⊗M=0, T(n)⊗M≠0; THH(S;M)≃M, so colim_r Ω^r fib≃ΣM with L_T(n)ΣM≠0; n=1 uses height zero, no E_(−1) | sound; statement unchanged |
| §6.6 Check, degree of the relative class | M=HA | π₁ΣHA=A, π₀ΣHA=0; ΩHA would give π₋₁=A; relative units 1+A of ℤ⊕A sit in K₁ | consistent with ΣM, not ΩM |
| "BordismFormalGroups Layers 1–3" for "F1–F3" (11 Needs lines) | supplier headings | "Layer 1: F1. Formal-group algebra…", "Layer 2: F2. Complex orientations…", "Layer 3: F3. p-typical and Brown–Peterson theories" | same three layers |
| "GeneralizedCohomology G3.8" for "G3 item 8" (§§4.39, 4.40, 7.5) | supplier heading | "3.8 Spectral homotopy limits and Postnikov covers (G3.8)" | same section |
| "ModularCurves §§7.1, 7.3" for "§7E" (§4.30) | supplier's table of former labels | "Layer 7E" ↦ "Layer 7.1 (PD-1 to PD-3) and Layer 7.3 (PD-4 to PD-6)"; 7.1 p-divisible group, 7.3 supersingular curves | same content |
| Description: "15 gap declarations become ordinary citations" | gap slugs at the merge base minus head, per consumer | this folder 6, ChromaticHomotopyTheory 4 (2 cited, 2 stated there), InverseGalois…PartII 4, HermitianKTheory… 1, IndexTheory 2; cited: 6+2+4+1+2=15 | agrees |
| Description: EllipticCohomology row "GeneralAlgebraicKTheoryPartII (all six)" | slugs removed here | all-height-morava-realization, supersingular-at-two, -at-three, spectral-units-and-lines, relative-thom-colimit, multiplicative-thom-refinement: 6 gone, 15 remain | agrees |

The rows for untouched statements stand as in the previous review, of `a493cbc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | BordismFormalGroups Layers 1–3, F6.2–F6.3; GeneralizedCohomology Layer 2 and §G5.1; StableHomotopyKTheory Layers 3–7 | yes | yes | G5.1 is "5.1 Finite spectra and Spanier–Whitehead duality (G5.1)"; F6.2 nilpotence, F6.3 finite height, periodicity and telescopes |
| §4.5 | BordismFormalGroups F6.1, Layers 1–3, F6.2–F6.3 | yes | yes | F6.1 spectral Bousfield localization |
| §4.11 | BordismFormalGroups F6.1; GeneralizedCohomology Layer 2 and §G5.1 | yes | yes | |
| §4.17 | BordismFormalGroups Layers 1–3 and §F6.1–F6.3 | yes | yes | |
| §4.18 | BordismFormalGroups Layers 1–3 | yes | yes | |
| §4.20 | BordismFormalGroups Layers 1–3, F6.3; GeneralizedCohomology G5.1–G5.4; KTheoryFiniteLocalFields §0.4 | yes | yes | §0.4 "Height-one localization and realization" |
| §4.21 | BordismFormalGroups Layers 1–3 | yes | yes | |
| §4.26 | StableHomotopyKTheoryPartII §§4.4–4.5; EllipticCohomology E2 item 6; BordismFormalGroups Layers 1–3; EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3 | yes | yes | titles of §§4.4–4.5 as quoted in the Needs line |
| §4.30 | EllipticCohomology E1–E4 and E6; ModularCurves §§7.1, 7.3 | yes | yes | former label 7E, mapped by ModularCurves' own table |
| §4.30c | GeneralizedCohomology Layer 2, §G2.5; AlgebraicTopology Stage 4 with item 4, Stage 5 item 1, Stage 8 item 5 | yes | yes | G2.5 constructs Σ∞ and derived Ω∞; AlgebraicTopology maps "Stage k" to "Layer k": 4.4 suspension, 5.1 Künneth, 8.5 Whitehead |
| §4.39 | RefinedTraceMethods §§4.18, 4.14; GeneralizedCohomology G3.8 | yes | yes | the tensor connectivity bound stays the inherited gap the line names (C02) |
| §4.40 | EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3; RefinedTraceMethods §4.14; GeneralizedCohomology G3.8 | yes | yes | multiplicative Postnikov stages stay the inherited gap (C02) |
| §4.44 | RefinedTraceMethods §4.9; EnhancedDerivedSheaves E5:abstract.2, E5:presentability.1–2; GeneralizedCohomology Layer 2 and §G5.1 | yes | yes | |
| §6.1a | EllipticCohomology E2 item 6; RefinedTraceMethods §6.1; PrismaticCohomology §0.65; BordismFormalGroups Layers 1–3 and §F6.2; EnhancedDerivedSheaves E5:abstract.1–4, E5:presentability.1–3 | yes | yes | |
| §6.6 | RefinedTraceMethods §§4.15, 4.14; BordismFormalGroups Layer 3 | yes | yes | |
| §7.5 | GeneralizedCohomology G3.8; EnhancedDerivedSheaves E5:abstract.2 | yes | yes | |
| §7.6 | BordismFormalGroups Layers 1–3 | yes | yes | |
| §7.10 | RefinedTraceMethods §4.10; GeneralAlgebraicKTheory §§7.1–7.7; BordismFormalGroups Layers 1–3 | yes | yes | |
| §8.1 | RefinedTraceMethods §4.9; EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3; GeneralizedCohomology Layer 2 and §G5.1 | yes | yes | |
| §8.4 | EllipticCohomology E2 item 6; GeneralizedCohomology Layer 2 and §G5.1 | yes | yes | |

- Changed passages: 20 Needs lines (§§4.3, 4.5, 4.11, 4.17, 4.18, 4.20, 4.21, 4.26, 4.30, 4.30c, 4.39, 4.40, 4.44, 6.1a, 6.6, 7.5, 7.6, 7.10, 8.1, 8.4); each differs from the earlier head only in how a supplier section is named. The same lines are on `main`: against the merge base the folder still differs by the 63 lines read before.
- Cross-roadmap citations resolved at this head: every supplier id of the twenty lines (table above), in BordismFormalGroups, GeneralizedCohomology, ModularCurves, AlgebraicTopology, EllipticCohomology, EnhancedDerivedSheaves, RefinedTraceMethods, StableHomotopyKTheory and its Part II, KTheoryFiniteLocalFields, PrismaticCohomology, GeneralAlgebraicKTheory.
- Seeded sample: of the fifteen targets only §6.6 lies in a changed passage (row above); its locator is into lmmt, not readable. §§3.2, 3.4, 4.6, 4.8, 4.15, 4.19, 4.30a, 4.33, 5.7, 6.1, 7.3, 7.7, 8.2, 9.2 are untouched and were not reread.
- Record: headings 0 removed, 0 added; layers kept with their titles; Lean declarations unchanged.
- Automatic checks: every check passed. Dependency check, my run: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`. Nothing changed outside the pull request's own folders.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175.
- The pull request's text: title and description read against this head; the sentences about this folder agree with it except for the omission in C01. Downstream-use check: not run (incremental).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared beyond what is cited. Formal-group, Brown–Peterson and chromatic localization layers: BordismFormalGroups, cited. Spectral Postnikov covers: GeneralizedCohomology G3.8, cited. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. No cited id is dropped by an open pull request; the open pull requests whose heads conflict with this README are ordered in the description's shared-folder list.

Source independence: changed passages only. 0 passages of prose compared: the change alters supplier identifiers in Needs lines and no wording that has a source. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which I read.

## Not verifiable

- §6.6's locator (lmmt, Remark 3.11, p.1026): the text is cited by locator only (settled as uncertified); the argument was checked on its own terms (rows above).
- The fourteen seeded targets in untouched text were not reread this round.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it.
