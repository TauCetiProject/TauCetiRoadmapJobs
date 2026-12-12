# Review of MatroidHodgeTheory (pull request #5471 at 39dff0c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `07eae20`: one row label of the foundations table. The format note of the previous review is repaired, the new label names exactly what the four cited supplier sections state, and the repair introduces no new problem. Accepted with no finding, no small correction and no format note; the two standing points remain for a human to decide.

## Previous findings

- N01 — repaired: the row now reads "Tutte and characteristic polynomials, independent-set and broken-circuit counts | TuttePolynomialAndArrangements §§1.1, 1.5, 2.1–2.2" (line 14). The previous report had no finding or small correction.

## Supplier citations of the changed passages

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations table | TuttePolynomialAndArrangements §1.1 | yes, on main: "The Tutte polynomial" | yes | the rank generating function `T_M(x,y)`; the label's "Tutte … polynomials" |
| Foundations table | TuttePolynomialAndArrangements §1.5 | yes, on main: "Bases and independent sets" | yes | `T_M(2,1)` is the number of independent sets; the label's "independent-set … counts" |
| Foundations table | TuttePolynomialAndArrangements §2.1 | yes, on main: "The characteristic polynomial of a matroid" | yes | Whitney's form of `χ_M`; the label's "characteristic polynomials" |
| Foundations table | TuttePolynomialAndArrangements §2.2 | yes, on main: "Broken circuits" | yes | the number of `i`-element sets without a broken circuit is `(−1)^i [q^(r−i)] χ_M`; the label's "broken-circuit counts" |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.3's comparison with the supplier the new label names: `I_M(1)=T_M(2,1)` and `T_M(x,1)=Σ i_k (x−1)^(r−k)` | `U_(2,4)` with the supplier's `T = x²+2x+y²+2y`; a single loop, `T = y` | `T(2,1)=4+4+1+2=11=1+4+6`; `(x−1)²+4(x−1)+6 = x²+2x+3 = T(x,1)`; loop: `T(x,1)=1=i_0`, `r=0` | both sides agree; §1.5 is the owner of the count, as the label says | none |
| The row label against the four cited sections | each noun of the label against one section heading | Tutte ↔ §1.1; independent-set counts ↔ §1.5; characteristic ↔ §2.1; broken-circuit counts ↔ §2.2 | every noun has its section and every section its noun | none |

The diff changes no statement. Rows for the untouched statements stand as in the previous review, of `07eae20`.

- Source locators checked against the text: 0 new; the changed line carries no source locator, and the seeded sample (1.1–3.3) lies wholly in untouched text.
- Library declarations opened: none new; `Suggested.lean` is unchanged since `07eae20`.
- Cross-roadmap citations resolved: 4 (table above), all in TuttePolynomialAndArrangements on main; every other mention of that roadmap in the README (§3.1, §3.3, "Checks and native signatures") cites sections within §§1.1, 1.5, 2.1–2.2.
- Duplication and overlap: the change adds no object; the one other open pull request that changes this folder merges cleanly with this one; no id cited is dropped by an open pull request.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `TauCetiRoadmap/MatroidHodgeTheory/Suggested.lean` elaborates with seven `sorry` warnings and nothing else; no `set_option`, no sorry'd data. Automatic checks: all passed; nothing outside the folder changes.
- Record and pull request text: no layer or item of the README at the merge base is removed or retitled; the title and description agree with this head, and the description's last paragraph states this change (the row label, README only).

Overlap check: read MatroidZetaFunctions, MatroidOptimization, TuttePolynomialAndArrangements (main), MatroidKazhdanLusztigPolynomials and MatroidIntersectionCohomology (open); nothing shared with the change: the Tutte polynomial, its independent-set evaluation, the characteristic polynomial and broken circuits are owned by TuttePolynomialAndArrangements §§1.1, 1.5, 2.1–2.2 and only cited here.

Source independence: changed passages only; 1 changed passage (a table row label of nine words, standard names) compared with 1 source (AHK), none shared; largest share AHK, every theorem locator of the README; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings, the Heron–Rota–Welsh log-concavity (Theorem 9.9(1)–(2)) and the Mason–Welsh log-concavity of independent-set numbers (Theorem 9.9(3)). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- Lenz's paper and Brylawski's paper: not read; the README gives them as references of AHK and does not rely on their text.
- The description's statements about an external review and the hosted build run: no record of them is in the repository; the file was elaborated here instead.

## Source issues

- none

## For the human reviewers

- Scope/arrangement: the roadmap rests on one source, AHK (arXiv:1511.02888v2); §3.3 states its Theorem 9.9(3) with a proof route the README writes out itself. Standing point from the earlier reviews.
- Credit: the README's last section credits "Original drafting assistance: **sol 6.1**" (`TauCetiRoadmap/MatroidHodgeTheory/README.md`, "Source and credits"); whether such a credit belongs in a roadmap is a project decision.
