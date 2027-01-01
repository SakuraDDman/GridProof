import SmallSweep
import SmallGraph
import Marks
open Pack RectangleAudit.Matrix RectangleAudit.Small StripGeneral.Rectangle
namespace RectangleAudit.Half
variable {m k : Nat}

def freeze (l : Line) := l.all fun x => x.d == 0
def terminal (n : Nat) := ((all n 0 2).filter freeze).map rank
def highlight : List Nat → Nat
  | [] => 0
  | j::js => (65535 <<< (16*j)) ||| highlight js

theorem lit {i : Nat} {xs : List Nat} (h : i ∈ xs) :
    field (highlight xs) i = 65535 := by
  have u (x : Nat) : field x i ||| 65535 = 65535 := by
    apply Nat.eq_of_testBit_eq
    intro j
    simp only [Nat.testBit_or]
    by_cases z : j<16
    · have q : (65535:Nat).testBit j := by
        change (2^16-1:Nat).testBit j
        rw [Nat.testBit_two_pow_sub_one];simp [z]
      simp [q]
    have e : (field x i).testBit j = false := by
      rw [field,nth,Nat.testBit_mod_two_pow];simp [z]
    simp [e]
  induction xs with
  | nil => simp at h
  | cons j js ih =>
    rw [highlight,field_or]
    rcases List.mem_cons.mp h with rfl|a
    · have w : field (65535 <<< (16*i)) i = 65535 := by
        rw [field,nth,Nat.shiftLeft_eq,Nat.pow_mul,Nat.mul_div_cancel _ (Nat.pow_pos (by decide))]
      rw [w,Nat.or_comm,u]
    rw [ih a,u]

def Stops (k : Nat) (H : Rows) :=
  (terminal k).all fun a => compare 6538 (highlight (terminal 6)) (H a) 0 0 1800

theorem frozen (s : State m) (z : ∀ i, s.need i=0) (i n : Nat) :
    freeze (rest s i n) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    have a : (down s i).d=0 := by unfold down;split <;> simp [z,empty]
    simp [rest,freeze,a] at *
    exact ih _

theorem stop_ok {H : Rows} (p : Stops k H) (hk : k≤m)
    (s : State m) (h : ∀ i, s.need i=0) : small (H (up s k)) (lo s k) ≤ 1800 := by
  have mem {l : Line} {n : Nat} (a : Good 0 2 l) (b : l.length=n) (c : freeze l) :
      rank l ∈ terminal n := by
    subst n
    exact List.mem_map.mpr ⟨l,List.mem_filter.mpr ⟨listed (by decide) a,c⟩,rfl⟩
  have u := mem (top_good s k hk) (top_len s k) (by
    simpa [topLine,freeze] using frozen s h 0 k)
  have v := mem (bot_good s k) (bot_len s k) (frozen s h k 6)
  have t := read_le (by decide : 0<8192) (by decide : 1800<8192)
    (low s k) (lit v) (List.all_eq_true.mp p _ u)
  have a : small 0 (lo s k)=0 := by simp [small,field,nth]
  rw [a,Nat.zero_add,Nat.add_zero] at t
  exact t

def points (D : Graph m) (k : Nat) :=
  (List.finRange 90).map fun i => (up (D.st i) k,lo (D.st i) k)

def allowed (D : Graph m) (k : Nat) (s : State m) :=
  decide ((up s k,lo s k) ∈ points D k)

def feeRow (m a : Nat) (xs : List (Nat × Nat)) (H U : Rows) :=
  below (withOffset 7776 (H a) (64*(2*m+2)+1) &&& fill 6538 65535)
    (withOffset 7776 (U a) 0 + marks a xs)

theorem fee_ok {xs : List (Nat × Nat)} {H U : Rows} {a i : Nat}
    (hm : m≤12) (hi : i<6538) (h : feeRow m a xs H U) :
    small (H a) i + (64*(2*m+2)+1) ≤
      small (U a) i + if (a,i) ∈ xs then 1 else 0 := by
  have b : 64*(2*m+2)+1<8192 := by omega
  have q (j : Nat) (hj : j<7776) :
      field (withOffset 7776 (H a) (64*(2*m+2)+1) &&& fill 6538 65535) j < 32768 := by
    rw [field_and,value_offset _ _ _ _ b hj]
    have g : small (H a) j ≤ 8191 := Nat.and_le_right
    exact Nat.lt_of_le_of_lt Nat.and_le_left (by omega)
  have u : i<7776 := by omega
  have t := below_sound u q h
  rw [field_and,field_fill _ _ _ (by decide) hi,Nat.and_two_pow_sub_one_of_lt_two_pow
    (n:=16) (show field _ _ < 2^16 from Nat.mod_lt _ (by decide)),field_add,
    value_offset _ _ _ _ b u,value_offset _ _ _ _ (by decide) u,field_marks,Nat.add_zero] at t
  · exact t
  intro j hj
  rw [value_offset _ _ _ _ (by decide) (by omega),field_marks]
  have : small (U a) j ≤ 8191 := Nat.and_le_right
  split <;> omega
end RectangleAudit.Half


