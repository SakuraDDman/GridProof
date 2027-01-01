import MemoBridge
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def digit (k i : Nat) := k / 9^(8-i) % 9 / 3
def need8 (k : Nat) := k % 3
def seam (m k j : Nat) : Bool :=
  if m = 17 then digit k 8 == digit j 8
  else if m = 16 then digit k 7 == digit j 8 && digit k 8 == digit j 7
  else digit k 6 == digit j 8 && digit k 7 == digit j 7 && digit k 8 == digit j 6

theorem tail (s : State 9) :
    digit (tag s) 5 = (s.last 5).val ∧ digit (tag s) 6 = (s.last 6).val ∧
    digit (tag s) 7 = (s.last 7).val ∧ digit (tag s) 8 = (s.last 8).val ∧
    need8 (tag s) = s.need 8 := by
  let a := num [sym s 0,sym s 1,sym s 2,sym s 3,sym s 4]
  have e : tag s = 9*(9*(9*(9*a + sym s 5) + sym s 6) + sym s 7) + sym s 8 := by rfl
  have d (i : Fin 9) : sym s i / 3 = (s.last i).val ∧ sym s i % 3 = s.need i := by
    have := s.valid i
    have := cap_le s.last i
    unfold sym
    omega
  have h₅ := small s 5
  have h₆ := small s 6
  have h₇ := small s 7
  have h₈ := small s 8
  rw [e,← (d 5).1,← (d 6).1,← (d 7).1,← (d 8).1,← (d 8).2]
  norm_num [digit,need8]
  omega

theorem seam_iff {m : Nat} (lo : 15 ≤ m) (hi : m ≤ 17) (p : Duo) :
    seam m (tag p.1) (tag p.2) = true ↔ matched m p := by
  obtain ⟨_,a,b,c,_⟩ := tail p.1
  obtain ⟨_,x,y,z,_⟩ := tail p.2
  rcases (show m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl <;>
    simp [seam,a,b,c,x,y,z,matched,Fin.forall_fin_succ,value,Fin.succ,and_assoc]

theorem inside {m : Nat} (lo : 15 ≤ m) (hi : m ≤ 17) (s : State 9) :
    digit (tag s) (m-10) = value s.last (m-10) := by
  obtain ⟨a,b,c,_,_⟩ := tail s
  rcases (show m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl
  · exact a
  · exact b
  · exact c

def compatible (m k j u v : Nat) : Bool :=
  seam m u v &&
    decide (need8 k - digit u 8 ≤ digit j (m-10)) &&
    decide (need8 j - digit v 8 ≤ digit k (m-10))
theorem compatible_ok {m : Nat} (lo : 15 ≤ m) (hi : m ≤ 17)
    {p q : Duo} (h : hop m p q) :
    compatible m (tag p.1) (tag p.2) (tag q.1) (tag q.2) = true := by
  simp only [compatible,(seam_iff lo hi q).mpr h.1,(tail p.1).2.2.2.2,(tail p.2).2.2.2.2,
    (tail q.1).2.2.2.1,(tail q.2).2.2.2.1,inside lo hi,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨⟨trivial,h.2.2.2.1⟩,h.2.2.2.2⟩
#print axioms compatible_ok
end
end RectangleAudit.Double.Rapid

