-- lakefile.lean
import Lake
open Lake DSL

package Ramsey where
  -- more package configuration options go here

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.3.0"

@[default_target]
lean_lib Ramsey where
  -- Los módulos viven en src/Ramsey; sin srcDir Lake busca Ramsey/ en la raíz.
  -- Los *_concat_part*.lean conservan tramos concatenados y no entran en el build.
  srcDir := "src"
  globs := #[
    .one `Ramsey.Graph,
    .one `Ramsey.Classical,
    .one `Ramsey.Vibrational,
    .one `Ramsey.Reduction,
    .one `Ramsey.Instance,
    .one `Ramsey.ReductionProof,
    .one `Ramsey.SATVerification,
    .one `Ramsey.R55Proof,
    .one `Ramsey.R66Proof,
    .one `Ramsey.HamiltonianOperator,
    .one `Ramsey.NoeticPotential,
    .one `Ramsey.NoeticOperator,
    .one `Ramsey.VibrationalReduction,
    .one `Ramsey.Ramsey,
    .one `Ramsey.K15Complete,
    .one `Ramsey.K17Operational,
    .one `Ramsey.CertifiedVibrationalTheorem
  ]

-- Verification script
lean_exe verify_all where
  root := `scripts.verify_all
