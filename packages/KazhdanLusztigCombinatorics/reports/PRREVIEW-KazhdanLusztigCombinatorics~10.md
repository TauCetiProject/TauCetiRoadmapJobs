# Review of KazhdanLusztigCombinatorics (pull request #5472 at cd29f3e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `f956573`. Accepted: no finding. The previous review's two small corrections and its format note are all repaired: the four new Lean declarations (`QConditions`, `exists_unique_Q`, `Q_constant`, `Q_coeff_eq_zero`) say what §1.4 says, with the sign convention, the support and the strict half-degree bound as in the README, and each was rechecked by hand on the diagonal, on covers and on a length-two interval. No small correction and no format note; the book carrying most of the locators still could not be read, which is left to the human reviewers.

## Previous findings

The previous report had no finding (R); its other remarks are accounted for here.

- C01 — repaired: `Suggested.lean` now ends with `QConditions` (support and both signed convolution identities), `exists_unique_Q`, `Q_constant` and `Q_coeff_eq_zero`; the module docstring and the `*Needs:*` paragraph of §1.4 name them.
- C02 — repaired: the opening sentence reads "including the inverse family of §1.4" and the ownership paragraph "R/P families and the inverse family of §1.4".
- N01 — repaired: the two process sentences are replaced by "It is self-contained and cites no inverse-KL theorem"; the first line of §1.4 has `ℤ[q]`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `QConditions` against the two displayed identities of §1.4 | unfolding; `u=v`; cover `u<v` | `intervalConvolution cs F Q u v = Σ_(u≤a≤v) F(u,a)Q(a,v)`, `F(a,b)=(−1)^(ℓ(b)−ℓ(a))P(a,b)`: the README's left identity; second clause its right one. `u=v`: `P(u,u)Q(u,u)=1`. Cover: `Q−P=0` | same statement; natural subtraction only at `a≤b`, where `ℓ(a)≤ℓ(b)` | none |
| `exists_unique_Q` | diagonal; cover; `e<s₁s₂`; wrong model `Q=J` | Left identity is unit-triangular on each finite interval: `Q(u,u)=1`, cover `Q=P=1`, `e<s₁s₂`: `1−1−1+Q=0`, `Q=1`. `Q=J` gives `−1` on a cover, failing the identity | true; existence is `Q=εJ` of §1.4, extended by zero | none |
| `Q_constant` | diagonal; cover; `e<s₁s₂`; S₄ `1324<3412` | `1`; `1`; `1`; `Q=1+q`, constant term 1. General: `P(0)=ζ`, `μ=ε`, `Q(0)=ε²=1` | true; needs `hR`, `hP` (fails for arbitrary unit-diagonal P) | none |
| `Q_coeff_eq_zero` | cover (d=1); `e<s₁s₂` (d=2); S₄ `1324<3412` (d=3); `u=v` | d=1: `i≥1`, `Q=1`, coefficient 0. d=2: `i≥1`, `Q=1`. d=3: `i≥2`, `Q=1+q`, zero. `u=v` would give `coeff 0=1≠0`: excluded by `hne` | true; `hi` is the README's `2i≥d(u,v)`, `hne` is needed | none |
| Sentence "The two-sided convolution conditions fix the signed inverse convention" (§1.4 `*Needs:*`) | cover | with the sign, `Q=+P=1`; without it `Q=−1` | true | none |

Rows for the untouched statements stand as in the previous review, of `f956573`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | no other roadmap | n/a | n/a | the changed `*Needs:*` paragraph names §§1.1–1.3 of this roadmap and Mathlib only |

- Source locators checked against the text: 0; the changed passages add no locator (§1.4 keeps its two section references into Björner–Brenti, not readable; D93 is not cited there).
- Library declarations opened at the pin: none new; the added Lean uses `CoxeterSystem.BruhatLE`, `CoxeterSystem.length` and the file's own `intervalConvolution`, `RConditions`, `PConditions`.
- Elaboration of `TauCetiRoadmap/KazhdanLusztigCombinatorics/Suggested.lean`: nine `sorry` warnings, nothing else. The elaborated types of the four new declarations carry every binder (`cs`, `R`, `P`, `Q`, `hR`, `hP`, `hQ`, `huv`, `hne`, `hi`); no section variable is lost.
- One-tactic probe on a scratch copy (`simp` with `QConditions` unfolded, `rfl`, `simp_all`, `exact P_constant …`): none of the three new theorems closes. No padding.
- Headline check: every statement of §1.4's acceptance paragraph that needs no further carrier is now in Lean (uniqueness with both identities, constant coefficient, bound); the strict-chain formula stays a README proof target, as the `*Needs:*` paragraph says.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Record: no layer or unit of the README at the merge base is removed or retitled; nothing changed outside the folder; the other open pull request touching this folder merges cleanly with this one.
- Pull request text read against this head: "changes README.md and Suggested.lean", the four declaration names, the opening and ownership clauses and "uses ℤ[q]" all agree with the diff; nothing unstated.
- Overlap check: read RootSystems, MatroidKazhdanLusztigPolynomials, SpringerResolutionAndCharacteristicCycles; nothing shared (the matroid roadmap cites an inverse polynomial of matroids, a different family; no roadmap on main or open declares `QConditions` or states inverse Kazhdan–Lusztig polynomials of Coxeter groups).

Source independence: changed passages only; 0 passages compared with sources (the changed sentences are the roadmap's own description of its Lean targets and cite no source); largest share Björner–Brenti 2005, 21 of 25 locators; its text and table of contents could not be read; the diff adds, removes and reorders no layer.

Research link: Layer 1 constructs the R and P polynomials of Kazhdan–Lusztig 1979 and now their incidence inverses; Layer 2 is Deodhar 1985 and Dyer 1993; Layer 3 the lattice-path formula of Brenti 1998, as the README's references give them. SpringerResolutionAndCharacteristicCycles §11.3 on main uses `P_(x,y)(1)` (its README).

## Not verifiable

- The section references of §1.4 into Björner–Brenti, *Combinatorics of Coxeter Groups* (§5.1, §2.7): the text is not among the sources held for this roadmap. The statements of §1.4 do not rest on them: they follow from §§1.1–1.3.
- Wording and arrangement against that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries 21 of 25 locators and could not be read legally: the wording of §1.4 was not compared with it. §1.4 credits no source for the inverse family and derives it in place.
