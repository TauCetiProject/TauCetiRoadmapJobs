# Review of DefectOfValuedFields (pull request #5442 at 7f3a1a6)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `0668b63` (0 lines), so this round read the pull request's title and description against this head. Every sentence of the description about this folder holds, and it leaves no change of the folder unstated. Accepted with no findings and no small corrections; two format notes carried from the previous review, one of them on untouched text. Nothing is left for a human to decide.

## N01 — The Checks moved into §5.6 keep references written for their old place

Under "Checks for §3.3." (line 1059), "the second assertion of the second bullet" can be read as a bullet of §5.6, and "§5.6, Checks" (lines 1062 and 1071) points at the section the Check now stands in. "Of §3.3's second bullet" and "the second Check of this section" would be unambiguous.

## N02 — Untouched text: both Checks of §1.5 have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

In the Checks of §1.5 (lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and composing with a trivial `V̄` also has `d̄ = 1`. A Check that separates the product formula from `d = d′`: `k = 𝔽_p(t, sᵖ)ʰ` (`t`-adic), `K = k((π))` with the composite valuation, `L = K(s)`. Then `e′ = 1`, `f′ = p`, `d′ = 1`, while `ē = f̄ = 1`, `d̄ = p`, and `d = p = 1·p`. The change does not touch §1.5; this is for a separate pull request.

## Previous findings

The previous review (of `0668b63`) had no findings and no small corrections; its two format notes are accounted for here.

- N01 — not repaired: lines 1059, 1062 and 1071 read as before ("the second assertion of the second bullet", "§5.6, Checks"); written again as N01.
- N02 — not repaired: lines 384–386 are untouched; written again as N02.

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result | Change |
|---|---|---|---|---|---|
| §5.6 Check, cited by "Checks for §5.2" and "Checks for §3.3": `K` the perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `cₙ = Σ_{i=1..n} t^{−1/pⁱ}` | `v(ϑ − cₙ) = −1/p^{n+1}`, `dist(ϑ, K) = 0⁻` | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = 1/t − cₙᵖ + cₙ = t^{−1/pⁿ}` (telescoping), so `v(ϑ − cₙ) = −1/p^{n+1} < 0`, increasing to `0` | holds | none |
| "Checks for §3.3": `z = ϑ + t^{1/ℓ}`, `ℓ ≠ p` prime | `p = 2`, `ℓ = 3` | `y ∼_K z`, `K(z)/K` of degree `pℓ`, not immediate | `v(y − z) = 1/3 > ` every `v(ϑ − c)`; `2·3 = 6` distinct conjugates `ϑ + i + ζʲt^{1/3}`; value `1/3 ∉ ℤ[1/2]` | holds | none |
| §2.3 first bullet, whose *Needs:* the description says uses §2.1 and not §2.2 | trivial valuation on `K`, finite `L/K` | defectless, route `e = 1`, `f = [L : K]` | the only prolongation is trivial: `g = 1`, `e = 1`, `f = [L : K]`, `d = 1`; uses the definition of §2.1 and §1.1 only | holds | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `0668b63`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 (Checks for §3.3) | AxKochenErshov §3.5 | yes, on main | yes: its second Check has the root of `Xᵖ − X − 1/t` over the perfect hull of `k(t)` generating an immediate extension of degree `p` with a unique prolongation | unchanged since `0668b63` |
| §2.3 | AxKochenErshov Conventions and §2.3 | yes, on main | yes: finitely ramified fields; maximal fields | unchanged |

- The folder at this head is byte-identical to the folder at `0668b63`; against the merge base `eb02585` it changes `README.md` only (32 insertions, 24 deletions), no heading, no layer and no Lean declaration removed, retitled or added. No part of the seeded sample falls in a changed passage, and the README flags no locator as unverified; no source locator was opened this round.
- Title and description against this head, sentence by sentence for this folder: the Checks of §§3.3 and 5.2 stand in §5.6 under "Checks for §3.3" and "Checks for §5.2" with their text unchanged (the removed and added lines agree word for word); §5.6's *Needs:* gains "AxKochenErshov §3.5 (for the Checks)", which §3.3's loses; the Check of §5.3 on K10a Theorem 1.11 is gone and its content is the route of §5.4's first bullet; the *Needs:* of §§3.3, 5.2, 5.3 and Layer 3's Dependencies lose their Check-only entries; §2.3 needs §2.1 where it needed §§2.1–2.2, and §2.2's *Needs:* names §2.3 for its Checks only. The description says the pull request revises roadmaps on main; it removes no section and no declaration here and adds no supplier, so nothing is left unstated.
- Cross-roadmap citations resolved on main: 2 (table above). One roadmap on main cites a section the change touches: LocalUniformization cites §2.3 for "trivially valued, hence defectless", which §2.3 still states.
- Record: `Suggested.lean` is unchanged against main, so no declaration and no library claim changes.
- Automatic checks: all pass for this folder. Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the nine roadmap folders the pull request names, nothing changes.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, no other message.
- Overlaps: one other open pull request changes this roadmap (metadata) and merges cleanly; no id cited here is dropped elsewhere, and this change drops none. Main has not changed the folder since the merge base.

Overlap check: read AxKochenErshov and LocalFieldsRamificationPartII (on main) at the sections the changed text cites, and the scope of PadicallyClosedFields as cited in §2.3; nothing shared is touched by the change. Owners as before: AxKochenErshov for maximal and algebraically maximal fields and the perfect-hull example, LocalFieldsRamificationPartII for henselization, composite valuations and the tower laws, PadicallyClosedFields §0.3 for the degree formula of `p`-valued fields.

Source independence: changed passages only; the folder has no changed passage since `0668b63`, so 0 passages were compared this round (the previous review compared the route of §5.4's first bullet with K10a, proof of Theorem 1.11, nothing shared). Largest share K10a (as counted earlier, 74 of 300 source mentions; not recounted). No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 2 and 8 (defectless fields, generalized stability, inertial generation) and Layer 9 (henselian rationality) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009); Layers 5 and 7 are the classification of prime-degree defect extensions used for deeply ramified fields (Kuhlmann–Rzepka 2023). Rests on the README's summary and KR23 §1.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified, no text held; none is cited in a changed passage.
- The description's repository-wide counts (142 cycle groups on main, 131 with the change, eleven groups in the title) were not recomputed.
- The description's sentences on the eight other roadmap folders were not checked here; each folder has its own review.

Automatic checks set aside as false positives: the citation resolver's one lead, the name of §2.4's theorem that a henselian defectless field is algebraically maximal, which this roadmap's own `Suggested.lean` declares (the resolver searched only the pinned libraries); and, in a rerun of the checks on this folder alone, the report of the pull request's eight other roadmap folders as changes outside the folder, which are the pull request's own and reviewed separately.

## Source issues

- none

## For the human reviewers

- none
