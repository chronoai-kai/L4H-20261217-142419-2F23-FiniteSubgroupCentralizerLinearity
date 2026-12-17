import Mathlib.LinearAlgebra.Dual.Defs

namespace CentralizingTransvections

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

private def shift (v : V) (f : V →ₗ[K] K) : V →ₗ[K] V :=
  LinearMap.id + f.smulRight v

/-- The rank-one update fixes v and has inverse given by subtracting the update. -/
def transvection (v : V) (f : V →ₗ[K] K) (zero : f v = 0) : V ≃ₗ[K] V :=
  { toLinearMap := shift v f
    invFun := shift v (-f)
    left_inv := by
      intro x
      simp [shift, zero, map_add, map_smul]
    right_inv := by
      intro x
      simp [shift, zero, map_add, map_smul] }

theorem transvection_apply (v : V) (f : V →ₗ[K] K) (zero : f v = 0) (x : V) :
    transvection v f zero x = x + f x • v := rfl

theorem transvection_commutes {v : V} {f : V →ₗ[K] K} (zero : f v = 0)
    (a : V ≃ₗ[K] V) (fixed : a v = v) (invariant : ∀ x, f (a x) = f x) :
    Function.Commute (transvection v f zero) a := by
  intro x
  rw [transvection_apply, transvection_apply, map_add, map_smul, fixed, invariant]

theorem transvection_injective {v : V} (nonzero : v ≠ 0) :
    Function.Injective fun f : {f : V →ₗ[K] K // f v = 0} => transvection v f.val f.property := by
  intro f g eq
  ext x
  have he : x + f.val x • v = x + g.val x • v := congrArg (fun e : V ≃ₗ[K] V => e x) eq
  have hs := add_left_cancel he
  by_contra distinct
  have hzero : (f.val x - g.val x) • v = 0 := by rw [sub_smul, hs, sub_self]
  have cleared := congrArg (fun w : V => (f.val x - g.val x)⁻¹ • w) hzero
  rw [smul_smul, inv_mul_cancel₀ (sub_ne_zero.mpr distinct), one_smul, smul_zero] at cleared
  exact nonzero cleared

end CentralizingTransvections

#print axioms CentralizingTransvections.transvection_commutes
#print axioms CentralizingTransvections.transvection_injective
