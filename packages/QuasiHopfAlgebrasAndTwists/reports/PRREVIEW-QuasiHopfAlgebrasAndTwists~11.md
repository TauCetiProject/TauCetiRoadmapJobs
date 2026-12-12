# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 885728a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 288 changed lines since `21a025e`. Accepted: both findings of the previous review are repaired (the congruence and Galois conclusion of 4.3 is now conditional on Theorem II of Dong–Lin–Ng, which is restated with its hypotheses; 4.4 now proves its class-equation bound itself and states its finiteness theorem with quantifiers), and no new finding arose. The mathematics the change states was recomputed: the two-twist gauge algebra of 2.2 by hand, the cocycle, block, equivariance and `S`/`T` identities of 4.2–4.3 numerically on `S₃` (coboundary and non-coboundary twists), `D₄`, `C₃`, `C₂³` and the trivial group, and the bound of 4.4 by its induction. There are five small corrections (one on untouched text) and two format notes, none blocking; the [Kassel] locators and the journal pages of Dong–Lin–Ng could not be read and are left to the human reviewers.

## C01 — The route of 4.3 uses the finite central extension of a factor set, which its *Needs:* line does not list

4.3 derives the projective-character identities "from the complete twisted modules or their finite central extension" (line 375) and uses "the finite central extensions" for the field of the `S`/`T` entries (line 419), but its *Needs:* line (lines 427–430) and the InductionRestriction contract (lines 561–563) name only §§7.2–7.3. The extension `E_α` of a normalized factor set and the finite stem extension through which projective representations lift are InductionRestriction §7.4 on `main`. Adding §7.4 to the *Needs:* line and to the contract closes this; the projective orthogonality relations themselves are targets of 4.3 and need no supplier.

## C02 — 4.4 assigns the untwisted bound to HopfBraidingAndDoubles, which states no such bound on `main`

"The untwisted specialization belongs to HopfBraidingAndDoubles; no not-yet-merged class-bound section is a prerequisite here" (lines 458–459), and in the contracts "independently of the untwisted bound's open revision" (lines 556–557), point a reader at a section that HopfBraidingAndDoubles on `main` (Layers 0–3, §§0.1–3.2) does not have; it exists only in an open revision of that roadmap. The theorem of 4.4 already covers `α=1`. A sentence that is true whichever merges first: "At `α=1` this is the bound for the ordinary double `D(kG)` of HopfBraidingAndDoubles §§3.1–3.2." If the open revision of HopfBraidingAndDoubles merges first, 4.4 can then cite its bound by section instead of reproving the `α=1` case.

## C03 — In 4.2 the letter α now names both the 3-cocycle `ω⁻¹` and the quasi-antipode element

The new sentence "Put α=ω⁻¹" (line 305) defines `b_a` through α, and twenty lines later the untouched text says "its normalization is `α=1`, `β=Σ_g ω(g,g⁻¹,g)⁻¹p_g`" (line 325), where α is the quasi-antipode element of the Conventions and of 4.1. Read with the new definition, "α=1" says the cocycle is trivial. Writing the quasi-antipode pair there as `(α_S, β_S)`, or naming the cocycle differently in 4.2–4.4, removes the clash.

## C04 — The description does not say plainly what the pull request adds to the roadmap on `main`

"Maintains the complete QuasiHopfAlgebrasAndTwists roadmap" and "Preserves complete projective simples, …" describe the head, not the change. A reader must know that this revises a roadmap on `main` by adding two sections and one block and removing nothing. Text that would be right: "Revises the roadmap on `main`: adds §4.3 (projective simples and twisted `S`/`T`) and §4.4 (finite cocycle coverage and the finiteness theorem), adds the gauge-comparison block to §2.2, displays the multiplication coefficient `b_a` in §4.2, adds [Kassel] and [CGR]/[DLN] locators, and adds CohomologyOfGroups §6.1 and BraidedFusionAndModularData §§2.3, 3.1 as suppliers. No layer, section or `Suggested.lean` declaration is removed."

## C05 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (`README.md`, 2.2, 2.3 and the supplier contracts) but is not on `main`

Unchanged since the two previous reviews: the citations of NonsymmetricTannakaReconstruction §4.2 resolve only in an open pull request, where §4.2 does state what is used. The change does not touch these sentences and nothing is asked of this pull request.

## N01 — Wording that describes the state of the repository rather than the mathematics

"has no identified supplier target on main" (4.3, line 400), "rather than assuming an existing supplier proves it" (line 403), "**Acceptance and order:**" (line 489), "[GM] v1" (line 349). "The general theorem [DLN] Theorem II is assumed, not proved, here" says the same without a date.

## N02 — Slips of form and undefined abbreviations

"μ_n-valued3-cochains" (line 442), "pp.375–376" (line 219), "No pivot1 is imported" (line 391; presumably "no pivot equal to 1"), "coproduct/anti/R" (line 353), "VVMF" (line 496, vector-valued modular form, never expanded), "FSexp" (line 411, the Frobenius–Schur exponent, the order of the twist).

## Questions for the author

- 3.2 places Proposition XV.3.6, Lemma XV.3.7 and Theorem XV.3.9 of [Kassel] on printed p. 376, together with the end of the proof of Theorem XV.3.5 (2.1 gives pp. 373–376 for XV.3.2–XV.3.5). Is one printed page right for all four? The book is behind the publisher's paywall and was not opened.
- Are Theorem II and §1.3 of [DLN] on printed pp. 2124 and 2128 of Algebra & Number Theory 9? Only arXiv:1201.6644v7 could be read (Theorem II on its p. 3, §1.3 on its p. 7); its statements agree with the restatement in 4.3.

## Verified sound

Previous review (at `3e66231`), finding by finding:

- R01 (4.3 applied the congruence theorem as if supplied): repaired. Lines 397–404 now read "Conditional on the general modular-category theorem [DLN] Theorem II(i)–(iv), deduce Γ(ord T)⊆kerρ …", lines 408–417 restate the theorem's hypotheses and conclusions, the *Needs:* line says the conclusion "additionally assumes [DLN] Theorem II", and the BraidedFusionAndModularData contract says neither of its sections supplies it. No roadmap on `main` or among the open heads searched states the theorem; the two certificate roadmaps take kernel containment as a hypothesis, as the text says.
- R02 (4.4 rested its bound on an open revision): repaired. Lines 450–457 prove `|G|≤Q^(2^(Q−1))` from Mathlib's `sum_conjClasses_card_eq_card`; the route is checked below. The leftover pointer is C02.
- C01 (theorem of 4.4 unstated, `R=0`): repaired (lines 461–470). C02 (`b_a` taken from 4.3): repaired (lines 304–312 display it over `k×`); the letter clash it introduces is C03 here. C03 (generic suppliers): repaired (sections named in 2.2, 4.3, 4.4 and the contracts), except §7.4 (C01 here). C04 (description): the supplier changes are now named; C04 here is what remains. C05: untouched, stays C05.
- N01–N03: mostly repaired; the remainder is N01–N02 here.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2: `J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` is a cocycle | expansion; `t` grouplike in `k[S₃]`, `J₁=1` | sides `Δ²(t)(id⊗Δ)(J₁)(1⊗J₁)t⁻¹^{⊗3}`, `Δ²(t)(Δ⊗id)(J₁)(J₁⊗1)t⁻¹^{⊗3}`; grouplike gives `J₂=1` | holds iff `J₁` cocycle |
| 2.2: `f=Ad(t⁻¹):Hᴶ₂→Hᴶ₁`, monoidality of `η=π(t)` | `Δᴶ₂(h)=(t⊗t)Δᴶ₁(t⁻¹ht)(t⁻¹⊗t⁻¹)` | `(f⊗f)(J₂⁻¹)=J₁⁻¹Δ(t⁻¹)(t⊗t)`; times `Δᴶ₁(t)` gives `J₁⁻¹(t⊗t)`; `π(t)π(t⁻¹ht)=π(h)π(t)` | holds |
| 2.2: second unit `u`; `Rᴶ₂`, `v₂` | `J₃`, composite map, components | `J₃=Δ(ut)J₁((ut)⁻¹)^{⊗2}`; `Ad((ut)⁻¹)`; `π(t)π(t⁻¹ut)=π(ut)`; `Rᴶ₂=(t⊗t)Rᴶ₁(t⁻¹⊗t⁻¹)`; `tv₁t⁻¹=v₁` | holds |
| 4.2: `b_a` normalized, `b_x(g,h)b_x(gh,l)=b_x(g,hl)b_{g⁻¹xg}(h,l)` | `S₃` generic and ±1 coboundary, `S₃` sign class times coboundary, `D₄`, `C₃`, `C₂³` type III, trivial group | normalization defect 0; identity defect ≤ `1.2·10⁻¹⁵`; `b_1≡1` | holds over any `k×` (algebraic identity) |
| 4.2/4.3: literal [GM] θ fails | same seven cocycles | associativity ratio `−1` on `S₃` (all three), `D₄`; `1` on `C₃`, `C₂³`, trivial | README's correction right |
| 4.3: `u(x,g)u(y,h)b_a(c,d)=b_x(g,h)u(x,gh)` | same; all `(x,g,h)`, `t_a≠1` chosen | defect ≤ `1.5·10⁻¹⁵` | holds |
| 4.3: `χ(tat⁻¹)=η(t,a)χ(a)`, column sum | `ρ(t)ρ(a)ρ(t)⁻¹=b(t,a)b(ta,t⁻¹)b(t,t⁻¹)⁻¹ρ(tat⁻¹)`; `S₃`, `b=δγ`, `γ(a)=1`, `γ(z)=−1` | `η=b(t,t⁻¹)/(b(t,a)b(ta,t⁻¹))`; sum `−2`, `|C(a)|=2` | holds; [CGR] (5.12) lacks the phase |
| 4.3: equivariance law | `e(x,h)e(x^h,y^h)=b_x(h,y^h)e(x,yh)`, `e(x,y)e(x,h)=b_x(y,h)e(x,yh)` | ratio `b_x(h,h⁻¹yh)/b_x(y,h)`; averaging operator is a Hermitian projector, defect ≤ `1.2·10⁻¹⁶` | holds |
| 4.3: σ, τ stable, unitary, `S⁴=1`, `(ST)³=S²` | function space on commuting pairs | dimension 8 (`S₃`), 22 (`D₄`, `C₂³`), 9 (`C₃`), 1 (trivial); all defects ≤ `1.4·10⁻¹⁵` | holds; operators equal [CGR]'s after (5.27) |
| 4.3: `b_a(a,h)=b_a(h,a)`, `T^(se)=1`, `C₃` | seven cocycles | both `=α(a,h,a)`, defect ≤ `1.6·10⁻¹⁶`; `ord T`: 9 (`C₃`, `se=9`), 12 (`S₃` sign class), 6 (`S₃` coboundary), 4 (`D₄`, `C₂³`) | holds; agrees with [CGR] (6.3) |
| 4.3: restatement of [DLN] Theorem II | arXiv v7 Theorem II(i)–(iv), §1.3 (1.3)–(1.7) | `N|n|12N`, `ℚ(ζ_n)`, `G_σ=σ(s)s⁻¹`, `σ²(ρ(γ))=G_σρ(γ)G_σ⁻¹`, `G_{σ_a}=t^a s t^b s t^a s⁻¹`; `p⁺=p⁻=|G|`, `ζ=1` gives `s̃/|G|`, `t̃` | matches; conditional |
| 4.4: `μ_n`-valued representative | `α′=α·δγ`, `γⁿ=d⁻¹`, `αⁿ=δd` | `α′ⁿ=δd·δ(d⁻¹)=1` | holds; [CGR]'s "αγ" is a slip |
| 4.4: `r_α≥2k(G)−1` | ranks by regular classes | 8≥5 (`S₃`, all twists), 22≥9 (`D₄`), 9≥5 (`C₃`), 22≥15 (`C₂³`), 1≥1 (trivial) | holds |
| 4.4: `d_j≤(k−j+1)d₁⋯d_{j−1}`, `d_j≤k^(2^(j−1))`, `|G|≤Q^(2^(Q−1))` | `j=1`: `d₁≤k`; induction exponent `1+Σ_{i<j}2^(i−1)=2^(j−1)`; `Q=1..4` | bounds 1, 4, 81, 65536 against class-equation maxima 1, 2, 6, 42; `R=3`: `Q=2`, only trivial group (`C₂` has rank 4) | holds |
| 4.4: finiteness theorem, `R=0` | `R=0,1,2,8,9` | `R=0`: no pair (`r_α≥1`); `R=1,2`: `Q=1`, trivial group; `R=8`: `Q=4`, `S₃` allowed; `C₃` twist needs `R≥9` | holds |
| `normalized_twist`, `twistedAssociator_eq_one_iff` (file unchanged) | `simp` with the definitions, `rfl`, `simp_all`, `exact?` on a scratch copy | none closes either | not padding |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (gauge comparison) | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes: R-matrix API and module braiding; ribbon element `v`, twist `v⁻¹`, pivot traces | |
| 2.2 (gauge comparison) | §1.2 of this roadmap | head | yes: bijective antipode, rigid finite modules | |
| 4.2 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | on main | yes: recovery of `R`, coordinate `D(H)`, braided equivalence with the centre | untouched *Needs:* line |
| 4.3 | InductionRestriction §§7.2–7.3 | on main | yes: factor sets with `ρ(g)ρ(h)=α(g,h)ρ(gh)`, Schur classes, twisted group algebra | central extension is §7.4: C01 |
| 4.3 | PivotalSpherical §8.1 | on main | yes: `VecTwisted R G ω`, cohomologous cocycles give equivalent categories | |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main | yes: centre of a spherical fusion category over ℂ is modular; `τ⁺τ⁻=dim`, positive square root | §3.2 there disclaims a congruence theorem, as 4.3 says |
| 4.3 | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes | ordinary convention at `ω=1` |
| 4.3 | [DLN] Theorem II (assumed) | no roadmap | n/a: stated as a hypothesis | previous R01, repaired |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains, inclusion a quasi-isomorphism | |
| 4.4 | Tau Ceti `groupCohomology.natCard_nsmul_eq_zero` | pin, `RepresentationTheory/Homological/GroupCohomology/Corestriction.lean` | yes: `Nat.card G • x = 0` for `x` in degree `n+1`, any `Rep k G` | |
| 4.4 | Mathlib `sum_conjClasses_card_eq_card` | pin, `Mathlib/GroupTheory/ClassEquation.lean` | yes | |
| 4.4 | HopfBraidingAndDoubles (untwisted specialization) | not on main | no | not a prerequisite; C02 |

- Downstream use: `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` with its modular data (README summary; TensorFibreFunctorsAndReconstruction §2.3 cites §§3.1, 4.2 here), 5 clauses: product coefficient → 4.2 `b_a`; simples → 4.3 block isomorphism, InductionRestriction §§7.2–7.4; `S`, `T` carrier → 4.3; modularity → BraidedFusionAndModularData §2.3; congruence kernel → hypothesis [DLN] Theorem II, stated as such. Ids §§3.1, 4.2 kept with their subjects.
- Source locators checked against the text: 14 ([CGR] (5.12), (5.15), (5.16), (5.23)–(5.24), the action after (5.27), the `2k(G)−1` bound, Theorem 4, (6.2)–(6.3), (A.1)–(A.2), the root-of-unity remark, printed pp. 22–28, 24, 26, 27, 35; [GM] §2 printed p. 3; [DLN] Theorem II and §1.3 in arXiv v7). CGR line 1047, 1069, 1177, 1181, 1195, 1563; GM line 92; DLN line 123, 305.
- Library declarations opened: 2 (above). Cross-roadmap citations resolved: 10 on main (table above), plus InductionRestriction §7.4.
- Record: the README at the merge base has 5 layers; none removed, retitled or renumbered; no heading removed; the 11 removed lines are source, *Needs:* and contract sentences, each kept and extended. Nothing changed outside the folder. `Suggested.lean` unchanged.
- Seeded sample: 2.1, 2.2, 3.2, 4.2, 4.3, 4.4 fall in changed text and were checked as above ([Kassel] parts not readable); 0.1–1.2, 2.3, 3.1, 4.1 are untouched and unaffected.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82); the six elaborated types were compared with 0.1, 2.1 and 2.2 and lose no binder.
- Overlap facts: one other open pull request touches this roadmap (the core-roadmap marking) and merges cleanly; no cited id dropped, none defined only by an open revision.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles owns the untwisted finite-group simples, `S`/`T` and rank bound; 4.3–4.4 here own the twisted family, whose `α=1` case is that one (C02).

Source independence: changed passages only; 11 passages compared with 3 sources ([CGR], [GM], [DLN]), none shared beyond formulas the mathematics forces; largest share [Kassel], about 20 of 55 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists (Etingof–Gelaki–Nikshych–Ostrik 2015; Kassel 1995); the twisted double of Dijkgraaf–Pasquier–Roche 1990 with its modular data as in Coste–Gannon–Ruelle 2000 and the congruence property of Dong–Lin–Ng 2015; consumed by finite quasi-Hopf reconstruction. Rests on the README's sources and the three texts read.

## Not verifiable

- [Kassel] Proposition XV.3.2 to Theorem XV.3.9 (pp. 373–376), Exercises XV.6.1 and XV.6.4 (p. 381), equations (5.3)–(5.7) (p. 380): the book is behind the publisher's paywall.
- [DLN] printed pp. 2124 and 2128: the journal's page is on a host the sources service does not classify; arXiv v7 was read instead.
- The description's statements that the hosted build passed and that the Kassel and journal pages were inspected directly: not opened; the local elaboration passes.

## Source issues

- **Misprint** in GM at §2, printed p. 3: the source says the denominator of θ is the cocycle at (x, g, y conjugated by g); it should be the cocycle at (x, g conjugated by x, y), as in Dijkgraaf–Pasquier–Roche; affects a stated result.
- **Error** in CGR at equation (5.12), printed p. 24: the source says the column sum of projective characters at a and any conjugate b is the centralizer order with no phase; it should carry the factor η(t,a) when b = tat⁻¹; affects a stated result.
- **Misprint** in CGR at §5.2, printed p. 24: the source says the root-of-unity representative is the 3-cocycle times a 2-cochain γ; it should be the 3-cocycle times the coboundary of γ; affects nothing.
- **Misprint** in CGR at equation (A.2), printed p. 35: the source says the output vector carries the input coset representative x_j; it should carry x_k, determined by x·x_j = x_k·h; affects nothing.

## For the human reviewers

- Not tested: [Kassel] Chapter XV has the largest share of the locators (about 20 of 55) and could not be read; its numbers, pages and wording were not compared.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request (the description lists it as a dependency). Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound `|G|≤k^(2^(k−1))`, here for all `α`, there for `α=1`. Which one keeps it after both merge is yours to decide.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (lines 397–404). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 (lines 461–482) describes a bounded family with a rank filter and disclaims a runtime claim. Whether this is mathematical background or a computational procedure is yours to judge.
