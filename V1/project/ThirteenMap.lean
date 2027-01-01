import DoubleBudget
namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open Entropy StripGeneral.Rectangle Band
noncomputable section
variable {m n : Nat}
def rowAt (m : Nat) (b : Bool) (i : Nat) := if b then m-1-i else i
def embed (lo : 13 ≤ m) (i : Fin (9+0+9)) : Fin m :=
  if h : i.val<9 then ⟨i.val,by omega⟩ else ⟨m-1-(17-i.val),by omega⟩
def stretch (lo : 13 ≤ m) (x : Board m n) : Rect 0 n := fun j i => x j (embed lo i)
theorem unique (lo : 13 ≤ m) (hi : m≤18) : Function.Injective (stretch (n:=n) lo) := by
  intro x y eq
  funext j i
  have hit : ∃ u, embed lo u = i := by
    by_cases h : i.val < 9
    · exact ⟨⟨i.val,by omega⟩,by apply Fin.ext; simp [embed,h]⟩
    · refine ⟨⟨17-(m-1-i.val),by omega⟩,?_⟩
      apply Fin.ext
      simp [embed,show ¬17-(m-1-i.val)<9 by omega]
      omega
  obtain ⟨u,rfl⟩ := hit
  exact congrFun (congrFun eq j) u
def raw (x : Board m n) (t : Nat) := (blank _ :: List.ofFn x).getD t (blank _)
theorem column (lo : 13 ≤ m) (x : Board m n) (t : Nat) (i : Fin 18) :
    col (h:=0) (stretch lo x) t i = raw x t (embed lo i) := by
  cases t with
  | zero => rfl
  | succ t =>
    by_cases h : t<n <;> simp [raw,col,List.getD_eq_getElem?_getD,h,stretch,blank]
theorem vec_value (lo : 13 ≤ m) (x : Board m n) (b : Bool) (t i : Nat) (hi : i<9) :
    value (vec (h:=0) (stretch lo x) b t) i = value (raw x t) (rowAt m b i) := by
  have e : (embed lo (idx 0 b ⟨i,hi⟩)).val = rowAt m b i := by
    cases b
    · simp [embed,idx,row,hi,rowAt]
    · simp [embed,idx,row,rowAt,show ¬17-i<9 by omega]
      omega
  rw [← e]
  simp [value,hi,vec,column]
#print axioms unique
#print axioms vec_value
end
end RectangleAudit.Thirteen
