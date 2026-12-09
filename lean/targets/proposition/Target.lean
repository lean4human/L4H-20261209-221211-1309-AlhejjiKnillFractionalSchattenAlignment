import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder

/-- Multiply the factors in the order of the letters, with the identity for the empty word. -/
def AlhejjiKnillSchattenAlignment.wordProduct {m : ℕ}
    (A : Bool → Matrix (Fin m) (Fin m) ℂ) : List Bool → Matrix (Fin m) (Fin m) ℂ
  | [] => 1
  | b :: s => A b * wordProduct A s

/-- The Schatten p-norm via the continuous functional calculus of the Gram matrix. -/
noncomputable def AlhejjiKnillSchattenAlignment.schattenNorm {d : Type*}
    [Fintype d] [DecidableEq d] (A : Matrix d d ℂ) (p : ℝ) : ℝ :=
  RCLike.re ((Matrix.isHermitian_mul_conjTranspose_self A.conjTranspose).cfc (· ^ (p / 2))).trace ^
    (1 / p)

/-- Alhejji and Knill, arXiv:2307.06894v3, Section VI, item 1. -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (a₀ a₁ b₀ b₁ : Matrix (Fin m) (Fin m) ℂ),
    a₀.PosSemidef → a₁.PosSemidef → b₀.PosSemidef → b₁.PosSemidef →
    a₀.charpoly = b₀.charpoly → a₁.charpoly = b₁.charpoly →
    (∀ s : List Bool,
      (AlhejjiKnillSchattenAlignment.wordProduct (fun b => if b then a₁ else a₀) s).trace.im = 0 ∧
      ‖(AlhejjiKnillSchattenAlignment.wordProduct (fun b => if b then b₁ else b₀) s).trace‖ ≤
        (AlhejjiKnillSchattenAlignment.wordProduct (fun b => if b then a₁ else a₀) s).trace.re) →
    ∀ p : ℝ, 1 ≤ p →
      AlhejjiKnillSchattenAlignment.schattenNorm (b₀ + b₁) p ≤
        AlhejjiKnillSchattenAlignment.schattenNorm (a₀ + a₁) p
