# Auditoría profunda del repositorio Ramsey

José Manuel Mota Burruezo · QCAL · ICQ (Instituto Conciencia Cuántica)

Fecha: 2026-12-30.
Base auditada: `cursor/ramsey-reformulacion-315d` (`59fb851`), PR #176.
Alcance: los 86 archivos `.lean` fuera de `.lake`, dentro y fuera de `lake build Ramsey`.

Categorías: **inconsistente** (choca con otro axioma o con la definición vigente), **falso** (contraejemplo), **problema abierto**, **demostrable**, **marcador** (`sorry` o definición vacía).

`qcal/GEOMETRIA_ESTADOS.lean` se audita y no se corrige: el significado del operador `T` queda para el autor.

---

## 1. Inventario

### 1.1 Módulos de `lake build Ramsey`

| Archivo | Axiomas | Definiciones clave | `sorry` |
|---|---|---|---|
| `Graph.lean` | ninguno | `Coloring`, `IsEdgeColoring`, `hasRedClique`, `hasBlueClique` | ninguno |
| `Classical.lean` | `ramsey_property`, monotonía, `R_symm`, `R_1_n`, `R_n_1`, valores 6/9/18, cotas 43/48 y 102/165, `exists_counterexample_of_lt_R` | `ClassicalRamseyAt`, `R = sInf` | ninguno |
| `Vibrational.lean` | `vibrational_polynomial_bound` | `f₀`, `circularDist`, `Instance` con `ω ∈ [0, f₀)`, `isRed`, `Rψ = sInf` | ninguno |
| `Reduction.lean` | ninguno | `vibToClassical`, `reduction_via_sat` concluye `Rψ ≤ N` | ninguno |
| `ReductionProof.lean` | ninguno | proyección y `Rψ_le_R` | ninguno |
| `SATVerification.lean` | tres certificados SAT | — | ninguno |
| `R55Proof.lean` | `sat_verified_unsat_43` | — | `R_5_5_le_43`, `R_5_5_exact` |
| `R66Proof.lean` | `sat_verified_unsat_108` | — | `R_6_6_le_108`, `R_6_6_exact` |
| `Ramsey.lean` | `existencia_coloracion_coherente_16` | `R_psi` alias de `Rψ` | `coherencia_conservada` |
| `CertifiedVibrationalTheorem.lean` | `vibrational_polynomial_bound_formula` | `Rψ_5_5_estimate := 16` | ninguno |
| `Instance.lean` | ninguno | segundo `Instance` y segundo `VibrationalUnsat`, mismo espacio de nombres `Ramsey` | ninguno |
| `VibrationalReduction.lean` | ninguno | `Resonant` por separación absoluta, no circular | ninguno |
| `HamiltonianOperator.lean` | 10 | varios `def := sorry` | 14 |
| `NoeticOperator.lean` | 22 | — | 2 |
| `NoeticPotential.lean` | 3 | — | ninguno |
| `K15Complete.lean`, `K17Operational.lean` | ninguno | — | ninguno |

### 1.2 Fuera del build

| Archivo | Axiomas | `sorry` / marcador |
|---|---|---|
| `proofs/Rpsi_5_5_le_16.lean` | `Rψ_5_5_counterexample_n16`, `polynomial_bound` | ninguno nuevo |
| `certificates/Rpsi_5_5_le_16.lean` | `R_psi_5_5_gt_16` | ninguno |
| `certificates/Rpsi_3_4_le_7.lean` | ninguno | 1 |
| `certificates/Rpsi_6_6_le_108.lean` | `sat_verified_unsat_108`, `vibrational_implies_classical`, `R_6_6_ge_102` | `R_classical := sorry` |
| `ramsey-qcal/cert/Rpsi_6_6_le_108.lean` | `rpsi_6_6_le_108`, `vibrational_reduction` | `classical_ramsey_6_6_le_108` |
| `formal/VibrationalRamsey.lean` | seis cotas, incluida `R_ψ_5_5_le_16` con `ε = 0.001` | `R_ψ := sorry` y varios teoremas |
| `formal/Theorems/R_psi_5_5_le_19.lean` | ninguno | 1 |
| `formal/Theorems/Rpsi_5_5_le_16.lean` | `rpsi_5_5_exact_value`, `rpsi_5_5_counterexample_n16` | 1 |
| `rpsi-proof/proofs/RamseyRpsi_5_5.lean` | `Rψ_5_5_counterexample_n16` | ninguno |
| `qcal/GEOMETRIA_ESTADOS.lean` | ninguno | 4, operador `T` |
| `qcal/LEAN4_v9_0_RESPIRACION.lean` | ninguno | `average_f0` ya no tiene `sorry`; quedan errores previos en teoremas posteriores |
| `qcal/PICODE_LEAN_v7_1.lean` | ninguno | 1 |
| `QCAL_Unified_Theory.lean` | `qcal_unification_principle` | ninguno en `millennium_problems_unified` |
| `formalization/lean/QCAL_Unified_Theory.lean` | 3 | ninguno |
| `qcal/LEAN4_v10` a `v12` | `f0_primordial`, `f0_is_141_7001` | ninguno |
| `examples/hamiltonian_example.lean`, `formal/Tactic.lean` | ninguno | 1 cada uno |
| `Historico/*` | copias literales, fuera del build | no son desarrollo vivo |
| `*_concat_part*.lean` | incluyen `vibrational_implies_classical` y `sat_verified_generic` en copias | fuera del build |

`test/test_reduction.lean`, `test/TestReduction.lean` y `scripts/verify_all.lean` siguen llamando a `vibrational_implies_classical`, que ya no existe en `Reduction.lean`.

---

## 2. Hallazgos

### H1. `R_1_n` y `R_n_1` contradicen la definición de `R`

- Archivo: `src/Ramsey/Classical.lean`, líneas 59 y 61.
- Enunciado: `R 1 n = 1` y `R n 1 = 1`, para todo `n`, incluido `0`.
- Fallo: un clique de tamaño 0 es el conjunto vacío, y `isMonochromaticClique` es verdadero en el vacío porque no hay pares `i < j`. Así, `ClassicalRamseyAt 1 0 0` y `ClassicalRamseyAt 0 1 0` valen. Como `R` es el ínfimo, `R 1 0 = 0` y `R 0 1 = 0`. Los axiomas dicen 1.
- Para `n ≥ 1` el valor clásico sí es 1: en `K_1` hay un clique rojo de tamaño 1, también por vacuidad de pares.
- Categoría: inconsistente.
- Arreglo mínimo: añadir la hipótesis `1 ≤ n`. Copiar los axiomas originales a `Historico/AxiomasRetirados.lean`.

### H2. `exists_counterexample_of_lt_R` es falso

- Archivo: `src/Ramsey/Classical.lean`, líneas 89–91.
- Enunciado: si `R r s ≥ n`, existe una coloración de `K_n` sin clique monocromático.
- Fallo: el comentario pide `n < R`, pero la hipótesis escrita es `R ≥ n`. Con `r = s = 3` y el axioma `R_3_3_eq`, se tiene `R 3 3 = 6`. Tomando `n = 6`, la hipótesis vale y la conclusión pide una coloración de `K_6` sin triángulo monocromático. Eso contradice `ramsey_property` en `n = 6`, porque `isValidRamseyColoring` solo mira pares `i < j`, y en `K_6` toda asignación de esos pares tiene triángulo monocromático.
- Además la conclusión no exige `IsEdgeColoring`.
- Categoría: falso.
- Arreglo mínimo: retirar el axioma y dejar un teorema con `n < R r s`, la coloración de aristas, y `sorry`. Copiar el original al histórico.

### H3. `vibrational_polynomial_bound` es falso en `r = s = 1`

- Archivo: `src/Ramsey/Vibrational.lean`, líneas 90–91.
- Enunciado: `∃ C, ∀ r s, Rψ r s ε ≤ C * √(r s) * log(r s)`.
- Fallo: `Real.log 1 = 0`, así que el lado derecho es 0. En `K_1` el único vértice forma un clique rojo de tamaño 1, otra vez por vacuidad de pares. En `K_0` no hay vértice. Luego `Rψ 1 1 ε = 1`, y `1 ≤ 0` es falso. Los parámetros externos `r` y `s` no se usan: el `∀` interior ya recorre todos los casos.
- Categoría: falso.
- Arreglo mínimo: cuantificar solo `2 ≤ r` y `2 ≤ s`. El enunciado restringido sigue siendo un axioma no demostrado; deja de ser refutado por este contraejemplo.

### H4. `vibrational_polynomial_bound_formula` es falso en `r = s = 1`

- Archivo: `src/Ramsey/CertifiedVibrationalTheorem.lean`, líneas 113–116.
- Enunciado: existe `n` con `n ≤ φ √(r s) log(r s) + 0.01` y toda instancia de ese tamaño tiene clique.
- Fallo: para `r = s = 1` la cota es `0.01`, así que `n = 0`. La única instancia vacía no contiene un clique de tamaño 1, luego `VibrationalUnsat` vale y la segunda mitad falla.
- Categoría: falso.
- Arreglo mínimo: añadir `2 ≤ r` y `2 ≤ s`.

### H5. `vibrational_reduction` sigue activo y va en la dirección falsa

- Archivo: `ramsey-qcal/cert/Rpsi_6_6_le_108.lean`, líneas 100–102.
- Enunciado: si ninguna asignación vibracional de `K_N` evita los cliques, entonces `Classical.Ramsey r s ≤ N`.
- Fallo: la dirección verdadera es la contraria. Toda instancia vibracional induce una coloración clásica, luego `R_ψ ≤ R`. No toda coloración clásica es vibracional. El propio archivo ya dejó `classical_ramsey_6_6_le_108` con `sorry`, pero el axioma sigue disponible.
- Categoría: falso.
- Arreglo mínimo: retirar el axioma al histórico. No sustituirlo por una cota clásica.

### H6. El mismo sentido falso sigue en `certificates/Rpsi_6_6_le_108.lean`

- Archivo: líneas 74–86.
- Enunciado: `vibrational_implies_classical` y el teorema `R_6_6_le_108`, que además cierra `R_6_6_exact` con `omega`.
- Fallo: `R_classical` está definido con `sorry`, y la reducción deduce una cota clásica desde un UNSAT vibracional. `R(6,6) = 108` queda así «demostrado» fuera del build.
- Categoría: falso.
- Arreglo mínimo: retirar el axioma y el cierre exacto; dejar la igualdad como enunciado abierto con `sorry`.

### H7. `ramsey_property` no está demostrado, pero no contradice la definición

- Archivo: `src/Ramsey/Classical.lean`, líneas 34–35.
- El predicado es monótono en `n`: un clique en `K_n` sigue siéndolo en `K_{n+1}`. Si el conjunto no es vacío, el ínfimo pertenece al conjunto y la propiedad vale. La no vacuidad para `r, s ≥ 1` es el teorema finito de Ramsey, que este repositorio no formaliza.
- Categoría: problema abierto, usado como axioma documentado.
- Arreglo mínimo: conservarlo. No es una contradicción interna mientras `R` sea ese ínfimo.

### H8. Dos estructuras `Instance` en el mismo espacio de nombres

- Archivos: `src/Ramsey/Vibrational.lean` línea 52 y `src/Ramsey/Instance.lean` línea 16.
- Ambos declaran `Ramsey.Instance` y `Ramsey.VibrationalUnsat`. Cada módulo compila solo. Importar los dos a la vez falla. `SATVerification_concat_part3.lean` importa ambos y no entra en el build.
- La resonancia de `Instance.lean` ya usa distancia circular módulo 141.7001, igual que la definición unificada. El choque es de nombres, no de unidades.
- Categoría: inconsistente como API, no como axioma.
- Arreglo mínimo: no fusionar en esta pasada. Queda anotado. El build de `Ramsey` no importa `Instance.lean` junto con los teoremas que usan el otro `Instance`.

### H9. Python usa `≤ ε` y Lean usa `< ε`

- `src/generate_rpsi_sat.py`, línea 39: `diff <= eps`.
- `src/Ramsey/Vibrational.lean`, línea 58: `circularDist < ε`.
- `docs/CLARIFICATION_R_vs_Rpsi.md` dice `< ε`. Las unidades ya coinciden: frecuencias en hercios, módulo `f₀ = 141.7001`.
- Categoría: inconsistente entre código y Lean, en el borde `diff = ε`.
- Arreglo mínimo: no cambiar el generador en esta pasada. Decisión del autor: unificar en `<` o en `≤`.

### H10. El documento de aclaración invierte los colores

- `docs/CLARIFICATION_R_vs_Rpsi.md` llama azul a la arista resonante. Lean y el generador SAT la llaman roja.
- `R_ψ` pide un clique monocromático de cualquiera de los dos colores, así que el número no cambia.
- Categoría: inconsistente solo en la etiqueta.
- Arreglo mínimo: no tocar en esta pasada.

### H11. Axiomas SAT del build

- `sat_verified_unsat_43`, `sat_verified_unsat_108`, y los tres de `SATVerification.lean`.
- Hablan del `Instance` unificado. No se han reejecutado aquí. `Rψ_5_5_le_43` y `Rψ_6_6_le_108` dependen de ellos y no concluyen cotas clásicas.
- Categoría: problema abierto computacional.
- Arreglo mínimo: conservarlos, sin usarlos para `R(5,5) ≤ 43` ni `R(6,6) ≤ 108`.

### H12. `formal/VibrationalRamsey.lean` define `R_ψ` con `sorry`

- Líneas 84–85 y 126: `R_ψ := sorry` y el axioma `R_ψ_5_5_le_16` con `ε = 0.001`.
- Un `sorry` en una definición no fija un número. El axioma no habla del `Rψ` del build.
- El SAT de `ε = 0.037` no refuta por sí solo una cota con `ε = 0.001`.
- Categoría: marcador.
- Arreglo mínimo: fuera de esta pasada correctiva, salvo retirar el axioma si se considera contradictorio con el nombre. Se deja abierto.

### H13. Operador `T`

- `qcal/GEOMETRIA_ESTADOS.lean`, líneas 89, 107, 108, 185 y 194.
- `T = R` y `R ES = Ψ ≠ ES`. Los cuatro `sorry` corresponden a enunciados falsos con esa definición.
- Categoría: falso con la definición actual. La corrección espera la decisión del autor.
- Arreglo mínimo: ninguno en esta pasada.

### H14. Índices de deficiencia

- `HamiltonianOperator.lean` y `NoeticOperator.lean`: `deficiencyIndices` y varios predicados siguen en `sorry` o como axioma. El axioma de índices cero, leído para todo potencial real, es más fuerte que el teorema de Sturm–Liouville.
- Categoría: marcador / axioma más fuerte que el teorema citado.
- Arreglo mínimo: no entra en la corrección de axiomas de Ramsey de esta pasada.

### H15. Archivos que aún dependen de nombres retirados

- `test/test_reduction.lean` líneas 22–25, `test/TestReduction.lean` línea 52, `scripts/verify_all.lean` línea 56: llaman a `vibrational_implies_classical`, retirado del build.
- `proofs/README.md` e `IMPLEMENTATION_VIBRATIONAL_THEOREM.md` siguen citando `sat_verified_rpsi_5_5`.
- `Historico` y los `concat_part` conservan los axiomas retirados a propósito. No entran en el build.
- Categoría: inconsistente con el desarrollo vivo.
- Arreglo mínimo: en los tests y en `verify_all`, dejar de invocar el teorema retirado. Copiar el texto anterior al histórico.

### H16. Cotas clásicas abiertas

- `R_5_5_le_43`, `R_5_5_exact`, `R_6_6_le_108`, `R_6_6_exact` terminan en `sorry`.
- Categoría: problema abierto.
- Arreglo mínimo: conservarlos así.

### H17. `sInf` del conjunto vacío

- Si para algún `r, s, ε` ninguna `n` cumple `VibrationalForces`, `Rψ` vale 0, porque el ínfimo de `ℕ` en el vacío es 0. El comentario de `Vibrational.lean` línea 82 ya lo dice. Para `r, s ≥ 1` y `ε > 0` el conjunto no es vacío: en cuanto `n` es grande, el principio del palomar circular fuerza un clique, pero eso no está formalizado.
- Categoría: problema abierto.
- Arreglo mínimo: no redefinir `Rψ` en esta pasada.

---

## 3. Qué no es un hallazgo nuevo

- `average_f0` ya integra un periodo.
- `sat_verified_generic` y `sat_verified_rpsi_5_5` ya no están en el desarrollo vivo.
- `Rψ_le_R` ya está demostrado por proyección.

## 4. Corrección aplicada después de esta auditoría

Sobre la rama `cursor/ramsey-auditoria-correccion-315d`:

- `R_1_n` y `R_n_1` exigen `1 ≤ n`.
- `exists_counterexample_of_lt_R` deja de ser axioma. El enunciado correcto, con `n < R r s` y coloración de aristas, queda con `sorry`.
- Los dos axiomas polinómicos exigen `2 ≤ r` y `2 ≤ s`.
- Se retiran `vibrational_reduction` y el `vibrational_implies_classical` de `certificates/Rpsi_6_6_le_108.lean`.
- Los tests y `scripts/verify_all.lean` dejan de llamar al teorema retirado y solo concluyen una cota vibracional.

Siguen abiertos: `T`, la desigualdad `<` frente a `≤`, las cotas clásicas, los certificados SAT y los `sorry` del operador.

## 5. Orden de la corrección

1. Restringir `R_1_n` y `R_n_1` a `1 ≤ n`.
2. Retirar `exists_counterexample_of_lt_R` y dejar el enunciado correcto con `sorry`.
3. Restringir los dos axiomas polinómicos a `2 ≤ r` y `2 ≤ s`.
4. Retirar `vibrational_reduction` y el axioma análogo de `certificates/Rpsi_6_6_le_108.lean`.
5. Actualizar los tests que llaman al teorema retirado.
6. No tocar `T`.
