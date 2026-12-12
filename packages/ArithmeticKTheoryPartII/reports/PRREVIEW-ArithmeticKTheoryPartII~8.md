# Review of ArithmeticKTheoryPartII (pull request #5277 at d686040)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `21ea728`, and of the pull request's title and description against this head. The one changed sentence, in §6.3, adds that the unique map from the universal extension of §5.4 is minus the Artin–Bott identification on kernels; it follows from §5.4 and §6.2 as they stand and was recomputed. There are no findings. One small correction and two format notes remain, none blocking: eleven supplier gaps inherited from `main`, extraction-line locators, and an identifier that another open pull request also adds to a supplier. The title and description hold at this head for this roadmap. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier contracts are still declared as gaps

Lines 973, 983, 989, 1027, 1037, 1043, 1057, 1059, 1065, 1079 and 1089 of `## Exact supplier contracts` each say what another roadmap "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are stated nowhere yet. All eleven are on `main`; this pull request adds none and closes a twelfth (the Bernoulli criterion, now IntegralIwasawaTheory §12.7). The repair for each, in a separate pull request: state it in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap.

## N01 — Extraction-line locators remain, also in the changed sentence

The changed paragraph of §6.3 (line 650) still ends "FGV line 1668", §6.2 (line 634) "FGV line 1874", and the Check of §3.5 keeps "FGV lines 80–85"; a reader holding FGV cannot resolve them, and the theorem, section and page numbers beside them already give the place (Theorem 7.1 is on printed pp. 36–37, as cited). Would drop them; the form recurs in untouched locators throughout.

## N02 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Previous findings

- The previous review, of `21ea728`, had no findings (no R-numbered point). Its small corrections and format note:
- C01 (eleven inherited gaps) — not repaired: the eleven "must provide" paragraphs stand, unchanged. Raised again as C01.
- C02 (§6.3 silent on the sign of the map from the universal extension) — repaired: line 650 now reads "the unique map of extensions from the universal extension of §5.4 restricts on kernels to minus this identification, by §6.2". No new problem.
- N01 (extraction-line locators) — not repaired: lines 392, 528, 634 unchanged, and line 650 keeps "FGV line 1668". Raised again as N01.
- Seeded sample: of the fifteen sampled targets (§§0.2, 1.1, 1.2, 3.3, 4.2, 4.5, 5.1, 5.4, 6.1, 6.2, 6.3, 7.2, 8.2, 8.4, 8.5) only §6.3 lies in the changed passage, which cites §§5.4 and 6.2; the locator of §6.3 was read again (below).

## Verified sound

| Statement | Instances | This roadmap's side | Source or supplier side | Result |
|---|---|---|---|---|
| §6.3 new clause (line 650, changed; sampled) | any q, k; section s=(c_H restricted to ker c_B)⁻¹ | §5.4: map from the initial object is the cocycle-induced kernel map; §6.2: that map is −identity under Artin–Bott | FGV (7.14)–(7.15) and the formula after (7.19): tautological cocycle, +identity; −identity once (6.3) is inverted, by (7.17) | agrees with §§5.1, 5.4, 6.2 of this head |
| same, the section used | H=⟨c⟩, M=μ_q^(⊗(2k−1)), c acting by −1, q odd | H₀=H₁=0, so the ⟨c⟩-section is unique: (1−c)/2 | FGV Remark 7.2 (ii′): unique splitting, ker c_B maps isomorphically | §6.2's s is §6.3's section; "unique map" well defined |
| §6.3 initiality with the sign | kernel map −identity | an isomorphism of ℤ/q-modules (−1 a unit) | FGV Theorem 7.1(iii), (iii′) | initiality in both categories unaffected |
| same, degenerate | arithmetic kernel 0 (Check of §6.3) | H₁=0, −identity = identity = 0 | zero-kernel extension is M itself (§5.4 Check, G=H) | clause vacuous but true |
| §6.2 Check σ=c against the clause | σ=c | α(c,m)=cs(m)−s(cm)=0 since s is ⟨c⟩-equivariant | −[c]⊗m=0 in the relative quotient | consistent |
| §5.4 universal action (cited) | G=C₂, H=1, M=ℤ/5 sign | c(m,t)=(−m,t+m); c²(m,t)=(m,t+m−m)=(m,t) | bar relation [c²]⊗m=[c]⊗cm+[c]⊗m=0 | action well defined |

The rows for untouched statements stand as in the previous review, of `21ea728`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 (line 650) | §5.4 of this roadmap | yes, line 589 | yes: initial object M⊕H₁(G,H;M), "Every extension is its pushout through the unique cocycle-induced kernel map" | no cross-roadmap citation in the changed sentence |
| §6.3 (line 650) | §6.2 of this roadmap | yes, line 630 | yes: "Under the Artin–Bott transfer isomorphism of Layer 0 this map is minus the identity" | both in the Needs line of §6.3 (line 660) |

- Source locators checked against the text: 2 (FGV Theorem 7.1 and Remark 7.2, printed pp. 36–37, FGV lines 1668–1690; FGV §7.3, (7.13)–(7.15) and the closing formula, pp. 41–42, FGV lines 1874–1894, 1953–1965). Hypotheses agree: H_q the largest unramified abelian p-power extension, G=Gal(H_q/ℚ), trivial action on the kernel.
- Supplier text opened: IntegralIwasawaTheory §12.7 at this head (line 1971, p odd, n≥2 even, the Bernoulli-numerator criterion), with its consumer line naming §§3.5 and 8.6 of this roadmap.
- Cross-roadmap citations of the changed line: none; the citation resolver reports none found nowhere for the README.
- Automatic checks: every check passed; none set aside. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged since `21ea728` and states nothing about the cocycle sign.
- Record: against the merge base, 27 changed lines in the README (13 insertions, 14 deletions), no heading, layer or Lean declaration removed, added or retitled. Outside its roadmap folders the pull request changes nothing; since `21ea728` it changed three other READMEs and one Lean file, all in its own folders.
- The pull request's text against this head, for this roadmap: the title's 34 holds (gap tokens closed against the merge base: 13+8+4+3+2+2+1+1 in 8 consumers, one of them this roadmap's `bernoulli-weight-nonvanishing`); "README files (23) and four Lean files" holds (23 and 4 counted); the New-units row "IntegralIwasawaTheory | §4.6, §12.7 | … ArithmeticKTheoryPartII (§12.7)" holds; the row keeping `cm-arbitrary-automorphism` declared and "every contract is untouched except ArithmeticKTheoryPartII's" hold; the note on the Artin formula holds sentence by sentence (lines 528, 538, 634, 1027), and the §6.3 clause is the consequence of its sentence on §6.2. No sentence contradicted; no removed section, declaration or supplier left unstated. The quoted description is cut in its last note; what follows the cut was not read.
- Wording: the new clause was set beside FGV lines 1882–1894; no run of words shared beyond the names of the objects.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); nothing shared by the changed passage. The open pull requests that also change this folder merge cleanly with this head or conflict only in other folders of this pull request (EllipticCurveModularityPartII, ComplexMultiplicationAndExplicitReciprocity), which their own reviews treat.

Source independence: changed passages only; 1 changed passage compared with 1 source (FGV, Theorem 7.1, Remark 7.2 and §7.3), none shared; largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Milne's statement of the main theorem of complex multiplication, which FGV cites for (6.3), was not opened; the sign that the changed clause carries rests on the instances the previous review computed for §5.1 and on ComplexMultiplicationAndExplicitReciprocity §2.2.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
