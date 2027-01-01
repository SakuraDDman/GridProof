import TransferChain
import EndRules
import Stationary

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack Finset
noncomputable section

theorem total_int (x : Digits) (f : Rule) :
    (total f x 9 : Int) = ∑ i : Fin 9, (window f x i.val : Int) := by
  have h (n : Nat) : (total f x n : Int) = ∑ i ∈ range n, (window f x i : Int) := by
    induction n with
    | zero => simp [total]
    | succ n ih => simp [total,sum_range_succ,ih]
  rw [Fin.sum_univ_eq_sum_range (fun i => (window f x i : Int)),h]

theorem wcell (s : State 9) (i : Fin 9) :
    cell (enc s i.val) = (s.last i).val ∧ need (enc s i.val) = s.need i ∧
    2 - (cell (enc s i.val) + cell (old i.val (enc s)) +
      cell (if i.val=8 then 0 else enc s (i.val+1))) = cap s.last i := by
  simp only [cell_enc,need_enc,req,dif_pos i.isLt]
  have e : cell (old i.val (enc s)) = up s.last i.val := by
    unfold old up; split
    · rfl
    exact cell_enc _ _
  have b : cell (if i.val=8 then 0 else enc s (i.val+1)) = value s.last (i.val+1) := by
    split
    · rename_i hi
      rw [hi]; rfl
    exact cell_enc _ _
  rw [e,b]
  simp [value,up,cap,i.isLt]

theorem opening (s : State 9) (i : Fin 9) :
    (window repairFee (enc s) i.val : Int) =
      (repair s i).val + 4*((s.last i).val : Int) - if i=8 then ((s.last i).val:Int) else 0 := by
  obtain ⟨a,b,c⟩ := wcell s i
  simp only [window,repairFee,c]
  simp only [b,if_pos (s.valid i),a,repair]
  have := cap_le s.last i
  have := (s.last i).isLt
  split_ifs <;> omega

theorem leaving (s : State 9) (i : Fin 9) :
    (window openExit (enc s) i.val : Int) =
      ((s.last i).val : Int) + 2 - s.need i := by
  obtain ⟨a,b,_⟩ := wcell s i
  simp only [window,openExit,b,a]
  have := cap_le s.last i
  have := s.valid i
  omega

theorem closed_enter (s : State 9) (ini : initial s) (i : Fin 9) :
    (window initialFee (enc s) i.val : Int) =
      75 * ((s.last i).val : Int) - if i=8 then 15*((s.last i).val:Int) else 0 := by
  obtain ⟨a,b,c⟩ := wcell s i
  simp only [window,initialFee,c]
  simp only [b,if_pos (ini i),a]
  have := (s.last i).isLt
  split_ifs <;> omega

theorem closed_leave (s : State 9) (v : Nat) (fin : finalAt s v) (i : Fin 9) :
    (window closedExit (enc s) i.val : Int) =
      720 - if i=8 then 690+15*(s.need 8 : Int) else 0 := by
  simp only [window,closedExit,(wcell s i).2.1]
  by_cases e : i=8
  · subst i
    have := fin.1
    have := fin.2.2
    simp
    omega
  have j : i.val<8 := by omega
  simp [fin.2.1 i j,e,show i.val≠8 by omega]

theorem start_open {M : Layers} (check : lowerCheck (M 9) repairFee 1039 = true)
    (s : State 9) : -4 ≤ Free.mass9 (repair s) - Free.mass9 s.last + D s + potential M s := by
  have r := lower_sound (enc_ok s) (by decide) check
  have u : (total repairFee (enc s) 9 : Int) =
      Free.mass9 (repair s) + 4*Free.mass9 s.last - (s.last 8).val := by
    simp [total_int,opening,Free.mass9,sum_add_distrib,sum_sub_distrib,← mul_sum]
  unfold potential D
  unfold Free.mass9 at u ⊢
  omega

theorem end_open {M : Layers} (check : upperCheck (M 9) openExit 1042 = true)
    (s : State 9) : potential M s ≤ Free.demand s - Free.mass9 s.last := by
  have r := upper_sound (enc_ok s) (by decide) check
  have u : (total openExit (enc s) 9 : Int) =
      Free.mass9 s.last + 18 - Free.demand s := by
    simp [total_int,leaving,Free.mass9,Free.demand,sum_add_distrib,sum_sub_distrib]
  unfold potential
  omega

theorem start_closed {M : Layers} (check : lowerCheck (M 9) initialFee 1400 = true)
    (s : State 9) (ini : initial s) : 91 ≤ 15*D s + potential M s := by
  have r := lower_sound (enc_ok s) (by decide) check
  have u : (total initialFee (enc s) 9 : Int) = 15 * (D s + 19) := by
    simp [total_int,closed_enter s ini,D,sum_sub_distrib,← mul_sum]
    ring
  unfold potential
  omega

theorem end_closed {M : Layers} (check : upperCheck (M 9) closedExit 6814 = true)
    (s : State 9) (v : Nat) (fin : finalAt s v) : potential M s ≤ 15*(v:Int) := by
  have r := upper_sound (enc_ok s) (by decide) check
  have u : (total closedExit (enc s) 9 : Int) = 5790 - 15 * (s.need 8 : Int) := by
    simp [total_int,closed_leave s v fin,sum_sub_distrib]
    ring
  have := fin.2.2
  unfold potential
  omega

#print axioms start_open
#print axioms end_open
#print axioms start_closed
#print axioms end_closed
end
end RectangleAudit.Transfer

