import Results
import Torus

/- A client of the released Lean declarations. This file checks the numbers
   and normalizations in Proposition 4. Constructing a patch from a mesh,
   verifying the continuous estimates and realizing the torus are separate
   tasks described in the paper. -/
namespace EndpointAudit
open Cyclic
noncomputable section
variable {V : Type} [DecidableEq V] {m n : ℕ}

/-- A true label marks a five. Every other mark is a seven. -/
def charge (f : V → Bool) (x y : ℝ) (v : V) :=
  (if f v then x else 0) + (if ¬ f v then y else 0)

omit [DecidableEq V] in
theorem sumCharge (f : V → Bool) (A : Finset V) (x y : ℝ) :
    ∑ v ∈ A, charge f x y v =
      ((A.filter (fun v => f v)).card : ℝ) * x +
      ((A.filter (fun v => ¬ f v)).card : ℝ) * y := by
  simp only [charge, Finset.sum_add_distrib, ← Finset.sum_filter,
    Finset.sum_const, nsmul_eq_mul]

/-- Only used faces enter the threshold test. The patch of each remaining
    marking has exactly its two residual counts and no free payment variable. -/
def Residual (d : Table) (sc x y : ℝ) (f : V → Bool)
    (C : Fin m → Finset V) (M : Finset V) (E : Fin m → ℝ) : Prop :=
  ∀ A ⊆ M, (∀ i ∈ used C A, E i < ∑ v ∈ A ∩ C i, charge f x y v) →
    ∃ T : Patch m (A.filter (fun v => f v)).card (A.filter (fun v => ¬ f v)).card,
      Incidence T 0 0 ∧
      Local d T (fun i => sc * (if i ∈ used C A then E i else 0))

variable {f : V → Bool} {C : Fin m → Finset V} {M : Finset V} {E : Fin m → ℝ}

theorem toReduction {d : Table} {sc x y : ℝ}
    (h : Residual d sc x y f C M E) (a b : ℝ) :
    Reduction d sc a b C E (charge f a b) (charge f x y) M := by
  intro A ha small
  obtain ⟨T, hi, hl⟩ := h A ha small
  exact ⟨_, _, T, sumCharge f A a b, hi, hl⟩

theorem spring (positive : 0 < n)
    (five : (M.filter (fun v => f v)).card = n)
    (seven : (M.filter (fun v => ¬ f v)).card = n)
    (nonneg : ∀ i, 0 ≤ E i)
    (h : Residual Cyclic.spring (2/5) 0.073 0.054 f C M E) :
    0.12613663 ≤ (∑ i ∈ used C M, E i) / (n : ℝ) := by
  have cap : ∀ v, charge f 0.07233073 0.05380590 v ≤ charge f 0.073 0.054 v := by
    intro v
    cases hv : f v <;> norm_num [charge, hv]
  have b := springAll nonneg cap (toReduction h _ _)
  rw [sumCharge, five, seven] at b
  apply (le_div_iff₀ (Nat.cast_pos.mpr positive : (0 : ℝ) < n)).mpr
  linarith only [b]

theorem square (positive : 0 < n)
    (five : (M.filter (fun v => f v)).card = n)
    (seven : (M.filter (fun v => ¬ f v)).card = n)
    (nonneg : ∀ i, 0 ≤ E i)
    (h : Residual universal (1/10) 0.284 0.211 f C M E) :
    0.49396181 ≤ (∑ i ∈ used C M, E i) / (n : ℝ) := by
  have cap : ∀ v, charge f 0.28354797 0.21041384 v ≤ charge f 0.284 0.211 v := by
    intro v
    cases hv : f v <;> norm_num [charge, hv]
  have b := universalAll nonneg cap (toReduction h _ _)
  rw [sumCharge, five, seven] at b
  apply (le_div_iff₀ (Nat.cast_pos.mpr positive : (0 : ℝ) < n)).mpr
  linarith only [b]

/-- The energy function in these two checks is zero outside the used faces. -/
theorem intervalSquare (positive : 0 < n) (T : Patch m n n)
    (inc : Incidence T 0 0) (loc : Local lengths T (fun i => E i / 10)) :
    0.49966480 ≤ (∑ i, E i) / (n : ℝ) := by
  apply (le_div_iff₀ (Nat.cast_pos.mpr positive : (0 : ℝ) < n)).mpr
  linarith only [lengthsBound inc loc]

theorem intervalShear (positive : 0 < n) (T : Patch m n n)
    (inc : Incidence T 0 0) (loc : Local shear T E) :
    0.03659494 ≤ (∑ i, E i) / (n : ℝ) := by
  apply (le_div_iff₀ (Nat.cast_pos.mpr positive : (0 : ℝ) < n)).mpr
  linarith only [shearBound inc loc]

theorem torusNumbers :
    Torus.orbit Torus.spring 0.5844 0.6851 0.8763 0.4340 < 0.136493 ∧
    Torus.window 0.5702 0.6712 0.8824 0.4150 ∧
    Torus.orbit Torus.square 0.5702 0.6712 0.8824 0.4150 < 0.551896 ∧
    Torus.window 0.5737 0.6617 0.8857 0.4228 ∧
    Torus.shear 0.5737 0.6617 0.8857 0.4228 < 0.040663 :=
  ⟨Torus.springUpper, Torus.squareUpper.1, Torus.squareUpper.2, Torus.shearUpper⟩

end
end EndpointAudit

#print axioms EndpointAudit.spring
#print axioms EndpointAudit.square
#print axioms EndpointAudit.intervalSquare
#print axioms EndpointAudit.intervalShear
#print axioms EndpointAudit.torusNumbers
