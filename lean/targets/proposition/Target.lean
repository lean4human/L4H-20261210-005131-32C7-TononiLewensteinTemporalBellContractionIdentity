import Mathlib

open Matrix
open scoped BigOperators ComplexConjugate

abbrev tlAssignment (N : ℕ) := Fin N → Bool
abbrev tlFullOperator (N : ℕ) := Matrix (tlAssignment N) (tlAssignment N) ℂ

def tlPrefixCount {N : ℕ} (s : tlAssignment N) (j : Fin N) : ℕ :=
  (Finset.univ.filter (fun k : Fin N => k < j ∧ s k = true)).card

def tlFullC {N : ℕ} (j : Fin N) : tlFullOperator N :=
  fun s t => if t j = true ∧ s = Function.update t j false then
    (-1 : ℂ) ^ tlPrefixCount t j else 0

def tlHopping (N : ℕ) (J μ : ℝ) : Matrix (Fin N) (Fin N) ℂ :=
  fun i j => if i = j then -(μ : ℂ)
    else if i.val + 1 = j.val ∨ j.val + 1 = i.val then -(J : ℂ) else 0

noncomputable def tlHamiltonian (N : ℕ) (J μ : ℝ) : tlFullOperator N :=
  ∑ i : Fin N, ∑ j : Fin N,
    tlHopping N J μ i j • (Matrix.conjTranspose (tlFullC i) * tlFullC j)

noncomputable def tlPropagator (N : ℕ) (J μ t : ℝ) : Matrix (Fin N) (Fin N) ℂ :=
  NormedSpace.exp (((t : ℂ) * Complex.I) • tlHopping N J μ)

noncomputable def tlEvolve {N : ℕ} (J μ t : ℝ) (A : tlFullOperator N) : tlFullOperator N :=
  NormedSpace.exp (((t : ℂ) * Complex.I) • tlHamiltonian N J μ) * A *
    NormedSpace.exp (-(((t : ℂ) * Complex.I) • tlHamiltonian N J μ))

noncomputable def tlSigmaXLast (N : ℕ) (hN : 0 < N) : tlFullOperator N :=
  (((List.finRange N).filter (fun j => j.val < N - 1)).map
    (fun j => (1 : tlFullOperator N) - (2 : ℂ) •
      (Matrix.conjTranspose (tlFullC j) * tlFullC j))).prod *
      (Matrix.conjTranspose (tlFullC ⟨N - 1, Nat.sub_lt hN (by omega)⟩) +
        tlFullC ⟨N - 1, Nat.sub_lt hN (by omega)⟩)

def tlVacuumIndex (N : ℕ) : tlAssignment N := fun _ => false

def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (hN : 2 ≤ N) (J μ t : ℝ),
    let first : Fin N := ⟨0, by omega⟩
    let last : Fin N := ⟨N - 1, by omega⟩
    let X := tlEvolve J μ t (tlSigmaXLast N (by omega))
    ((tlFullC last * tlFullC first * X * Matrix.conjTranspose (tlFullC first))
        (tlVacuumIndex N) (tlVacuumIndex N) +
      (tlFullC last * tlFullC first * X * Matrix.conjTranspose (tlFullC last))
        (tlVacuumIndex N) (tlVacuumIndex N)).re =
      (tlPropagator N J μ t last last - tlPropagator N J μ t first last).re
