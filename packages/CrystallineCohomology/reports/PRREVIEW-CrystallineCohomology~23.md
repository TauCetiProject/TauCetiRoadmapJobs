# Review of CrystallineCohomology (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `2c00ae5`. The new §CR.7.4 (Berthelot–Ogus isomorphisms as Gauss–Manin parallel transport over a formally smooth base), its proof sketch, its three Checks, the four added list lines and the pull request's title and description were read and recomputed against the units the section cites, against Kisin–Madapusi Pera–Shin, Proposition 1.3.7, and against AdicSpacesPartIII and ShimuraVarietiesPartII; the pull request's own text in this folder is the text the earlier reviews read, and the other lines changed since then are those of `main`. Every statement and every sentence beside it holds on the instances computed. Accepted; no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous findings

The previous review, of `90aa369`, had no finding, no small correction and no format note; there is nothing to account for. Since that head the folder's lines changed only where `main` changed them (the units CR.5:log-algebra.7–10 and their list entries); §CR.7.4, its Checks and the four added list lines are word for word as they were.

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| §CR.7.4 statement, n = 0 | R = W; K, K′ finite over K₀ | no connection; τ = canonical L⊗_K H_dR(X_K) ≅ L⊗_(K′)H_dR(X_(K′)); β_s = K⊗β_W, composite the same map | holds |
| §CR.7.4 statement, i = 0 | X connected | H⁰ = R, ∇ = d, horizontal section 1; β_s(1) = 1; τ(1) = 1 on both sides | holds |
| §CR.7.4: points s:R→O_K | W-algebra map, K finite over K₀ | R/ker s ⊂ O_K integral over W, so s is local and s(t_j) lies in the maximal ideal: a point of the open polydisc | holds |
| §CR.7.4: H^i[1/p] finite projective, fibre H^i_dR(X_s/K) | independent route: Fitting ideals of a module with connection | an ideal of R[1/p] stable under ∂/∂t_j lies in no maximal ideal (finite vanishing order, characteristic 0), so is 0 or (1); projective cohomology of a perfect complex commutes with base change | holds |
| Sketch: Frobenius isogeny over A_m = R/(t)^m | I = (p), σ = φ mod (t)^m, trivial F-crystal | A_m Noetherian, p-complete, p ∈ I; φ(t_j) = t_j^p preserves (t)^m and is x^p mod p; X⊗A_m/p a proper smooth scheme; V = id, exponent 0 | hypotheses of the cited unit met |
| Sketch: Taylor radius and Dwork's step | r₀ = p^(−1/(p−1)); φ: D(r^(1/p)) → D(r) | abs(1/K!) ≤ p^(deg K/(p−1)); after N pullbacks radius p^(−1/(p^N(p−1))) → 1 | holds |
| Sketch: PD ideal J = {v ≥ v(p)/(p−1)} | any ramification index; p = 2 | v(x^n/n!) ≥ n·v(p)/(p−1) − (n−1)·v(p)/(p−1) = v(p)/(p−1); p ∈ J so O_K/J is a k-algebra and X_s⊗O_K/J = X₀⊗_k O_K/J | holds |
| Sketch: perfectness by Stacks 09AW | ideals (p^e,(t)^m) against powers of (p,t) | I^(e+m−1) ⊂ (p^e,(t)^m) ⊂ I^min(e,m); lemma needs A I-adically complete, K₁ perfect, derived reductions: all three present | holds |
| Check 1, constant family | X = X₀′×_W Spf R, K ≠ K′ | ∇ = 1⊗d; horizontal classes constant; τ = identity of L⊗_W H_dR(X₀′/W) = composite of the two comparisons | holds |
| Check 2, Frobenius needed | M = R·e, ∇e = p·t^(p²−1)e⊗dt | f′ = −p·t^(p²−1)f gives f = exp(−t^(p²)/p); converges iff abs(t)^(p²) < p^(−p/(p−1)), radius p^(−1/(p(p−1))), 2^(−1/2) at p = 2, which is > p^(−1/(p−1)) and < 1; θ ≡ d/dt mod p, θ^p ≡ 0 | holds |
| Check 3, Hodge line not transported | universal deformation of an ordinary elliptic curve | Kodaira–Spencer an isomorphism ⇒ ∇ does not preserve the Hodge line; equality at every s′ would make it horizontal | holds |
| Sampled target *Relative Gauss–Manin connections* (cited by §CR.7.4) | Stacks tag 07JH | tag 07JH is Proposition 60.17.4, crystals ↔ modules with connection; the unit states the base-form boundary description §CR.7.4 uses | holds |
| KMPS locator | author PDF, Proposition 1.3.7 | statement on the page headed 17, proof ends on the page headed 18: the composite of the two comparisons is parallel transport (1.3.7.1) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §CR.7.4 | AdicSpacesPartIII Layer R2 (generic fibres) | yes, on main: §R2.3 | yes | its computation for `Spf ℤ_p[[T]]` gives the open unit disc; AdicSpacesPartIII §§R2.2–R2.4 are already in this roadmap's supplier contracts on main |
| §CR.7.4 | §CR.7.3; §CR.1.3; Layers CR.2, CR.3, CR.3:Frobenius-isogeny; §§CR.6.2–CR.6.3 (this roadmap) | yes, all twelve titled units in the layers named | yes | *Proper smooth crystalline perfectness and reductions* (1) and *Derived crystalline base change* (2) carry the hypotheses the sketch applies them under; ρ_π runs from Hyodo–Kato to de Rham, so β_s is its inverse as stated |

- Source locators checked against the text: 3 (KMPS Proposition 1.3.7 and its proof, printed pp. 17–18, HT lines 759, 774–807; Stacks, More on Algebra, Lemma 09AW = Lemma 15.99.4; Stacks tag 07JH = Proposition 60.17.4). The KMPS locator is the one ShimuraVarietiesPartII gives on main; the 09AW locator is one this README already gives in Layer CR.3. Of the 15 seeded sample targets, two lie in §CR.7.3, which the change cites; the other thirteen lie in untouched text the change does not affect.
- Added list lines, 4: the Dependencies sentence names exactly the three entries of the needs line that the old line lacks (Layer CR.2, CR.3:Frobenius-isogeny, AdicSpacesPartIII Layer R2); the consumer sentence is true at this head (ShimuraVarietiesPartII §0.5 needs line cites §§CR.7.3 and CR.7.4, and its contract describes §CR.7.4 with the same hypotheses); the reference entry is the source the unit cites, on the page of one of its authors. None carries a statement, a proof, an instruction or a gap; no hidden text or zero-width character in the added lines.
- Downstream use: ShimuraVarietiesPartII §0.5 (lift-independent crystalline tensors), 5 clauses: formal abelian scheme over the deformation space → hypotheses of §CR.7.4; open polydisc → AdicSpacesPartIII §R2.3; Gauss–Manin on H¹_dR → §CR.7.4; horizontal basis → §CR.7.4 via CR.3:Frobenius-isogeny; β_s → §§CR.6.2–CR.6.3.
- Duplication and the record: on main, MordellLawrenceVenkatesh §2.11 states only the unramified, p > 2, same-residue-disc commutation of transport with Frobenius and is a consumer; AnabelianGeometryAndNonabelianChabauty's nonabelian comparison is a different object; Mathlib and Tau Ceti have no crystalline cohomology. Against the merge base, 7 layer ids kept, one heading added (§CR.7.4, after §CR.7.3, before the layer's Dependencies), none removed or retitled; no Lean declaration added, removed or restated.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No id this README cites is dropped by an open pull request and none of its ids is dropped. The two broad open revisions that touch this README conflict with `main`'s text of it in the same four places as with this head, none in Layer CR.7, so this change adds no conflict here.
- Pull request text: title 113 = 95 citations + 18 consumer statements; the table of new units has 26 rows summing to 85 and lists "CrystallineCohomology | §CR.7.4"; "README files (51) and seven Lean files" matches the diff (51 and 7, none of the Lean files this folder's, nothing outside the roadmap folders); ShimuraCompactifications cites §CR.5.3 at this head as the description says. No sentence about this folder is contradicted, and nothing of this folder is removed or renumbered.
- Supplier order: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no upward or cyclic edge. Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; no Lean statement changed, so the one-tactic probe was not repeated.
- Source independence: 5 passages compared (statement, proof sketch and three Checks of §CR.7.4) with 2 sources (KMPS pp. 17–18; Stacks Lemma 09AW), none shared beyond standard terms; changed passages only; largest share KMPS, 1 of 2 locators in the change; no layer added, removed or reordered, so contents not compared.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held; the statement of §CR.7.4 was checked by computation and against KMPS's use of it.
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for KMPS: the author PDF's text prints neither.

## Source issues

- none

## For the human reviewers

- none
