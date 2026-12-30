import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/- Arithmetic of the explicit examples. The geometry of the periodic
   triangulation and the edge multiplicities are proved in the paper. -/
namespace Cyclic.Torus
noncomputable section

def orbit (f : ℝ → ℝ) (a b c d : ℝ) : ℝ :=
  4*f (a^2 + b^2) + 4*f (c^2 + d^2) + f (4*a^2) + f (4*d^2)
    + 2*f ((a-c)^2 + (b+d)^2)

def spring (x : ℝ) := x + 1 - 2*Real.sqrt x
def square (x : ℝ) := (x-1)^2
def shear (a b c d : ℝ) :=
  0.090814 * orbit square a b c d -
  0.108 * (orbit id a b c d / 6 - 2*(a+c)*(b+d)/Real.sqrt 3)

def inside (x : ℝ) : Prop := 0.83^2 ≤ x ∧ x ≤ 1.24^2
def window (a b c d : ℝ) : Prop :=
  inside (a^2+b^2) ∧ inside (c^2+d^2) ∧ inside (4*a^2) ∧ inside (4*d^2) ∧
    inside ((a-c)^2+(b+d)^2)

theorem spring_eq {x : ℝ} (hx : 0 ≤ x) : spring x = (Real.sqrt x - 1)^2 := by
  unfold spring
  nlinarith only [Real.sq_sqrt hx]

theorem springUpper :
    orbit spring 0.5844 0.6851 0.8763 0.4340 < 0.136493 := by
  have h₁ : (0.900491737 : ℝ) ≤ Real.sqrt 0.81088537 := Real.le_sqrt_of_sq_le (by norm_num)
  have h₂ : (0.977884292 : ℝ) ≤ Real.sqrt 0.95625769 := Real.le_sqrt_of_sq_le (by norm_num)
  have h₃ : (1.1688 : ℝ) ≤ Real.sqrt 1.36609344 := Real.le_sqrt_of_sq_le (by norm_num)
  have h₄ : (0.868 : ℝ) ≤ Real.sqrt 0.753424 := Real.le_sqrt_of_sq_le (by norm_num)
  have h₅ : (1.156542441 : ℝ) ≤ Real.sqrt 1.33759042 := Real.le_sqrt_of_sq_le (by norm_num)
  norm_num [orbit,spring] at *
  linarith

theorem squareUpper :
    window 0.5702 0.6712 0.8824 0.4150 ∧
    orbit square 0.5702 0.6712 0.8824 0.4150 < 0.551896 := by
  norm_num [orbit,square,window,inside]

theorem shearUpper :
    window 0.5737 0.6617 0.8857 0.4228 ∧
    shear 0.5737 0.6617 0.8857 0.4228 < 0.040663 := by
  constructor
  · norm_num [window,inside]
  have h : (1.73205 : ℝ) ≤ Real.sqrt 3 := Real.le_sqrt_of_sq_le (by norm_num)
  have bound : 2*((0.5737 : ℝ)+0.8857)*(0.6617+0.4228)/Real.sqrt 3 ≤
      2*(0.5737+0.8857)*(0.6617+0.4228)/1.73205 :=
    div_le_div_of_nonneg_left (by norm_num) (by norm_num) h
  norm_num [shear,orbit,square] at *
  linarith

end
end Cyclic.Torus
