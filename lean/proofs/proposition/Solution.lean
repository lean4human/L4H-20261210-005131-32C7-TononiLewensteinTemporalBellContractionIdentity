-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.SpinChains.TemporalBellContractionIdentity

open D5.S3.Quantum.SpinChains.SupersymmetricFermion.JordanWigner (fullC)
open D5.S3.Quantum.SpinChains.SupersymmetricFermion.HardCoreCompression (fullC_entry)

private theorem tlFullC_eq_fullC {N : ℕ} (j : Fin N) :
    tlFullC j = fullC j := by
  apply Matrix.ext
  intro s t
  exact (fullC_entry j s t).symm

private theorem tlHopping_eq_hopping (N : ℕ) (J μ : ℝ) :
    tlHopping N J μ = D5.S3.Quantum.SpinChains.TemporalBellContractionIdentity.hopping N J μ := rfl

private theorem tlVacuumIndex_eq_vacuumIndex (N : ℕ) :
    tlVacuumIndex N = D5.S3.Quantum.SpinChains.TemporalBellContractionIdentity.vacuumIndex N := rfl

open D5.S3.Quantum.SpinChains.TemporalBellContractionIdentity in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim,
    tlHopping, hopping, tlHamiltonian, hamiltonian,
    tlPropagator, propagator, tlEvolve, evolve,
    tlSigmaXLast, sigmaXLast, tlVacuumIndex, vacuumIndex, tlFullC_eq_fullC,
    tlHopping_eq_hopping, tlVacuumIndex_eq_vacuumIndex]
    using result
