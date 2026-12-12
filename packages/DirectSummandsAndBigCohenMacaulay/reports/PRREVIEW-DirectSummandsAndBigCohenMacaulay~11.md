# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at 54e27d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 74 README lines changed since `9699a59`, together with the pull request's title and description. The change closes the three supplier gaps the roadmap inherited from `main`: the common Cohen extension is now derived in §6.1 from DeformationAndDerivedPatchingAlgebra §1.10, and two statements are new sections here (§6.5, André's flatness theorem over ramified regular bases with several ramification elements; §7.9, domination of proper modifications of quasi-compact quasi-separated schemes by admissible blow-ups); §§0.3–0.4 now name the Tau Ceti declarations that realise them. The derivation in §6.1, the proof route of §7.9 and every new citation were checked and hold; there is no finding. Three small corrections and one format note remain, none blocking, and nothing is left for a human to decide.

## C01 — §6.5 lets y₁, …, y_d be any generators of the maximal ideal, where the tower needs a regular system of parameters

The statement of §6.5 (line 1072) begins "let y₁, …, y_d generate its maximal ideal" and then adjoins compatible p-power roots of the y_i. Nothing says that d is the dimension of B′. With a redundant generator (y = (T, T) in ℤ_p⟦T⟧) the text adjoins two root systems of the same element, the stages before the h_s are no longer regular, and the statement is then not the one André's Remarques 2.6.1(4) asserts, which replaces W(k)⟦T₁, …, T_n⟧ with its coordinates by a ramified complete regular local ring. An implementer cannot tell which tower is meant.

The smallest repair is "let y₁, …, y_d be a regular system of parameters of B′".

## C02 — The description does not name #4629, whose head conflicts with this one in this README

The description's notes list the open pull requests that conflict in K3SurfacesAndSymplecticBoundedness and in BelyiMaps, and its generated merge-order block lists #4628 and #5417 for this folder. A trial merge of this head with the live heads shows that #4628 (`f5fdcf5`) and #4629 (`1a9bcd5`), which contains #4628 and carries the same text of this README, each conflict here in two places: the *Needs:* lines of §6.1 and §6.2, where they rewrite the PerfectoidSpacesPartII citations to that roadmap's present section numbers and this pull request replaces the "(common Cohen extension)" items and adds §6.1 and §6.5. #4629 is named nowhere for this folder.

A sentence in the notes would do: "#4628 and #4629, which carry one text of the DirectSummandsAndBigCohenMacaulay README, each conflict with this pull request in the *Needs:* lines of §6.1 and §6.2; whichever merges second keeps both edits."

## C03 — Two Dependencies lists and one supplier contract do not follow the new *Needs:* lines

§7.9 needs SchemeAndStackFoundations §4.11 (strict transforms), but the Layer 7 Dependencies (line 1305) list "SchemeAndStackFoundations §§0.11, 2.6, 2.7, 2.18, 2.19, 4.12": §4.12 is no longer cited by any *Needs:* line of the roadmap, since §7.4 now uses §7.9, and §4.11 is absent, also from the "From TauCetiRoadmap.SchemeAndStackFoundations" contract (line 1427). §6.5 needs PerfectoidSpaces §P0 (the left adjoint `B ↦ B_!!`), which the Layer 6 Dependencies (line 1088) do not list. A reader who plans the build from the Dependencies lines misses two inputs.

The repair is to put §4.11 for §4.12 in the Layer 7 list, to add a clause on §4.11's strict transforms to the SchemeAndStackFoundations contract, and to add PerfectoidSpaces §P0 to the Layer 6 list.

## N01 — The README still cites sources by line numbers of a text extraction

For example "ANDRE18B line 641" in §0.4 and "STACKS line 4296 in the flattening text" in the changed sentence of §7.4 (line 1186). A reader holding the paper cannot resolve them; a printed locator stands beside each, so they could be dropped. The new §§6.5 and 7.9 cite by number and page only.

## Previous findings

The previous review raised no finding (R-numbered); its small corrections and format note are accounted for.

- C01 (three inherited gaps) — repaired: no `gap:` token or "must provide" contract remains; §6.1 derives the common Cohen extension, §6.5 and §7.9 state the other two with their owners' place named.
- C02 (Tau Ceti predicates not named) — repaired: "*In Tau Ceti:* `TauCeti.IsSystemOfParameters`, `Module.IsBigCohenMacaulay`, …" (line 157) and "*In Tau Ceti:* `Module.IsBalancedBigCohenMacaulay`, …" (line 188); all fifteen names exist at the pin.
- N01 (extraction line numbers) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.1 common Cohen extension: Λ″ = p-completion of Λ′ ⊗_Λ W(k^{1/p^∞}) is a strict Cohen ring | k′ ⊗_k k^perf for k=𝔽₂(t): k′=k (separable), k′=𝔽₂(t^{1/2}) (control) | k′=k: k^perf, a field. Control: t^{1/2}⊗1 − 1⊗t^{1/2} ≠ 0 squares to 0, not reduced, so Λ″/p not a field | true; separability is what makes it a field | none |
| §6.1 Λ″ → W(k′^perf) injective and faithfully flat | kernel (pⁿ) of a DVR; target a domain | pⁿ ↦ pⁿ ≠ 0, kernel 0; target torsion-free over the DVR Λ″, hence flat; local, hence faithfully flat | true | none |
| §6.1 lift exists (DeformationAndDerivedPatchingAlgebra §1.10) | hypotheses of §1.10's compatible coefficient lifting | source a strict Cohen ring (Λ″: complete DVR, maximal ideal (p)); target complete local (W(k′^perf)); residue map given | covered | none |
| §6.5 ramified, several-element flatness | r = 0; h a unit; β(T_i), β(g) in §6.2 | r=0: ideal (ζ_{p^j}−1), the valuation setup. Unit h: same ideal. β∘(A→B) injective, so β(T_i), β(g) ≠ 0 as §6.5 requires | consistent with supplier §5.12's unit-g Check; d not tied to dim B′ | C01 |
| §6.5 ideal against the supplier's ramified ideal | g = h₁⋯h_r | supplier: generated by (ζ_j−1)g^{1/p^l}; §6.5: (ζ_{p^j}−1)h₁^{1/p^l}⋯h_r^{1/p^l}, equal for product roots | same ideal | none |
| §7.9 domination (Stacks 081T) | S=Spec k⟦x⟧, U=Spec k((x)), X=U (Check); X=S | admissible ideals (xⁿ), n ≥ 0, invertible, blow-up = S; S → S misses no point, U misses the closed point: no factorization. X=S: identity blow-up | Check true; properness needed | none |
| §7.9 route: open immersion and equality X′ = S′ | hypotheses of Stacks 081M and of supplier §0.6 (i) | 081M: separated, locally finite type, flat, iso over retrocompact scheme-theoretically dense U. §0.6 (i): finite type, quasi-separated, flat and lfp over U; proper ⇒ both | covered; closed + dense open ⇒ X′ = S′ | none |
| §§0.3–0.4 *In Tau Ceti:* lines | 15 names at the pin; definitions against the README's | `IsBigCohenMacaulay`: ∃ system of parameters regular on M. `IsBalancedBigCohenMacaulay`: M ≠ mM and every system weakly regular. README: the same | names exist, same objects | none |

The rows of the previous review, of `9699a59`, and of the reviews before it, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | DeformationAndDerivedPatchingAlgebra §1.10 | yes, `### 1.10` on main | yes: strict Cohen rings (complete DVR with maximal ideal (p)), compatible coefficient lifting into a prescribed complete local target | reworded item |
| §6.1 | PerfectoidSpacesPartII §RA.5 (pure map) | yes, Layer 5 §5.1 by that README's former-numbering table | yes | unchanged |
| §6.2 | PerfectoidSpacesPartII §RA.3, §RA.5; DeformationAndDerivedPatchingAlgebra §§1.9–1.15 | yes (table of former numbering; §§1.9–1.15) | yes | unchanged; §6.1 and §6.5 added as internal items |
| §6.5 | PerfectoidSpacesPartII §RA.5 (normalized kummer tower) | yes, §5.4 | yes: the tower over W(k)⟦T⟧ with one g, which §6.5 extends | new |
| §6.5 | PerfectoidSpacesPartII §RA.5 (kummer almost faithful flatness) | yes, §5.8 | yes: André's theorem whose proof the route reruns | new |
| §6.5 | PerfectoidSpacesPartII §RA.5 (flat integral model) | yes, §5.11 | yes: S = (Â°_∞∞)_!! faithfully flat | new |
| §6.5 | PerfectoidSpaces §P0 (almost algebra lower shriek shriek) | yes, P0 unit *almost-algebra-lower-shriek-shriek* | yes: the left adjoint B ↦ B_!! | new |
| §7.9 | AdicCoefficientsAndComparisonsPartII §0.6 | yes, `### 0.6` on main | yes: (i), finite type quasi-separated, flat and lfp over U, qcqs base | new |
| §7.9 | SchemeAndStackFoundations §4.11 | yes, `### 4.11` on main | yes: strict transforms | new |
| Layer 7 Dependencies, supplier contract | AdicCoefficientsAndComparisonsPartII §0.6 | yes | yes (Stacks 081R, as the contract says) | new |

- Source locators checked at the text, 9: ANDRE18B Remarques 2.6.1(4), printed pp. 82–83 (ANDRE18B line 575; running head "83" at line 583); ANDRE18B §4.4, p. 88 (lines 789–821); ANDRE18B Lemme A.2.2, p. 90 (line 890); STACKS Lemma 31.4, tag 081T (line 4296); Remark 30.1, tag 080Y (line 3997); Lemma 11.5, tag 081M (line 1499); Lemma 31.3, tag 081S (line 4286); Lemma 31.1, tag 081R (line 4250). Each supports the statement it is cited for; 2.6.1(4) asserts the ramified, several-element extension as a remark without proof, and §4.4 uses it modulo p². Seeded targets inside the change: §6.1 and §7.9, both checked; the other thirteen lie in untouched text.
- Library declarations opened at the pin, 15: the eight of §0.3 and seven of §0.4, in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`, `TauCeti/RingTheory/CohenMacaulay/Big.lean` and `TauCeti/RingTheory/Regular/Monomial.lean`.
- Cross-roadmap citations resolved, 10 (the table above), all on `main`; the supplier folders cited are unchanged by this pull request.
- Automatic checks: all passed. Elaboration: `lake env lean` on `TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else; the file is unchanged.
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicCoefficientsAndComparisonsPartII, the one new supplier, is on `main`.
- Record and text: against the merge base the folder changes README.md only (59 insertions, 29 deletions); three headings added (§6.5, §7.9, the new supplier contract), none removed or retitled; no layer added, removed or reordered; nothing changed outside the pull request's ten folders. The description's paragraph on this folder (three declarations stated by their consumer, §§0.3–0.4 naming the Tau Ceti declarations, "Ten README files", "Every cited roadmap is on `main`") agrees with the head; C02 is what it leaves out.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra; nothing shared. PerfectoidSpacesPartII Layer 5 owns the flatness theorem over W(k)⟦T⟧ with one g and §6.5 states only the ramified several-element extension; SchemeAndStackFoundations §4.12 owns domination for Noetherian integral schemes and §7.9 only the quasi-compact quasi-separated case; no other roadmap, on main or open, states either.
- Source independence: changed passages only; 6 passages (§6.1 construction, §6.5 statement and route, §7.9 statement and route, the new supplier contract) compared with 2 sources (ANDRE18B, STACKS), none shared beyond what the mathematics forces in the statement of §7.9; largest share ANDRE18B; no layer added, removed or reordered, so contents were not compared again.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and R⁺ results used by Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek (2020); rests on the README's sources ANDRE18B, BHATT18, HEITMANNMA18, BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are recorded as uncertified and cited by locator only; no changed passage cites them.
- Ownership against open pull requests was searched by the three objects (Stacks 081T, André's Remarques 2.6.1(4), the common Cohen extension); the only other hits are the copies of this README and of SchemeAndStackFoundations that the tree-wide pull requests carry.

## Source issues

- none

## For the human reviewers

- none
