/-
  Axiomas retirados del desarrollo vivo.
  José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica)

  Este archivo no forma parte de `lake build Ramsey`.
  Cada axioma se copia literalmente desde el archivo del que se retiró.
  La razón va en el comentario inmediatamente anterior.
-/

/- Retirado de src/Ramsey/SATVerification.lean.
   La hipótesis «existe un String de longitud positiva» es siempre verdadera.
   La conclusión afirma que ninguna instancia evita los cliques, para cualesquiera
   r, s, ε y n. Con n menor que r y que s no hay clique de ese tamaño, así que
   toda instancia cumple VibrationalUnsat. El axioma demostraba False. -/
axiom sat_verified_generic (r s : ℕ) (ε : ℝ) (n : ℕ) :
  (∃ certificate : String, certificate.length > 0) →  -- Certificate exists
  ∀ (inst : Instance r s ε n), ¬VibrationalUnsat inst

/- Retirado de proofs/Rpsi_5_5_le_16.lean.
   Contradice el axioma del contraejemplo de n=16, que es el compatible con el
   resultado SAT: la instancia de n=16 es satisfiable, luego R_ψ(5,5) > 16
   con f₀ = 141.7001, ε = 0.037 y grid = 128. -/
axiom sat_verified_rpsi_5_5 : ∀ (c : VibColoring 16),
    (∃ S : Finset (Fin 16), S.card = 5 ∧ ∀ e ∈ S.offDiag, c.color e.1 e.2) ∨
    (∃ S : Finset (Fin 16), S.card = 5 ∧ ∀ e ∈ S.offDiag, ¬c.color e.1 e.2)

/- Retirado de src/Ramsey/Reduction.lean.
   Afirma la dirección falsa: un UNSAT vibracional implicaría R(r,s) ≤ N.
   La dirección verdadera es la proyección: toda instancia vibracional induce
   una coloración clásica de aristas, luego R_ψ ≤ R. De ese UNSAT no se
   derivan R(5,5) ≤ 43 ni R(6,6) ≤ 108. -/
axiom vibrational_bound_implies_classical : ∀ (r s N : ℕ) (ε : ℝ),
    (0 < ε) → (ε < 1) →
    (∀ (inst : Instance r s ε N), ¬VibrationalUnsat inst) →
    R r s ≤ N

/- Retirado de src/Ramsey/CertifiedVibrationalTheorem.lean.
   R(5,5) = 43 queda como enunciado abierto en esta formalización.
   La cota inferior de literatura `R_5_5_lower` se conserva. -/
axiom R_5_5_value : R 5 5 = 43

/- Retirado de src/Ramsey/CertifiedVibrationalTheorem.lean.
   R(6,6) = 108 queda como enunciado abierto. No se usa como axioma en ninguna prueba. -/
axiom R_6_6_value : R 6 6 = 108

/- Retirado de src/Ramsey/Vibrational.lean.
   Rψ pasa a definirse como el ínfimo del conjunto de n en los que toda
   instancia vibracional tiene clique. La completitud se demuestra a partir
   de esa definición, cuando el conjunto es no vacío. -/
axiom vibrational_completeness (r s n : ℕ) (ε : ℝ) (h : n ≥ Rψ r s ε) :
    ∀ (inst : Instance r s ε n), ¬VibrationalUnsat inst

/- Retirado de src/Ramsey/Vibrational.lean.
   La desigualdad R_ψ ≤ R se demuestra por proyección, sin axioma. -/
axiom R_psi_le_of_R_le (r s N : ℕ) (ε : ℝ) (h : R r s ≤ N) : Rψ r s ε ≤ N

/- Retirados en la auditoría de 2026-12-30.
   José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica) -/

/- Classical.lean. Sin `1 ≤ n`, el axioma dice R 1 0 = 1, pero la definición da 0:
   el clique azul de tamaño 0 es el conjunto vacío. -/
axiom R_1_n (n : ℕ) : R 1 n = 1

axiom R_n_1 (n : ℕ) : R n 1 = 1

/- Classical.lean. La hipótesis escrita es `R ≥ n`, no `n < R`.
   Con R 3 3 = 6 y n = 6 pide una coloración de K_6 sin triángulo monocromático. -/
axiom exists_counterexample_of_lt_R (r s n : ℕ) (h : R r s ≥ n) :
    ∃ (m : ℕ) (hm : m = n) (g : Graph m) (c : Coloring m),
      g = completeGraph m ∧ isValidRamseyColoring c r s

/- Vibrational.lean. Para r = s = 1 el lado derecho es 0 y Rψ 1 1 ε = 1. -/
axiom vibrational_polynomial_bound (r s : ℕ) (ε : ℝ) (h : 0 < ε) :
  ∃ C : ℝ, ∀ r s, Rψ r s ε ≤ C * Real.sqrt (r * s) * Real.log (r * s)

/- CertifiedVibrationalTheorem.lean. Para r = s = 1 la cota es 0.01, luego n = 0,
   y la instancia vacía no contiene un clique de tamaño 1. -/
axiom vibrational_polynomial_bound_formula (r s : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ (n : ℕ), (n : ℝ) ≤ C_bound * Real.sqrt (r * s) * Real.log (r * s) + δ_small ∧
    ∀ (inst : Instance r s ε n), ¬VibrationalUnsat inst

/- ramsey-qcal/cert/Rpsi_6_6_le_108.lean. Dirección falsa: UNSAT vibracional ⇒ cota clásica. -/
axiom vibrational_reduction (r s N : ℕ) :
  (∀ assignment : FrequencyAssignment N, ¬(isValidAssignment assignment)) →
  Classical.Ramsey r s ≤ N

/- certificates/Rpsi_6_6_le_108.lean. Misma dirección falsa. -/
axiom vibrational_implies_classical :
  ∀ (r s N : ℕ),
    (∀ ω : FrequencyAssignment N,
      (∃ blue : Finset (Fin N), blue.card = r ∧ MonochromaticClique ω blue true ε_66 f₀) ∨
      (∃ red : Finset (Fin N), red.card = s ∧ MonochromaticClique ω red false ε_66 f₀)) →
    R_classical r s ≤ N
  where R_classical : ℕ → ℕ → ℕ := sorry  -- Classical Ramsey number definition
