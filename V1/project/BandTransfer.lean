import DigitStep
import BandPath
namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack Finset

def req (s : State 9) (i : Nat) := if h : i < 9 then s.need ⟨i,h⟩ else 0
def enc (s : State 9) (i : Nat) := base (value s.last i) + req s i
def up (b : Col 9) (i : Nat) := if i = 0 then 0 else value b (i-1)
def newNeed (s t : State 9) (i : Nat) :=
  2 - (value t.last i + up t.last i + value s.last i)
def mixed (s t : State 9) (a i : Nat) :=
  if i+1 < a then enc t i
  else if i < a then base (value t.last i) + newNeed s t i
  else enc s i

theorem vlt (b : Col 9) (i : Nat) : value b i < 3 := by
  unfold value; split
  · exact (b _).isLt
  omega

theorem pair {b g : Nat} (h : g + b ≤ 2) :
    base b + g < 6 ∧ cell (base b+g) = b ∧ need (base b+g) = g := by
  have e : (b=0 ∧ g=0) ∨ (b=0 ∧ g=1) ∨ (b=0 ∧ g=2) ∨
      (b=1 ∧ g=0) ∨ (b=1 ∧ g=1) ∨ (b=2 ∧ g=0) := by omega
  rcases e with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

theorem req_le (s : State 9) (i : Nat) : req s i + value s.last i ≤ 2 := by
  unfold req value
  split
  · exact Nat.le_trans (Nat.add_le_add_right (s.valid _) _) (cap_le _ _)
  omega

theorem enc_ok (s : State 9) : Valid (enc s) :=
  fun i _ => (pair (req_le s i)).1

@[simp] theorem cell_enc (s : State 9) (i : Nat) :
    cell (enc s i) = value s.last i := (pair (req_le s i)).2.1
@[simp] theorem need_enc (s : State 9) (i : Nat) :
    need (enc s i) = req s i := (pair (req_le s i)).2.2

theorem new_bound (s t : State 9) (i : Nat) : newNeed s t i + value t.last i ≤ 2 := by
  have := vlt t.last i
  unfold newNeed; omega

variable {s t : State 9} {a : Nat}
theorem final_need (h : adjacent s t) {i : Nat} (hi : i < 9) :
    req t i = newNeed s t i - value t.last (i+1) := by
  have eq := congrArg (fun r : State 9 => r.need ⟨i,hi⟩) h.2
  change t.need ⟨i,hi⟩ = cap t.last ⟨i,hi⟩ - (s.last ⟨i,hi⟩).val at eq
  unfold cap at eq
  unfold newNeed up
  simp only [req,value,dif_pos hi] at eq ⊢
  omega

theorem at_zero (s t : State 9) : mixed s t 0 = enc s := by
  funext i
  simp [mixed]

theorem at_nine (h : adjacent s t) : mixed s t 9 = enc t := by
  funext i
  by_cases hi : i < 9
  · by_cases e : i+1 < 9
    · simp [mixed,e]
    have z : i+1=9 := by omega
    have d := final_need h hi
    rw [z,show value t.last 9 = 0 by simp [value],Nat.sub_zero] at d
    simp [mixed,e,hi,enc,d]
  have u : req s i = 0 ∧ req t i = 0 := by simp [req,hi]
  simp [mixed,hi,show ¬ i+1 < 9 by omega,enc,u,value]

theorem current (s t : State 9) (a : Nat) : mixed s t a a = enc s a := by
  simp [mixed]

theorem previous (s t : State 9) (a : Nat) :
    cell (old a (mixed s t a)) = up t.last a := by
  cases a with
  | zero => rfl
  | succ a =>
    simp [old,up,mixed]
    exact (pair (new_bound s t a)).2.1

theorem push (h : adjacent s t) (ha : a < 9) :
    update a (mixed s t a) (value t.last a) = mixed s t (a+1) := by
  funext i
  by_cases e : i+1=a
  · subst a
    obtain ⟨_,p,q⟩ := pair (new_bound s t i)
    simp [update,mixed,p,q,enc,final_need h (show i<9 by omega)]
  by_cases f : i=a
  · subst i
    rw [update,if_neg e,if_pos rfl,previous,current,cell_enc]
    simp [mixed,newNeed]
  · rw [update,if_neg e,if_neg f]
    unfold mixed
    split_ifs <;> first | rfl | omega

theorem compatible (h : adjacent s t) (ha : a < 9) :
    legal a (mixed s t a) (value t.last a) := by
  by_cases e : a=8
  · exact Or.inl e
  right
  rw [current,need_enc]
  simp only [req,value,dif_pos ha]
  exact h.1 _ (by simp; omega)

theorem valid (s t : State 9) (a : Nat) : Valid (mixed s t a) := by
  intro i hi
  unfold mixed
  split
  · exact enc_ok t _ hi
  split
  · exact (pair (new_bound s t i)).1
  exact enc_ok s _ hi

#print axioms push
#print axioms at_nine
end RectangleAudit.Transfer

