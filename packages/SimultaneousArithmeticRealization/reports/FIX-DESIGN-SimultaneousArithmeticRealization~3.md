# Repair of the design of SimultaneousArithmeticRealization, round 3

One review: REV-DESIGN-SimultaneousArithmeticRealization~2. It has one finding (F01; its summary also calls it R01), one small correction (C01) and no format note. Only `packages/SimultaneousArithmeticRealization/design/README.md` changed. `plan.json` already had the signed prerequisite `roadmap:ActivationOfProjectedProductsPartV §3.14` on 4.16 and its supplier entry, so it stays as it was, and `sources.toml` is unchanged too.

## F01 (P2) — applied

The finding is right. ActivationOfProjectedProductsPartV is now an open roadmap pull request that adds the roadmap (it is in the list of open pull requests). At its head, section `### 3.14 The activation inequality` has clause (d): under WAPI, every studio E, every embedding v of its field into ℂ_2 and every arena of its costs at v that is a bank (ActivationOfProjectedProductsPartIV §1.1(d)) give the activation inequality for E. That is exactly what the route of 4.16 uses. Its Downstream consumers name this roadmap's section on hosts as the user of 3.14. The bare id `3.14` collided with this roadmap's own §3.14 (lane and slot actions), so the supplier edge was lost.

Changes, old → new:
- 4.16 *Needs:*: `ActivationOfProjectedProductsPartV 3.14` → `ActivationOfProjectedProductsPartV §3.14`.
- Layer 4 *Dependencies*: the same change.
- Conventions, "The suppliers' numbering": ActivationOfProjectedProductsPartV now sits in the first sentence, with the suppliers cited by their section ids, and its example follows that sentence as "ActivationOfProjectedProductsPartV §3.14 is the section that proves the activation inequality from a bank, with its clauses (d), (e) and (f)". The second sentence keeps the four suppliers that can still be read only as designs.

Pattern search: I listed every bare `<Roadmap> n.m` citation left in the README. They name only ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartX. None of these four is on main or in an open roadmap pull request: the open-pull-request list has only ActivationOfProjectedProductsPartIII, ActivationOfProjectedProductsPartV and SimultaneousFeasibilityOfPricesPartII from these families, and the worker's citation leads list all four as found nowhere. So their bare form stays, as C01 says. The body of 4.16, Scope and ownership, and the supplier contract already wrote `§3.14(d)` or "its §3.14".

## Small correction

- **C01.** Not disputed, and it needs no edit this round. Its condition (rewrite each citation in signed form once that supplier's text can be read by the checks) holds only for ActivationOfProjectedProductsPartV, which F01 settles. The other four are still not on main or in an open roadmap pull request, so their bare citations stay. The point about SimultaneousFeasibilityOfPricesPartII Layer 0 is for those two roadmaps to settle: this roadmap's citations follow whichever owner they settle on, and no change is asked here.

## Checks run

Dependency check (`gate --candidate … --only SimultaneousArithmeticRealization`), output:

    candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    note: supplier ActivationOfProjectedProductsPartV of SimultaneousArithmeticRealization is not in the merge order; it must be inserted before SimultaneousArithmeticRealization
    depcheck: 122 roadmaps, 559 edges, 0 problem(s)

There is no UPWARD or CYCLE line. ActivationOfProjectedProductsPartV names this roadmap only in prose (its Downstream consumers and Scope), never on a *Needs:* line, so the new edge makes no cycle.

Section check (`gate --sections … --name SimultaneousArithmeticRealization`), output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ActivationOfProjectedProductsPartV (#8490 at d6fc2f4); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
    sections: 0 finding(s) against a492c3b8c0b5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The check now reads ActivationOfProjectedProductsPartV (eight roadmaps, one more than last round) and reports 0 findings.

`Suggested.lean`: a design has no Lean file, so no elaboration or `#check` comparison was run.

## For the maintainer

- No id, layer or Lean name of this roadmap changed. Only the citation form of one supplier and one Conventions bullet changed.
- ActivationOfProjectedProductsPartV is not in the merge order yet. The dependency check's note says it must come before this roadmap. That placement is the intake's and the worker's to make, not a defect of this README.
- Ownership against open work: nothing new is stated, so no new ownership question arises.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.16 Needs: ActivationOfProjectedProductsPartV §3.14 | head of the open pull request, section 3.14, clauses (d)–(f) | (d): WAPI, studio E, v : field → ℂ_2, bank arena at v ⇒ activation inequality. 4.16 route: v exists by `IsAlgClosed.lift` with ℂ_2 algebraically closed of characteristic 0; bank arena from ActivationOfProjectedProductsPartIV §2.8(b) at p = 2 | the cited section exists and covers the use (one embedding into ℂ_2, any kit, any chart, any D, Z > 0) | F01 |
| Section check reading of the bare id against the signed one | bare `3.14` against this roadmap's own §3.14 (lane and slot actions), signed `§3.14` | bare: read as own id, giving a false edge 4.16 → 3.14 and the supplier dropped; signed: supplier edge read, 0 findings | signed form fixes it | F01 |
| Conventions: ActivationOfProjectedProductsPartV cited by section ids | its README headings at the head | `### 3.14 The activation inequality`; its family numbering §14 = 3.14 (its own table: §§10–14 → 3.10–3.14) | the id is the section heading's | F01 |
| Pattern: other bare supplier ids | the four design-only suppliers | ActivationOfProjectedProductsPartII 1.1, 1.2, 2.6, 4.14, 4.15; ActivationOfProjectedProductsPartIV 1.1, 2.4, 2.5, 2.8; SimultaneousFeasibilityOfPrices 1.1, 1.2, 1.5, 1.6, 1.7; PressureLawsAndTaggedPacketsPartX 4.11; all four absent from main and from the open list | kept bare (C01) | none |

## Beyond the filed text

Nothing new this round. The Conventions sentence that was reworded is design text, not filed text.

## Doubts about the filed text

None from this round.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| §16 (4.16) | 4.16 | same: only the form of the citation on its *Needs:* line and in the Layer 4 Dependencies changed (`ActivationOfProjectedProductsPartV 3.14` → `ActivationOfProjectedProductsPartV §3.14`), and the statement is unchanged |
