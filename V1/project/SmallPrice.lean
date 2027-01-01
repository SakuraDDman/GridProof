import Closure
open StripGeneral.Rectangle
namespace RectangleAudit.Small
variable {m : Nat}

def charge (b : Col m) : Int := 5 * (weight b : Int) - (2*(m:Int)+2)
def total (xs : List (Col m)) : Int := (xs.map charge).sum
theorem total_eq (xs : List (Col m)) :
    total xs = 5 * ((xs.map weight).sum : Int) - (2*(m:Int)+2) * xs.length := by
  induction xs with
  | nil => simp [total]
  | cons b bs ih =>
    simp only [total,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,
      Int.natCast_one,Int.mul_add,Int.mul_one,charge] at *
    omega

def opposite (s : State m) : State m where
  last := s.last
  need i := cap s.last i - s.need i
  valid _ := Nat.sub_le _ _

structure Price (m : Nat) where
  v : State m → Int
  core : State m → Bool
  floor : ∀ s, -1800 ≤ v s
  stop : ∀ s, (∀ i, s.need i = 0) → v s ≤ 0
  pass : ∀ s b, Edge s (appendCol s b) →
    v s + (if core s then 0 else 1) ≤ 64 * charge b + v (appendCol s b)
  seam : ∀ s, core s = true → 960 < v (opposite s) + 64 * charge s.last + v s

def LeftBound (P : Price m) (a b : Col m) (z : Int) : Prop :=
  ∀ t : State m, t.last = b → (∀ i, t.need i ≤ (a i).val) → P.v t ≤ z

theorem extend (P : Price m) (a b c : Col m) (z : Int)
    (h : LeftBound P a b z) (e : Cross a b c) :
    LeftBound P b c (z + 64 * charge b) := by
  intro t ht u
  have w := P.pass t b ⟨u,rfl⟩
  have q := h (appendCol t b) rfl (by
    intro i
    change cap b i - (t.last i).val ≤ (a i).val
    rw [ht]
    have := e i
    unfold cap
    omega)
  split at w <;> omega

theorem right (P : Price m) (s : State m) (xs : List (Col m)) (e : Walk s xs) :
    P.v s ≤ 64 * total xs := by
  induction xs generalizing s with
  | nil =>
    simp only [total,List.map_nil,List.sum_nil,Int.mul_zero]
    exact P.stop s (fun i => Nat.eq_zero_of_le_zero (e.1 i))
  | cons c cs ih =>
    rw [Walk] at e
    have w := P.pass s c e.1
    have u := ih _ e.2
    change P.v s ≤ 64 * (charge c + total cs)
    split at w <;> omega

theorem split_path (P : Price m) (a b : Col m) (xs : List (Col m)) (z : Int)
    (e : LegalFrom a (b::xs)) (l : LeftBound P a b z) :
    960 < z + 64 * total (b::xs) ∨ P.v (stateOf a b) + xs.length ≤ 64 * total xs := by
  induction xs generalizing a b z with
  | nil => exact Or.inr (by simpa using right P _ _ ((walk_iff [] a b).mpr e))
  | cons c cs ih =>
    have u := (walk_iff (c::cs) a b).mpr e
    by_cases hc : P.core (stateOf a b) = true
    · have w := P.seam _ hc
      have q := l (opposite (stateOf a b)) rfl (by
        intro i
        change cap b i - (cap b i - (a i).val) ≤ (a i).val
        omega)
      have r := right P _ _ u
      change 960 < P.v (opposite (stateOf a b)) + 64 * charge b + P.v (stateOf a b) at w
      left
      change 960 < z + 64 * (charge b + total (c::cs))
      omega
    rw [LegalFrom] at e
    have t := extend P a b c z l e.1
    rcases ih b c _ e.2 t with h|h
    · left
      change 960 < z + 64 * (charge b + total (c::cs))
      omega
    right
    have w := P.pass (stateOf a b) c u.1
    rw [if_neg hc] at w
    change P.v (stateOf a b) + 1 ≤ 64 * charge c + P.v (stateOf b c) at w
    rw [List.length_cons]
    change P.v (stateOf a b) + ((cs.length + 1 : Nat) : Int) ≤ 64 * (charge c + total cs)
    omega

theorem long_lower (P : Price m) (hm : m ≤ 12) (xs : List (Col m))
    (hn : 4426 ≤ xs.length) (e : LegalFrom (blank m) xs) : 16 ≤ total xs := by
  cases xs with
  | nil => simp at hn
  | cons b bs =>
    have l : LeftBound P (blank m) b 0 := fun t _ h =>
      P.stop t (fun i => Nat.eq_zero_of_le_zero (h i))
    have f := P.floor (stateOf (blank m) b)
    rcases split_path P _ _ _ _ e l with h|h
    · omega
    rw [List.length_cons] at hn
    change 16 ≤ charge b + total bs
    unfold charge
    omega

def bad (P : Price m) (s : State m) (c : Col m) : Nat :=
  if P.core s = true ∧ P.v s = 64 * charge c + P.v (appendCol s c) then 0 else 1

def loss (P : Price m) (s : State m) : List (Col m) → Nat
  | [] => 0
  | c::cs => bad P s c + loss P (appendCol s c) cs

theorem loss_bound (P : Price m) (s : State m) (xs : List (Col m)) (e : Walk s xs) :
    P.v s + loss P s xs ≤ 64 * total xs := by
  induction xs generalizing s with
  | nil =>
    have := right P s [] e
    simpa [loss] using this
  | cons c cs ih =>
    rw [Walk] at e
    have t := ih _ e.2
    have u := P.pass s c e.1
    rw [loss,Int.natCast_add]
    change _ ≤ 64 * (charge c + total cs)
    unfold bad
    by_cases h : P.core s = true
    · rw [if_pos h] at u
      simp only [h, true_and]
      split <;> omega
    · rw [if_neg h] at u
      rw [if_neg (fun q => h q.1)]
      omega

theorem bounded_loss (P : Price m) (hm : m ≤ 12) (b : Col m) (xs : List (Col m))
    (e : LegalFrom (blank m) (b::xs)) (hw : total (b::xs) ≤ 20) :
    loss P (stateOf (blank m) b) xs ≤ 4744 := by
  have h := loss_bound P _ _ ((walk_iff _ _ _).mpr e)
  have f := P.floor (stateOf (blank m) b)
  change charge b + total xs ≤ 20 at hw
  unfold charge at hw
  omega

def smallTarget (m n : Nat) := ((2*m+2)*n+20)/5

theorem minimum_bound (P : Price m) (hm : m = 11 ∨ m = 12) (xs : List (Col m))
    (hn : 4426 ≤ xs.length) (e : LegalFrom (blank m) xs) :
    smallTarget m xs.length ≤ (xs.map weight).sum := by
  have t := long_lower P (by omega) xs hn e
  rw [total_eq] at t
  unfold smallTarget
  rcases hm with rfl|rfl <;> omega

#print axioms bounded_loss
#print axioms minimum_bound
#print axioms split_path
#print axioms long_lower
end RectangleAudit.Small



