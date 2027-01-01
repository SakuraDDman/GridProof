import ThirteenWindow
import FreePath
namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open Finset StripGeneral.Rectangle Band
noncomputable section
variable {m n : Nat}
def back (x : Board m n) : Board m n := fun j => x j.rev
theorem back_col (x : Board m n) (t : Nat) (ht : t ≤ n+1) :
    raw (back x) t = raw x (n+1-t) := by
  cases t with
  | zero => simp [raw,List.getD_eq_getElem?_getD]
  | succ t =>
    by_cases h : t=n
    · subst t; simp [raw,List.getD_eq_getElem?_getD]
    rw [show n+1-(t+1)=n-1-t+1 by omega]
    simp [raw,List.getD_eq_getElem?_getD,back,show t<n by omega,show n-1-t<n by omega]
    apply congrArg x
    apply Fin.ext
    simp [Fin.rev]
    omega
theorem back_weight (x : Board m n) : wt (back x) = wt x := by
  have e : List.ofFn (back x) = (List.ofFn x).reverse := by
    apply List.ext_getElem
    · simp
    intro i h k
    rw [List.getElem_reverse,List.getElem_ofFn,List.getElem_ofFn]
    unfold back
    apply congrArg x
    apply Fin.ext
    simp [Fin.rev]
    omega
  simp [wt,e]
theorem back_legal (x : Board m n) (hx : Legal x) : Legal (back x) := by
  apply Free.char
  intro j hj
  rw [List.length_ofFn] at hj
  change Cross (raw (back x) j) (raw (back x) (j+1)) (raw (back x) (j+1+1))
  rw [back_col _ _ (by omega),back_col _ _ (by omega),back_col _ _ (by omega),
    show n+1-j=n-j+1 by omega,show n+1-(j+1)=n-j by omega,
    show n+1-(j+1+1)=n-j-1 by omega]
  intro i
  have := raw_cross x hx (n-j) (by omega) (by omega) i
  omega
theorem cut_window (lo : 13 ≤ m) (hi : m ≤ 13) (x : Board m n)
    (hx : Legal x) (wx : wt x ≤ target m n) (a d : Nat) (len : 2*d+1+302001*a ≤ n) :
    ∃ r, d < r ∧ r+a+d ≤ n ∧ ∀ i, i<a → ∀ b,
      (state lo x b (r+i),state lo x b (r+i+1)) ∈ CutData.selected ∧
      (state lo (back x) b (n-(r+i)),state lo (back x) b (n-(r+i)+1)) ∈ CutData.selected :=
  facing_window lo hi x (back x) hx (back_legal x hx) wx (by rwa [back_weight]) a d len
#print axioms cut_window
end
end RectangleAudit.Thirteen
