# Review of BiserialAlgebras (pull request #3435 at 5644918)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 10 lines changed since `605a7d6`, and both remarks of the previous review are repaired. The scope sentence of Layer 10, item 3 now names the symmetry proofs, socle quotients and family constructions instead of following the two dimension counts of Λ(1,1,b), and the module docstring of `Suggested.lean` no longer lists the dihedral group-algebra presentation among carriers missing at the pins. There is no finding and no small correction; one format note, not blocking. The humans who approve have the same links to classify as before.

## N01 — The module docstring calls the dihedral group-algebra presentation a "worked example", while the README states it as a target of Layer 10

In `Suggested.lean` (line 35) the docstring says the presentation "is left in the README as a worked example". In the README it is item 2 of Layer 10 ("prove 𝕜D ≅ 𝕜⟨x,y⟩/(x², y², (xy)ᑫ−(yx)ᑫ)", line 298) and does not appear under "Worked comparisons and acceptance examples". "is a Layer 10 target of the README and is not restated here" would match.

## Previous findings

- C01 — repaired: "The symmetry proofs, full socle quotients and tame-family constructions above apply to all three displayed families of algebras" (README line 312), now a paragraph of its own after the dimension counts of Λ(1,1,b).
- N01 — repaired: the list of missing carriers now reads "the explicit dihedral-type bound-quiver algebra presentations (Layer 10)", and a separate paragraph says the group-algebra presentation's carriers "are available in the pinned Mathlib". The wording "worked example" is this report's N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 10.3 "apply to all three displayed families" | Λ(2,1,b), Γ(1,1,1), Ω(1,1,1) against ES20 Props 5.2(ii), 6.2(ii), (iii), (v) | symmetric in each case (form 1 on socle cycles, b on η²); dimensions 2+9=11, 1+16+1=18, 3·4=12; socle quotients 9, 15, 9; no dimension is now claimed | true as written | none |
| 10.3 relations of Λ, Γ, Ω | ES20 lines 1120–1198 against item 3 | Λ has one border loop η with parameter b; Γ and Ω have empty border, so no b; three families, as the sentence counts | agrees | none |
| 10.3 Λ(1,1,b) dimensions (now a separate paragraph) | b=0, b≠0 | 1·1²+1·3²=10; socle of dimension 2; quotient 8 for every b | agrees | none |
| Docstring: carriers of `𝕜D ≅ 𝕜⟨x,y⟩/(…)` at the pin | the four names | `DihedralGroup`, `MonoidAlgebra`, `FreeAlgebra`, `RingQuot` all declared in the pinned Mathlib | true | N01 (wording only) |

The rows for the statements the change does not touch stand as in the previous review, of `605a7d6`.

- Source locators checked against the text this round: 5 in ES20 (Proposition 5.2(ii) at lines 557–568, Proposition 6.2(i)–(iii), (v) at lines 700–725, Examples 8.2, 8.3, 8.4 at lines 1120–1198).
- Seeded sample: the diff changes no sampled section (0.1, 1.1–1.3, 3.1–3.3, 4.1, 4.2, 5.2, 7.1, 9.2, 11.1–11.3); they stand as previously reviewed.
- Library declarations opened: `DihedralGroup` (Mathlib `GroupTheory/SpecificGroups/Dihedral.lean` line 31), `RingQuot` (Mathlib `Algebra/RingQuot.lean` line 128), `FreeAlgebra` (Mathlib `Algebra/FreeAlgebra.lean` line 167), `MonoidAlgebra` (Mathlib `Algebra/MonoidAlgebra/Defs.lean` line 76).
- Cross-roadmap citations: the change adds and alters none; Layer 0.2 and item 2, which the new sentence's neighbour cites, exist in this README.
- Dependency check output: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings, no error, no `set_option`, no sorry'd definition. The diff changes only the module docstring there; the 29 declarations and their signatures are unchanged, so the signature comparison and the one-tactic probes of the earlier reviews stand.
- Pull request text read against the head: the title and description agree with it; "The latest clarification changes only README prose and the Lean module docstring" remains true of this head.

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras; nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (ES20: the new sentence of item 3 against Propositions 5.2 and 6.2, the docstring paragraph against Examples 8.2–8.4), none shared; largest share as in the previous review (CB18 and BR87 tied); the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), the structure of biserial algebras (Vila-Freyer–Crawley-Boevey 1998), tameness of special biserial algebras (Wald–Waschbüsch 1985), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [AKO] Part IV, §5.2, Theorem 5.12 (Layer 10, block-theoretic context): the text was not read; the paragraph is background, unchanged by this diff, and no target depends on it.
- [E90] and Erdmann's 1987 article, Theorem 1.4: behind a paywall; checked only through their restatement in ES20 §8, as before.
- [M22], [ABL11], [VFCB98], [Kr91], [F06], [H21] and the other texts listed in the previous reviews were not read again; the change does not touch what cites them.

## Source issues

- **Error** in ES20 at Theorem 8.1, p. 23 of the arXiv text: the source says every block with dihedral defect groups in characteristic two is of strict dihedral type; it should be restricted to blocks with at least two simple modules, as its condition (4) requires; affects nothing.

## For the human reviewers

- Scope: the roadmap states neither tameness of general biserial algebras ([CB95]) nor tameness or recognition of dihedral-defect blocks; README line 368 names them as outside or background. No other roadmap states them.
- Licence: [AKO] links a manuscript on one co-author's university page beside the book DOI (README references); the text was not read.
- Licence: [BR87] links a Bielefeld University Library deposit and a German National Library scan; the scan was read by OCR at pp.156–161 in an earlier review.
- Licence: both links for [F06] are pages of the Bielefeld department, not of the author; the text was not read.
- Licence: [H21] links the Bielefeld repository PDF and its institutional DOI; [Kr91] has a Paderborn University Library record. Neither host could be classified.
- Scope: [CB25] is unpublished lecture notes; each locator into it stands beside a published source ([EG71]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as the README says there; the cited article is stated over an algebraically closed field.
