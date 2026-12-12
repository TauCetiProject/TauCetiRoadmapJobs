# Review of MetaplecticAutomorphicForms (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `c55486b`: one *Needs:* line, in 6.7, which now names the Tau Ceti record of local invariants and its admissibility predicate in place of "GlobalQuadraticForms Layer 3". The line is `main`'s own (it arrived with the merge of `main`), both declarations exist at the pin under the names given, and GlobalQuadraticForms maps its Layer 3 to exactly these two. The previous report had no finding; its one small correction, on the description's sentence about #3027, is repaired and agrees with a trial merge against the present head of #3027. No finding and no small correction; two carried format notes, none blocking, and nothing is left for a human to decide.

## N01 — The third Check of 3.45 (line 1131) uses 3.18, which the *Needs:* line does not list; "3.18 (Check only)" would record it. Carried, untouched text.

## N02 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library. Carried, untouched text.

## Questions for the author

- Carried: which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and that of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Previous findings

- The previous report had no finding (no R item) and accepted. Its small correction and notes at this head:
- C01 (description: conflict with #3027 "only at the end of the references") — repaired: "The two heads conflict in that README in the supplier contracts, where both add an AnalyticNumberTheoryPartII row and rewrite the AutomorphicLFunctionsAndLocalFactors row, and at the end of the references".
- N01, N02 — not repaired: N01, N02 here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 6.7 *Needs:* line: Tau Ceti `TauCeti.NumberField.QuadraticForm.GlobalFormInvariants` and `GlobalFormInvariants.IsAdmissible` supply the admissible invariant systems that decide coherence | `ℚ`, rank 3, `d=1`, positive definite, finite Hasse sign `−1` exactly on `T`; the form `⟨1,3,3⟩`; `T={3}` | Real sign `(−1)^C(0,2)=1`, product `(−1)^#T`. `⟨1,3,3⟩`: `(3,3)_3=(3,−1)_3=−1`, `(3,3)_2=−1`, real `+1`; `T={2,3}`, product `1`, admissible. `T={3}`: product `−1`, not admissible, incoherent | declarations exist in `TauCeti/NumberTheory/QuadraticForm/Global/Invariants.lean` in the namespace cited; `IsAdmissible` has the product condition 6.7 calls the invariant-product constraint |
| Same line, real convention | `ℝ`, rank 2, positive index 0 | `realHasse = (−1)^C(2,2) = −1`; `(−1,−1)_ℝ = −1` for `⟨−1,−1⟩` | agrees with the real symbol of 2.2 |
| 6.7 prose and the Layer 6 Dependencies, which still write "GlobalQuadraticForms Layer 3" | GlobalQuadraticForms, section and name map in Scope and ownership | "Layer 3, admissible systems of local invariants, resolves to the record `TauCeti.NumberField.QuadraticForm.GlobalFormInvariants` (3.1), `GlobalFormInvariants.IsAdmissible` (3.2)" | the two ways of citing name the same objects; no contradiction |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `c55486b`; the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.7 | QuadraticFormInvariants §6C | yes, on `main` | yes | Hilbert symbol and local Hasse invariant (`TauCeti.RegularFormClass.localHasse` is named there as Layer 6C) |
| 6.7 | AutomorphicSpectralTheory §2.4 | yes, at this head | yes | meromorphic continuation and functional equations of Eisenstein series |
| 6.7 | AutomorphicSpectralTheory §2.6 | yes, at this head | yes | polar hyperplanes and ordered residues |
| 6.7 | GlobalQuadraticForms Layer 7 | yes, on `main` | yes | 7.2 existence with prescribed local behaviour, 7.3 realization of admissible records |
| 6.7 | GlobalQuadraticForms Layer 8 | yes, on `main` | yes | 8.1: regular forms are isometric exactly when their records coincide |

- Source locators checked against the text: none; the changed line keeps its AGHMP18 locator unchanged and adds none.
- Library declarations opened at the pin: 2 (`GlobalFormInvariants`, `GlobalFormInvariants.IsAdmissible`, both in `TauCeti/NumberTheory/QuadraticForm/Global/Invariants.lean`), with `isAdmissible_positiveDefinite_iff_even_card` read for the instance above.
- Cross-roadmap citations resolved: 5 (the table above), and the Layer 3 map of GlobalQuadraticForms.
- Record: against the merge base the folder still changes by 73 insertions and 3 deletions in the README; no layer, item or heading removed or retitled; four units added (2.8a, 3.45, 3.45a, 3.45b). The changed line is identical to `main`'s.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass. `Suggested.lean` is unchanged from `main` and elaborates with four `sorry` warnings and nothing else. The pull request changes 58 files, all in its own 51 roadmap folders.
- Pull request text: the sentences on this roadmap (the supplier-contract rows, the table row §2.8a, §3.45, §3.45a, §3.45b, the sources of §3.45 and §3.45b, the #3027 paragraph with its stated order) were read against the head. A trial merge with #3027 at `382c87f` conflicts in this README in two places, the supplier contracts and the references, as the description says; the changed line does not conflict, since #3027 has it too.
- Seeded sample: none of the fifteen targets lies in the changed line or cites it.

Overlap check: read this roadmap at the head of #3027 (merged against this head), AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII and AutomorphicSpectralTheory as in the previous review; the only shared object is the unitary stable range, owned by this roadmap in both texts (3.45 here, 3.9a(ii) in #3027), with the order stated in the description.

Source independence: changed passages only; 1 passage (a *Needs:* line) cites no new source and was compared with the Tau Ceti module docstring and the GlobalQuadraticForms map it names, nothing shared beyond declaration names. Largest share BFH90, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1) used by HodgeClassesForJacquetLanglands; 3.45a and 3.45b are the twist and first-occurrence inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12). Rests on the README and GS23b.

## Not verifiable

- GS23b, published version (Forum Math. Pi 11, e28): not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- AGHMP18, the locator of 6.7: not among the texts held for this roadmap; the locator is untouched by the change and was not checked in this round.
- The seeded sample's fifteen targets lie in untouched text and were not checked against their sources in this incremental round.

## Source issues

- none

## For the human reviewers

- none
