import DigitStep
import Stamps
namespace Pack

abbrev Rule := Nat → Nat → Nat → Nat → Nat
def window (f : Rule) (x : Digits) (i : Nat) :=
  f i (old i x) (x i) (if i=8 then 0 else x (i+1)) % 2048

def pattern (f : Rule) (k i : Nat) :=
  let s := stride i
  if i % 2 = 0 then
    stamp s 6 fun d =>
      f i (if i=0 then 0 else high i k) d (if i=8 then 0 else k / s % 6) % 2048
  else stamp s 36 fun d => f i (d%6) (k / s % 6) (d/6) % 2048

def stack (f : Rule) (k : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => stack f k i + pattern f k i

def total (f : Rule) (x : Digits) : Nat → Nat
  | 0 => 0
  | i+1 => total f x i + window f x i

def amount (L : Layer) (f : Rule) (k : Nat) :=
  (word L k &&& fill 7776 8191) + stack f k 9

def lowerCheck (L : Layer) (f : Rule) (c : Nat) :=
  (List.range 1296).all fun k => below (fill 7776 c) (amount L f k)
def upperCheck (L : Layer) (f : Rule) (c : Nat) :=
  (List.range 1296).all fun k => below (amount L f k) (fill 7776 c)

theorem divides (i : Nat) (h : i < 9) :
    stride i * (if i%2=0 then 6 else 36) ∣ 7776 := by
  rcases nine h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem pattern_at (f : Rule) (k i j : Nat) (h : i < 9) (hj : j < 7776) :
    field (pattern f k i) j =
    (if i % 2 = 0 then
     f i (if i=0 then 0 else high i k) (j/stride i%6)
       (if i=8 then 0 else k/stride i%6)
    else f i (j/stride i%36%6) (k/stride i%6) (j/stride i%36/6)) % 2048 := by
  have d := divides i h
  unfold pattern
  split <;> rename_i e
  · rw [if_pos e] at d
    apply stamp_at _ d hj
    intro t _
    exact Nat.lt_trans (Nat.mod_lt _ (by decide : 0<2048)) (by decide)
  · rw [if_neg e] at d
    apply stamp_at _ d hj
    intro t _
    exact Nat.lt_trans (Nat.mod_lt _ (by decide : 0<2048)) (by decide)

theorem stack_bound (f : Rule) (k n : Nat) (hn : n ≤ 9) (j : Nat) (hj : j < 7776) :
    field (stack f k n) j ≤ 2047*n := by
  induction n generalizing j with
  | zero =>
    simp only [stack,field,nth,Nat.zero_div,Nat.zero_mod,Nat.mul_zero,Nat.le_refl]
  | succ n ih =>
    have a (i : Nat) (hi : i < 7776) :
        field (stack f k n) i + field (pattern f k n) i ≤ 2047*(n+1) := by
      rw [pattern_at _ _ _ _ hn hi]
      have := ih (by omega) i hi
      omega
    rw [stack,field_add _ _ _ (fun r hr => by have := a r (by omega); omega)]
    exact a _ hj

set_option maxHeartbeats 4000000
theorem aligned {x : Digits} (hx : Valid x) (f : Rule) (i : Nat) (hi : i < 9) :
    field (pattern f (Pack.hi x) i) (lo x) = window f x i := by
  rw [pattern_at _ _ _ _ hi (limits hx).2]
  have h := valid_digits hx
  rcases nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [window,old,stride,high,highPlace,lo,Pack.hi] <;>
    congr 2 <;> omega

theorem stack_at {x : Digits} (hx : Valid x) (f : Rule) (n : Nat) (hn : n ≤ 9) :
    field (stack f (hi x) n) (lo x) = total f x n := by
  induction n with
  | zero => simp [stack,total,field,nth]
  | succ n ih =>
    rw [stack,field_add,total,ih (by omega),aligned hx f n hn]
    intro j hj
    have u := (limits hx).2
    have a := stack_bound f (hi x) n (by omega) j (by omega)
    rw [pattern_at _ _ _ _ hn (by omega)]
    omega

theorem amount_bound (L : Layer) (f : Rule) (k j : Nat) (hj : j < 7776) :
    field (word L k &&& fill 7776 8191) j + field (stack f k 9) j < 32768 := by
  rw [field_and,field_fill _ _ _ (by decide) hj]
  have a := stack_bound f k 9 (by decide) j hj
  have b : field (word L k) j &&& 8191 ≤ 8191 := Nat.and_le_right
  omega

theorem amount_at (L : Layer) (f : Rule) (k j : Nat) (hj : j < 7776) :
    field (amount L f k) j = read L k j + field (stack f k 9) j := by
  unfold amount
  rw [field_add _ _ _ (fun i h => by have := amount_bound L f k i (by omega); omega),
    field_and,field_fill _ _ _ (by decide) hj]
  rfl

theorem lower_sound {L : Layer} {x : Digits} {f : Rule} {c : Nat}
    (hx : Valid x) (hc : c < 32768) (h : lowerCheck L f c = true) :
    c ≤ price L x + total f x 9 := by
  obtain ⟨hk,hj⟩ := limits hx
  have e := List.all_eq_true.mp h (hi x) (List.mem_range.mpr hk)
  have a := below_sound hj (fun i hi => by rw [field_fill _ _ _ (by omega) hi]; exact hc) e
  rw [field_fill _ _ _ (by omega) hj,amount_at _ _ _ _ hj,stack_at hx _ _ (by decide)] at a
  exact a

theorem upper_sound {L : Layer} {x : Digits} {f : Rule} {c : Nat}
    (hx : Valid x) (hc : c < 65536) (h : upperCheck L f c = true) :
    price L x + total f x 9 ≤ c := by
  obtain ⟨hk,hj⟩ := limits hx
  have e := List.all_eq_true.mp h (hi x) (List.mem_range.mpr hk)
  have b (i : Nat) (hi' : i < 7776) : field (amount L f (hi x)) i < 32768 := by
    unfold amount
    rw [field_add _ _ _ (fun j hj => by have := amount_bound L f (hi x) j (by omega); omega)]
    exact amount_bound _ _ _ _ hi'
  have a := below_sound hj b e
  rw [field_fill _ _ _ hc hj,amount_at _ _ _ _ hj,stack_at hx _ _ (by decide)] at a
  exact a

#print axioms lower_sound
#print axioms upper_sound
end Pack

