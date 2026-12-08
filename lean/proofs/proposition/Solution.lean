-- trureturing-ref: 3ce4a1dcbf904044db85d3f5f13d9a0ae92f5871
import Target
import D5.S1.Dynamics.Shadowing.ProgressionExample

open D5.S1.Dynamics.Shadowing

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨hNonempty, hCompact, hContinuous, _, hMixing, hShadowing,
    U, hClopen, hOpenNonempty, _, hNoPeriodic⟩ := quadratic_progression_example
  refine ⟨ProgressionPoint quadraticProgressionLength, inferInstance,
    hNonempty, hCompact, progressionShift quadraticProgressionLength, 2,
    hContinuous, by decide, hMixing, hShadowing, ?_⟩
  intro hDense
  exact hNoPeriodic (hDense U hClopen.2 hOpenNonempty)
