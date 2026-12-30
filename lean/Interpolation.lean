import Mathlib.Analysis.Convex.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace Cyclic
open Set

/-- A two-sided derivative on the closed interval suffices for applications
    to the smooth functions used in the paper. Only an upper bound is needed. -/
def Upper (a b K : ℝ) (f : ℝ → ℝ) : Prop :=
  ∃ u v : ℝ → ℝ, ∀ x ∈ Icc a b,
    HasDerivAt f (u x) x ∧ HasDerivAt u (v x) x ∧ v x ≤ K

theorem secant {a b K m x : ℝ} {f : ℝ → ℝ} (hab : a < b) (hK : 0 ≤ K)
    (h : Upper a b K f) (ha : m ≤ f a) (hb : m ≤ f b) (hx : x ∈ Icc a b) :
    m - K * (b-a)^2/8 ≤ f x := by
  obtain ⟨u,v,h⟩ := h
  let g := fun t => f t - K/2 * ((t-a)*(t-b))
  let g' := fun t => u t - K/2 * ((t-b)+(t-a))
  have dg : ∀ t ∈ Icc a b, HasDerivAt g (g' t) t := by
    intro t ht
    have d := (((hasDerivAt_id' t).sub_const a).mul ((hasDerivAt_id' t).sub_const b)).const_mul (K/2)
    simp only [one_mul,mul_one] at d
    exact (h t ht).1.sub d
  have ddg : ∀ t ∈ Icc a b, HasDerivAt g' (v t - K) t := by
    intro t ht
    have d := (((hasDerivAt_id' t).sub_const b).add ((hasDerivAt_id' t).sub_const a)).const_mul (K/2)
    have iden : K / 2 * (1+1) = K := by ring
    simp only [iden] at d
    exact (h t ht).2.1.sub d
  have conc : ConcaveOn ℝ (Icc a b) g :=
    concaveOn_of_hasDerivWithinAt2_nonpos (convex_Icc a b)
      (fun t ht => (dg t ht).continuousAt.continuousWithinAt)
      (fun t ht => (dg t (interior_subset ht)).hasDerivWithinAt)
      (fun t ht => (ddg t (interior_subset ht)).hasDerivWithinAt)
      (fun t ht => sub_nonpos.mpr (h t (interior_subset ht)).2.2)
  have A : m ≤ g a := by simpa [g] using ha
  have B : m ≤ g b := by simpa [g] using hb
  let l := (b-x)/(b-a)
  let r := (x-a)/(b-a)
  have d := sub_pos.mpr hab
  have hl : 0 ≤ l := div_nonneg (sub_nonneg.mpr hx.2) d.le
  have hr : 0 ≤ r := div_nonneg (sub_nonneg.mpr hx.1) d.le
  have one : l+r = 1 := by dsimp [l,r]; field_simp; ring
  have center : l*a+r*b = x := by dsimp [l,r]; field_simp; ring
  have cc := conc.2 (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hl hr one
  simp only [smul_eq_mul, center] at cc
  have low : m ≤ g x := calc
    m = l*m+r*m := by rw [← add_mul, one, one_mul]
    _ ≤ l*g a + r*g b := add_le_add (mul_le_mul_of_nonneg_left A hl) (mul_le_mul_of_nonneg_left B hr)
    _ ≤ g x := cc
  dsimp [g] at low
  linarith only [low, mul_nonneg hK (sq_nonneg (2*x-a-b))]

/-- Eight lower bounds on a cube imply the interior bound used by verify.py. -/
theorem box {a b c h K : ℝ} (hh : 0 < h) (hk : 0 ≤ K) (F : ℝ → ℝ → ℝ → ℝ)
    (dx : ∀ y ∈ Icc b (b+h), ∀ z ∈ Icc c (c+h), Upper a (a+h) K (fun x => F x y z))
    (dy : ∀ x ∈ Icc a (a+h), ∀ z ∈ Icc c (c+h), Upper b (b+h) K (fun y => F x y z))
    (dz : ∀ x ∈ Icc a (a+h), ∀ y ∈ Icc b (b+h), Upper c (c+h) K (fun z => F x y z))
    (corners : ∀ x, x = a ∨ x = a+h → ∀ y, y = b ∨ y = b+h →
      ∀ z, z = c ∨ z = c+h → 3*K*h^2/8 ≤ F x y z)
    {x y z : ℝ} (hx : x ∈ Icc a (a+h)) (hy : y ∈ Icc b (b+h)) (hz : z ∈ Icc c (c+h)) :
    0 ≤ F x y z := by
  have hl : ∀ t : ℝ, t < t+h := fun t => lt_add_of_pos_right t hh
  have ends : ∀ t u : ℝ, u = t ∨ u = t+h → u ∈ Icc t (t+h) := by
    rintro t u (rfl|rfl)
    · exact left_mem_Icc.mpr (hl _).le
    · exact right_mem_Icc.mpr (hl _).le
  have first : ∀ j, j = b ∨ j = b+h → ∀ k, k = c ∨ k = c+h → 2*K*h^2/8 ≤ F x j k := by
    intro j hj k hk'
    have s := secant (hl a) hk (dx j (ends _ _ hj) k (ends _ _ hk'))
      (corners _ (.inl rfl) j hj k hk') (corners _ (.inr rfl) j hj k hk') hx
    linarith only [s]
  have second : ∀ k, k = c ∨ k = c+h → K*h^2/8 ≤ F x y k := by
    intro k h'
    have s := secant (hl b) hk (dy x hx k (ends _ _ h'))
      (first _ (.inl rfl) k h') (first _ (.inr rfl) k h') hy
    linarith only [s]
  have s := secant (hl c) hk (dz x hx y hy)
    (second _ (.inl rfl)) (second _ (.inr rfl)) hz
  linarith only [s]

end Cyclic
