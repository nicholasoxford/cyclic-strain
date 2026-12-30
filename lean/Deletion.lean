import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.Push
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Basic

namespace Cyclic

variable {V F : Type} [Fintype F] [DecidableEq F] [DecidableEq V]

/-- Faces touching a set of marks. -/
def used (corners : F → Finset V) (M : Finset V) : Finset F :=
  Finset.univ.filter (fun t => (M ∩ corners t).Nonempty)

omit [DecidableEq F] in
theorem mem_used {corners : F → Finset V} {M : Finset V} {t : F} :
    t ∈ used corners M ↔ (M ∩ corners t).Nonempty := by
  simp [used]

/-- It suffices to handle subsets where no one face can fund all its own
    marked corners at the thresholds. No charge is counted twice. -/
theorem deletion (corners : F → Finset V) (E : F → ℝ) (pay threshold : V → ℝ)
    (nonneg : ∀ t, 0 ≤ E t) (cap : ∀ v, pay v ≤ threshold v) (M : Finset V)
    (small : ∀ A ⊆ M, (∀ t ∈ used corners A, E t < ∑ v ∈ A ∩ corners t, threshold v) →
      (∑ v ∈ A, pay v) ≤ ∑ t ∈ used corners A, E t) :
    (∑ v ∈ M, pay v) ≤ ∑ t ∈ used corners M, E t := by
  induction M using Finset.strongInductionOn with
  | _ M ih =>
    by_cases fit : ∀ t ∈ used corners M, E t < ∑ v ∈ M ∩ corners t, threshold v
    · exact small M (Finset.Subset.refl M) fit
    push Not at fit
    obtain ⟨t,ht,expensive⟩ := fit
    let R := M \ corners t
    have sub : R ⊆ M := Finset.sdiff_subset
    have strict : R ⊂ M := by
      obtain ⟨v,hv⟩ := mem_used.mp ht
      have H := Finset.mem_inter.mp hv
      exact ⟨sub,fun h => (Finset.mem_sdiff.mp (h H.1)).2 H.2⟩
    have rest := ih R strict (fun A h => small A (h.trans sub))
    have out : t ∉ used corners R := by
      intro h
      obtain ⟨v,hv⟩ := mem_used.mp h
      have H := Finset.mem_inter.mp hv
      exact (Finset.mem_sdiff.mp H.1).2 H.2
    have cover : insert t (used corners R) ⊆ used corners M := by
      intro u hu
      rcases Finset.mem_insert.mp hu with rfl|h
      · exact ht
      obtain ⟨v,hv⟩ := mem_used.mp h
      have H := Finset.mem_inter.mp hv
      exact mem_used.mpr ⟨v,Finset.mem_inter.mpr ⟨sub H.1,H.2⟩⟩
    calc
      _ = (∑ v ∈ M ∩ corners t, pay v) + ∑ v ∈ R, pay v :=
        (Finset.sum_inter_add_sum_sdiff M (corners t) pay).symm
      _ ≤ E t + ∑ u ∈ used corners R, E u :=
        add_le_add ((Finset.sum_le_sum (fun v _ => cap v)).trans expensive) rest
      _ = ∑ u ∈ insert t (used corners R), E u := (Finset.sum_insert out).symm
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg cover fun i _ _ => nonneg i

end Cyclic
