/-- 4.6: two laws on `ℝ` with finite `n`-th moments, `n ≥ 1`, whose stop-loss transforms of
degree `n`, `t ↦ ∫ max (x - t) 0 ^ n`, agree at every threshold `t` are equal. -/
theorem TauCetiRoadmap.StochasticOrders.eq_of_integral_max_sub_pow_eq
    {μ ν : MeasureTheory.Measure ℝ} [MeasureTheory.IsProbabilityMeasure μ]
    [MeasureTheory.IsProbabilityMeasure ν] {n : ℕ} (hn : 1 ≤ n)
    (hμ : MeasureTheory.Integrable (fun x : ℝ => |x| ^ n) μ)
    (hν : MeasureTheory.Integrable (fun x : ℝ => |x| ^ n) ν)
    (h : ∀ t : ℝ, ∫ x, max (x - t) 0 ^ n ∂μ = ∫ x, max (x - t) 0 ^ n ∂ν) :
    μ = ν := by
  sorry
