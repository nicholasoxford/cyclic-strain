/- Integer part of the certificate. No external imports or geometric axioms.
   Ternary digits 0, 1, 2 denote a marked seven, an unmarked vertex, a marked five. -/
namespace Cyclic

structure Table where
  wp : Int
  wm : Int
  cap5 : Int
  cap7 : Int
  lin : Array Int
  quad : Array Int
  prices : Array Int
  words : Array Int
  edge : Array Int

def digit (z i : Nat) : Nat := z / 3^i % 3

def reverseFour (n : Nat) : Nat :=
  27 * digit n 0 + 9 * digit n 1 + 3 * digit n 2 + digit n 3

def canonical (n : Nat) : Nat := min n (reverseFour n)

def wordCode (l a b r : Nat) : Nat := canonical (27*l + 9*a + 3*b + r)

def wordPay (d : Table) (c k : Nat) : Int :=
  let i := ((List.range k).filter fun v => v == canonical v).length
  d.words[(if c = 0 then 0 else 45) + i]!

def corner (p : Nat → Nat → Int) (c l a b r : Nat) : Int :=
  if c = 1 then 0 else p c (wordCode l a b r)

def faceWords (p : Nat → Nat → Int) (n : Nat) : Int :=
  let a := digit n 0
  let x := digit n 1
  let b := digit n 2
  let y := digit n 3
  let c := digit n 4
  let z := digit n 5
  corner p a z b c y + corner p b x c a z + corner p c y a b x

def cycle (p : Nat → Nat → Int) (d c n : Nat) : Int :=
  let slot := fun i => digit n (i % d)
  ((List.range d).map fun i =>
    p c (wordCode (slot i) (slot (i+1)) (slot (i+2)) (slot (i+3)))).sum

/-- The sorted endpoint-pair index and the two opposite labels in order. -/
structure Side where
  ends : Nat
  x : Nat
  y : Nat

def Side.flip (e : Side) : Side := ⟨e.ends, e.y, e.x⟩

def side (n i : Nat) : Side :=
  let j := digit n (2*((i+1)%3))
  let k := digit n (2*((i+2)%3))
  let a := min j k
  let b := max j k
  ⟨a*(5-a)/2 + b, digit n (2*i), digit n (2*i+1)⟩

def signed (v : Array Int) (e : Side) : Int :=
  if e.x = e.y then 0 else
    let z := v[3*e.ends + (e.x + e.y - 1)]!
    if e.x < e.y then z else -z

theorem signed_flip (v : Array Int) (e : Side) : signed v e.flip = -signed v e := by
  simp only [signed, Side.flip, Nat.add_comm e.y e.x]
  split <;> split <;> try omega
  all_goals split <;> try omega
  all_goals split <;> omega

def price (d : Table) (n : Nat) : Int :=
  let x := 3 * digit n 0 + digit n 1
  let y := 3 * digit n 2 + digit n 3
  let z := 3 * digit n 4 + digit n 5
  let a := min x (min y z)
  let c := max x (max y z)
  let b := x+y+z-a-c
  d.prices[165 - (11-a)*(10-a)*(9-a)/6 + (b-a)*(19-a-b)/2 + (c-b)]!

def edgePay (d : Table) (n : Nat) : Int :=
  signed d.edge (side n 0) + signed d.edge (side n 1) + signed d.edge (side n 2)

def faceOK (d : Table) (n : Nat) : Bool :=
  decide (100 * price d n ≤ faceWords (wordPay d) n + edgePay d n)

def linkOK (d : Table) (k c : Nat) (cap : Int) (n : Nat) : Bool :=
  decide (cycle (wordPay d) k c n ≤ cap)

/-- A kernel check is split into small proofs to limit reduction memory. -/
def Span (f : Nat → Bool) (a b : Nat) : Prop :=
  ∀ i, a ≤ i → i < b → f i = true

theorem segment (f : Nat → Bool) (a : Nat)
    (h : (List.range 27).all (fun i => f (a+i)) = true) : Span f a (a+27) := by
  intro i l r
  have u := List.all_eq_true.mp h (i-a) (List.mem_range.mpr (by omega))
  simpa only [Nat.add_sub_of_le l] using u

theorem merge {f : Nat → Bool} {a b c : Nat} (l : Span f a b) (r : Span f b c) :
    Span f a c := by
  intro i u v
  by_cases hi : i < b
  · exact l i u hi
  · exact r i (by omega) v

theorem complete {f : Nat → Bool} {n : Nat} (s : Span f 0 n) :
    (List.range n).all f = true :=
  List.all_eq_true.mpr fun i h => s i (Nat.zero_le i) (List.mem_range.mp h)

structure Valid (d : Table) : Prop where
  faces : (List.range 729).all (faceOK d) = true
  fives : (List.range 243).all (linkOK d 5 2 d.cap5) = true
  sevens : (List.range 2187).all (linkOK d 7 0 d.cap7) = true

theorem Valid.face {d : Table} (h : Valid d) (n : Fin 729) :
    100 * price d n ≤ faceWords (wordPay d) n + edgePay d n :=
  of_decide_eq_true (List.all_eq_true.mp h.faces n.val (List.mem_range.mpr n.isLt))

theorem Valid.five {d : Table} (h : Valid d) (n : Fin 243) :
    cycle (wordPay d) 5 2 n ≤ d.cap5 :=
  of_decide_eq_true (List.all_eq_true.mp h.fives n.val (List.mem_range.mpr n.isLt))

theorem Valid.seven {d : Table} (h : Valid d) (n : Fin 2187) :
    cycle (wordPay d) 7 0 n ≤ d.cap7 :=
  of_decide_eq_true (List.all_eq_true.mp h.sevens n.val (List.mem_range.mpr n.isLt))

/-- The edge-matched example forces seven successive changes of a Boolean
    label. This is impossible, independently of all price tables. -/
theorem oddObstruction (a b c d e f g : Bool)
    (h₁ : a ≠ b) (h₂ : b ≠ c) (h₃ : c ≠ d) (h₄ : d ≠ e)
    (h₅ : e ≠ f) (h₆ : f ≠ g) (h₇ : g ≠ a) : False := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;>
    contradiction

end Cyclic
