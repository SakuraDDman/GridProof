import Stamps
import DigitStep
namespace Pack
def point (j : Nat) := (1:Nat) <<< (16*j)
def marks (k : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (a,b)::xs => (if k=a then point b else 0) ||| marks k xs

theorem field_point (i j : Nat) : field (point j) i = if i=j then 1 else 0 := by
  apply Nat.eq_of_testBit_eq
  intro a
  rw [field,nth,point,Nat.shiftLeft_eq,Nat.one_mul,← Nat.pow_mul,Nat.testBit_mod_two_pow,
    Nat.testBit_div_two_pow,Nat.testBit_two_pow]
  apply Bool.eq_iff_iff.mpr
  split <;> simp [Nat.testBit_one_eq_true_iff_self_eq_zero] <;> omega

theorem field_or (x y i : Nat) :
    field (x ||| y) i = field x i ||| field y i := by
  simp only [field,nth,← Nat.pow_mul,Nat.or_div_two_pow,Nat.or_mod_two_pow]

theorem field_marks (k i : Nat) (xs : List (Nat × Nat)) :
    field (marks k xs) i = if (k,i) ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp [marks,field,nth]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    rw [marks,field_or,ih]
    by_cases h : k=a <;> by_cases e : i=b <;> by_cases c : (k,i) ∈ xs <;>
      simp [h,e,c,field_point,show field 0 i = 0 by simp [field,nth]] <;> split <;> simp [field,nth]
def withExceptions (first last : Layer) (xs : List (Nat × Nat)) : Bool :=
  (List.range 1296).all fun k =>
    below (withOffset 7776 (word last k) 286)
      (withOffset 7776 (word first k) 0 + marks k xs)

theorem charge {L R : Layer} {xs : List (Nat × Nat)} {x : Digits} (hx : Valid x)
    (h : withExceptions L R xs = true) :
    price R x + 286 ≤ price L x + if (hi x,lo x) ∈ xs then 1 else 0 := by
  obtain ⟨b,c⟩ := limits hx
  have u := List.all_eq_true.mp h (hi x) (List.mem_range.mpr b)
  have q (i : Nat) (hi' : i < 7776) :
      field (withOffset 7776 (word R (hi x)) 286) i < 32768 := by
    rw [value_offset _ _ _ _ (by decide) hi']
    have : small (word R (hi x)) i ≤ 8191 := Nat.and_le_right
    omega
  have le := below_sound c q u
  rw [field_add,value_offset _ _ _ _ (by decide) c,
    value_offset _ _ _ _ (by decide) c,field_marks,Nat.add_zero] at le
  · exact le
  intro j hj
  rw [value_offset _ _ _ _ (by decide) (by omega),field_marks]
  have : small (word L (hi x)) j ≤ 8191 := Nat.and_le_right
  split <;> omega

theorem digit_at {x : Digits} (hx : Valid x) (i : Nat) (h : i<9) :
    x i = (if i%2=0 then lo x else hi x) / stride i % 6 := by
  have := valid_digits hx
  rcases nine h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [stride,lo,hi] <;> omega

#print axioms charge
#print axioms digit_at
end Pack


