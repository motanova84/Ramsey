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
