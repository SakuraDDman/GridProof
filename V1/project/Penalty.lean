import ClosedDone
import PhysicalPatch
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Finset Band Window CutData Classical
noncomputable section
variable {n h w : Nat}
def penalty (x : Board (9+h+9) n) (b : Bool) (i : Nat) :=
  cost x b i + 15*(inner x b i - z (seq x b i) (seq x b (i+1)))
theorem penalty_bound (P : ClosedBand) (x : Board (9+h+9) n) (hx : Legal x)
    (b : Bool) (hn : 2 ≤ n) :
    91 + (total n (penalty x b) : ℤ) ≤
      15 * fullSide (cells x) n (offset h b) (row h b 8) (row h b 9) := by
  have ini : initial (seq x b 1) := by
    intro i
    change cap (vec x b 1) i - (vec x b 0 i).val = _
    simp [vec,col,blank,seq,stateOf,appendCol]
  have last (i : Fin 9) : (vec x b (n+1) i).val = 0 := by
    simp [vec,col,List.getD_eq_getElem?_getD,blank]
  have fin : finalAt (seq x b n) (inner x b n) := by
    refine ⟨?_,?_,?_⟩
    · unfold inner value
      split
      · exact Nat.le_of_lt_succ (Fin.isLt _)
      simp
    · intro i hi
      have a := deficit x hx b n (by omega) le_rfl i
      rw [last, if_neg (by omega : i.val ≠ 8)] at a
      omega
    · have a := deficit x hx b n (by omega) le_rfl 8
      simpa [last] using a
  let f := fun t => P.V (seq x b t)
  have first : 91 ≤ 15 * D (seq x b 1) + f 1 := P.start _ ini
  have final : f n ≤ 15 * (inner x b n : ℤ) := P.finish _ _ fin
  have localBound (t : ℕ) (ht : t ∈ positions n) :
      (penalty x b t : ℤ) ≤
      15 * (D (seq x b (t+1)) + (inner x b t : ℤ)) + (f (t+1) - f t) := by
    obtain ⟨lo,hi⟩ := mem_Icc.mp ht
    obtain ⟨a,c⟩ := Free.next x hx b t lo (by omega)
    have d := P.step _ _ a
    unfold penalty cost
    dsimp only [f]
    omega
  have hsum := sum_le_sum localBound
  have telescoped : ∑ t ∈ positions n, (f (t+1) - f t) = f n - f 1 := by
    rw [positions, sum_Icc_sub (by omega : 1 ≤ n-1), show n-1+1 = n by omega]
  rw [sum_add_distrib, telescoped, ← mul_sum, ← Nat.cast_sum] at hsum
  have eq : D (seq x b 1) +
      (∑ t ∈ positions n, (D (seq x b (t+1)) + (inner x b t : ℤ))) + inner x b n =
      fullSide (cells x) n (offset h b) (row h b 8) (row h b 9) := by
    unfold fullSide
    rw [align (fun t => D (seq x b t)) (fun t => (inner x b t : ℤ)) (by omega),
        swap (cells x) (offset h b) 0 9 n]
    simp only [D_col,inner_cell,box,line,Nat.zero_add,sum_add_distrib,
      sum_sub_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul]
    ring
  unfold total
  omega

theorem free_floor (x : Board (9+h+9) n) (a b c : Nat) :
    -(21*(h:Int)+36) ≤ freeSide (cells x) h a b c := by
  have low (i j k : Nat) : 0 ≤ line (cells x i) j k :=
    sum_nonneg fun _ _ => (digit x _ _).1
  have high (i j : Nat) : line (cells x i) j 9 ≤ 18 := by
    have e := sum_le_sum (s:=range 9)
      (fun k _ => (digit x i (j+k)).2)
    simpa [line] using e
  have boxlo : 0 ≤ box (cells x) 9 a h 9 := by unfold box; unfold line at *; exact sum_nonneg fun i _ => low (9+i) a 9
  have tlo : 0 ≤ line (transpose (cells x) c) 9 h :=
    sum_nonneg fun _ _ => (digit x _ _).1
  have thi : line (transpose (cells x) b) 9 h ≤ 2*(h:Int) := by
    have e := sum_le_sum (s:=range h) (fun k _ => (digit x (9+k) b).2)
    simpa [line,transpose,mul_comm] using e
  have := low 8 a 9
  have := low (8+h+1) a 9
  have := high 9 a
  have := high (8+h) a
  unfold freeSide
  omega

def errors (x : Board (9+h+9) n) (i : Nat) :=
  penalty x false i + penalty x true i + column x i

theorem errors_bound (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (j : Nat) (hw : wt x ≤ target (9+h+9) (9+w+9) + j) :
    total (9+w+9) (errors x) ≤ 1438 + 630*h + 75*j := by
  have t := penalty_bound Transfer.closed x hx false (by omega)
  have b := penalty_bound Transfer.closed x hx true (by omega)
  simp only [row,offset,if_true,Bool.false_eq_true,if_false] at t b
  rw [show 9+h+8-8=8+h+1 by omega,show 9+h+8-9=8+h by omega] at b
  have l := free_floor x 0 8 9
  have r := free_floor x (9+w) (8+w+1) (8+w)
  have account := real_accounting x hx
  unfold Accounting at account
  unfold target at hw
  simp only [total,errors,sum_add_distrib]
  unfold total at t b account
  omega

theorem exact_edge (x : Board (9+h+9) n) (hx : Legal x)
    (b : Bool) (i : Nat) (hi : i+1 < n) (e : errors x (i+1) = 0) :
    Phases.Tight x b i := by
  have p : penalty x b (i+1) = 0 := by unfold errors at e; cases b <;> omega
  have d := (Free.next x hx b (i+1) (by omega) hi.le).2
  unfold penalty cost fine at p
  split at p
  · exact ⟨by assumption,by omega⟩
  omega
#print axioms errors_bound
#print axioms exact_edge
end
end RectangleAudit.Stationary

