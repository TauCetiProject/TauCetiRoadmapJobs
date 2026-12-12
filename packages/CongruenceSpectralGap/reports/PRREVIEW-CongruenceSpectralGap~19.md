# Review of CongruenceSpectralGap (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `90aa369`: two *Needs:* lines of §4.2b now list the sections of EtaleCohomologyFoundations one by one where they read "F.0–F.6", word for word as `main` has them since it was merged in. Every listed id is a heading of that roadmap at this head, and the description's sentences about this folder hold. No finding and no small correction; two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "katz-gkm line 1892 and line 1902" under the Kloosterman-sheaf statement of §4.2b). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `90aa369`) had no finding (R) and no small correction. Its other remarks:
- N01 — not repaired: 29 lines still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Folder at this head against `90aa369` | diff of the folder between the two commits | 2 insertions, 2 deletions, both *Needs:* lines of §4.2b; `Suggested.lean` unchanged | as described | none |
| The two changed lines against `main` | the same two lines of the README on `main` | identical, both of them; the folder's change against the merge base is 22 insertions, 22 deletions, none on these lines | this pull request does not change them | none |
| §4.2b curve Euler–Poincaré *Needs:* (changed) | each listed EtaleCohomologyFoundations id against that README's headings at this head | F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1, F.10.2, F.10.2b: 29 headings, all present | resolves | none |
| §4.2b Kloosterman-sheaf *Needs:* (changed) | the same list plus F.3a | F.3a "Henselian traits, inertia and the tame character" present; the route's own mentions (F.2.3, F.3, F.4.5, F.4.6) all lie in the list | resolves; covers the route | none |
| §4.2b `hyperKloosterman_bound` and its Checks (the statement the changed line serves) | k=2 over 𝔽₃, r=1 and r=−1; k=2 over 𝔽₂ | r=1: ψ(2)+ψ(1)=ω²+ω=−1, trace +1, 1≤2√3; r=−1: pairs (1,2),(2,1) give 2, trace −2; 𝔽₂: sum 1, trace −1, 1≤2√2 | agree with the Checks and the sign (−1)^(k−1) | none |
| §4.2b locator: katz-gkm Theorem 4.1.1(1)–(2), pp.48–49 (seeded sample, in the changed section) | katz-gkm line 1892 (4.1 opens), line 1898 (running head, page 49), lines 1902–1910 | (1) lisse of rank Σbᵢ′, pure of weight n−1; (2) trace of geometric Frobenius = (−1)^(n−1)·Kl; all bᵢ=1 gives rank n | supports the statement | none |
| §4.2b Euler–Poincaré Checks beside the changed line | P¹ over 𝔽_q² viewed over 𝔽_q; closed point x^p−s over 𝔽_p(s) | two geometric components: 2+2=4; one geometric point: 2−1=1 against 2−p from residue-degree weights | agree with the Checks | none |
| Description: "#4355, on `main`, expands EtaleCohomologyFoundations F.0–F.6 … in two *Needs:* lines of §4.2b, which this pull request does not change" | rows 1–2 | the two lines are `main`'s | true | none |
| Description: "also edited by #4628 and #4629 … each of those heads conflicts with this one there"; "#4628 and #4629 conflict with `main` and do not contain it yet" | trial merges with `f5fdcf5` (#4628) and `1a9bcd5` (#4629) | conflicts at the *Needs:* lines of §§2.0 and 2.1; a third at the Kloosterman-sheaf *Needs:* line, where those heads lack F.3a: that one is theirs with `main` (neither contains the merged change) | true | none |
| Description: "#4396 contains `main` and merges with this head without conflict" | trial merge with `9cbf87e`; also #4186 `f733916`, #4189 `4b1f4ef`, #4349 `0ab8871`, #2772 `69e4207`, #5417 `60f5288` | 0 conflicts for #4396, #2772, #5417; 4 each for the other three, none in this README | true | none |
| Title "113" against description "113" | title; the description's breakdown | 95 citations + 18 statements of the consumer = 113 | agree | none |

The rows for the untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2b (Euler–Poincaré) | EtaleDualityAndPerverseSheaves §5.2 | yes, "Weights, Ext groups and affine detection" | yes: it states curveEulerPoincareSwan for a lisse sheaf on a curve | untouched by the change |
| §4.2b (Euler–Poincaré) | EtaleCohomologyFoundations F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.2b | yes, every id a heading | yes: base change (F.2.1, F.2.2, F.2.4), rational realization and coefficient change (F.4.5, F.4.6) | the changed citation; F.3a not listed and not used by this target |
| §4.2b (Euler–Poincaré) | ArithmeticGaloisRepresentations §§3.1, 3.7 | yes, "Finite wild image, breaks and the Swan conductor"; "Computations and Artin–Schreier characters" | yes, as earlier reviews read them | headings resolved this round |
| §4.2b (Kloosterman sheaves) | EtaleCohomologyFoundations, the same list with F.3a | yes | yes: F.2.3 local and universal local acyclicity, F.3a henselian traits and inertia, F.4.5 rational realization, F.10.2b geometric Frobenius through realization (opening statements read) | the changed citation |
| §4.2b (Kloosterman sheaves) | LefschetzPencilsAndVanishingCycles §§0.5–0.8 | yes: RΨ and RΦ; the specialization sequence; coefficient change and change of trait; adic and rational coefficients | yes, as earlier reviews read them | headings resolved this round |
| §4.2b (Kloosterman sheaves) | ArithmeticGaloisRepresentations §§3.1, 3.7 | yes | yes, as earlier reviews read them | — |
| §4.2b (Kloosterman sheaves) | DeligneWeightsAndPurity §§2.13, 7.12 | yes: weights of character sheaves; weight bounds for H^i_c over a finite field | yes, as earlier reviews read them | headings resolved this round |
| §4.2b (Kloosterman sheaves) | FourierDeligneTransform §§2.2–2.3, 2.5 | yes: character sheaves; their traces; Artin–Schreier sheaves | yes, as earlier reviews read them | headings resolved this round |

- Change read: 4 lines in the folder since `90aa369`; EtaleCohomologyFoundations, the supplier the change names, read at this head for the 30 ids.
- Source locators checked against the text: 1 (katz-gkm Theorem 4.1.1, the seeded target §4.2b, the only sampled target in the changed passages).
- Cross-roadmap citations resolved: 8 rows above; the citation resolver lists none as found nowhere.
- Pull request text: title and live description (181 lines), read where they name this roadmap: the paragraph on CongruenceSpectralGap and #4628, #4629 and #4355, the paragraphs on #4628 and #4629, and the sentence on the heads that do not contain `main`. No supplier is added or dropped by the change.
- Trial merges: 8 live heads; conflicts in this README with #4628 and #4629 only.
- Library declarations opened at the pin: the file of `Set.clippedBottom` is present (N02).
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed; the note on a bare `import Mathlib` is form only and not raised. Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing shared changes with these four lines. No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only, 2 passages (the two *Needs:* lines, lists of section ids) compared with 1 source (katz-gkm at Theorem 4.1.1), none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's counts of 113 declarations, 85 new units and 26 and 27 roadmaps were not recounted one by one; its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
