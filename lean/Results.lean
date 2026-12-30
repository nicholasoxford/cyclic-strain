import Assembly
import Tables
import Deletion

namespace Cyclic

variable {m p q : ℕ} {P : Patch m p q}

theorem springConstants :
    (0.07233073 : ℝ) ≤ 5/2 * coeff spring.wp spring.cap5 ∧
    (0.05380590 : ℝ) ≤ 5/2 * coeff spring.wm spring.cap7 := by
  change _ ≤ 5/2 * coeff 3791685 107741387 ∧ _ ≤ 5/2 * coeff 5000000 308375159
  norm_num [coeff]
  constructor <;> linarith only [Real.pi_gt_d20]

theorem universalConstants :
    (0.28354797 : ℝ) ≤ 10 * coeff universal.wp universal.cap5 ∧
    (0.21041384 : ℝ) ≤ 10 * coeff universal.wm universal.cap7 := by
  change _ ≤ 10 * coeff 3710356 104999601 ∧ _ ≤ 10 * coeff 4084250 217287816
  norm_num [coeff]
  constructor <;> linarith only [Real.pi_gt_d20]

/-- The spring result before deletion. The local energy is (2/5)H. -/
theorem springBound (h : Incidence P 0 0) {H : Fin m → ℝ}
    (loc : Local spring P (fun i => 2/5 * H i)) :
    (p : ℝ) * 0.07233073 + (q : ℝ) * 0.05380590 ≤ ∑ i, H i := by
  have s := flat h springValid loc
  rw [← Finset.mul_sum] at s
  have a := mul_le_mul_of_nonneg_left springConstants.1 (Nat.cast_nonneg (α := ℝ) p)
  have b := mul_le_mul_of_nonneg_left springConstants.2 (Nat.cast_nonneg (α := ℝ) q)
  linarith only [a,b,s]

/-- The unrestricted squared-length result before deletion. -/
theorem universalBound (h : Incidence P 0 0) {Q : Fin m → ℝ}
    (loc : Local universal P (fun i => Q i / 10)) :
    (p : ℝ) * 0.28354797 + (q : ℝ) * 0.21041384 ≤ ∑ i, Q i := by
  have s := flat h universalValid loc
  simp only [div_eq_mul_inv, ← Finset.sum_mul] at s
  have a := mul_le_mul_of_nonneg_left universalConstants.1 (Nat.cast_nonneg (α := ℝ) p)
  have b := mul_le_mul_of_nonneg_left universalConstants.2 (Nat.cast_nonneg (α := ℝ) q)
  linarith only [a,b,s]

theorem lengthConstants :
    (0.29105403 : ℝ) ≤ 10 * coeff lengths.wp lengths.cap5 ∧
    (0.20861077 : ℝ) ≤ 10 * coeff lengths.wm lengths.cap7 := by
  change _ ≤ 10 * coeff 3896314 116967009 ∧ _ ≤ 10 * coeff 4654929 278852252
  norm_num [coeff]
  constructor <;> linarith only [Real.pi_gt_d20]

theorem shearConstants :
    (0.02155568 : ℝ) ≤ coeff shear.wp shear.cap5 ∧
    (0.01503926 : ℝ) ≤ coeff shear.wm shear.cap7 := by
  change _ ≤ coeff 2872764 85278280 ∧ _ ≤ coeff 3302077 195400055
  norm_num [coeff]
  constructor <;> linarith only [Real.pi_gt_d20]

/-- Q is the face sum of (s-1)^2 on used faces, set to zero elsewhere.
    Its normalization in the first certificate is Q/10. -/
theorem lengthsBound (h : Incidence P 0 0) {Q : Fin m → ℝ}
    (loc : Local lengths P (fun i => Q i / 10)) :
    (p : ℝ) * 0.29105403 + (q : ℝ) * 0.20861077 ≤ ∑ i, Q i := by
  have s := flat h lengthsValid loc
  simp only [div_eq_mul_inv, ← Finset.sum_mul] at s
  have a := mul_le_mul_of_nonneg_left lengthConstants.1 (Nat.cast_nonneg (α := ℝ) p)
  have b := mul_le_mul_of_nonneg_left lengthConstants.2 (Nat.cast_nonneg (α := ℝ) q)
  linarith only [a,b,s]

/-- The interval shear certificate uses B without a scale factor. -/
theorem shearBound (h : Incidence P 0 0) {B : Fin m → ℝ} (loc : Local shear P B) :
    (p : ℝ) * 0.02155568 + (q : ℝ) * 0.01503926 ≤ ∑ i, B i := by
  exact le_trans (add_le_add
    (mul_le_mul_of_nonneg_left shearConstants.1 (Nat.cast_nonneg p))
    (mul_le_mul_of_nonneg_left shearConstants.2 (Nat.cast_nonneg q))) (flat h shearValid loc)

theorem strictMargins :
    (1.10 : ℝ) * 0.113856 < 0.07233073 + 0.05380590 ∧
    (1.09 : ℝ) * 0.452858 < 0.28354797 + 0.21041384 ∧
    (1.10 : ℝ) * 0.452858 < 0.29105403 + 0.20861077 ∧
    (1.11 : ℝ) * 0.032820 < 0.02155568 + 0.01503926 := by norm_num

/-- Input to the deletion theorem expressed using a concrete restricted patch.
    Each subset A retains its original face energies on used faces. -/
def Reduction {V : Type} [DecidableEq V] (d : Table) (scale b₅ b₇ : ℝ)
    (corners : Fin m → Finset V) (E : Fin m → ℝ) (pay threshold : V → ℝ) (M : Finset V) :=
  ∀ A ⊆ M, (∀ t ∈ used corners A, E t < ∑ v ∈ A ∩ corners t, threshold v) →
    ∃ (j k : ℕ) (T : Patch m j k),
      (∑ v ∈ A, pay v) = j * b₅ + k * b₇ ∧ Incidence T 0 0 ∧
      Local d T (fun i => scale * (if i ∈ used corners A then E i else 0))

variable {V : Type} [DecidableEq V] {corners : Fin m → Finset V}
    {E : Fin m → ℝ} {pay threshold : V → ℝ} {M : Finset V}

theorem springAll (hn : ∀ t, 0 ≤ E t) (hc : ∀ v, pay v ≤ threshold v)
    (red : Reduction spring (2/5) 0.07233073 0.05380590 corners E pay threshold M) :
    (∑ v ∈ M, pay v) ≤ ∑ t ∈ used corners M, E t := by
  apply deletion corners E pay threshold hn hc M
  intro A hA h
  obtain ⟨j,k,T,rfl',inc,loc⟩ := red A hA h
  rw [rfl']
  have s := springBound (H := fun i => if i ∈ used corners A then E i else 0) inc loc
  simpa only [← Finset.sum_filter, Finset.filter_mem_eq_inter, Finset.univ_inter] using s

theorem universalAll (hn : ∀ t, 0 ≤ E t) (hc : ∀ v, pay v ≤ threshold v)
    (red : Reduction universal (1/10) 0.28354797 0.21041384 corners E pay threshold M) :
    (∑ v ∈ M, pay v) ≤ ∑ t ∈ used corners M, E t := by
  apply deletion corners E pay threshold hn hc M
  intro A hA h
  obtain ⟨j,k,T,rfl',inc,loc⟩ := red A hA h
  rw [rfl']
  have s := universalBound (Q := fun i => if i ∈ used corners A then E i else 0) inc (by
    intro i
    simpa only [one_div, div_eq_inv_mul, mul_one] using loc i)
  simpa only [← Finset.sum_filter, Finset.filter_mem_eq_inter, Finset.univ_inter] using s

end Cyclic
