import Mathlib

open scoped BigOperators
open Matrix

/-- Matrix of a product operator in the computational basis. -/
def PauwelsGuhne.tensorOp {n : ℕ} (M : Fin n → Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ j, M j (x j) (y j)

/-- A full orthonormal orbit under pairwise commuting product unitaries. -/
def PauwelsGuhne.IsCommutingProductEncoding {n : ℕ} (ψ : (Fin n → Fin 2) → ℂ)
    (U : Fin (2 ^ n) → Fin n → Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  (∀ a j, U a j ∈ Matrix.unitaryGroup (Fin 2) ℂ) ∧
  (∀ a b, PauwelsGuhne.tensorOp (U a) * PauwelsGuhne.tensorOp (U b) =
    PauwelsGuhne.tensorOp (U b) * PauwelsGuhne.tensorOp (U a)) ∧
  (∀ a b, ∑ x, star ((PauwelsGuhne.tensorOp (U a) *ᵥ ψ) x) * (PauwelsGuhne.tensorOp (U b) *ᵥ ψ) x =
    if a = b then 1 else 0)

/-- The same encoding conditions with Hermitian involutions at every site. -/
def PauwelsGuhne.IsCommutingReflectionEncoding {n : ℕ} (ψ : (Fin n → Fin 2) → ℂ)
    (U : Fin (2 ^ n) → Fin n → Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  PauwelsGuhne.IsCommutingProductEncoding ψ U ∧
  (∀ a j, (U a j).IsHermitian ∧ U a j * U a j = 1)

/-- Equality of the two classes of encodable qubit states. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ ψ : (Fin n → Fin 2) → ℂ,
    (∑ x, ‖ψ x‖ ^ 2 = 1) →
      ((∃ U, PauwelsGuhne.IsCommutingProductEncoding ψ U) ↔
       (∃ U, PauwelsGuhne.IsCommutingReflectionEncoding ψ U))
