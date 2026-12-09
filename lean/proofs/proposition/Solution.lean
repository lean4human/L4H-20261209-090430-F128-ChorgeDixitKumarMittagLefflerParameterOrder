-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Analytic.Asymptotics.MittagLefflerParameterGrowth

open D5.S3.Analytic.Asymptotics

theorem wishpool_solution : wishpool_target_prop := by
  intro z
  change Filter.limsup
    (fun r : ℝ =>
      Real.log (Real.log (MittagLefflerParameterGrowth.positiveMaximum z r)) / Real.log r)
    Filter.atTop = 1
  exact (MittagLefflerParameterGrowth.result z).2.2.1.limsup_eq
