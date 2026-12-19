import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Radial equations in dimension m+1, with unit horizon radius. The dot is
r times the ordinary derivative. Here X = r^(-m), c is the coefficient
of X in B, z is the inverse squared curvature radius, and a is the
coefficient of r² X in the subtracted mass term. These are scalar
statements. The geometric reduction and the global bundle are separate.
-/
namespace Radial

noncomputable section

def B (c X : ℝ) := 1 + c * X
def V (z a c r X : ℝ) := 1 + z * r^2 - a * r^2 * X + c * X
def D (m c X : ℝ) := -m * c * X / (2 * B c X)
def G (m z a c r X : ℝ) := 2*z*r^2 + (m-2)*a*r^2*X - m*c*X
def H (m z a c r X : ℝ) := 4*z*r^2 - (m-2)^2*a*r^2*X + m^2*c*X
def J (m c X : ℝ) := -m * D m c X - 2 * D m c X ^ 2
def W (w c X : ℝ) := w * X / B c X

theorem inversePower (m : ℕ) {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun t : ℝ => (t ^ m)⁻¹) (-(m : ℝ) * (r^m)⁻¹ / r) r := by
  apply ((hasDerivAt_pow m r).inv (pow_ne_zero m hr.ne')).congr_deriv
  cases m with
  | zero => simp
  | succ j =>
    simp only [Nat.succ_sub_one, pow_succ]
    field_simp

set_option maxHeartbeats 800000 in
theorem radialDerivatives (m z a c w : ℝ) (x : ℝ → ℝ) {r : ℝ} (hr : 0 < r)
    (hx : HasDerivAt x (-m * x r / r) r) (hb : B c (x r) ≠ 0) :
    HasDerivAt (fun t => V z a c t (x t)) (G m z a c r (x r) / r) r ∧
    HasDerivAt (fun t => G m z a c t (x t)) (H m z a c r (x r) / r) r ∧
    HasDerivAt (fun t => D m c (x t)) (J m c (x r) / r) r ∧
    HasDerivAt (fun t => W w c (x t)) (-m * w * x r / (r * B c (x r)^2)) r := by
  have h := hasDerivAt_pow 2 r
  have hB : HasDerivAt (fun t => B c (x t)) (c * (-m*x r/r)) r :=
    (hx.const_mul c).const_add 1
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply ((((h.const_mul z).const_add 1).sub ((h.const_mul a).mul hx)).add
      (hx.const_mul c)).congr_deriv
    simp only [G, Nat.cast_ofNat, Nat.reduceSub, pow_one]
    field_simp
    ring
  · apply (((h.const_mul (2*z)).add ((h.const_mul ((m-2)*a)).mul hx)).sub
      (hx.const_mul (m*c))).congr_deriv
    simp only [H, Nat.cast_ofNat, Nat.reduceSub, pow_one]
    field_simp
    ring
  · apply ((hx.const_mul (-m*c)).div (hB.const_mul 2) (mul_ne_zero two_ne_zero hb)).congr_deriv
    unfold J D
    field_simp
  · apply ((hx.const_mul w).div hB hb).congr_deriv
    field_simp
    unfold B
    ring

set_option maxHeartbeats 1500000 in
/-- All four diagonal equations after multiplication by r².
The angular equation is the conserved flux in radialDerivatives. -/
theorem vacuum (m z a c w r X : ℝ) (hw : w^2 = c * (a + z*c)) (hb : B c X ≠ 0) :
    let v := V z a c r X
    let g := G m z a c r X
    let d := D m c X
    let j := J m c X
    let e := m^2*w^2*r^2*X^2/(2 * B c X ^ 2)
    let s := g + (m-2)*v
    m - 2*B c X - s = -m*z*r^2 ∧
    j + m*d + 2*d^2 = 0 ∧
    (H m z a c r X + (m-2)*g)/2 - s*d - v*j - e = m*z*r^2 ∧
    -s*(1+d) - v*j + (m-2)*B c X - e = -m*z*r^2 := by
  dsimp only
  rw [hw]
  unfold H G V J D
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold B
    ring
  · ring
  · field_simp
    unfold B
    ring
  · field_simp
    unfold B
    ring

def spin (m z : ℝ) := m * (1+z) / 2 - 1
def mass (m z : ℝ) := 1 + z + spin m z

theorem extremal (m z : ℝ) :
    let c := spin m z
    let a := mass m z
    V z a c 1 1 = 0 ∧ G m z a c 1 1 = 0 ∧
    H m z a c 1 1 = 2*m*(c+z) ∧
    c * (a + z*c) = m/2*c*(1+z)^2 ∧
    m^2*(c * (a + z*c)) = (2*m*c)*B c 1 ^ 2 := by
  dsimp [V, G, H, B, mass, spin]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- There is no further zero outside the double horizon. -/
theorem exterior (m : ℕ) (hm : 6 ≤ (m : ℝ)) {z r : ℝ} (hz : 0 ≤ z) (hr : 1 < r) :
    0 < V z (mass m z) (spin m z) r ((r^m)⁻¹) := by
  let f (t : ℝ) := t^m * (1+z*t^2) - mass m z * t^2 + spin m z
  have hm' : 0 < m := by exact_mod_cast (show (0:ℝ) < m by linarith)
  have mono : StrictMonoOn f (Set.Ici 1) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici _)
    · unfold f
      fun_prop
    intro t ht
    rw [interior_Ici] at ht
    change 1 < t at ht
    have ht0 : 0 < t := by linarith
    have hh : HasDerivAt f
        (t * ((m : ℝ) * (t^(m-2) - 1) + (m+2:ℝ) * z * (t^m-1))) t := by
      have h := hasDerivAt_pow 2 t
      apply ((((hasDerivAt_pow m t).mul ((h.const_mul z).const_add 1)).sub
        (h.const_mul (mass m z))).add_const (spin m z)).congr_deriv
      have hm6 : 6 ≤ m := by exact_mod_cast hm
      have he : t^(m-1) = t^(m-2)*t := by
        rw [← pow_succ, show m-2+1 = m-1 by omega]
      simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, he, mass, spin]
      rw [show t^m = t^(m-2) * t^2 by rw [← pow_add, show m-2+2 = m by omega]]
      ring
    rw [hh.deriv]
    have hm6 : 6 ≤ m := by exact_mod_cast hm
    have hA := sub_pos.mpr (one_lt_pow₀ ht (show m-2 ≠ 0 by omega))
    have hB := sub_pos.mpr (one_lt_pow₀ ht hm'.ne')
    positivity
  have hlt := mono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hr.le) hr
  have hz1 : f 1 = 0 := by simp [f, mass]
  rw [hz1] at hlt
  have hr0 : 0 < r := by linarith
  have eq : V z (mass m z) (spin m z) r ((r^m)⁻¹) = f r / r^m := by
    unfold V f
    field_simp
  rw [eq]
  exact div_pos hlt (pow_pos hr0 _)

/-- A smooth outward causal arc cannot emerge from the horizon.
Take u = r-1 on an interval where u is nonnegative. -/
theorem barrier {a b C : ℝ} (hab : a ≤ b) (u : ℝ → ℝ) (ha : u a = 0)
    (hc : ContinuousOn u (Set.Icc a b))
    (hd : ∀ t ∈ Set.Ioo a b, DifferentiableAt ℝ u t ∧ deriv u t ≤ C * u t) :
    u b ≤ 0 := by
  let f (t : ℝ) := Real.exp (-C*t)*u t
  have df (t : ℝ) (ht : t ∈ interior (Set.Icc a b)) :
      HasDerivAt f (Real.exp (-C*t) * (deriv u t - C * u t)) t := by
    rw [interior_Icc] at ht
    apply ((((hasDerivAt_id' t).const_mul (-C)).exp).mul
      (hd t ht).1.hasDerivAt).congr_deriv
    ring
  have hf : AntitoneOn f (Set.Icc a b) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact ContinuousOn.mul (by fun_prop) hc
    · exact fun t ht => (df t ht).differentiableAt.differentiableWithinAt
    intro t ht
    rw [(df t ht).deriv]
    rw [interior_Icc] at ht
    exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le (sub_nonpos.mpr (hd t ht).2)
  have he := hf (Set.left_mem_Icc.mpr hab) (Set.right_mem_Icc.mpr hab) hab
  simp only [f, ha, mul_zero] at he
  exact nonpos_of_mul_nonpos_right he (Real.exp_pos _)

/-- Differentiating the vertical equation at the horizon produces two
roots. Positive expansion of the section volume excludes one of them. -/
theorem horizonSlope (m z u : ℝ) (hm : 6 ≤ m) (hz : 0 ≤ z)
    (ht : 0 < m - 1 + u)
    (hq : let c := spin m z
          let b := 1+c
          2*m*b*u - 2*m*c + m*c*(2*m+4*u) - (2*m*z-4*b*u)*u = 0) :
    u = -(m * spin m z) / (2 * (1 + spin m z)) := by
  have hb : 0 < 1 + spin m z := by
    unfold spin
    nlinarith
  have e : (m - 1 + u) * (2*(1+spin m z)*u + m*spin m z) = 0 := by
    dsimp [spin] at hq ⊢
    linarith only [hq]
  have eu := (mul_eq_zero.mp e).resolve_left ht.ne'
  apply (eq_div_iff (by positivity : 2 * (1 + spin m z) ≠ 0)).mpr
  linarith only [eu]

/-- At any putative first differing Taylor order >= 2, the
indicial equation forces its coefficient to vanish. -/
theorem jetRigidity (m z l a : ℝ) (hm : 6 ≤ m) (hz : 0 ≤ z) (hl : 2 ≤ l)
    (he : let c := spin m z
          m * (c+z) * l*(l-1)*a + 2*m*(c+z)*l*a =
            (2*(1+c)*m + 4*m*c - 2*m*c)*a) : a = 0 := by
  have hc : 2 ≤ spin m z := by
    unfold spin
    nlinarith
  have hl6 : 6 ≤ l*(l+1) := by nlinarith
  have hpos : 0 < m * ((spin m z + z) * (l*(l+1)) - 2*(1+2*spin m z)) := by
    apply mul_pos (by linarith)
    nlinarith [mul_le_mul_of_nonneg_left hl6 (show 0 ≤ spin m z + z by linarith)]
  have e : m * ((spin m z + z) * (l*(l+1)) - 2*(1+2*spin m z)) * a = 0 := by
    dsimp only at he
    linarith only [he]
  exact (mul_eq_zero.mp e).resolve_left hpos.ne'

/-- The product factors cannot have a first nonzero relative Taylor
coefficient, even of order one. -/
theorem factorRigidity (m z l a : ℝ) (hm : 6 ≤ m) (hz : 0 ≤ z) (hl : 1 ≤ l)
    (he : m * (spin m z + z) * l*(l+1)*a = (-2*m+8*(1+spin m z))*a) :
    a = 0 := by
  have hb : 2 + 4*z ≤ spin m z + z := by
    unfold spin
    nlinarith
  have heq : -2*m+8*(1+spin m z) = 2*m*(1+2*z) := by
    unfold spin
    ring
  rw [heq] at he
  have hl2 : 2 ≤ l*(l+1) := by nlinarith
  have hpos : 0 < m * ((spin m z + z) * (l*(l+1)) - 2*(1+2*z)) := by
    apply mul_pos (by linarith)
    nlinarith [mul_le_mul_of_nonneg_left hl2 (show 0 ≤ spin m z + z by linarith)]
  have e : m * ((spin m z + z) * (l*(l+1)) - 2*(1+2*z)) * a = 0 := by
    linarith only [he]
  exact (mul_eq_zero.mp e).resolve_left hpos.ne'

end
#print axioms factorRigidity
#print axioms horizonSlope
#print axioms jetRigidity
#print axioms inversePower
#print axioms radialDerivatives
#print axioms vacuum
#print axioms extremal
#print axioms exterior
#print axioms barrier
end Radial
