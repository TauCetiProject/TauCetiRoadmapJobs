# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at be62bee)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `055b6d5`, together with the pull request's title and description as they now stand. The change turns the contract gl-tempered-genericity into citations of AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.1.1 and adds the admissibility clause to the contract for AutomorphicSpectralTheory §0.52; both cited sections exist at this head and state what §§3.10, 3.11, 3.11a and 5.1a use, and the description agrees with the head on every point about this roadmap. No finding. Accepted, with one small correction (22 inherited supplier contracts stay declared) and one format note, neither blocking; one point is left for the human reviewers.

## C01 — Twenty-two supplier contracts of this roadmap stay as declared gaps

This pull request turns twelve of the roadmap's 34 gap declarations into citations and leaves 22 as they are on `main`, each a "must provide" paragraph in the supplier contracts (for example local-categories, local-bernstein, enhanced-packets, automorphic-spectrum, the five relative-comparison contracts). They are inherited, so they do not block. The repair is the same as for the twelve: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; or state it here when it is special to this roadmap.

## N01 — 215 locators still end with a line number of a private text extraction

For example "harris, Proposition 2.1 and proof, pp. 5–8; harris line 230–250" in §2.7. A reader holding the paper cannot use the line number; the theorem and printed page are enough. The contract paragraph this change adds for AL.3.3.11 carries none.

## Previous findings

- The report on `055b6d5` had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (the description counted seven of eleven contracts) — repaired: the description reads "twelve contracts become citations of new sections … Its other 22 contracts stay declared", which is the count at this head (34 on `main`, 22 here).
- Its C02 (admissibility in the §0.52 contract) — repaired: the contract paragraph reads "for an irreducible unitary σ, with admissible smooth vectors at finite places, of a reductive group over a characteristic-zero local field".
- Its C03 (declared gaps) — partly repaired: one more became a citation, 22 remain. Written again as C01.
- Its N01 (extraction line numbers) — not repaired: 215 remain. Written again as N01.
- The earlier question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a's use of it is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract for AL.3.3.11 with AL.3.1.1: a tempered irreducible GL_k(K) representation has a Whittaker functional for each nondegenerate character | k=1; k=2, ψ(au); k=3, ψ(a₁u₁₂+a₂u₂₃) | k=1: N trivial, functionals = π*, dimension 1. k=2: t=diag(a,1) carries ψ(u) to ψ(au). k=3: t=diag(a₁a₂,a₂,1) gives ratios a₁, a₂ | All nondegenerate characters torus-conjugate; agrees with AL.3.1.1 | none |
| Temperedness in the genericity clause is needed (negative control) | GL₂(F): trivial character; Steinberg | Trivial: unitary, not tempered, Whittaker space 0 (ψ_N nontrivial on N). Steinberg: tempered, Whittaker space of dimension 1 (both in the Checks of AL.3.1.1) | Clause not contradicted; hypothesis does work | none |
| §3.11a, split case: I_λ irreducible from AL.3.3.11 plus Rodier heredity | U(W)=GL₂(F), M the torus, τ⊗λ=χ₁⊗χ₂ unitary | Constituents all tempered, hence generic; heredity gives exactly 1 generic constituent of multiplicity 1; so 1 constituent. Check: χ₁×χ₂ reduces only at χ₁χ₂⁻¹=abs^(±1), never unitary | Agree | none |
| §3.10 route and *Needs:* at finite places | k≥1, dyadic K, both factors of split E | AL.3.3.11 is stated for every local field of characteristic zero and all n≥1; no residue-characteristic restriction; GL_0 handled directly in §3.10 | Covers the use | none |
| Contract for AutomorphicSpectralTheory §0.52 | hypothesis at finite places | §0.52 assumes admissible smooth vectors at finite places; the paragraph now says so | Agree | none |
| "The four contracts below" (AutomorphicLFunctionsAndLocalFactors) | count of its "must provide" paragraphs | factor-epsilon-identities, tempered-local-regularity, hermitian-global-values, global-mirabolic-norms: 4 | Agree | none |
| Description: "twelve contracts become citations … other 22 contracts stay declared" | gap paragraphs on `main` and at head | `main` 34, head 22, difference 12; gl-tempered-genericity occurs 0 times in the README | Agree | none |
| Description: "85 new units in 26 supplier roadmaps"; title "113"; this roadmap's row "§2.7a, §3.11a" | rows and units of its table; its own counts | 26 rows, units sum to 85; 95 citations + 18 closed by consumers = 113; headings added to this README: 2.7a, 3.11a and the contract heading for SmoothRepresentationsOfLocalGroupsPartII, which the description names as a new supplier | Consistent | none |

The rows for the roadmap's other statements stand as in the previous review, of `055b6d5`: no statement changed (the diff changes route sentences naming the supplier, *Needs:* lines, dependency lines and contract paragraphs).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.10 (route, Needs) | AutomorphicLFunctionsAndLocalFactors AL.3.3.11 | yes, at this head (new in this pull request) | yes | "they are generic", every local field of characteristic zero, `n≥1`; the route there derives it from SR.3.3, AL.3.3.9 and SR.5.2 |
| §3.10 (route, Needs) | AutomorphicLFunctionsAndLocalFactors AL.3.1.1 | yes, on `main` and at this head | yes | uniqueness, and independence of ψ by torus conjugacy |
| §3.11 (route, Needs), Layer 3 dependencies | AL.3.3.11 and AL.3.1.1 | yes | yes | as above |
| §3.11a (route, Needs) | AL.3.3.11; AL.3.1.1 | yes | yes | genericity of each tempered constituent; one-dimensional Whittaker space on each factor of M |
| §5.1a (route, Needs), Layer 5 dependencies | AL.3.3.11 and AL.3.1.1 | yes | yes | as above |
| Supplier contract (smoothing trace) | AutomorphicSpectralTheory §0.52 | yes, at this head | yes | admissibility at finite places now stated in the contract |

- Source locators checked against the text: 1 in changed passages (ggp Theorem 17.2, p. 68, ggp line 2398; the paragraph carries it over from the removed contract). Of the seeded sample, §3.10 falls in changed lines (route and *Needs:*); the other sampled targets are untouched.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved: AL.3.3.11 (absent on `main`, present at this head), AL.3.1.1 (on `main`), AutomorphicSpectralTheory §0.52, SmoothRepresentationsOfLocalGroupsPartII §3.7 (on `main`).
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base 0 headings removed, 3 added; no layer removed, retitled or added; 0 Lean declarations changed.
- Pull request text: the whole description was read (title, prose, table of new units, the notes on suppliers named for the first time and on the conflict with #4352); every sentence about this roadmap agrees with the head. No file outside `TauCetiRoadmap/` changes.
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. #4352 conflicts on the downstream-consumers entry, and the description states the conflict and its resolution; #5417 merges cleanly; no cited id is dropped. Of the ids this pull request adds that another open pull request adds too, this README cites SmoothRepresentationsOfLocalGroups §SR.5.4 (also added by #5277): the second to merge renumbers its addition and its citations.
- Source independence: changed passages only; 1 passage (the new contract paragraph for AL.3.3.11) compared with 2 sources (ggp, zhang-period), none shared; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- Rodier's paper and Mœglin–Waldspurger's paper, which bp-arch cites for Proposition 4.8.1(i), are not in the manifest and were not read; the README cites bp-arch only.
- xue-bessel is waived; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
