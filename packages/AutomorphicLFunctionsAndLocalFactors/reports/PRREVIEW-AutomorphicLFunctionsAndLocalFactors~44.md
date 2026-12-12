# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4276caa` (0 lines), so this round read the pull request's title and description against this head. Every sentence of the description about this roadmap agrees with the head: the eleven new units, the characteristic-zero exceptions in the Summary and Conventions, the sources named, the two roadmaps cited for the first time, and the conflicts with the other open pull requests. There is no finding and no small correction; three format notes are carried, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations; the description already says that #3027 is rebased on this pull request and takes a free number. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `4276caa`) had no finding and no small correction. Its remarks:

- N01, N02, N03 — not changed (the folder is identical to the one read then); carried above as format notes.

## Verified sound

No section of the folder changed, so no changed section cites another roadmap and the table of supplier citations has no row this round. Of the five READMEs changed outside the folder since `4276caa`, this README cites only AdelicAlgebraicGroups, and the one line changed there is the *Needs:* line of its §4.15, which this README does not cite.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2²=60`; with `|a|^s`: `3·5·2=30` | Check true; source has `|a|^(ns)`, `Re(s)>1`, η a unitary idele class character (CogdellColumbia lines 251–268, §1.1.3; continuation under running head 5) | none |
| AL.3.8.3 (named in the description): `dg^d=c_n dg^AL`, `c_n=κ^(n²)∏(1−q^(−j))` | `n=1,q=2,ν=0`; `n=2,q=2,ν=0`; `n=1,q=3,ν=1` | `1/2`; `(1/2)(3/4)=3/8` and `#GL₂(𝔽₂)/2⁴=6/16=3/8`; `3^(−1/2)·(2/3)=2·3^(−3/2)` | both sides agree with the unit's Checks | none |
| AL.3.3.9(iii) (named in the description): linear coefficient of `L(s,St×St^∨)` for `GL₂` | `a=2`, `e=1`, `x=0`, `z=q^(−1)` | product `((1−T)(1−q^(−1)T))^(−1)`: `1+q^(−1)`; displayed sum: `h=1` gives `q·q^(−2)=q^(−1)`, `h=2` gives `q²·q^(−2)=1` | agree | none |
| AL.3.3.11 (named in the description): poles of tempered factors on `Re(s)≤0` | `St` of `GL₂`; `St×St`; complementary series `β=1/4` | poles at `Re(s)=−1/2`; at `Re(s)=0,−1`; nontempered control has a pole at `s=2β=1/2>0` | statement true, temperedness needed | none |

The rows for the untouched statements of the folder stand as in the previous review, of `4276caa`.

- Description against the head, 14 sentences about this roadmap read: the table of new units lists the 11 headings the change adds (AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.1.4, AL.3.3.9–AL.3.3.11, AL.3.4.4, AL.3.6.4, AL.3.8.3, AL.3.9.7); the Summary and Conventions carry the characteristic-zero exception for AL.3.1.4, AL.3.3.9 and AL.3.3.11 as described; AL.3.3.11 opens with the genericity clause; AL.3.3.9 cites Zelevinsky 1.11, 9.1, §9.3 and Tadić Corollary 6.1, Proposition 6.2; AL.3.3.10 cites Jacquet–Piatetski-Shapiro–Shalika Theorem 3.1 by way of Cogdell's Proposition 6.6; AL.3.8.3 cites Leslie §1.5.4. No heading and no Lean declaration is removed.
- New suppliers: LFunctions and ZerosOfLFunctions do not occur in the README at the merge base and are named by the description as cited for the first time; AdelicAlgebraicGroups, AlgebraicCurves, AutomorphicFormsOnReductiveGroups and SmoothRepresentationsOfLocalGroups were suppliers already.
- Locators the description says a consumer already gave: W. Zhang equation (3.2) and Lemma 4.9 are in GanGrossPrasadUnitaryGroups on `main`; Luo–Rudnick–Sarnak Lemma 2.1 and Rudnick–Sarnak Appendix §5.2, (5.4)–(5.14), Lemma 5.1 are in CongruenceSpectralGap on `main`.
- Conflict claims, by trial merges of this head: with #3027 (`7978d12`) this README conflicts in four regions (after AL.3.3.8, at AL.3.9.7, in the Layer AL.3 dependencies, at the end of the references), as described; with #4186 (`2b84e4b`) and #4628 (`f5fdcf5`) in one region each, the Layer AL.3 dependencies line, as described.
- Source locators checked against the text: 1 (the seeded sample); the README flags none as unverified.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning. No change outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous rounds (nothing in the folder changed); nothing shared. No cited id is dropped by an open pull request and this one drops none; #2772 and #5417 merge cleanly.

Source independence: changed passages only; the folder has no changed passage, 1 locator read (CogdellColumbia §1.1.3) with 1 source, none shared. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #4189, #4349, #4355, #4396 and #4629 were not trial-merged; the description says they make the same edit as #4186 and #4628, which were.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
