-- ReductionProof.lean
-- Proyección de instancias vibracionales a coloraciones clásicas de aristas
-- José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica)
-- El texto anterior está en Historico/ReductionProof_antes_reformulacion.lean

import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Tactic
import Ramsey.Graph
import Ramsey.Classical
import Ramsey.Vibrational
import Ramsey.Reduction

namespace Ramsey

open Classical

noncomputable section

/-!
# Reducción en la dirección verdadera

Toda instancia vibracional induce una coloración clásica de aristas.
Por tanto, si toda coloración clásica de `K_N` tiene clique monocromático,
también lo tiene toda instancia vibracional. Eso da `R_ψ ≤ R`.

La dirección inversa es falsa: no toda coloración clásica es vibracional.
Un UNSAT vibracional no demuestra una cota clásica.
-/

/-- The vibrational coloring induced by an instance is well-defined -/
theorem vibToClassical_wellDefined {n r s : ℕ} {ε : ℝ} (inst : Instance r s ε n) :
    ∀ i j : Fin n, (vibToClassical inst i j = true) ∨ (vibToClassical inst i j = false) := by
  intro i j
  unfold vibToClassical
  split_ifs <;> simp

lemma vibToClassical_eq_true {n r s : ℕ} {ε : ℝ} (inst : Instance r s ε n)
    {i j : Fin n} (hlt : i < j) :
    vibToClassical inst i j = true ↔ isRed ε inst.ω i j := by
  have hne : i ≠ j := ne_of_lt hlt
  simp [vibToClassical, hne]

lemma vibToClassical_eq_false {n r s : ℕ} {ε : ℝ} (inst : Instance r s ε n)
    {i j : Fin n} (hlt : i < j) :
    vibToClassical inst i j = false ↔ ¬ isRed ε inst.ω i j := by
  have hne : i ≠ j := ne_of_lt hlt
  by_cases hR : isRed ε inst.ω i j <;> simp [vibToClassical, hne, hR]

/-- If a vibrational configuration avoids cliques, the induced coloring is valid -/
theorem vib_to_classical_preserves_validity {n r s : ℕ} {ε : ℝ}
    (inst : Instance r s ε n)
    (h : VibrationalUnsat inst) :
    isValidRamseyColoring (vibToClassical inst) r s := by
  constructor
  · intro hred
    rcases hred with ⟨S, hcard, hmono⟩
    rcases h.1 S hcard with ⟨i, hi, j, hj, hlt, hnot⟩
    have htrue : vibToClassical inst i j = true := hmono i hi j hj hlt
    exact hnot ((vibToClassical_eq_true inst hlt).1 htrue)
  · intro hblue
    rcases hblue with ⟨S, hcard, hmono⟩
    rcases h.2 S hcard with ⟨i, hi, j, hj, hlt, hred⟩
    have hfalse : vibToClassical inst i j = false := hmono i hi j hj hlt
    exact ((vibToClassical_eq_false inst hlt).1 hfalse) hred

/-- Soundness: If R(r,s) ≤ N, then every vibrational instance of K_N has a clique. -/
theorem reduction_soundness (r s N : ℕ) (ε : ℝ) (_hε : 0 < ε)
    (h_classical : R r s ≤ N) :
    ∀ (inst : Instance r s ε N), ¬VibrationalUnsat inst := by
  intro inst h_unsat
  have h_valid := vib_to_classical_preserves_validity inst h_unsat
  have hramsey := ramsey_property r s N h_classical (vibToClassical inst) (vibToClassical_edge inst)
  cases hramsey with
  | inl hred => exact h_valid.1 hred
  | inr hblue => exact h_valid.2 hblue

/-- El número vibracional no supera al clásico. -/
theorem Rψ_le_R (r s : ℕ) (ε : ℝ) (hε : 0 < ε) : Rψ r s ε ≤ R r s := by
  apply Nat.sInf_le
  exact reduction_soundness r s (R r s) ε hε (le_refl _)

/-- Si el conjunto vibracional es no vacío, su ínfimo fuerza el clique. -/
theorem vibrational_completeness_of_nonempty (r s n : ℕ) (ε : ℝ)
    (hne : ∃ m, VibrationalForces r s ε m)
    (h : Rψ r s ε ≤ n)
    (hmono : ∀ m, VibrationalForces r s ε m → VibrationalForces r s ε (m + 1)) :
    VibrationalForces r s ε n := by
  have hmem : Rψ r s ε ∈ { m | VibrationalForces r s ε m } :=
    Nat.sInf_mem hne
  -- El ínfimo pertenece al conjunto. Falta subir de Rψ hasta n.
  -- Se demuestra por inducción sobre la diferencia, usando la monotonía.
  have lift : ∀ k, VibrationalForces r s ε (Rψ r s ε + k) := by
    intro k
    induction k with
    | zero =>
      simpa using hmem
    | succ k ih =>
      simpa [Nat.add_succ] using hmono _ ih
  have : n = Rψ r s ε + (n - Rψ r s ε) := (Nat.add_sub_of_le h).symm
  rw [this]
  exact lift _

/-- La propiedad vibracional es monótona: un clique en K_n sigue siéndolo en K_{n+1}. -/
theorem vibrationalForces_succ (r s : ℕ) (ε : ℝ) (n : ℕ)
    (h : VibrationalForces r s ε n) :
    VibrationalForces r s ε (n + 1) := by
  intro inst hunsat
  -- Restricción a los primeros n vértices.
  let inst' : Instance r s ε n :=
    { ω := fun i => inst.ω i.castSucc
      bounded := fun i => inst.bounded i.castSucc }
  have hforce := h inst'
  apply hforce
  constructor
  · intro A hcard
    -- Transportar el clique rojo al grafo grande.
    let A' : Finset (Fin (n + 1)) := A.map ⟨Fin.castSucc, Fin.castSucc_injective n⟩
    have hcard' : A'.card = r := by
      simpa [A'] using hcard
    rcases hunsat.1 A' hcard' with ⟨i, hi, j, hj, hlt, hnot⟩
    rcases Finset.mem_map.mp hi with ⟨i0, hi0, rfl⟩
    rcases Finset.mem_map.mp hj with ⟨j0, hj0, rfl⟩
    refine ⟨i0, hi0, j0, hj0, ?_, ?_⟩
    · exact Fin.castSucc_lt_castSucc_iff.mp hlt
    · simpa [inst', isRed] using hnot
  · intro B hcard
    let B' : Finset (Fin (n + 1)) := B.map ⟨Fin.castSucc, Fin.castSucc_injective n⟩
    have hcard' : B'.card = s := by
      simpa [B'] using hcard
    rcases hunsat.2 B' hcard' with ⟨i, hi, j, hj, hlt, hred⟩
    rcases Finset.mem_map.mp hi with ⟨i0, hi0, rfl⟩
    rcases Finset.mem_map.mp hj with ⟨j0, hj0, rfl⟩
    refine ⟨i0, hi0, j0, hj0, ?_, ?_⟩
    · exact Fin.castSucc_lt_castSucc_iff.mp hlt
    · simpa [inst', isRed] using hred

end

end Ramsey
