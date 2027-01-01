import StripRectangle
namespace StripGeneral.Rectangle
variable {m : Nat}
def blank (m : Nat) : Col m := fun _ => 0
def stateOf (a b : Col m) : State m := appendCol ⟨a, fun _ => 0, fun _ => Nat.zero_le _⟩ b

def Cross (a b c : Col m) := ∀ i : Fin m, 2 ≤
  (a i).val + (b i).val + (c i).val +
  (if i.val = 0 then 0 else value b (i.val-1)) + value b (i.val+1)

theorem local_iff (a b c : Col m) :
    Edge (stateOf a b) (stateOf b c) ↔ Cross a b c := by
  change ((∀ i, cap b i - (a i).val ≤ (c i).val) ∧ _ ) ↔ _
  constructor
  · intro h i
    have := h.1 i
    unfold cap at this
    omega
  · intro h
    refine ⟨fun i => ?_, rfl⟩
    have := h i
    unfold cap
    omega

def LegalFrom (a : Col m) : List (Col m) → Prop
 | [] => True
 | b :: bs => Cross a b (bs.headD (blank m)) ∧ LegalFrom b bs

def Walk (s : State m) : List (Col m) → Prop
 | [] => Edge s (appendCol s (blank m))
 | c :: cs => Edge s (appendCol s c) ∧ Walk (appendCol s c) cs

theorem walk_iff (xs : List (Col m)) (a b : Col m) :
    Walk (stateOf a b) xs ↔ LegalFrom a (b :: xs) := by
  induction xs generalizing a b with
  | nil =>
    rw [Walk, LegalFrom, LegalFrom, and_true]
    exact local_iff a b (blank m)
  | cons c cs ih =>
    rw [Walk, LegalFrom]
    exact and_congr (local_iff a b c) (ih b c)

theorem unique_next (s t : State m) (e : Edge s t) :
    t = appendCol s t.last := by
  cases t
  simp only [Edge] at e
  cases e.2
  rfl

end StripGeneral.Rectangle
namespace Closure
def periodic {S : Type} (step : S → S) (s : S) : Nat → S
 | 0 => s
 | k+1 => step (periodic step s k)

theorem cycle {S : Type} (step : S → S) (s : S)
    (h : periodic step s 5 = s) (n : Nat) :
    periodic step s n = periodic step s (n%5) := by
  have add (k : Nat) : periodic step s (k+5) = periodic step s k := by
    induction k with
    | zero => exact h
    | succ k ih => exact congrArg step ih
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases e : n < 5
    · rw [Nat.mod_eq_of_lt e]
    · have t := add (n-5)
      rw [show n-5+5=n by omega] at t
      exact t.trans (by rw [ih (n-5) (by omega), show (n-5)%5=n%5 by omega])

theorem cut (n start : Nat) (F blocked : Int)
    (hn : 470 ≤ n) (hf : F ≤ -5) (hb : blocked ≤ 17*(44+F)-224)
    (hs : 10 ≤ start) (he : start+12 ≤ n-9) :
    blocked < (n:Int)-30 ∧ 16 ≤ start+6 ∧ 16 ≤ n+1-(start+6) := by omega

theorem central (a b u d c : Int) (hc : a+b+u+d+c ≥ 2) :
    let q := 2-a-b-u-d
    q ≤ c ∧ 0 ≤ 17*(c-q) ∧ c-q = a+b+u+d+c-2 := by
  dsimp
  omega

theorem exclude (m n w : Nat) (P : Nat) (hp : P = 2*m*n+2*m+2*n)
    (L R : Int) (budget : L+R ≤ 17*(5*(w:Int)-P))
    (ordinary : m%5 ≠ 4 → -43 < L ∧ -43 < R)
    (floor4 : m%5 = 4 → -69 ≤ L ∧ -69 ≤ R)
    (join4 : m%5 = 4 → L ≤ -67 → R ≤ -67 → n%5 = 4) :
    P/5 - (if m%5 = 4 ∧ n%5 = 4 then 1 else 0) ≤ w := by
  by_cases h : m%5 = 4
  · have mod : P%5 = 3 := by
      rw [hp, Nat.add_mod, Nat.add_mod (2*m*n), Nat.mul_mod (2*m), Nat.mul_mod 2 m,
          Nat.mul_mod 2 n,h]
      have cases : n%5=0 ∨ n%5=1 ∨ n%5=2 ∨ n%5=3 ∨ n%5=4 := by omega
      rcases cases with a|a|a|a|a <;> rw [a] <;> decide
    have := floor4 h
    by_cases e : n%5 = 4
    · simp [h,e]; omega
    · have t := join4 h
      simp [e] at t ⊢
      omega
  · have := ordinary h
    simp [h]
    omega

#print axioms StripGeneral.Rectangle.walk_iff
#print axioms StripGeneral.Rectangle.unique_next
#print axioms cycle
#print axioms cut
#print axioms central
#print axioms exclude
end Closure

