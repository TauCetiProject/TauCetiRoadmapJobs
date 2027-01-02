### 0.36 Cauchy–Schwarz for nonnegative quadratic functions

Let G be an abelian group and q : G → ℝ satisfy the parallelogram law q(x+y)+q(x−y)=2q(x)+2q(y) for all x, y ∈ G, with q ≥ 0 everywhere, and put b(x,y)=q(x+y)−q(x)−q(y). Then b(x,y)² ≤ 4q(x)q(y), equivalently |b(x,y)| ≤ 2√q(x)·√q(y), and √q(x+y) ≤ √q(x)+√q(y) for all x, y. Route: q is a quadratic map over ℤ whose polar b is symmetric and biadditive with b(x,x)=2q(x) (Tau Ceti `TauCeti.QuadraticMap.ofParallelogram`); for integers m and n ≥ 1, 0 ≤ q(mx+ny)=m²q(x)+mn·b(x,y)+n²q(y), so the real polynomial q(x)s²+b(x,y)s+q(y) is nonnegative at every rational s, hence at every real s by continuity and the density of ℚ in ℝ (Mathlib `Rat.denseRange_cast`), and Mathlib `discrim_le_zero` gives b(x,y)²−4q(x)q(y) ≤ 0; finally q(x+y)=q(x)+q(y)+b(x,y) ≤ (√q(x)+√q(y))². Mathlib's inequality for a positive semidefinite symmetric bilinear form (`LinearMap.BilinForm.apply_sq_le_of_symm`) asks a bilinear form over an ordered ring R on an R-module with values in R; b is ℤ-bilinear on G with values in ℝ, so it does not apply. The inequality applies to the Néron–Tate height of a symmetric ample bundle over a number field, quadratic by §0.19 and nonnegative by §0.20, and bounds its form of §0.21 by 2√ĥ(P)·√ĥ(Q). *Needs:* Tau Ceti `TauCeti.QuadraticMap.ofParallelogram`; Mathlib `Rat.denseRange_cast`, `discrim_le_zero`.

**Checks.**

- On ℤ with q(n)=n², b(x,y)=2xy and (2xy)²=4x²y²: equality.
- q ≥ 0 is needed: on ℤ², q(x,y)=x²−y² satisfies the parallelogram law, and b((1,0),(0,1))=q(1,1)−q(1,0)−q(0,1)=0−1+1=0 while 4q(1,0)q(0,1)=−4 < 0.
- On a finite group a quadratic function vanishes, since q(nx)=n²q(x) and nx=0 for n the order of x; both sides are then 0.
