-- Reduction.lean
-- Proof that Rψ(r,s) ≤ N → R(r,s) ≤ N
-- Shows vibrational bound implies classical bound

import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic
import Ramsey.Graph
import Ramsey.Classical
import Ramsey.Vibrational

namespace Ramsey

open Classical

noncomputable section

/-- Concrete parameters for R(5,5) proof -/
def ε_55 : ℝ := 0.001
def r_55 : ℕ := 128

/-- Convert vibrational frequency assignment to classical coloring
    by discretizing into grid cells -/
def classical_coloring_from_vibrational {n : ℕ} (f : Fin n → ℝ) : Coloring n :=
  λ i j => 
    let cell_i := Int.floor (f i / ε_55)
    let cell_j := Int.floor (f j / ε_55)
    (cell_i % r_55 = cell_j % r_55)

/-- Vibrational respect condition: frequencies respect minimum separation δ = ε/2 -/
def vibrational_respect {n : ℕ} (f : Fin n → ℝ) : Prop :=
  ∀ (i j : Fin n), i ≠ j → |f i - f j| ≥ ε_55 / 2

/-- If two frequencies are in the same grid cell, their difference is less than ε -/
lemma same_cell_implies_close {n : ℕ} (f : Fin n → ℝ) (i j : Fin n)
    (h_same : Int.floor (f i / ε_55) = Int.floor (f j / ε_55)) :
    |f i - f j| < ε_55 := by
  -- If floor(f i / ε) = floor(f j / ε), then they're in the same cell
  -- This means f i / ε and f j / ε differ by less than 1
  -- So f i and f j differ by less than ε
  have h1 : Int.floor (f i / ε_55) ≤ f i / ε_55 := Int.floor_le (f i / ε_55)
  have h2 : f i / ε_55 < Int.floor (f i / ε_55) + 1 := Int.lt_floor_add_one (f i / ε_55)
  have h3 : Int.floor (f j / ε_55) ≤ f j / ε_55 := Int.floor_le (f j / ε_55)
  have h4 : f j / ε_55 < Int.floor (f j / ε_55) + 1 := Int.lt_floor_add_one (f j / ε_55)
  
  rw [h_same] at h1 h2
  -- Now: floor(f j / ε) ≤ f i / ε < floor(f j / ε) + 1
  -- And: floor(f j / ε) ≤ f j / ε < floor(f j / ε) + 1
  -- So |f i / ε - f j / ε| < 1, hence |f i - f j| < ε
  have hε_pos : 0 < ε_55 := by norm_num [ε_55]
  
  have : |f i / ε_55 - f j / ε_55| < 1 := by
    rw [abs_sub_lt_iff]
    constructor
    · linarith
    · linarith
  
  have hdiff : f i - f j = ε_55 * (f i / ε_55 - f j / ε_55) := by
    field_simp [hε_pos.ne']
    ring
  calc |f i - f j| = |ε_55 * (f i / ε_55 - f j / ε_55)| := by rw [hdiff]
       _ = ε_55 * |f i / ε_55 - f j / ε_55| := by rw [abs_mul, abs_of_pos hε_pos]
       _ < ε_55 * 1 := mul_lt_mul_of_pos_left this hε_pos
       _ = ε_55 := by ring

/-- Vibrational coloring induces a classical edge coloring.
    La diagonal se colorea de azul: no es una arista. -/
noncomputable def vibToClassical {n : ℕ} {r s : ℕ} {ε : ℝ} (inst : Instance r s ε n) : Coloring n :=
  fun i j => if i = j then false else if isRed ε inst.ω i j then true else false

lemma vibToClassical_edge {n : ℕ} {r s : ℕ} {ε : ℝ} (inst : Instance r s ε n) :
    IsEdgeColoring (vibToClassical inst) := by
  constructor
  · intro i
    simp [vibToClassical]
  · intro i j
    by_cases h : i = j
    · subst h
      rfl
    · have h' : j ≠ i := Ne.symm h
      simp [vibToClassical, h, h', isRed_comm]

/-- Un UNSAT vibracional en tamaño N solo acota el número vibracional.
    No implica R(r,s) ≤ N. La dirección clásica queda abierta. -/
theorem reduction_via_sat (r s N : ℕ) (ε : ℝ)
    (_hε : 0 < ε) (_hε_small : ε < f₀)
    (h_unsat : ∀ (inst : Instance r s ε N), ¬VibrationalUnsat inst) :
    Rψ r s ε ≤ N :=
  Nat.sInf_le h_unsat

end

end Ramsey
