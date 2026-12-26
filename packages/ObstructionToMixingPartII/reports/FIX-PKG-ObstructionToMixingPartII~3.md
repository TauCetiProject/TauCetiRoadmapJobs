# FIX-PKG-ObstructionToMixingPartII~3

The review REV-PKG-ObstructionToMixingPartII~2 has one finding (F01), two small corrections (C01, C02) and two format notes (N01, N02). All five are right and applied. Its "For the human reviewers" section lists no finding, and nothing was changed because of it.

## F01 (P2) — applied

Old → new: on every `*Needs:*` line and in the Dependencies paragraphs of Layers 2–4, `ObstructionToMixing 1.1; ObstructionToMixing 1.2; …` → `ObstructionToMixing §1.1; ObstructionToMixing §1.2; …`. That is 47 needs items (2.8, 2.9, 2.10, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21) and 47 Dependencies items. The Conventions item "Citing the roadmaps read from their designs" drops ObstructionToMixing from its list. Its examples become `SimultaneousArithmeticRealization 1.3` (Up and Close there, not 1.3 here), and it adds one sentence saying that ObstructionToMixing carries the sign.

Verified. `roadmaps list` shows ObstructionToMixing as the open roadmap pull request that adds its folder, at head f5caab5. Before the edit, `gate --sections` named only PressureLawsAndTaggedPacketsPartIV and ActivationOfProjectedProductsPartII as read at open heads. After it, the gate names ObstructionToMixing at f5caab5 as well, with 0 findings.

As a negative control, I changed one id to `ObstructionToMixing §5.97` on a scratch copy. The gate then reported `UNRESOLVED: … ObstructionToMixing §5.97: not in the README`, which shows that the signed ids are now read against that head. All 18 cited ids exist at f5caab5, and each states what the section uses; the table below gives one row per citation.

The script that did the signing touched only `*Needs:*` lines and the paragraphs under `### Dependencies`, and only ids written `ObstructionToMixing <k.n>` with no sign. Every other citation of ObstructionToMixing (Conventions, routes, Scope and ownership, supplier contracts) already carried `§`. After the edit, no bare `ObstructionToMixing <id>` remains anywhere in the README.

Pattern. I checked the remaining bare forms, SimultaneousArithmeticRealization, HyperfiniteLengthCategories and its Parts II and III. None of them is on main or in an open roadmap pull request: `roadmaps list` and the citation leads say so. They stay bare, as the review asks. `Suggested.lean` cites no section in that form.

## C01 (small correction) — applied

Old → new, two places in 1.1:
- The sentence after the needs line: "quantifies over actions and asks" → "quantifies over actions of the internal stock of an internal stage p, with L the real of p, and asks".
- The Check "Gates may vanish": "that ObstructionToMixingPartIII assumes," → "that ObstructionToMixingPartIII assumes of the internal stock of an internal stage p (L the real of p, as above),".

Verified against ObstructionToMixingPartIII §4.11 (its accepted board design). There, a console is an action of host(p) = ★(stock_p) with ker ρ.gate(★g) = ⊥ for every internal table g with ★(Ready(1/L_p, g)), where p is an internal stage and L_p its real. These two sentences of 1.1 are the only places in the section where L appears.

## C02 (small correction) — applied

Old → new, in the Check "The weight hypothesis cannot be dropped" of 1.7:
- old: "A valid block with nonempty columns and lanes has groups with members (its covers)";
- new: "A valid block with nonempty columns and lanes also has rows, by the row clause of ActivationOfProjectedProductsPartII §4.14(c), whose left side (1 − q)·#I·(1 + t)^(#axes)·(…) is then positive (0 < q < 1 and 0 < t); its groups x(i, j), y(r, i) and z(r, j) then exist and have members (its covers)".

Verified at the head 63c359e of ActivationOfProjectedProductsPartII. A block valid at M has "if J is nonempty, (1 − q)·#I·(1 + t)^(#axes)·(1 + (R_y/R_x)^(d+2)/t^(d+1)) ≤ #R", with 0 < t ≤ P. A valid specification has 0 < q ≤ 10⁻⁶. The Check is about every valid certificate, not only cert(h), so I wrote (1 + t)^(#axes) and not the seventh power.

## N01 (format note) — applied

Old → new: the Check "Gates may vanish" of 1.1 ends "… ready at 1/L by 3.15 and transfer (HyperfiniteLengthCategories §2.5)". It now continues "; 3.15, a later section, is used by this Check only, and 1.1 does not need it."

I did not add 3.15 to the needs line of 1.1. That would make Layer 1 stand behind Layer 3 in the schedule, though no statement of 1.1 uses 3.15. No cycle would arise (3.15 → 3.14 → 1.3 and 3.11–3.13, and none of these needs 1.1), but the edge would be false for scheduling.

Pattern. A scan of every section found two other mentions of own ids that are missing from the needs lines:
- In 1.2, a Check remarks "this is why the additivity of 1.1 is asked only where the sum is again a scalar".
- In 2.8, a Check remarks "which is what makes the layers weigh the same in 3.12".

Both are pointers to the place where a fact is used, not inputs, so they stay prose.

## N02 (format note) — applied

Old → new in `sources.toml`, OAI26lib:
- `locator`: "…; each section names its files and declarations" → "…; each section names its files and declarations; and Geo/Relative (relative) with Production (production), for the headline of ObstructionToMixingPartIII named under Downstream consumers".
- `cited_for` gains "Downstream consumers".

I opened both files in the sources cache at commit 25d68c0. Geo/Relative.lean declares `theorem relative (sam : NeedsSampling) : Goal` (OAI26lib, Geo/Relative.lean line 56 of the extraction). Production.lean's `production` applies `Geo.relative` (line 41 of that extraction). So the README's sentence "(OAI26lib Geo/Relative.lean, relative, applied in Production.lean, production)" holds, and the manifest's note that every file named in the locator was read at that commit stays true. The locator is now 589 characters long.

## Supplier citations of the changed sections

All 18 ObstructionToMixing sections were read at the head f5caab5 of its open roadmap pull request. ActivationOfProjectedProductsPartII was read at 63c359e and PressureLawsAndTaggedPacketsPartIV at 9924448. SimultaneousArithmeticRealization was read in its four board design submissions (82ffd1f, d96a925, 0a2018a, 0ddc6b2), whose Layer 1 differs only in the sign of one citation. The HyperfiniteLengthCategories family was read in its accepted board designs (base fb1bb0e, Part II 18aea6d, Part III 9c06a14).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8, 2.9, 2.10, 3.12, 4.16 | ObstructionToMixing §1.1 | open pull request, head f5caab5 | yes | stages with L ≤ e^n, e(p) with zmin = e^L, M = exp(L^20), ε = exp(−L^30); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (c) (s^(−10000))^d ≤ zmin |
| 2.8, 2.9 | ObstructionToMixing §1.2 | open pull request, head f5caab5 | yes | shapes with n_i ≤ full_i ≤ spec, moves |
| 2.8, 2.9, 3.13, 4.21 | ObstructionToMixing §1.3 | open pull request, head f5caab5 | yes | the dials P and B; (c) P, B ∈ [3/2, 5/2] |
| 4.16 | ObstructionToMixing §1.5 | open pull request, head f5caab5 | yes | lanes = 2^(bits + 4cat) and price = lanes·B^d/P^(d+8) |
| 4.16, 4.19 | ObstructionToMixing §1.6 | open pull request, head f5caab5 | yes | unit, signal, count; (a) Close(N^(−58), price, unit) fog-free and Close(10^6·N^(−40), price, unit) for all; (c) the full-fog bound N^(−43) |
| 2.8, 4.16, 4.20 | ObstructionToMixing §1.7 | open pull request, head f5caab5 | yes | (a) frequencies with the product formula; (b) Close for floors and ceilings when 1 ≤ (a/2)·x, and y/2 ≤ x ≤ 2y for a ≤ 1/2 |
| 2.8, 2.9 | ObstructionToMixing §2.8 | open pull request, head f5caab5 | yes | boards, pending hues, push(i, k) = min(n_i + k, full_i) |
| 2.8, 2.10, 4.20, 4.21 | ObstructionToMixing §3.13 | open pull request, head f5caab5 | yes | rises; (a) t ≥ 1/(100d), (1 + t)·P(src) = P(dst), h·B(src) = B(dst), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.10 | ObstructionToMixing §3.14 | open pull request, head f5caab5 | yes | cut, span, side, target, T; (b) side·K = band·h/(1 + t), target/2 ≤ T ≤ target |
| 2.10, 4.20, 4.21 | ObstructionToMixing §3.15 | open pull request, head f5caab5 | yes | rows, R, C, good; Close(s^500, C, R/(1 + t)^8), rows·R ≤ 2I, Close(A^(−38), (good/I)·price(src), price(dst)) |
| 2.10 | ObstructionToMixing §3.17 | open pull request, head f5caab5 | yes | Pass = [0, bypass), RID, YID = [0, T)^d |
| 2.10, 4.20 | ObstructionToMixing §3.18 | open pull request, head f5caab5 | yes | cy, keepX, keepZ; (a) the bound on y-centres by (1 − cut)·u/2 |
| 4.20, 4.21 | ObstructionToMixing §4.19 | open pull request, head f5caab5 | yes | fine n ≥ s^(−450); (a) Close(s^300) for both retentions |
| 4.20, 4.21 | ObstructionToMixing §4.20 | open pull request, head f5caab5 | yes | suites, Regular; (a) a regular suite exists for fine n ≤ s^(−10000) |
| 4.20, 4.21 | ObstructionToMixing §4.21 | open pull request, head f5caab5 | yes | Good(S, a, x); (a) frequency of points not good at most A^(−120) for a regular suite |
| 2.8, 2.9, 2.10, 4.16, 4.20 | ObstructionToMixing §5.24 | open pull request, head f5caab5 | yes | blocks, block(s, i), steps with target push(s, i, 1); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 2.8, 2.10, 4.16, 4.20, 4.21 | ObstructionToMixing §5.26 | open pull request, head f5caab5 | yes | media, Lanes, cylinders; (c) source and target cylinders with a common pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.20 | ObstructionToMixing §5.27 | open pull request, head f5caab5 | yes | (c) passes and the chart of a cylinder; (d) for every medium |
| 1.7, 2.9, 2.10, 4.20 | ActivationOfProjectedProductsPartII §4.14 | open pull request, head 63c359e | yes | (a) problems; (c) specifications (0 < q ≤ 10⁻⁶), blocks with the row clause, certificates, claims; (e) knots |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open pull request, head 9924448 | yes | the angular measure with density c·‖dir x‖^(−(d+2)); (b) 0 < mass(K) ≤ 1 |
| 1.1, 2.9, 2.10 | SimultaneousArithmeticRealization 1.1 | board design submissions (Layer 1 identical) | yes | (a) environments and Valid; (e) stocks, place, Fits |
| 1.1, 1.7 | SimultaneousArithmeticRealization 1.2 | board design submissions (Layer 1 identical) | yes | (a) tables, signed cell tables, scalars; (b) Missing; (c) Vote and Square; (e) activation(G, h), mass, Ready |
| 1.7, 2.8, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | SimultaneousArithmeticRealization 1.3 | board design submissions (Layer 1 identical) | yes | Up and Close, 0 ≤ x ≤ e^a·y, with their calculus |
| 1.7 | SimultaneousArithmeticRealization 1.4 | board design submissions (Layer 1 identical) | yes | cones of sectors of good cells and bricks; positive payloads |
| 1.7 | SimultaneousArithmeticRealization 1.5 | board design submissions (Layer 1 identical) | yes | (b) factor·V/z^(d+8) = dens(√d·z)·V·ε^6; (c) Close(s^498, mass(cellSector x), factor·payload(x)) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | board design submissions (Layer 1 identical) | yes | (g) the range of q_∗ at a nonzero entry of a signed cell table of a stock with Fits |
| 1.1 | HyperfiniteLengthCategories 2.4 | board design, heading "Germs at bounded support; internal types" | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | board design, heading "Transfer and the quotation" | yes | transfer and ★ |
| 1.1 | HyperfiniteLengthCategories 4.9 | board design, heading "Spaces, laws, plots, legal elements" | yes | legal elements |
| 1.1 | HyperfiniteLengthCategories 4.10 | board design, heading "Legality on internal types" | yes | legality of scalar and gate |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design, heading "The horizon and the scales" | yes | scales |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | board design, heading "Signatures" | yes | signatures |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | board design, heading "Length categories at a scale" | yes | length categories at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | board design, heading "Objects, elements and subobjects" | yes | (c) dim U = 0 if and only if U = ⊥, dim X = dim ⊤ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | board design, heading "Maps, images and kernels" | yes | (a) maps; (b) ker f = f⁻¹(⊥) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, activity for the internal stock of an internal stage p at 1/L (C01) | the least stage n = 2^40, L = A^10000; the reading of ObstructionToMixingPartIII §4.11 | stock(p) has e(p)'s d = n^200 (2.10(c), Fits), so S = ★stock(p) and e = ★e(p) are data of 1.1; s = exp(−n^40) ≤ 1/L because log L ≤ n = 2^40 < n^40 = 2^1600, so tol = 1/L meets s ≤ tol of 1.7(c) | true; the hypothesis is the one §4.11 states | the clause added |
| 1.1, Check "Gates may vanish" | V = 0; dim V = 1 with a ready g; a stock with no ready table | V = 0: dim ⊤ = 0 gives ⊤ = ⊥, so ker 0 = ⊤ = ⊥ and the zero action is active. dim V = 1: dim ⊤ = 1 ≠ 0 = dim ⊥, and ker 0 = 0⁻¹(⊥) = ⊤ ≠ ⊥, so not active. No ready g: the condition is empty | holds in all three cases | none beyond C01, N01 |
| 1.1, N01 forward use of 3.15 | the needs chain of 3.15 | 3.15 → 3.14 → {1.3, 3.11, 3.12, 3.13}; 3.11 → {1.3, 1.4, 2.8–2.10}; 3.12 → {1.4, 1.7, 2.8–2.10}; 1.7 → 1.3–1.6; 1.3–1.6 and 2.8–2.10 need no 1.1 | no cycle; a needs edge 1.1 → 3.15 would still be false for scheduling | Check-only sentence |
| 1.7, Check, row clause (C02) | #I = 1, J nonempty, t = 1/2, #axes = 7, q = 10^(−12); I or J empty | (1 − 10^(−12))·1·(3/2)^7·(1 + …) ≥ (3/2)^8 ≈ 25.6 > 0, so #R ≥ 26 ≥ 1. With I or J empty, the block's claim #I·#J·dens(R_x)·Π w = 0 | every block with I and J nonempty has a row r, hence groups y(r, i) and z(r, j) with members (bx(j) ∋ C(j), by ∋ D, bz(j) ∋ C(j) + D, positive widths), hence an edge, which activation(0, h) lacks; every valid certificate claims 0 | clause added; (1 + t)^(#axes), not ^7, since the Check covers every valid certificate |
| 1.7, Check, the other side | tol = 1/2, D = {ρ}, h = 0 | (1 − 1/2)·log 2·mass(h) > 0, as mass(h) is a sum of sector masses, each in (0, 1] (PressureLawsAndTaggedPacketsPartIV §5.10(b)), over a nonempty set of slots (Fits) | 0 < positive: the table 0 is not ready | none |
| Conventions, the new example | SimultaneousArithmeticRealization 1.3 against 1.3 here | the supplier's heading 1.3 is "Logarithmic comparison", with Up(a, x, y) = 0 ≤ x ≤ e^a·y; 1.3 here is "Pieces, panels and packs" | true; the two sections share the id and differ in subject, which is what the example illustrates | example replaced |
| F01, the signed needs lines | each of the 94 items | depcheck 156 roadmaps, 814 edges, 0 problems, before and after; sections: ObstructionToMixing read at f5caab5, 0 findings; with §5.97: 1 UNRESOLVED | same edges, now also read section by section | none |
| N02, Geo/Relative and Production | the two cached files at 25d68c0 | `theorem relative (sam : NeedsSampling) : Goal`; `production` uses `Geo.relative (fun c V => SAM.sampling c V)` | the README's sentence on the headline of ObstructionToMixingPartIII matches the files | locator and cited_for extended |

## Checks run

- Elaboration: from the content checkout, `lake env lean` on `packages/ObstructionToMixingPartII/Suggested.lean` exits 0 with no output. The file is unchanged (byte-identical to the committed one): one import, a module docstring, an empty namespace and no declaration. The `#check @` comparison therefore has nothing to compare; I did not run it, and nothing changed.
- Dependency check (`gate --depcheck … --movable`):

  ```text
  depcheck: 156 roadmaps, 814 edges, 0 problem(s)
  ```

  It gives the same line on the README before the repair. No UPWARD, CYCLE or `moved:` line.
- Section check (`gate --sections`), after the repair:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); ObstructionToMixing (#9253 at f5caab5)
  sections: 0 finding(s) against d55cfc7931fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  Before the repair, the same check named only the first two heads, with 0 findings. On a scratch copy with one id changed to `ObstructionToMixing §5.97`, it reported 1 finding: `UNRESOLVED: … ObstructionToMixing §5.97: not in the README`.
- The worker's own checks, run locally:
  - the sign check of the needs and Dependencies lines: 0 problems;
  - the additions check: 0 problems (`additions.json` is `{"additions": []}`, and the plan has no `gaps`);
  - the manifest check on `sources.toml`: 0 problems;
  - the README scans: no LaTeX, no process residue, no pull-request numbers, no private paths. The scan for Lean imports, applied to the README's text, reports "no import line", which is expected for a README.

## For the maintainer

- The README now cites ObstructionToMixing with the section sign, so its needs lines depend section by section on that roadmap's open pull request at f5caab5. If that pull request renumbers a cited section before it merges, the section check will report it here.
- SimultaneousArithmeticRealization and the HyperfiniteLengthCategories family are still cited by name and bare id. Neither is on main or in an open roadmap pull request. When their packages become roadmap pull requests, signing those citations is the same repair as F01; the Conventions item names them.
- SimultaneousArithmeticRealization has a fourth design submission on the board (0ddc6b2) besides the three named in the earlier repair. Its Layer 1 is the same, apart from the sign of one citation.
- No name that another roadmap cites changed. `Suggested.lean` is unchanged.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §1 (actions) | 1.1 | same. The filed statement is unchanged. The sentence after the needs line and the Check "Gates may vanish", neither of them filed text, now name the stock and the L of activity (C01), and the Check marks its forward use of 3.15 (N01) |
| §7 (certificate; panel activation) | 1.7 | same. The statement is unchanged; the added Check gains the row clause (C02) |
| §8, §9, §10, §12, §13, §16, §19, §20, §21 | 2.8, 2.9, 2.10, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | same. The statements are unchanged. Their needs lines cite ObstructionToMixing (the filed "Part I") with the section sign at the same ids (F01) |

No other filed section was touched.

## Beyond the filed text

- In the Check of 1.7: the existence of rows in a valid block with nonempty columns and lanes, from the row clause of ActivationOfProjectedProductsPartII §4.14(c).
- In 1.1: the stage and tolerance of the activity hypothesis, read from ObstructionToMixingPartIII §4.11.
- In `sources.toml`: the two library files for the headline of ObstructionToMixingPartIII.

## Doubts about the filed text

None.
