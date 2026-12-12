# Review of ChromaticHomotopyTheory (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `a493cbc`: the new §5.0 (quasicoherent spectral modules and the 0-affineness of M̄_ell, M_ell and M_ell[1/N]), which replaces the last two supplier gaps of this roadmap, and the re-spelt section citations that came with the merge of `main`. Every statement, API bullet and Check of §5.0 was read against Mathew–Meier at its locator and recomputed, and every supplier section it cites exists and states what is used; no finding. Two small corrections (the module docstring of `Suggested.lean` does not name §5.0's theorem; the title's count of closed gaps) and four format notes, none blocking. One licence fact, carried from the previous review, is left to the human reviewers.

## C01 — The module docstring of `Suggested.lean` does not name the affineness theorem of §5.0

The docstring lists, section by section from §3.1 to §5.1, the theorems the roadmap owns that cannot be stated at the pins, and Scope and ownership now names §5.0 among what the roadmap owns. A reader of the Lean file alone therefore cannot tell that QCoh(M̄_ell,Otop)≃Mod(Tmf) and QCoh(M_ell,Otop)≃Mod(TMF) are targets, or why they are absent. One more item would do: "0-affineness of the elliptic spectral stacks (§5.0): missing Deligne–Mumford stacks with sheaves of E∞ rings, their limit categories of modules and the spectra Tmf and TMF". If §5.0 is meant as infrastructure for §5.1 and not as a headline, no change is needed.

## C02 — The title counts 15 closed gaps; this head closes 17

Counting distinct gap tokens per README at the merge base and at this head gives 4→0 (ChromaticHomotopyTheory), 21→15 (GeneralAlgebraicKTheoryPartII), 1→0 (HermitianKTheoryOfPoincareCategories), 2→0 (IndexTheory) and 8→4 (InverseGaloisAndArithmeticFundamentalGroupsPartII): 17 in all. The description is consistent with this (15 become citations, and two more are replaced by §5.0), so only the title is behind: "Close 17 declared supplier gaps, …".

## N01 — Untouched text: source locators given as line numbers of a text extraction

For example "csy line 1597" in §4.2 and "mm line 1757, line 1764 and line 1801" in §5.1, with the scheme described in the References preamble. A reader holding the arXiv or published text cannot resolve them; the theorem and page locators beside each already identify the passage. The new §5.0 cites by definition, theorem and printed page only, which is the form to keep.

## N02 — ModularCurves is cited under two labellings

§5.1's *Needs:* cites ModularCurves §4.3, §3.5 and §5.2 and the Layer 1 Dependencies cite §§7.1, 7.3, while the Layer 5 Dependencies (line 424), Scope (line 439) and the supplier contract (line 514) cite the same sections as §§3D, 4C, 5B and 7E–7F. Both resolve (ModularCurves keeps a table of the older labels: 3D is 4.3, 4C is 3.5, 5B is 5.2, 7E is 7.1 and 7.3), but one spelling throughout would spare the reader the table.

## N03 — Two phrases of §5.0's proof route

"After inverting an integer that bounds the cohomological dimension of the stack": in Mathew–Meier (Lemma 4.15, p.29) the integer is a multiple of the orders of the stabilizers, and inverting it makes the cohomological dimension finite; for M̄_ell the integer 6 serves. "A height-n Morava E-theory E_n": n is any bound on the heights occurring, so n=2 for the elliptic stacks; saying so fixes the chart.

## N04 — Scope could say that GeneralAlgebraicKTheoryPartII still asks EllipticCohomology for the affineness statement

The Scope bullet on EllipticCohomology records this for the level-three Galois extension ("which GeneralAlgebraicKTheoryPartII requests from EllipticCohomology E6 … is the case N=3 of §5.1 above"). The same holds for affineness after this change: GeneralAlgebraicKTheoryPartII's supplier contracts keep the request for QCoh(X,Otop)≃Mod(Γ(X,Otop)), and it cannot cite §5.0 because it is a supplier of this roadmap. The description says so; one clause in Scope would say it in the roadmap.

## Previous findings

- none — the previous report (at `a493cbc`) raised no finding (no R01).
- Its C01 (two gaps inherited from `main`, on EllipticCohomology and EnhancedDerivedSheaves) — repaired: §5.1's *Needs:* now ends "§5.0 (quasicoherent spectral modules, affine étale pushforward and the 0-affineness of M_ell[1/N])"; the README holds no gap token and no "must provide" paragraph.
- Its N01 (line-number locators) — not repaired; untouched text, carried above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.0 definition of QCoh(X,O) and Γ | X=Spec R; X=Spec ℤ, O(Spec ℤ)=S | identity chart is initial in the limit diagram: QCoh=Mod(O(Spec R)), Γ=evaluation; unit endomorphisms S, π₃=ℤ/24, against 0 for D(ℤ) | agrees with mm Definitions 2.6, 2.9 (pp.6–8); Check 1 true and excludes D(π₀O) | none |
| §5.0: 0-affineness of M̄_ell, M_ell, M_ell[1/N] | N=1; N=6; hypotheses of mm Theorem 4.1 | M_ell[1/1]=M_ell, TMF; M_ell→M_FG affine, M̄_ell→M_FG quasi-affine, both noetherian separated, flat; open substack by Proposition 3.28 | supported by mm Theorem 7.2 (pp.36–37) with Theorem 4.1 and Proposition 3.28 (p.25) | none |
| §5.0 API: pushforward along affine étale f | j:M_ell[1/N]→M_ell on a chart Spec R; N invertible in R | (j_*O)(Spec R)=O(Spec R[1/N])=O(Spec R)⊗S[1/N]; equals O(Spec R) when N∈R^× | Γ(j_*O)=TMF⊗S[1/N]=TMF[1/N], using the next row | none |
| §5.0 API: Γ(X,O⊗T)≃Γ(X,O)⊗T when 0-affine | T=S/p; T=S[1/N]; non-affine control (ℤ/2-fixed points on ⋁HF₂[n], mm Example 3.2) | finite T: exactness alone; S[1/N]: filtered colimit, needs colimit preservation; control: fixed points uncountable against a countable wedge | hypothesis "0-affine" is needed and stated (mm Corollary 3.7, p.17) | none |
| §5.0 Check 2: π_*TMF[1/6] | weights of c₄, c₆, Δ; degree-zero part | Δ=(c₄³−c₆²)/1728 has weight 12; degrees 8, 12, 24=2·weight; weight 0: c₄³/Δ=j, c₆²/Δ=j−1728, so ℤ[1/6][j] | true; pins weight k ↔ degree 2k, as π_(2k)Otop=ω^k | none |
| §5.1 *Needs:* use of §5.0 | N=2 (source a stack), N=3 (source affine) | M_ell(N)→M_ell[1/N] finite étale, so affine for every N; |GL₂(𝔽₂)|=6, |GL₂(𝔽₃)|=48; §5.0's pushforward bullet covers stack sources | §5.0 states what §5.1's route uses (mm Proposition 3.29, Theorem 7.6, pp.25, 38) | none |
| Re-spelt citations (Layers 0, 1, §§3.1, 4.1, 4.2, 5.1) | each new spelling against the supplier's headings | G2.7 "Represented theories", G5.1, G5.8; BordismFormalGroups 3.3 Adams summands, 6.2, 6.3, 6.5; ModularCurves 4.3, 3.5, 5.2, 7.1, 7.3 | same sections as before, under ids the suppliers' headings carry | none |

The rows for the untouched statements (§§3.1, 4.1–4.4, 5.1) stand as in the previous review, of `a493cbc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0 | EllipticCohomology E1 | yes, Layer 1 | yes: the stacks Mbar_ell, M_ell and their small étale site | |
| §5.0 | EllipticCohomology E2 | yes, Layer 2 | yes: Landweber condition for flat charts Spec R→Mbar_ell | |
| §5.0 | EllipticCohomology E3 | yes, Layer 3 | yes: O^top on the étale site, π_(2k)O^top≃ω^k, odd homotopy zero, global spectra | |
| §5.0 | EllipticCohomology E4.A | yes | yes: the fpqc stack M_FG and the map from Mbar_ell | |
| §5.0 | BordismFormalGroups F6.4 | yes, §6.4 | yes: E-nilpotent spectra, the sphere-prenilpotence criteria, Hopkins–Ravenel smashing, ⟨L_nS⟩=⟨E(n)⟩ | the passage to Morava E-theory is §5.0's own route |
| §5.0 | GeneralAlgebraicKTheoryPartII §1.3 | yes | yes: stable idempotent-complete C thickly generated by X is Perf(End X) | applied to compact objects; Ind from the next row |
| §5.0 | EnhancedDerivedSheaves E5:abstract.2 | yes | yes: Mod_A(C) symmetric monoidal with unit A, extension of scalars left adjoint to restriction | |
| §5.0 | EnhancedDerivedSheaves E5:presentability.1–2 | yes | yes: compact generation, Ind; limits in PrL computed in Cat∞, colimits detected by projections, stable if all terms are | |
| §5.0 | GeneralizedCohomology Layer 2 | yes | yes: commutative ring spectra and their module categories | |
| §5.0 | GeneralizedCohomology §G3.9 | yes, §3.9 | yes: S^(-1)S, E∧S^(-1)S, π_n(S^(-1)E)=S^(-1)π_nE | |
| §5.1 | ModularCurves §4.3, §3.5, §5.2 | yes | yes: naive comparison with N inverted; GL₂(𝔽₃)-torsor over ℤ[1/3]; ordered bases with the adjugate right action | former 3D, 4C, 5B |
| §5.1 | EllipticCohomology E1/E3/E6 | yes | yes, as in the previous review | unchanged |
| §3.1 | StableHomotopyKTheory §§7.21–7.23 | yes | yes: filtered spectra and their associated graded, exact couples and derived couples, the spectral sequence of a filtered spectrum | unchanged citation |
| §3.1 | StableHomotopyKTheory §7.24 | yes | yes: strong convergence to π_*E for an exhaustive filtration bounded below, no connectivity hypothesis on E | unchanged citation |
| §3.1 | AlgebraicTopology Stages 4–5 | yes: Layers 4 and 5, whose items the README maps to §§4.1–4.8 and §§5.1–5.7 | yes: §4.3 cellular comparison with local coefficients, §4.5 cofibrations, CW transport and cellular approximation, §5.5 Serre applications | unchanged citation |
| §3.1 | GeneralizedCohomology Layer 2 | yes | yes: the spectral model with smash products and colimits | spelling only |
| §3.1 | GeneralizedCohomology §G2.7 | yes, §2.7 | yes: represented theories and the comparison of HR-homology with singular homology | spelling only |
| §3.1 | DGFloer Layer 1 item 2 | yes, Layer 1 "Cubical transport" | yes: the homological Serre spectral sequence of a Serre fibration over a CW base with its local-coefficient E² term | used for the comparison at E=HR only |
| §4.1 | GeneralAlgebraicKTheoryPartII §4.24 | yes | yes: L_T(n)(X^tG)=0 for n≥1, G finite, X T(n)-local; raw Tate spectra not claimed to vanish | unchanged citation |
| §4.1 | GeneralAlgebraicKTheoryPartII §4.20 | yes | yes: the Bousfield classes of T(1) and K(1) agree at every prime | unchanged citation |
| §4.1 | GeneralizedCohomology G5.4 | yes, §5.4 | yes: KU and ku among the canonical ring spectra, with their maps | spelling only |
| §4.1 | BordismFormalGroups Layer 3 | yes | yes: p-typical theories and the Adams splitting of ku_(p) | spelling only |
| §4.1 | BordismFormalGroups §F6.5 | yes, §6.5 | yes: local group actions and completion comparisons, E(n)-locality of Landweber-exact theories | spelling only |
| §4.1 | RefinedTraceMethods §6.8 | yes | yes: L_K(1)=L_(KU/p) and L_K(1)X≃(L_KU X)^∧_p | the alternative to the BordismFormalGroups route |
| §4.1 | StableHomotopyKTheoryPartII §2.7 | yes | yes: B→(B^(⊗p))^(tC_p) is p-completion for B bounded below of finite type | unchanged citation |
| §4.1 | StableHomotopyKTheoryPartII §7.2 | yes | yes: π_*KU^(tC_p)=KU_*⊗ℚ_p(ζ_p) for the trivial action, uncompleted | unchanged citation |
| §4.2 | GeneralAlgebraicKTheoryPartII §4.4, §4.14, §4.22, §4.24 | yes, all four | yes: T(n)⊗R=0 iff K(n)⊗R=0 for ring spectra; fiberwise homology comparison; norms and Tate cofibers in Sp_E; telescopic Tate vanishing | unchanged citation |
| §4.2 | EllipticCohomology E2, E2.6 | yes, Layer 2 and its item 6 | yes: Morava E-theory of a formal group of every finite height over a perfect field | unchanged citation |
| §4.2 | BordismFormalGroups Layers 1, 3, 5 | yes | yes: p-series, regular residue cofibers, Weierstrass preparation for deformations | spelling only |
| §4.2 | BordismFormalGroups §F6.2–F6.3 | yes, §§6.2–6.3 | yes: nilpotence, type, periodicity and telescopes | spelling only |
| §4.2 | BordismFormalGroups §F6.5 | yes, §6.5 | yes: finite-group norms, coherent local systems, Kan extensions with pointwise formula | spelling only |
| §4.2 | EnhancedDerivedSheaves E3 | yes, Layer E3 (E3.4) | yes: coherent mates and Beck–Chevalley transformations, with composition of mates | unchanged citation |
| §4.2 | StableHomotopyKTheory §3.18 | yes | yes: X→holim of its Postnikov tower is a weak equivalence, with the Milnor sequence | unchanged citation |
| Layer 0 Dependencies | GeneralizedCohomology Layers 2–3, §G5.1, §G5.8 | yes | yes, as before | spelling only |
| Layer 1 Dependencies | BordismFormalGroups Layers 1–3 and 5; ModularCurves §§7.1, 7.3 | yes | yes, as before | former 7E |

- Source locators checked against the text: 12, all in mm (Definitions 2.6, 2.9, Example 2.10, §2.3, Definition 3.1, Corollary 3.7, Propositions 3.28–3.29, Theorems 4.1, 4.14, §5, Theorem 7.2); printed pages agree with those cited (mm line 289–400, 730–732, 813–821, 1169–1191, 1360–1415, 1729–1753). The seeded targets §5.0 and §5.1 fall in the change and were read; §§3.1, 4.1, 4.2 changed only in the spelling of citations.
- Cross-roadmap citations resolved at this head: 35 rows above; none missing.
- Library declarations opened: none (the change names none; `Suggested.lean` is unchanged and declares nothing).
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output, exit 0.
- Record of the roadmap: no heading removed, one added (§5.0); 6 layers before and after; no id reused.
- Changes outside the pull request's ten roadmap folders: none against the merge base (the other files listed as changed since `a493cbc` are `main`'s, brought in by the merge).
- The pull request's text: the paragraph on ChromaticHomotopyTheory (§5.0 replacing the two tokens, what §5.0 consumes, GeneralAlgebraicKTheoryPartII keeping its declaration) agrees with the head; the shared-folder paragraph states the order against #4186, #4628 and #5417; the title's count is C02.

Overlap check: read GeneralAlgebraicKTheoryPartII (this head), BordismFormalGroups and RefinedTraceMethods, and searched every roadmap on `main` and the open heads for a module category over a sheaf of E∞ rings and for the affineness of the elliptic stacks. Owners: quasicoherent spectral modules and elliptic 0-affineness, this roadmap's §5.0 (EllipticCohomology and EnhancedDerivedSheaves state neither; GeneralAlgebraicKTheoryPartII uses the affineness in its §4.30 route and keeps a request on EllipticCohomology, since citing §5.0 would close a cycle); stable Schwede–Shipley, GeneralAlgebraicKTheoryPartII §1.3; the other shared objects as in the previous review.

Source independence: changed passages only; 10 passages of §5.0 compared with 1 source (mm), none shared beyond forced terms (longest common run 9 words, "a coordinate to order four on the formal group"); largest share csy, 25 of 79 keyed locators; arrangement not compared again, since the diff adds a section and no layer.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems on higher semiadditivity (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) and the sharp bound of Land–Mathew–Meier–Tamme (lmmt 2020, Remark 2.12); Layer 5 the Mathew–Meier affineness and Galois theorems (mm 2013, Theorems 7.2, 7.6); Part II targets Burklund–Hahn–Levy–Schlank (bhls 2023). Rests on the README's summary and those sources as read.

## Not verifiable

- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, no text to read; no changed line cites them.
- The description's statements about the nine other folders (beyond the token counts of C02) are left to those folders' reviews.

## Source issues

- none

## For the human reviewers

- Licence: the References link hs, greenlees-sadofsky and hesselholt-ku to copies in the "otherpapers" folder of Douglas Ravenel's university page; Ravenel is not an author of these, and the manifest records all three as uncertified. Untouched by this change.
