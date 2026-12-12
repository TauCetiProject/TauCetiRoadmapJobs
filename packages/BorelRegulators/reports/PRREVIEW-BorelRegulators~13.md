# Review of BorelRegulators (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `1aad0c0`, whose subject is the pull request's title and description as they stand now (111 declarations, 85 new units in 26 suppliers, 27 consumer roadmaps, 51 README files and seven Lean files). For this roadmap they agree with the head: the counts hold, and the sentences on the contract that stays declared, on ClassicalArithmeticCompletion as a new supplier, on #4867 and on #5417 are true of the files. There is no finding and no small correction. Five format notes remain, all carried from the previous review and none blocking; the manifest question is still left for the human reviewers.

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) names §1.2; the paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and line 791 lists §1.4, §§2.2–2.5, §3.4 and §4.2. Adding §1.2 to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies is said in the last sentence of the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793), so a reader who scans the `### From …` headings for the list of suppliers does not find it. A short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection naming §§7.26 and 7.44 would make the list complete.

## N03 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references (for example "proof at poonen2017 line 1435–1444", line 815). A reader holding the book cannot resolve them; the theorem number and printed page suffice.

## N04 — The generated status page still names a contract the README no longer declares

TauCetiRoadmap/BorelRegulators/STATUS.md, in the frontier entry on period equals index (line 38), says the cyclic splitting extension "is the roadmap's gap:cyclic-local-degrees"; the README cites ArithmeticGaloisDuality §R02.4.7 instead. The file is generated and is the same on `main`, so this is for the tool's next run, not for this pull request.

## N05 — Seven contracts on other roadmaps remain declared, all as on `main`

The README still declares gap:integral-chern-calibration, gap:splitting-degree-index, gap:inner-type-a-structure, gap:graded-indecomposable-api, gap:multiplicative-serre-comparison, gap:universal-deligne and gap:infinitesimal-classifying-comparison. None is introduced by this pull request, which closes an eighth (gap:adelic-rational-masses, now AdelicAlgebraicGroups §2.8) and narrows inner-type-a-structure to absolute almost simplicity. Each would be closed the same way: state it in the supplier named in the contract as a new section at the end of its layer and cite that section, or state it in this roadmap where it is special to it.

## Previous findings

The previous review (of `1aad0c0`) had no finding (no R item) and no small correction. Its format notes:

- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: no `### From …` heading names it. Written again as N02.
- N03 (extraction line numbers in locators) — not repaired: 50 lines. Written again as N03.
- N04 (generated status page names the closed contract) — not repaired: STATUS.md line 38 is unchanged. Written again as N04.
- N05 (seven contracts inherited from `main`) — not repaired: the same seven are declared. Written again as N05.

## Verified sound

The folder has no changed statement; the rows are for the statements the pull request's change to this folder cites, which the description describes. The values were computed again for this report.

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.5 Checks against AdelicAlgebraicGroups §2.8 (compact open masses positive, in ℤ[1/p]) | SL₂(ℤ₂), ω=2ω_std; an index-3 subgroup | \|2\|₂·#SL₂(𝔽₂)/2³ = (1/2)(6/8) = 3/8; (3/8)/3 = 1/8 | §2.8: positive element of ℤ[1/2]; index formula \|ω\|(U) = [U:U′]·\|ω\|(U′) | 3/8 and 1/8 lie in ℤ[1/2], positive; correction (3/8)/(3/4) = 1/2 ≠ 1, so v=2 is in S |
| §3.5 Check, q=2, SL₃ | smooth model mass | #SL₃(𝔽₂) = 7·6·4 = 168; 168/2⁸ = 21/32 | (1−2⁻²)(1−2⁻³) = (3/4)(7/8) = 21/32 | equal, and in ℤ[1/2] |
| §3.5, negative control | ω=0 | mass 0, not positive | §2.8 assumes ω nonzero | excluded by the supplier's hypothesis |
| Description: ClassicalArithmeticCompletion §§7.26 and 7.44 "identify SL₁(D) with the carrier of AdelicAlgebraicGroups §3.4 and state that it is simply connected" | headings opened on `main`: "7.26 Norm-one groups of semisimple matrix components", "7.44 Inner forms meet the strong-approximation hypotheses" | §7.26: SL₁(C) by reduced norm, ≅ SL_d over a splitting field; README line 793 as the description says | degree 1: SL₁(F)={1}, dimension 0, excluded on both sides (README line 274) | holds |

The rows of the previous reviews for untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4, §3.6 | ClassicalArithmeticCompletion §§7.26, 7.44 | yes, on `main` (the pull request does not change that folder) | yes: identification with AA.3.4 and simple connectedness, degree >1 | unchanged since the previous review |
| §3.5 | AdelicAlgebraicGroups §§1.2, 2.4, 2.8 | yes, at this head (§2.8 added by this pull request) | yes: positive mass in ℤ[1/p] of every compact open subgroup, index and scaling formulas | the consumer table of AdelicAlgebraicGroups has the row "BorelRegulators, §3.5 \| AA.2.8" |

- Change since `1aad0c0`: none in the folder. Against `main` the pull request changes 58 files in 51 roadmap folders, all named as its own; nothing else.
- Pull request text against this head (the whole description was read, also past the quoted part). Title "111" = 95 citations + 16 closed by the consumer's own statements; 95 = 84 + 11. "85 new units in 26 supplier roadmaps": the table has 26 rows and 85 units (recounted row by row). "27 consumer roadmaps": 27 changed READMEs lose a declared contract; they lose 114 slugs, the 111 plus the two further contracts of CountingBundlesAndHallAlgebrasOfCurves and gross-volume-rationality, each of which the description names. "README files (51) and seven Lean files": 51 and 7 in the diff against `main`. "7 contracts stay declared and gain one sentence": seven are listed, this roadmap's gap:inner-type-a-structure among them, and what is said of it holds (lines 277, 321, 329, 793). The sentence on #4867 for Layer 3 holds (line 329 has R02.4.5b–R02.4.7, §2.8 and §§7.26, 7.44). The shared-folder list says BorelRegulators is also changed by #5417; that head merges with this one without conflict.
- Folder against the base: 14 lines of the README (7 in, 7 out), no heading and no Lean declaration removed or added, 6 layers kept with their ids and titles; one contract (gap:adelic-rational-masses) replaced by the citation of AdelicAlgebraicGroups §2.8, a new unit the description's table lists.
- Cross-roadmap citations resolved: 6 (AdelicAlgebraicGroups §§1.2, 2.4, 2.8 at this head; ClassicalArithmeticCompletion §§7.26, 7.44 and ArithmeticGaloisDuality §R02.4.7 on `main`).
- Source locators checked: none; no passage changed, and the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else; the four elaborated signatures lose no binder.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty); nothing shared. Rational masses of compact open subgroups: owner AdelicAlgebraicGroups §2.8, cited here. #5417 also changes this roadmap and merges with this head without conflict; no open pull request drops an id it cites.

Source independence: changed passages only; none changed, so 0 passages compared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The description's sentences on other roadmaps (what each new unit states, the conflicts with other open pull requests in other folders) were not checked here; only the counts and what bears on this folder were.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
