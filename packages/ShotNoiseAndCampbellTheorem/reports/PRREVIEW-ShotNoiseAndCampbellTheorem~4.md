# Review of ShotNoiseAndCampbellTheorem (pull request #3204 at 5b2388b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 54 lines changed since 5aeb826; the previous review had no finding, and its one format note (the Summary's "characteristic functions" against the single frequency of 1.9) is repaired by the sentence added to 1.9. The new counterexample in Convention 2, the added `§2.1` dependencies, the corrected contract for the library's Campbell formula and the new PaperLib credits were each recomputed or opened and hold. There are no small corrections and one format note; two points are recorded for the human reviewers.

## N01 — One line of 1.9 runs past the README's wrap

In 1.9, the line that begins "`exp(−½ u² ∫ f² dΛ)` at every real frequency" (line 313) carries "(Proved here.) Route. Reduce to measurable `f` …" on the same line and is 158 characters long, where the rest of the README wraps at 100. Breaking it before "(Proved here.)" would restore the wrap.

## Previous findings

- The previous review, of 5aeb826, had no finding (R01 of the review before it stays repaired: 1.6–1.9 are stated for any intensity and are untouched by this change).
- Its format note N01 — repaired: "The statement is at frequency one; applied to `u f`, which satisfies the same hypotheses, it gives the limit `exp(−½ u² ∫ f² dΛ)` at every real frequency `u`." (1.9), and the Summary now names the hypotheses on `f`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Convention 2, counting measures (changed) | measurable `f`, `Σ_i δ_{x_i}`; two points, trivial σ-algebra, `f(a) = 0`, `f(b) = 1`, measure `δ_a + δ_b` | `∫⁻ ‖f‖ = Σ ‖f(x_i)‖`, integral `Σ f(x_i)`; `{a}`, `{b}` have outer value 2, only null set ∅, measurable functions constant, `f` not a.e. strongly measurable, Bochner value 0, family sum 1 | holds; measurability needed | none |
| 1.9, frequency sentence (changed) | `f = 1_B`, Λ(B) = 1, frequency `u`; `u = 0` | `∫ u f dN = u ∫ f dN` always; exponent `λ(e^{iu/√λ} − 1 − iu/√λ) → −u²/2`, limit `e^{−u²/2}` = `exp(−½ ∫ (u f)²)`; 1 = 1 | holds; `u f ∈ L¹ ∩ L²` | none |
| Summary, Gaussian-limit clause (changed) | against 1.9 and `tendsto_cexp_standardized_poissonIntegral` | hypotheses `Integrable f Λ`, `MemLp f 2 Λ` on both sides; `x^{−1/2}` on (0,1) shows the square-integrability clause is needed | agree | none |
| 2.2, 2.3, 3.1, 3.2 `*Needs:*` with §2.1 (changed) | each route read | each uses `markedShotNoise` and, in 2.2, 2.3, 3.2, the kernel `f_t` and reflection of 2.1; 3.1 uses the definition only | true; no cycle (2.1 needs 1.6 only) | none |
| Layer 2 and 3 Dependencies lines (changed) | against the four `*Needs:*` lines | 2.2: 1.7, 2.1; 2.3: 1.8, 2.1; 3.1: 2.1, mapping, uniqueness; 3.2: 1.4, 1.9, 2.1 | agree | none |
| Contract for `MeasureTheory.Measure.lintegral_intensity` (changed) | declaration at the pin | hypotheses `AEMeasurable N P`, `AEMeasurable f (intensity P N)`, `f : X → ℝ≥0∞`; conclusion `∫⁻ f ∂intensity = ∫⁻ ∫⁻ f ∂N ω ∂P` | contract now exact | none |
| Scope, PaperLib shot-noise field (changed) | `memLp_two_shotNoise`, `covariance_shotNoise` at 6fbdced1b | both carry `[SigmaFinite Λ]`, measurable slices, each slice integrable and its square integrable; the mean pair carries no `SigmaFinite` | as described | none |
| Scope, PaperLib Gaussian limit (new) | `tendstoInDistribution_pi_gaussianReal_of_pi_poissonMeasure` at 6fbdced1b | product of independent Poisson laws, rates → ∞ coordinatewise, each coordinate minus its rate over the root of its rate, limit `Measure.pi` of `gaussianReal 0 1`; file has no cumulant, integral or stationarity statement | as described | none |
| `Suggested.lean` module docstring (changed) | against Convention 2 | "for measurable `g` and a realization that is a sum of point masses" matches the corrected convention | agree | none |

The rows for the untouched statements stand as in the previous review, of `5aeb826`.

No changed passage cites another roadmap, so there is no supplier citation to tabulate; the three boundary citations of Scope are untouched.

- Source locators: none added or changed by the diff; the seeded sample falls in changed text only through the `*Needs:*` lines of 2.2, 2.3, 3.1 and 3.2, which carry no source locator.
- Library declarations opened at the pins: 1 (`MeasureTheory.Measure.lintegral_intensity` in `TauCeti/Probability/RandomMeasure/Intensity.lean`).
- PaperLib declarations opened at commit 6fbdced1b: 5 (the four shot-noise theorems of `MarkedThinning.lean` and the Gaussian limit of `PoissonGaussianLimit.lean`, with that file's list of theorems).
- Automatic checks: all passed (the only note is the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. No change outside the folder against main.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (eleven theorems); the diff changes its module docstring only, so the twelve elaborated types are those compared in the previous review.
- Text of the pull request: title and description agree with this head (eleven theorems, one definition, the PaperLib files and the Gaussian-limit credit as in Scope, no roadmap supplier).

Overlap check: read SpatialPointProcessFoundations (main and its open revision), PointProcesses, SpatialCoxAndClusterProcesses (open), QueueingNetworksAndReversibility, PointProcessLikelihood (main) as in the previous review; the change touches no shared object, and the owners stand as recorded there: intensity and Laplace functional of a Poisson random measure, SpatialPointProcessFoundations §5.1–5.2 and the library; moments of nonnegative shot-noise fields in `[0, ∞]`, SpatialCoxAndClusterProcesses §4.1.

Source independence: changed passages only; 4 passages compared with 2 sources (Last–Penrose, PaperLib), none shared; largest share Last–Penrose, 7 of 8 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: Layers 1–2 are the Poisson integral calculus of Last–Penrose (2017), Propositions 2.7, 12.1, 15.13 and Lemma 12.2, going back to Campbell (1909); the worked example is the Poisson representation Popov (2024) uses for transience of M/G/∞ queues. Rests on the README's references and both texts as read.

## Not verifiable

- none (the Scope sentence on what PaperLib lacks is now limited to the files it names, and those were read).

## Source issues

- none

## For the human reviewers

- **Licence.** Last–Penrose was read in the authors' version of 21 August 2017 from an author's institutional page; its title page prohibits commercial reproduction. The README uses locators only (References).
- **Licence.** PaperLib (google-deepmind/formal-papers, Apache 2.0) proves analogues of 1.4–1.7; the names, binders and hypothesis forms in `TauCetiRoadmap/ShotNoiseAndCampbellTheorem/Suggested.lean` differ from its declarations, and the README credits it in Scope.
