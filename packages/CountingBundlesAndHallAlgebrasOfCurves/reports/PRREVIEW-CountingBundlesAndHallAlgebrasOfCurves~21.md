# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 42 changed lines since `e022175`. The change closes two of the four supplier contracts the roadmap carried: the coherent Ext–Serre duality is now derived in the supplier contracts from SchemeAndStackFoundations §§2.19 and 2.21, and the compact cohomology of affine bundles from EtaleDualityAndPerverseSheaves §0.4 with EtaleCohomologyFoundations §§G.2, 0.11, F.2.4 and F.2.7; both derivations are correct and every cited section states what is used. The title and description agree with this head. No finding; two small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Two supplier contracts stay declared, as on `main`

The supplier contracts still carry `gap:reductive-character-git` (AlgebraicModuliForArithmeticGeometry, README line 1516) and `gap:macdonald-admissibility` (QSeriesPartitionsAndMockModularForms, line 1558). Both are on `main`, and the description says they stay. Each is repaired as the two closed here were: state it in the supplier as a new section at the end of its layer and cite that section, or state it in this roadmap if it is special to it.

## C02 — EtaleCohomologyFoundations §0.11 has `RΓ_c(𝔸¹, Λ) = Λ(−1)[−2]` as a Check, not as a stated result

The affine-bundle paragraph of the supplier contracts (line 1576) and the last sentence of the EtaleCohomologyFoundations contract (line 1582) cite §0.11 for this value. That section states the smooth trace and curve duality; the value of the affine line appears only among its Checks. It does follow from what the section states: curve duality for `K = Λ` on `𝔸¹` over an algebraically closed field gives `RΓ(𝔸¹, Λ(1)[2]) ≅ RHom(RΓ_c(𝔸¹, Λ), Λ)`, and `RΓ(𝔸¹, Λ) = Λ` (connectedness, Kummer theory with trivial Picard group and divisible units, Artin vanishing above degree one). A reader who looks for a theorem of that name finds none; writing "the curve duality of §0.11, which gives `RΓ_c(𝔸¹, Λ) = Λ(−1)[−2]`" would make the citation exact.

## N01 — Untouched text: README lines cite sources by line numbers of a private text extraction

97 locators of the form "S16 line 2408" remain (one in the changed first paragraph of §7.2). The section, equation and printed page stand beside each one, so the "line N" parts can be dropped.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 needs

As in the previous review: the *Needs:* line of §0.2 names `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, the Dependencies list that closes Layer 0 names only `FixedRank` and `FixedRank.pullback`.

## N03 — "The general coherent Ext–Hom contract" (line 1507) now follows a derivation, not a contract

The sentence after the new SchemeAndStackFoundations paragraph still speaks of a contract; "The coherent Ext–Hom duality above" would match what precedes it.

## Previous findings

The review of `e022175` had no finding (no R-numbered point). Its small correction and format notes:

- C01 of that review — partly repaired (inherited from `main`, not blocking): `gap:coherent-ext-serre-duality` and `gap:affine-bundle-compact-shift` are replaced by derivations from cited sections; two contracts remain, restated as C01 above. The repair introduced one inexact attribution (C02) and one stale word (N03).
- N01 of that review — not repaired (untouched text): restated as N01 above.
- N02 of that review — not repaired: restated as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Supplier contract: `Ext¹(U,V)* ≃ Hom(V, U⊗Ω)` for coherent U, V on a smooth projective curve (used in §7.2 as `Ext¹(V,W)* ≃ Hom(W, V⊗Ω)`) | P¹, U=V=O; genus 1, U=V=O; U=k_x, V=O; U=O, V=k_x (direction test) | 0 and h⁰(O(−2))=0; 1 and h⁰(O)=1; 1 and dim Hom(O,k_x⊗Ω)=1; h¹(k_x)=0 and Hom(k_x,Ω)=0, while the reversed Hom(U,V⊗Ω)=Hom(O,k_x) has dimension 1 | holds; the reversed convention is excluded; none |
| Its derivation: degree −1 of `RHom_X(L, Ω[1]) ≅ RHom_k(RΓ(X,L), k)`, `L = RHom(U,V)` | degree bookkeeping; perfectness of U | left `Hom_{D(X)}(L, Ω)`; right `(H¹RΓ(L))* = Ext¹(U,V)*`; U perfect (regular of dimension one), `RHom(U^∨⊗ᴸV, Ω) = RHom(V, U⊗Ω)`, Ω locally free | correct; the non-smooth control of the next paragraph (nodal cubic, 2 against 1) is consistent: U there is not perfect |
| Supplier contract: `Rπ_!Λ ≅ Λ(−a)[−2a]` for a Zariski locally trivial `𝔸^a`-bundle, `H^i_c(E) ≅ H^(i−2a)_c(Y)(−a)` | Y a point, a=1 and a general; a=0; E = Y×𝔸^a over 𝔽_q | `H²_c(𝔸¹)=Λ(−1)`, `H^(2a)_c(𝔸^a)=Λ(−a)`, Frobenius trace q^a = #𝔸^a(𝔽_q); a=0: identity; product: #E = q^a·#Y | holds; twist −a and shift 2a as the removed contract asked; none |
| Its derivation: the derived trace of §0.4 is an isomorphism on geometric fibres | fibre `𝔸^a` over an algebraically closed field | Künneth: `RΓ_c(𝔸^a) = (Λ(−1)[−2])^⊗a`, `Tr_(f×g) = Tr_f ⊗ Tr_g`; one-dimensional case: complex concentrated in degree 2, so derived trace = sheaf trace of (Var 4)(II) | correct; C02 on where the degree-2 concentration is stated |
| §7.2 statement (first sentence changed), S16 §6.2, equation (6.1), p.337 | source opened at the locator | S16 states the duality for every pair of coherent sheaves and condition (6.1) with the maps a, b on the page printed 337 (S16 line 2421–2430) | locator and statement agree; none |
| §9.1 (seeded target; only its *Needs:* line changed), S16 §§6.10–6.11, equations (6.11)–(6.13) | source opened | §6.10 at S16 line 2969, §6.11 at line 3045, (6.11)–(6.13) at lines 3074–3086; rank one, g=1: D=1, `H_c^n(Pic×𝔸¹) = H^(n−2)(Pic)(−1)` | agree; none |
| Description: "README files (51) and seven Lean files"; title "111" | recount of the diff against `main` | 58 files: 51 `README.md`, 7 `Suggested.lean`; 95 citations + 16 consumer statements = 111 | agree; none |

The rows for untouched statements stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.9, 1.10, 2.7, 3.1, 3.2, 7.1, 7.2, 8.2 and the contract paragraph | SchemeAndStackFoundations §2.19 | yes, on `main` | yes | `globalDuality` (`RHom_X(L, a_f K) ≅ RHom_Y(Rf_*L, K)`), `upperShriek_proper`, `upperShriek_smooth` (`f^!K ≅ f^*K ⊗ Ω^d[d]`), `upperShriek_flat_baseChange` |
| same sections | SchemeAndStackFoundations §2.20 | yes | yes | Serre duality on Cohen–Macaulay proper schemes and the curve comparison; cited as before |
| same sections | SchemeAndStackFoundations §2.21 | yes | yes | `trace` for proper f with `trace_baseChange`; `coherent_duality` (2), (9) |
| same sections | SchemeAndStackFoundations §§3.3, 3.6–3.7; §§1.18–1.21, 2.18 (§7.1) | yes | yes | unchanged citations, as in the previous review |
| §§1.9, 1.10, 3.1, 3.2, 7.1 | GlobalShtukasAndFunctionFieldLanglands §§0.1, 0.5–0.6, 0.13 | yes | yes | unchanged citation |
| §1.10 | FunctionFieldArithmetic §§0.2, 5.1–5.4 | yes | yes | unchanged citation |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.20; AutomorphicSpectralTheory §§6.22c, 6.24 | yes | yes | unchanged citations |
| §8.2 | AutomorphicSpectralTheory §§6.22c, 6.24; HabiroNahmSeries §§5.1, 5.8; QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | unchanged citations |
| §9.1 and the contract paragraph | EtaleDualityAndPerverseSheaves §0.4 | yes, on `main` | yes | trace for compactifiable `(∗)_d` morphisms, derived form, (Var 2) base change, (Var 4)(II) affine line, Künneth compatibility |
| §9.1 and the contract paragraph | EtaleCohomologyFoundations §G.2 | yes | yes | Nagata compactification of separated finite-type morphisms over a qcqs base |
| §9.1 and the contract paragraph | EtaleCohomologyFoundations §0.11 | yes | yes, see C02 | smooth trace and curve duality; the affine-line value is a Check of the section |
| §9.1 and the contract paragraph | EtaleCohomologyFoundations §F.2.7 | yes | yes | compact Künneth over a separably closed field |
| contract paragraph | EtaleCohomologyFoundations §§F.2.4, 0.7, F.4.5 | yes | yes | arbitrary base change of `Rf_!` on qcqs squares; localization triangles; rational realization |
| §9.1 | DeligneWeightsAndPurity §§0.10, 0.12, 0.16–0.18, 1.7, 7.15, 8.8–8.11; EtaleDualityAndPerverseSheaves §§0.6–0.7; EtaleCohomologyFoundations §§0.7–0.8, F.2.4–F.2.5, F.3, F.4.5–F.4.6; InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T3–IG.0.T4 | yes | yes | unchanged citations |

- Changed passages: 42 lines since `e022175`, all in `README.md`: nine *Needs:* lines, five Dependencies entries, the first sentence of §7.2, two Scope and ownership items, three supplier-contract paragraphs. `Suggested.lean` is unchanged.
- Source locators checked in the text: 2 (S16 §6.2 equation (6.1) p.337 for §7.2; S16 §§6.10–6.11 for the seeded target §9.1). The other 14 seeded targets lie in no changed passage.
- Supplier sections opened at this head: 11 (SchemeAndStackFoundations §§2.19, 2.20, 2.21; EtaleDualityAndPerverseSheaves §0.4; EtaleCohomologyFoundations §§G.2, 0.7, 0.11, F.2.4, F.2.7, F.4.5 and its Check on `H⁰_c(𝔸¹)`). None of these three folders is changed by the pull request.
- Title and description: read at this head. The paragraph on this roadmap names both closed contracts with the sections they are derived from, the *Needs:* lines, dependencies and Scope and ownership that cite them, and the two contracts that stay; each agrees with the head. No heading or layer is removed; the one removed Lean declaration (`bundleDegree`) is the one the description named at the previous head.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 83, 93); the file is unchanged since `e022175`, so the elaborated types stand as compared there.
- Changes outside the folder: all 58 files the pull request changes against `main` are a `README.md` or `Suggested.lean` of one of its own 51 roadmap folders. Record: no layer or item removed or retitled against the merge base.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews; the list of roadmaps closest in results is empty; nothing shared. One other open pull request changes this folder (a marking of core roadmaps) and merges cleanly with this one. Two-adder note: the ids that this pull request and other open pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages compared with 1 source (the changed sentence of §7.2 and the two new contract paragraphs with S16 §6.2), none shared: the derivations are the roadmap's own and S16 only asserts the duality; largest share S16, as in the previous review; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.
- The description's counts for the other folders ("85 new units in 26 supplier roadmaps", "27 consumer roadmaps", "84 … and 11") were not recounted; the part of the description after its paragraph opening "In CountingBundlesAndHallAlgebrasOfCurves, the pinned Tau Ceti defines the degree" was not available to this review.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
