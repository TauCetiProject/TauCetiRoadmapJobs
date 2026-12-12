# Review of LocalGaloisDeformationRings (pull request #5277 at 9df4214)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 changed lines since `010f360`, together with a reading of the pull request's title and description against this head. The one changed sentence, the hypothesis on `E` in §1.26, now says what the section's statement and Checks need, and the previous small correction is repaired without a new problem. The title and description agree with the folder's change. No finding: accepted, with one format note carried over, not blocking. Nothing is left for the human reviewers.

## N01 — Another open pull request adds a different §SR.5.4 to SmoothRepresentationsOfLocalGroups

This pull request's §SR.5.4 of SmoothRepresentationsOfLocalGroups, cited by the same consumer that cites §1.26, shares its id with the §SR.5.4 that #4856 adds there. The second to merge renumbers its addition and its citations. Nothing in LocalGaloisDeformationRings changes.

## Previous findings

The previous report had no finding (R); its two other remarks are accounted for here.

- C01 — repaired: "Assume that `E` contains the `|μ|`-th roots of unity, which a finite extension of `E` achieves, so that every character of `μ` with values in an algebraic closure of `E` has values in `𝒪^×`" (§1.26, line 1692).
- N01 — not repaired (nothing to repair in this folder): both #4856 and this pull request still add a §SR.5.4 to SmoothRepresentationsOfLocalGroups; written again as N01.

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.26 hypothesis on `E` as now worded | `E=ℚ_p`, `K=ℚ_p(ζ_p)`, `p` odd; `K=ℚ_2`, `E=ℚ_2`; general `μ` cyclic of order `p^m` | `ℚ_p∌ζ_p`: hypothesis fails, as Check 2 needs; `|μ|=2`, `−1∈E`: holds; characters into `Ē^×` land in `μ_{p^m}(Ē)⊂𝒪^×` | no longer empty; true |
| §1.26(3) under the new hypothesis | `E∋ζ_{p^m}`; `E=ℚ_p`, `μ=μ_p` | `E[x]/(x^{p^m}−1)=E^{p^m}`: `|μ|` factors, one per χ; without it `ℚ_p×ℚ_p(ζ_p)`: 2 factors, not `p` | holds; hypothesis used |
| "a finite extension of `E` achieves" and stability under the descent | `E′=E(ζ_{p^m})`; `E‴⊇E′` | degree at most `p^{m−1}(p−1)`; roots of unity persist in every extension, so the descent paragraph's `E′`, `E‴` keep the hypothesis | true |
| Check 1 (`d=1`) against the new wording | general `K` | `|μ|` characters into `𝒪^×`, `|μ|` minimal primes of `𝒪[μ][[X₁,…,X_{f+1}]]` | consistent |
| Check 3 (`p=2`, `K=ℚ_2`) | direct | `|μ|=2`, two characters `±1`, primes `(T−1)`, `(T+1)` | consistent |
| Consumer's standing hypothesis | CompletedCohomologyAndLocalGlobalCompatibilityPartII, Conventions | `L` contains all embeddings of `F`, hence `μ_{p∞}(F)` and the `|μ|`-th roots of unity | covers §1.26's hypothesis |

The rows for the untouched statements stand as in the previous review, of `010f360`.

**Citations of the changed text.** The changed sentence cites no other roadmap; the section's citations are unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.26 | §§1.1, 1.12, 1.16, 1.19, 1.24 (this README) | yes | yes, as in the previous review | untouched by the change |
| §1.26, cited by | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§2.1, 4.1, 4.2, 5.2 | yes, at this head | yes: its Conventions give the hypothesis on the coefficient field | consumer, later in the merge order |

- Source locators checked against the text, 2: BIP23 §1.4 (arXiv v2, printed p. 8; BIP23 line 364) for the standing hypotheses the section quotes, and the introduction's remark that the coefficient field then contains the roots of unity of the local field (BIP23 line 282); the changed sentence itself carries no locator.
- Seeded sample: none of its fifteen targets lies in or depends on the changed sentence.
- Pull request's text against the head: the table of new units has the row for §1.26 with its consumer; its rows sum to 31 units in 15 suppliers, as the text says; the diff against the base changes 23 README files and three Lean files, as the text says; the folder's change (one added section, one sentence appended to the consumers' list, no Lean change) is what the description reports for this roadmap; the shared-folder paragraph names the other pull requests that change this folder and the rule for their order. No sentence is contradicted by the head. The notes on source-resting targets and on consumer-facing hypotheses do not list §1.26; neither claims to be complete, and the section states both itself.
- Record: the change since `010f360` replaces one sentence inside §1.26; no heading, layer, id or tag is touched.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems, PadicLocalLanglandsForGL2Qp; nothing shared. The other open pull requests that change this folder merge cleanly with this head in it; the reported conflicts are in other folders.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`.
- Automatic checks: all passed on this head (the other folders this pull request changes are its own). `lake env lean` on the unchanged `Suggested.lean`: exit 0, three `sorry` warnings only.

Source independence: changed passages only; 1 passage (the hypothesis sentence) compared with 1 source (BIP23, §1.4 and the introduction): no shared wording, the sentence is the roadmap's own formulation. Largest share BIP23; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's theorem (Forum Math. Pi, 2023) that framed local deformation rings at `p` are complete intersections whose components are indexed by characters of `μ_{p∞}(K)`; CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): only arXiv v2 is readable through the sources service, so whether it touches Corollaries 3.38, 4.19 or 4.21–4.22 was not checked.

## Source issues

- none

## For the human reviewers

- none
