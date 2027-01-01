import ThirteenMap
namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open Entropy StripGeneral.Rectangle Band
noncomputable section
variable {m n : Nat}
def innerAt (x : Board m n) (b : Bool) (t : Nat) := value (raw x t) (rowAt m b 9)
abbrev lane (lo : 13 ≤ m) (x : Board m n) (b : Bool) (t : Nat) :=
  vec (h:=0) (stretch lo x) b t
abbrev state (lo : 13 ≤ m) (x : Board m n) (b : Bool) (t : Nat) :=
  seq (h:=0) (stretch lo x) b t

theorem adjacent_cells (lo : 13 ≤ m) (x : Board m n) (b : Bool) (t : Nat) (i : Fin 9) :
    let k := rowAt m b i.val
    (if k = 0 then 0 else value (raw x t) (k-1)) + value (raw x t) (k+1) =
      (if i.val = 0 then 0 else value (lane lo x b t) (i.val-1)) + value (lane lo x b t) (i.val+1) +
      (if i.val = 8 then innerAt x b t else 0) := by
  dsimp only [lane,innerAt]
  rw [vec_value _ _ _ _ _ (by omega)]
  by_cases hi : i.val = 8
  · rw [hi]
    have zero : value (vec (h:=0) (stretch lo x) b t) 9 = 0 := by simp [value]
    rw [zero]
    cases b
    · simp [rowAt]
    simp only [rowAt,if_true,if_neg (by omega : m-1-8≠0),show m-1-8+1=m-1-(8-1) by omega,
      show m-1-8-1=m-1-9 by omega]
    norm_num; omega
  rw [vec_value _ _ _ _ _ (by omega),if_neg hi,Nat.add_zero]
  cases b
  · simp [rowAt]
  simp only [rowAt,if_true]
  rw [if_neg (by omega : m-1-i.val≠0),show m-1-i.val-1=m-1-(i.val+1) by omega]
  by_cases hz : i.val=0
  · rw [hz,show m-1-0+1=m by omega]; simp [value]
  rw [if_neg hz,show m-1-i.val+1=m-1-(i.val-1) by omega]
  omega

theorem raw_cross (x : Board m n) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    Cross (raw x (t-1)) (raw x t) (raw x (t+1)) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t ≠ 0)
  simpa only [raw,Nat.succ_sub_one,List.getD_cons_succ] using
    Ledger.crossAt (List.ofFn x) (blank _) hx j (by simpa using r)

theorem deficit (lo : 13 ≤ m) (x : Board m n) (hx : Legal x) (b : Bool)
    (t : Nat) (l : 1 ≤ t) (r : t ≤ n) (i : Fin 9) :
    (state lo x b t).need i ≤ (lane lo x b (t+1) i).val +
      if i.val = 8 then innerAt x b t else 0 := by
  have cr := raw_cross x hx t l r
  let u : Fin m := ⟨rowAt m b i.val,by unfold rowAt; split <;> omega⟩
  have a := cr u
  have lift (s : Nat) : (raw x s u).val = (lane lo x b s i).val := by
    have q := vec_value lo x b s i.val i.isLt
    rw [show rowAt m b i.val=u.val from rfl] at q
    simpa [value,u.isLt,i.isLt,lane] using q.symm
  rw [Nat.add_assoc (_+_+_),adjacent_cells lo x b t i,lift,lift,lift] at a
  change cap (lane lo x b t) i - (lane lo x b (t-1) i).val ≤ _
  unfold cap
  omega

theorem move (lo : 13 ≤ m) (x : Board m n) (hx : Legal x) (b : Bool)
    (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    adjacent (state lo x b t) (state lo x b (t+1)) ∧
    z (state lo x b t) (state lo x b (t+1)) ≤ innerAt x b t := by
  refine ⟨⟨?_,rfl⟩,?_⟩
  · intro i hi
    have e := deficit lo x hx b t l r i
    rw [if_neg (by omega : i.val≠8),Nat.add_zero] at e
    exact e
  have e := deficit lo x hx b t l r 8
  rw [if_pos (by decide : (8 : Fin 9).val=8)] at e
  change (state lo x b t).need 8 - (lane lo x b (t+1) 8).val ≤ _
  omega
#print axioms move
end
end RectangleAudit.Thirteen

