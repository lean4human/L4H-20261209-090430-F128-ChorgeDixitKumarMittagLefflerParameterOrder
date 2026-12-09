import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Topology.Order.LiminfLimsup

open Set

/-- The Mittag-Leffler series at first parameter two. The argument `z` is fixed
when studying growth in the second parameter `b`. -/
noncomputable def ChorgeDixitKumarMittagLeffler.value (z b : ℂ) : ℂ :=
  ∑' n : ℕ, z ^ n * (Complex.Gamma (b + 2 * (n : ℂ)))⁻¹

/-- The supremum of the modulus on the closed disk of radius `r` about zero. -/
noncomputable def ChorgeDixitKumarMittagLeffler.diskMaximum (z : ℂ) (r : ℝ) : ℝ :=
  sSup ((fun b => ‖ChorgeDixitKumarMittagLeffler.value z b‖) '' Metric.closedBall (0 : ℂ) r)

/-- Chorge, Dixit and Kumar, arXiv:2612.05967v1, Section 10(2), p. 34.
The order in the second parameter is one for every fixed complex argument. -/
def wishpool_target_prop : Prop :=
  ∀ z : ℂ,
    Filter.limsup
      (fun r : ℝ =>
        Real.log (Real.log (max (Real.exp 1) (ChorgeDixitKumarMittagLeffler.diskMaximum z r))) /
          Real.log r)
      Filter.atTop = 1
