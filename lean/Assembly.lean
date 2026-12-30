import Cyclic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Finite assembly, independent of which integer witness is chosen. The inputs
   to this theorem are displayed in the three fields of Incidence and in Local.
   No mesh, angle formula or interval implementation is axiomatized. -/
namespace Cyclic

structure Patch (m p q : ℕ) where
  face : Fin m → Fin 729
  five : Fin p → Fin 243
  seven : Fin q → Fin 2187
  s : Fin m → ℕ → ℝ
  dev : Fin m → ℕ → ℝ

variable {m p q : ℕ}

def tri (f : ℕ → ℝ) : ℝ := f 0 + f 1 + f 2

def edges (P : Patch m p q) (i : Fin m) (f : Side → ℝ → ℝ) : ℝ :=
  tri fun j => f (side (P.face i) j) (P.s i j)

def angles (P : Patch m p q) (i : Fin m) (w : ℕ → ℝ) : ℝ :=
  tri fun j => w (digit (P.face i) (2*j)) * P.dev i j

/-- Three incidence identities. The defect totals k₅,k₇ are the sums of
    2π minus the incident angles in each marked class. -/
structure Incidence (P : Patch m p q) (k₅ k₇ : ℝ) : Prop where
  corners : ∀ f : ℕ → ℕ → ℤ,
    (∑ i, faceWords f (P.face i)) =
    (∑ v, cycle f 5 2 (P.five v)) + ∑ v, cycle f 7 0 (P.seven v)
  pairs : ∀ f : Side → ℝ → ℝ,
    (∑ i, edges P i f) = ∑ i, edges P i (fun e s => f e.flip s)
  totals : ∀ w : ℕ → ℝ, w 1 = 0 →
    (∑ i, angles P i w) =
    w 2 * (p * Real.pi / 3 - k₅) + w 0 * (-(q * Real.pi / 3) - k₇)

def weight (d : Table) (a : ℕ) : ℝ :=
  if a = 2 then (d.wp : ℝ) else if a = 0 then -(d.wm : ℝ) else 0

def poly (d : Table) (e : Side) (s : ℝ) : ℝ :=
  (signed d.lin e : ℝ) * (s-1) + (signed d.quad e : ℝ) * (s-1)^2

/-- The continuous inequalities, scaled by 10^10. At unused faces E = 0. -/
def Local (d : Table) (P : Patch m p q) (E : Fin m → ℝ) : Prop :=
  ∀ i, 100 * angles P i (weight d) + 100 * edges P i (poly d) -
    100 * (price d (P.face i) : ℝ) ≤ 10000000000 * E i

variable {P : Patch m p q} {k₅ k₇ : ℝ}

theorem cancel (h : Incidence P k₅ k₇) (f : Side → ℝ → ℝ)
    (flip : ∀ e s, f e.flip s = -f e s) : (∑ i, edges P i f) = 0 := by
  have h' := h.pairs f
  have aux : ∀ i, edges P i (fun e s => f e.flip s) = -edges P i f := by
    intro i
    simp only [edges, tri, flip]
    ring
  simp only [aux, Finset.sum_neg_distrib] at h'
  linarith

theorem poly_zero (h : Incidence P k₅ k₇) (d : Table) :
    (∑ i, edges P i (poly d)) = 0 := by
  apply cancel h
  intro e s
  simp only [poly, signed_flip, Int.cast_neg]
  ring

theorem pay_zero (h : Incidence P k₅ k₇) (d : Table) :
    (∑ i, edgePay d (P.face i)) = 0 := by
  have z := cancel h (fun e _ => (signed d.edge e : ℝ))
    (fun e _ => by rw [signed_flip, Int.cast_neg])
  simp only [edges, tri] at z
  unfold edgePay
  exact_mod_cast z

theorem budget (h : Incidence P k₅ k₇) {d : Table} (v : Valid d) :
    (∑ i, 100 * price d (P.face i)) ≤ (p : ℤ)*d.cap5 + (q : ℤ)*d.cap7 := by
  have faces := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => v.face (P.face i))
  have five := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => v.five (P.five i))
  have seven := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => v.seven (P.seven i))
  rw [Finset.sum_add_distrib, pay_zero h d, add_zero, h.corners] at faces
  apply le_trans faces
  simpa only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] using
    add_le_add five seven

noncomputable def coeff (w cap : ℤ) : ℝ := (100 * (w : ℝ) * Real.pi / 3 - (cap : ℝ)) / 10000000000

/-- Both exact constants, with the signed correction for curvature. -/
theorem assemble (h : Incidence P k₅ k₇) {d : Table} (v : Valid d)
    {E : Fin m → ℝ} (loc : Local d P E) :
    (p : ℝ) * coeff d.wp d.cap5 + (q : ℝ) * coeff d.wm d.cap7 -
      ((d.wp : ℝ) * k₅ - (d.wm : ℝ) * k₇) / 100000000 ≤ ∑ i, E i := by
  have hb : (∑ i, 100 * (price d (P.face i) : ℝ)) ≤
      (p : ℝ) * (d.cap5 : ℝ) + (q : ℝ) * (d.cap7 : ℝ) := by
    exact_mod_cast budget h v
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _ => loc i)
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, ← Finset.mul_sum  -- collect the price term
    ] at hs
  rw [← Finset.mul_sum] at hb
  rw [← Finset.mul_sum, poly_zero h d, h.totals (weight d) (by simp [weight])] at hs
  simp only [weight, reduceCtorEq, ↓reduceIte] at hs
  unfold coeff
  linarith only [hb,hs]

/-- Straightforward corollary for flat marked stars. -/
theorem flat (h : Incidence P 0 0) {d : Table} (v : Valid d)
    {E : Fin m → ℝ} (loc : Local d P E) :
    (p : ℝ) * coeff d.wp d.cap5 + (q : ℝ) * coeff d.wm d.cap7 ≤ ∑ i, E i := by
  simpa using assemble h v loc

end Cyclic
