-- Vibrational.lean
-- Vibrational Ramsey Theory: Definition of Rψ(r,s) and connection to harmonic structure
-- José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica)
-- Auditoría 2026-12-30: el axioma polinómico exige 2 ≤ r y 2 ≤ s.
-- Definición anterior conservada en Historico/Vibrational_antes_reformulacion.lean

import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Tactic
import Ramsey.Graph
import Ramsey.Classical

namespace Ramsey

open Classical

noncomputable section

/-!
# Vibrational Ramsey Theory

Una sola noción de coloración de aristas, alineada con
`docs/CLARIFICATION_R_vs_Rpsi.md` y con `src/generate_rpsi_sat.py`:

- frecuencia `ω_i ∈ [0, f₀)` con `f₀ = 141.7001` Hz
- distancia circular `min(|ω_i - ω_j|, f₀ - |ω_i - ω_j|)`
- arista roja si esa distancia es `< ε`, con `ε` en hercios

El documento de aclaración llama azul a la arista resonante. El generador SAT
y este archivo llaman roja a la arista resonante. El número `R_ψ` pide un
clique monocromático de cualquiera de los dos colores, así que el intercambio
de etiquetas no cambia el número. Se conserva la convención del código SAT.

`R_ψ(r,s,ε)` es el menor `n` tal que toda asignación de frecuencias produce
un clique rojo de tamaño `r` o un clique azul de tamaño `s`.
-/

/-- Frecuencia base, en hercios. -/
noncomputable def f₀ : ℝ := 141.7001

lemma f₀_pos : 0 < f₀ := by
  norm_num [f₀]

/-- Distancia circular en el intervalo `[0, f₀)`. -/
noncomputable def circularDist (x y : ℝ) : ℝ :=
  min |x - y| (f₀ - |x - y|)

lemma circularDist_comm (x y : ℝ) : circularDist x y = circularDist y x := by
  simp [circularDist, abs_sub_comm]

/-- A vibrational instance: assigns a frequency to each vertex -/
structure Instance (r s : ℕ) (ε : ℝ) (n : ℕ) where
  ω : Fin n → ℝ
  bounded : ∀ i, 0 ≤ ω i ∧ ω i < f₀

/-- Resonance condition: two vertices are in resonance (red edge)
    if their circular frequency difference is smaller than ε. -/
abbrev isRed {n : ℕ} (ε : ℝ) (ω : Fin n → ℝ) (i j : Fin n) : Prop :=
  circularDist (ω i) (ω j) < ε

lemma isRed_comm {n : ℕ} (ε : ℝ) (ω : Fin n → ℝ) (i j : Fin n) :
    isRed ε ω i j ↔ isRed ε ω j i := by
  simp [isRed, circularDist_comm]

/-- No red clique of size r exists -/
def noRedClique {r s : ℕ} {ε : ℝ} {n : ℕ} (inst : Instance r s ε n) : Prop :=
  ∀ (A : Finset (Fin n)), A.card = r → ∃ i ∈ A, ∃ j ∈ A, i < j ∧ ¬ isRed ε inst.ω i j

/-- No blue clique of size s exists -/
def noBlueClique {r s : ℕ} {ε : ℝ} {n : ℕ} (inst : Instance r s ε n) : Prop :=
  ∀ (B : Finset (Fin n)), B.card = s → ∃ i ∈ B, ∃ j ∈ B, i < j ∧ isRed ε inst.ω i j

/-- Vibrational Ramsey condition: configuration avoids both cliques -/
def VibrationalUnsat {r s : ℕ} {ε : ℝ} {n : ℕ} (inst : Instance r s ε n) : Prop :=
  noRedClique inst ∧ noBlueClique inst

/-- Toda instancia vibracional de K_n contiene un clique monocromático. -/
def VibrationalForces (r s : ℕ) (ε : ℝ) (n : ℕ) : Prop :=
  ∀ inst : Instance r s ε n, ¬ VibrationalUnsat inst

/-- Vibrational Ramsey number: minimum n where all configurations fail.
    Si el conjunto es vacío, el ínfimo de `ℕ` vale 0; la monotonía y la
    completitud se enuncian solo cuando el conjunto es no vacío. -/
noncomputable def Rψ (r s : ℕ) (ε : ℝ) : ℕ :=
  sInf { n | VibrationalForces r s ε n }

/-- Vibrational model has polynomial growth
    Theorem 3.4: Rψ(r,s,ε) = O(√(rs) × ln(rs))
    Se conserva como axioma previo; no se usa en la reducción. -/
-- El axioma original, sin `2 ≤ r` ni `2 ≤ s`, está en Historico/AxiomasRetirados.lean.
-- Era falso en r = s = 1, porque log(1) = 0 y Rψ 1 1 ε = 1.
axiom vibrational_polynomial_bound (r s : ℕ) (ε : ℝ) (h : 0 < ε)
    (_hr : 2 ≤ r) (_hs : 2 ≤ s) :
  ∃ C : ℝ, ∀ r s, 2 ≤ r → 2 ≤ s →
    Rψ r s ε ≤ C * Real.sqrt (r * s) * Real.log (r * s)

end

end Ramsey
