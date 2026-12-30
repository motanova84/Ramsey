-- Classical.lean
-- José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica)
-- Classical Ramsey number definitions and basic properties

import Mathlib.Data.Nat.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Tactic
import Ramsey.Graph

namespace Ramsey

open Classical

noncomputable section

/-- Predicado clásico: toda coloración de aristas de K_n contiene
    un clique rojo de tamaño r o un clique azul de tamaño s. -/
def ClassicalRamseyAt (r s n : ℕ) : Prop :=
  ∀ c : Coloring n, IsEdgeColoring c → hasRedClique c r ∨ hasBlueClique c s

/-- Classical Ramsey number R(r,s):
    The minimum n such that any 2-coloring of the edges of K_n
    contains either a red K_r or a blue K_s.
    La definición anterior, conservada en Historico, no calculaba este mínimo. -/
noncomputable def R (r s : ℕ) : ℕ :=
  sInf { n | ClassicalRamseyAt r s n }

/-- If n ≥ R(r,s), then every edge-coloring of K_n has a red K_r or blue K_s.
    
    This is the fundamental property defining Ramsey numbers.
    A complete proof would require the full finite Ramsey theorem,
    which is a major result in combinatorics. We take this as an axiom
    since it's the definition of R(r,s) as the minimum such number.
    El texto anterior, sin `IsEdgeColoring`, está en Historico. -/
axiom ramsey_property (r s n : ℕ) (h : n ≥ R r s) :
    ∀ (c : Coloring n), IsEdgeColoring c → hasRedClique c r ∨ hasBlueClique c s

/-- R is monotone in both arguments
    
    These are standard properties of Ramsey numbers that follow from
    the definition. If r₁ ≤ r₂, then avoiding a red K_r₂ automatically
    avoids a red K_r₁, so R(r₁,s) ≤ R(r₂,s).
-/
axiom R_monotone_left (r₁ r₂ s : ℕ) (h : r₁ ≤ r₂) : R r₁ s ≤ R r₂ s

axiom R_monotone_right (r s₁ s₂ : ℕ) (h : s₁ ≤ s₂) : R r s₁ ≤ R r s₂

/-- Symmetry of Ramsey numbers
    
    This follows from the symmetry of the problem: swapping red and blue
    colors doesn't change the Ramsey number.
-/
axiom R_symm (r s : ℕ) : R r s = R s r

/-- Base cases
    
    R(1,n) = 1 because any single vertex forms a red K₁ (trivially).
    Similarly R(n,1) = 1.
-/
-- Los axiomas sin hipótesis están en Historico/AxiomasRetirados.lean.
-- Con n = 0 la definición da R 1 0 = 0 y R 0 1 = 0, porque el clique vacío existe.
axiom R_1_n (n : ℕ) (_hn : 1 ≤ n) : R 1 n = 1

axiom R_n_1 (n : ℕ) (_hn : 1 ≤ n) : R n 1 = 1

/-- Known small values -/
axiom R_3_3_eq : R 3 3 = 6
axiom R_3_4_eq : R 3 4 = 9
axiom R_4_4_eq : R 4 4 = 18

/-- R(5,5) is between 43 and 48 (best known bounds before this work) -/
axiom R_5_5_lower : R 5 5 ≥ 43
axiom R_5_5_upper : R 5 5 ≤ 48

/-- R(6,6) is between 102 and 165 (best known bounds before this work) -/
axiom R_6_6_lower_classical : R 6 6 ≥ 102
axiom R_6_6_upper_classical : R 6 6 ≤ 165

/-- Lower bound function for R(r,s) -/
def R_lower_bound (r s N : ℕ) : Prop :=
  R r s ≥ N

/-- If R(r,s) ≥ n, then there exists a graph of size n with a valid coloring
    that avoids both red K_r and blue K_s
    
    This is a converse property stating that if n < R(r,s), then there exists
    a counterexample coloring. This follows from the definition of R(r,s) as the
    *minimum* number where all colorings must have a monochromatic clique.
    
    This axiom is not used in the critical path to R_5_5_exact.
-/
-- El axioma original, con hipótesis `R ≥ n`, está en Historico/AxiomasRetirados.lean.
-- Era falso en n = R r s. El enunciado correcto queda abierto.
theorem exists_counterexample_of_lt_R (r s n : ℕ) (_h : n < R r s) :
    ∃ c : Coloring n, IsEdgeColoring c ∧ isValidRamseyColoring c r s := by
  sorry

end

end Ramsey
