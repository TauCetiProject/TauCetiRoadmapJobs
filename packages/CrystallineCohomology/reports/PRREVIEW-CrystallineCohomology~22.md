# Review of CrystallineCohomology (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a1a2867` (0 lines), so this round read the pull request's title and description, as they stand now, against this folder's change and the head. Every sentence that bears on this folder holds: the counts in the title and the opening list, the table of new units with its row for §CR.7.4, the file counts, and the two sentences on roadmaps that cite this one. Accepted; no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous findings

The previous review, of `a1a2867`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| §CR.7.4 statement, as the description's table and ShimuraVarietiesPartII's contract cite it | constant family X₀′×_W Spf R; points s, s′ over K, K′ | README: τ_(s,s′) = (L⊗β_(s′))⁻¹∘(L⊗β_s), identity for the constant family / contract: composite of the two Berthelot–Ogus isomorphisms is parallel transport; same hypotheses (R formally smooth complete local over W(k), residue field k) | agree |
| Title: 111 declarations | 95 citations + 16 consumer statements | 95 + 16 = 111; 84 new-unit citations + 11 of sections on main = 95 | holds |
| Description: "85 new units in 26 supplier roadmaps" | table of new units, summed row by row | 26 rows; 3+2+3+14+11+1+5+1+1+8+7+1+2+1+2+4+1+1+1+1+1+1+7+2+2+2 = 85; row "CrystallineCohomology, §CR.7.4" | holds |
| Description: "README files (51) and seven Lean files" | diff of the pull request against main | 51 README files, 7 `Suggested.lean` files; none of the Lean files is this folder's; no file outside the roadmap folders | holds |
| Description: supplier changes are new units, list entries and reference entries | this folder's diff against main | 98 insertions, 2 deletions: the unit §CR.7.4; the Layer CR.7 dependencies and the consumers line each extended at their end; one reference entry (KMPS) | holds |
| Description: CrystallineCohomology cited for the first time by ShimuraCompactifications, §CR.5.3, for §7.36 | ShimuraCompactifications on main and at this head | main: 0 mentions; head: §CR.5.3 in the route and needs line of §7.36, the Layer 7 dependencies and a contract entry; §CR.5.3 is this README's "The log crystalline site and its crystals" | holds |

The rows for the untouched statements stand as in the previous review, of `a1a2867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §CR.7.4 | AdicSpacesPartIII Layer R2 (generic fibres) | yes, on main | yes | unchanged since the previous review; AdicSpacesPartIII was already a supplier on main, so no supplier is added or dropped |
| §CR.7.4 | Layers CR.2, CR.3, CR.3:Frobenius-isogeny, §§CR.1.3, CR.6.2–CR.6.3, CR.7.3 (this roadmap) | yes | yes | unchanged since the previous review |

- Source locators checked against the text: 0 new; no passage of the folder changed, so none of the 15 seeded sample targets lies in a changed passage.
- Cross-roadmap citations resolved: 4 (ShimuraVarietiesPartII §0.5 needs line and its contract entry for §§CR.7.1, CR.7.3 and CR.7.4; ShimuraCompactifications §7.36 and its contract entry for §CR.5.3); all four sections exist at this head under those ids.
- The record: against the merge base, 7 layer ids kept, one heading added (§CR.7.4), none removed or retitled; no Lean declaration removed, added or restated.
- Pull request text: title and the whole description read at this head (not only the quoted part); the sentences bearing on this folder are those of the table above. The description states that the roadmaps it changes are on main and gain units at the ends of their layers; nothing of this folder is removed or renumbered.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No id this README cites is dropped by an open pull request, and no id of this roadmap is dropped. Of the other open pull requests that change this folder, none conflicts with this head in it (their conflicts with this pull request are in other folders).
- Supplier order: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; no Lean statement changed, so the one-tactic probe was not repeated.
- Source independence: 0 passages compared with 0 sources, changed passages only (the folder did not change since `a1a2867`); no layer added, removed or reordered, so contents not compared.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled; as in the previous review, the statement of §CR.7.4 rests on the computation recorded there and on KMPS's use of it.
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for KMPS: the author PDF's text prints neither.

## Source issues

- none

## For the human reviewers

- none
