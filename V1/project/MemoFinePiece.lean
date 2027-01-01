import MemoFineCut
namespace RectangleAudit.Fine
theorem piece {α : Type} {xs : List α} {p : α → Bool} {k : Nat}
    (a : (xs.take k).all p = true) (b : (xs.drop k).all p = true) :
    xs.all p = true := by
  simpa only [← List.all_append,List.take_append_drop] using
    (show ((xs.take k).all p && (xs.drop k).all p) = true by simp [a,b])

theorem swap_weight {m n : Nat} (x : Board m n) : wt (Free.flip x) = wt x := by
  rw [Counting.total,Counting.total,Fintype.sum_prod_type,Fintype.sum_prod_type]
  rw [Finset.sum_comm]
  rfl
theorem swap_bound (m n : Nat) : G n m ≤ G m n := by
  obtain ⟨x,h,e⟩ := ((weight_iff (m:=m) (n:=n) _).mp rfl).2
  rw [← e,← swap_weight]
  exact ((weight_iff _).mp rfl).1 _ (Free.flip_legal x h)
theorem swap_min (m n : Nat) : G n m = G m n :=
  le_antisymm (swap_bound m n) (swap_bound n m)
theorem swap_target (m n : Nat) : target m n = target n m := by
  unfold target
  rw [show 2*m*n+2*m+2*n=2*n*m+2*n+2*m by ring]
  split_ifs <;> omega
#print axioms piece
#print axioms swap_min
#print axioms swap_target
end RectangleAudit.Fine

