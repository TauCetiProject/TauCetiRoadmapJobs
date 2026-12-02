# Review of RiffleShufflesAndFiniteFieldPolynomials (pull request #3453 at 2484b6f)

**Verdict:** accepted

**Summary.** Accepted. All nine theorems were recomputed exhaustively on small cases, degenerate ones included (`q = 0, 1`, `n = 0, 1`, `k = 0`, the natural-number subtraction in the Bayer–Diaconis formula, both orders of convolution), and none failed; every source locator was read at its place and supports its statement; the suppliers state what is cited of them. There are two small corrections (the scope paragraph says the pins have no Robinson–Schensted–Knuth correspondence, and the pinned Tau Ceti has one; the description still calls SymmetricFunctions an open pull request) and one format note, none blocking. Two points are left to the human reviewers: an external Lean repository the README credits was not opened, and two targets are marked as proved here with no source stating them.

## C01 — The pinned Tau Ceti has the Robinson–Schensted correspondence, so the reason given for leaving out Stanley's Schur-measure theorem is not true

Under "Not treated" in "Scope and ownership" (README line 502) the text says "no Robinson–Schensted–Knuth correspondence is available at the pins", and the description repeats it under "Boundaries". A reader concludes that the theorem cannot be stated yet. At the pin, `TauCeti/Combinatorics/Young/RSK.lean` line 199 defines `rsk n : Equiv.Perm (Fin n) ≃ Σ μ : n.Partition, StandardYoungTableau … × StandardYoungTableau …`, line 228 (`rowLens_ofPartition_rsk_apply`) identifies its shape, and `TauCeti/Combinatorics/Young/KnuthCorrespondence.lean` line 79 has `robinsonSchenstedKnuth` for two-line arrays.

The smallest change is to drop the parenthesis, leaving the theorem outside this roadmap because its subject is the cycle structure, or to replace it by what is in fact not planned here (the Schur-function value of the law of the shape). The sentence in the description would change with it.

## C02 — The description calls SymmetricFunctions an open pull request, and it is on main

Under "Builds on" the description says "SymmetricFunctions by Christopher Miller, open". The roadmap is on main, with `fundamentalQuasisymmetric` in its 5.1 and the same body as the copy here, so the only supplier still open is CombinatoricsOfWords. The text that would be right: "SymmetricFunctions by Christopher Miller, on main".

## N01 — The Conventions write multiplicative convolution as `∗`, which at the pin is the additive one

README line 56 says `Measure.mconv` is "written `∗`", and 1.3 and the Check of 1.3 use `∗`; Mathlib's notation for `mconv` is `∗ₘ` (`∗` is `Measure.conv`), and `riffleShuffle_mconv` uses `∗ₘ`. Writing `∗ₘ` in the README would match.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Convention: `standardize` | `bbaabcccbcbb`; `311431` (Stanley's example) | ranks `3 4 1 2 5 9 10 11 6 12 7 8`; `412653`; both as in the sources | agrees | none |
| Convention: shuffle at `q = 0` | `Measure.uniformOfFinset ∅` on `Fin 1 → Fin 0`, elaborated | equals `0` by `simp`; so `q ≥ 1` is needed where stated | agrees | none |
| 1.1 generating polynomial | `n = 2`, `d = 2`; `w = [2,0,3,1]`; `n = 0`; `d = 0`, `n ≥ 1` | `x₀x₁` and `x₀²+x₀x₁+x₁²`; `w⁻¹ = [1,3,0,2]`, one descent, the one word `1010`; `1 = 1`; `0 = 0` | true | none |
| 1.2 Bayer–Diaconis | all `q ≤ 4`, `n ≤ 5`, every `w`; `n = 0`; `q = 1` | law equals `C(q+n−1−d, n)/qⁿ` in every case; `q=2, n=3`: `1/2`, four of `1/8`, three of `0`; subtraction never truncates for `q ≥ 1` | true | none |
| 1.2 Check, 52 cards | `Q = 128`, `64` by Eulerian numbers | `0.33406`, `0.61355` | Check true | none |
| 1.3 composition | `a, b ≤ 3`, `n ≤ 4`, product `(σ * τ) x = σ (τ x)`, both orders | convolution equals the `ab`-law in every case; `n = 2`: `9/16 + 1/16 = 5/8 = C(5,2)/16` | true | none |
| 2.1 `I_q(d) = L(q, d)` | `𝔽₂`, `𝔽₃`, `𝔽₅` by factoring; `q = 4` by the Möbius sum; `d = 0` | `2,1,2,3`; `3,3,8,18`; `4,6,20`; `0 = 0` (no monic irreducible of degree `0`, empty list not Lyndon) | true | none |
| 3.1 Gessel–Reutenauer | `q ≤ 2`, `n ≤ 7`; `q = 3`, `n ≤ 6`; `q = 0` | map of step (c) injective, every necklace primitive, lengths = cycle type, letters preserved, `qⁿ` multisets of total length `n`; `q = 0`: one point at `n = 0`, none otherwise | true | none |
| 3.1 Checks | `bca`; Fulman's word | along `τ`: `acb`; along `σ`: `abc`; `(ab)(ab)(b)(bc)(bcbcc)`, type `1,2,2,2,5`, five-letter necklace self-reverse | Checks true | none |
| 3.2 cycle type and CFL lengths | `q ≤ 3`, `n ≤ 6`, every `μ`; `q = 0`; `n = 0` | the two counts agree for every multiset; `q=2, n=2`: `{1,1}` three times, `{2}` once, on both sides | true | none |
| 3.3 Diaconis–McGrath–Pitman | `𝔽₂` `n ≤ 6`, `𝔽₃` `n ≤ 5`, `𝔽₅` `n ≤ 4`, every `μ`; `n = 0` | factorization-type counts equal cycle-type counts; `𝔽₂`, `n=3`: `4, 2, 2` of `8`; `𝔽₃`, `n=2`: `6, 3`; `n=0`: `1 = 1` at `μ = 0` | true | none |
| 4.1 fixed points | `q ≤ 4`, `n ≤ 5`; `q = 0`, `n = 1` | mean equals `Σ_{j<n} q^(−j)`; `q=2, n=2`: `3/2`; at `q = 0`: `0 ≠ 1`, so the hypothesis is used | true | none |
| 4.2 three clauses | `q ≤ 3`, `n ≤ 4`, `k ≤ 3`, powers convolved directly; `k = 0`; `q^k < n` | lower bound holds, equality at `Fin.revPerm`, half of `tvDist` at most `n(n−1)/(2q^k)`; product `0` when `q^k < n`; `n=2,q=2,k=1`: `1/2 = 1/2`, `1/4 ≤ 1/2` | true | none |
| 4.2 Check, 52 cards | `k = 11, 12` | separation `0.47950`, `0.27754`; bound `1326/2048 = 0.64746` | Check true | none |
| 4.2 against the source | Fulman's Theorem 1 at `pᵢ = 1/a` | `C(n,2) (a · a⁻²)^k = n(n−1)/(2a^k)`, with the half-sum distance | agrees | none |
| Convention: `tvDist` | Mathlib's definition at the pin | total variation of `μ − ν` on the whole space, in `[0, 2]`; MarkovChainMixing 5.1 uses the same half | agrees | none |
| Scope: no RSK at the pins | pinned Tau Ceti | `rsk` at `Combinatorics/Young/RSK.lean` line 199 | false | C01 |

- Source locators checked against the text: 20, in 5 sources (Stanley2001 lines 14–22, 59–67, 128–161, 268–277, 295–304; Fulman1998 lines 66–69, 82–85, 99–105, 149–177, 214–226, 296–323; Fulman2000 lines 41–44, 490–507, 573–578, 607–616; Fulman2002 lines 56–66; CheboluMinac2011 lines 19–26, 44–90); all support the statements.
- Library declarations opened at the pin: `Tuple.eq_sort_iff` (`Data/Fin/Tuple/Sort.lean` 182), `IsStable` (`Order/Monotone/Defs.lean` 116), `Measure.uniformOfFinset` (`Probability/Distributions/Uniform.lean` 199), `Measure.mconv` (`MeasureTheory/Group/Convolution.lean` 35), `tvDist` (`MeasureTheory/Measure/TotalVariation/Defs.lean` 62), `Equiv.Perm.parts_partition` (`GroupTheory/Perm/Cycle/Type.lean` 574), `galois_poly_separable`, `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X` (`FieldTheory/Finite/Extension.lean` 179), `Sym.card_sym_eq_multichoose`, `Nat.multichoose_eq`, the three `normalizedFactors` lemmas, `Polynomial.Monic.normalize_eq_self`, `Fin.revPerm`; Tau Ceti `Polynomial.monicIrreduciblesOfDegree` and its finiteness (`RingTheory/Polynomial/Monic/Irreducible.lean` 52, 64), `monicOfCoeff`, `monicOfCoeff_inj`, `monicOfCoeff_coeff` (`RingTheory/Polynomial/Monic/OfCoeff.lean` 64, 95, 136). No Lyndon word, necklace, riffle shuffle or quasisymmetric function in either library.
- Cross-roadmap citations resolved: 12 (CombinatoricsOfWords 2.1, 3.1, 4.1 at its open head, definitions and theorem statements identical to the copies; SymmetricFunctions 5.1, 5.3; RandomWalksOnFiniteGroups 1.1, its two instances and its scope sentence; MarkovChainMixing 5.1, 5.3; CharacterSumsOverFiniteFields 3.1; ClassicalArithmeticCompletion 2.18, 2.39 (d)).
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no upward or cyclic edge. The one open supplier, CombinatoricsOfWords, adds a new roadmap folder.
- Elaboration of `Suggested.lean`: no error, nine `sorry` warnings and nothing else. `#check` of the 18 declarations compared with the README: generality equal; `convPow` does not use two of its section binders, as in the supplier's own file.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the nine theorems closes. All headline theorems of the README are stated; the module docstring says so.
- The automatic checks passed; nothing outside the roadmap folder is changed.
- Overlap check: read CombinatoricsOfWords, RandomWalksOnFiniteGroups, SymmetricFunctions, MarkovChainMixing (scope sections), and searched PerfectSamplingAndMixingTimes, ComparisonOfMarkovChains, MaximallyEvenSetsAndWellFormedScales and NilpotentLieHeightsAndFiltrations for shuffles, Lyndon words, necklaces and irreducible polynomials; nothing shared. Lyndon words, the Chen–Fox–Lyndon theorem and the Lyndon count are owned by CombinatoricsOfWords and cited; the other three mention only the top-to-random and adjacent-transposition shuffles, or consume CombinatoricsOfWords themselves.

Source independence: 26 passages compared with 5 sources (the 20 locators and six further: the opening description of standardization, the routes of 1.3 and 2.1, the statements of 3.1 and 4.1, the docstring of 3.3), none shared; largest share Fulman1998, 8 of 20 locators; contents compared with Fulman1998 (§1 descriptions and convolution, §2 time to uniform, §3 Gessel's bijection and cycle structure, §4 enumerative applications): independent, Layer 2 has no counterpart there and the bound of its §2 stands in Layer 4. The one example word taken from Fulman1998 line 161 is credited and restated in a sentence.

Research link: Layer 3 is the theorem of Diaconis, McGrath and Pitman (1995) through the bijection of Gessel and Reutenauer (1993); Layer 1 is the Bayer–Diaconis (1992) analysis as put by Stanley (2001). Fulman (2001) extends the result Lie-theoretically (Fulman2002 lines 56–70). Rests on the README's references and the sources read.

## Not verifiable

- The papers of Diaconis–McGrath–Pitman, Gessel–Reutenauer and Bayer–Diaconis were not opened; the README attributes them through Stanley and Fulman, whose texts were read and make the attributions.
- The external repository `facebookresearch/atlas-lean` and the Isabelle entry *Finite Fields*, credited under "Related formal work", were not opened; the names and statements quoted from them are unchecked.
- The published versions of the five sources were not compared with the arXiv versions read; the README cites the arXiv numbering.

## Source issues

- **Misprint** in Stanley2001 at §2, the definition of `des` before the display for `U_q`, printed p. 5: the source says the number of descents of `u` is a count of positions of a permutation called `w`; it should be the count for `u` itself; affects nothing.
- **Misprint** in Fulman1998 at Theorem 2, printed p. 4: the source says the bijection restricts to permutations whose descent set lies in the given set, while its proof uses the descent set of the inverse; it should say the inverse (cycle types agree either way); affects nothing.

## For the human reviewers

- Licence: the README (lines 508–520) credits `facebookresearch/atlas-lean` for a counting form of the Bayer–Diaconis formula; that repository was not opened, so `Suggested.lean` was not compared with it. Its statement as quoted differs in form (a count, not a law).
- Scope: 3.2 (README line 334) and the exact minimum of 4.2 (line 437) are marked as proved here, with no source stating them; every other target has a refereed source.
