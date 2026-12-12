# Review of EllipticCohomology (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of 65 changed lines. All of them rewrite supplier citations into the form that names the roadmap and its layer or section (`BordismFormalGroups Layer 5` for `F5`, `ModularCurves §5.2` for `§5B`); 62 are the text of `main` brought in by the merge, and three are the same rewrite in units this pull request adds (E2 item 6 and the Dependencies of E2 and E3). No statement changes, and every rewritten citation resolves to a layer or section that states what is used. Both small corrections of the previous review, on the description, are repaired. Accepted, with no small correction, no format note, and nothing left for a human to decide.

## Previous findings

- C01 — repaired: the description now reads "cites Goerss Theorem 3.6 for the existence of the realizations and the contractible space of marked realizations, and Lurie … Theorem 5.0.2 and Remarks 5.0.6–5.0.7 for the functor … from which it deduces the automorphism action".
- C02 — repaired: the first bullet names "the existing item C2.1 of CharacteristicClasses", and Notes for review has "A Tau Ceti name in existing CharacteristicClasses text", giving the declaration named on `main` and the one named now.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E2 item 6, `A(k,Γ₀)=W(k)[[u₁,…,u_(h−1)]]` as "BordismFormalGroups Layer 5's universal deformation" (changed line 714) | h=1, h=2, k=𝔽_p, R=W(k)=ℤ_p in F5.5 | F5.5 gives R[[t₁,…,t_(h−1)]]: h=1 → ℤ_p (0 variables), h=2 → ℤ_p[[t₁]]; E2.2's Check has ℤ_p and ℤ_p[[u₁]] | agree | none |
| E4.U Check, change of κ̄_S (seeded sample; passage unchanged) | ℤ/8 with generator g | 4·5g=20g=4g since 20≡4 mod 8; 5 is a unit mod 8; solutions of 4y=4g are g,3g,5g,7g (4 of 8) | holds | none |

The rows for all other statements stand as in the previous review, of `a493cbc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E1 (Needs, line 388) | ModularCurves §§7.1–7.5 | yes, §7.1–§7.5 under Layer 7 | yes: §7.2 formal completion at the zero section, §7.4 universal deformations, §7.5 Serre–Tate | was §§7C–7F |
| E1 (Needs, line 390) | BordismFormalGroups Layer 5 | yes | yes: §5.5 Lubin–Tate deformations | was F5 |
| E2 opening (Needs, line 438) | BordismFormalGroups Layers 5, 6 | yes | yes: §5.4 Landweber exact functor theorem; §6.3 finite height | |
| E2.1 | BordismFormalGroups Layer 6; GeneralizedCohomology G3.8 | yes | yes: §6.1 Bousfield localization, §6.5 norms; §3.8 homotopy limits | |
| E2.2 | BordismFormalGroups Layers 5, 6 | yes | yes: §5.5; §6.1 and §6.3 | |
| E2.3 | GeneralizedCohomology Layer 2; BordismFormalGroups Layers 4, 6 | yes | yes: §2.8 multiplicative spectra; §4.3 comodules; §6.5 completion comparisons | |
| E2.5 | BordismFormalGroups Layer 6 | yes | yes: §6.5 local group actions and norm | |
| E2 gluing (Needs, line 674) | ModularCurves §5.2; BordismFormalGroups Layer 6 | yes | yes: §5.2 full ordered bases; §6.4 fracture square | was §5B |
| E2.6 and E2 Dependencies | BordismFormalGroups Layers 1, 5; GeneralizedCohomology §G2.11 | yes | yes: §1.5 height, §5.5 universal deformation; §2.11 quasicategorical and monoidal foundations | lines of this pull request |
| E3 Dependencies (E3.1) | BordismFormalGroups Layer 6; ModularCurves §2.6, §5.2, §7.3 | yes | yes: §6.4 fracture, §6.5 finite-group actions; §2.6, §5.2, §7.3 exist with the cited subjects | line of this pull request |
| E4.S | BordismFormalGroups Layer 4 | yes | yes: §4.1–4.5 Toda brackets, cobar, Adams–Novikov | |
| E4.A (two Needs lines) | GeneralizedCohomology Layer 2, §G3.8; BordismFormalGroups Layers 1, 4 | yes | yes: §2.3–2.4; §3.8; §1.2 Hopf algebroid, §4.3 comodules | |
| E4.A. Algebraic and synthetic descent (Needs, line 1164) | SchemeAndStackFoundations §§1.18–1.22 | yes: §1.18–§1.22 under Layer 1 | yes: §1.18 stacks and stackification, §1.20 presentations, §1.22 quasi-coherent modules on `[U/R]` as modules on `U` with descent data | line unchanged by this pull request; effectivity of fpqc descent data itself is the same roadmap's §1.1 |
| E4 DSS, products, coefficients (three Needs lines) | BordismFormalGroups Layers 4, 6 | yes | yes: §4.2 higher Toda operations, §4.5 Massey/Toda comparisons | |
| E5/E6 (three Needs lines) | BordismFormalGroups Layer 4; GeneralizedCohomology G5.3 | yes | yes: §4.1–4.2 attaching systems, §3.1 BP; §5.3 Thom spectra from diagrams | |
| E6 level structures | ModularCurves §5.2, Layer 10 | yes | yes: §5.2; Layer 10 compactified coarse curves | |
| E6 Γ₁(3) | BordismFormalGroups Layers 2, 4 | yes | yes: §2.2 Steenrod algebras; §4.4 BP-homology | |

- Changed lines: 65 (33 added, 32 removed), README only; `Suggested.lean` unchanged. The folder differs from `main` by exactly the pull request's 314 added lines, no deletion; 30 of the 33 added lines are verbatim lines of `main`'s README.
- Cross-roadmap citations resolved at this head: 17 rows above, against BordismFormalGroups (Layers 1, 2, 4, 5, 6), GeneralizedCohomology (Layer 2, §2.11, §3.8, §5.3) and ModularCurves (§2.6, §5.2, §§7.1–7.5, Layer 10), and SchemeAndStackFoundations (§1.1, §§1.18–1.22).
- Layers: none added, removed or retitled against the merge base; no heading changed since `a493cbc`.
- Pull request text: the sentences on EllipticCohomology (six new units, the EnhancedDerivedSheaves supplier row, Lurie in the References, 10 README files) agree with this head; the merge of `main` changes nothing they describe.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52, 63) and nothing else; the file is unchanged, so the one-tactic probe was not rerun.
- Sample E4.U: it lies in no changed passage; the source check of the earlier full review (Carrick–Davies–van Nigtevecht Propositions 5.4, 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11) stands, and its arithmetic was recomputed above.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII; as in the previous review, Lubin–Tate deformations belong to BordismFormalGroups F5.5 (cited), R-lines and Thom R-modules to this roadmap, the faithful Galois extension TMF[1/N]→TMF(N) to ChromaticHomotopyTheory §5.1. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: 0 passages compared (changed passages only: the changed lines are supplier citations and hold no source wording); largest share Carrick–Davies–van Nigtevecht, about 27 of about 115 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: E2.6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Elliptic Cohomology II, Theorem 5.0.2); E3.1 and E6.1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap's goals are the Carrick–Davies–van Nigtevecht Gap Theorem (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- The end of the pull request's description was not available to this review (the copy read is cut after the note on GeneralAlgebraicKTheoryPartII §6.3), so the order it states against the other open pull requests that edit this README, among them the tree-wide rewrite of section citations, was not read again; the previous review found it stated.
- Ando–Blumberg–Gepner–Hopkins–Rezk was not opened: the E5 items cite no source and nothing in them changed.

## Source issues

- none

## For the human reviewers

- none
