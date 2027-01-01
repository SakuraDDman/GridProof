import JoinRows
import CertifiedCut
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Cut Diag Pruning
noncomputable section
variable {h : Nat} {g : Graph} {v : Costs} {rs : List (Nat × Nat)} {t : Nat → Rows}

theorem initial (w : Witness) (all : AllChoices w) (ok : Checked g) (pr : Prices g v)
    (root : rootsCheck g rs = true) (bk : Book g v rs t)
    (lo : 3 ≤ h) (hi : h ≤ 45) : Initial h Transfer.H := by
  intro f hf hc
  let j := h-1
  have hj : j+1=h := by unfold j; omega
  obtain ⟨u,hu⟩ := locate w ok pr root bk f hf hi hc j (by omega)
  let r := (t j).get u
  change r.i < 326 ∧ (g r.i).s = VS f j ∧ (g r.i).floor ≤ partialPrice f j ∧
    Interface (oriented f false) (query r.k) ∧ r.a = code f j ∧
    r.p + excess f false r.k ≤ partialPrice f j at hu
  obtain ⟨small,eq,_,top,word,fee⟩ := hu
  have hx := vx_small f j
  obtain ⟨b,c⟩ := exact_stop pr small hx
  rw [eq] at b
  have bot := lower f hf (by omega)
  rw [show h-1=j from rfl,b] at bot
  have z : finish g v j r = true := get_ok (bk.last j (by omega) (by omega)) u
  unfold finish at z
  have test := List.all_eq_true.mp z _ (List.mem_range.mpr hx)
  have e : r.a + 9^j*(3*(g r.i).b + VX f j) = code f h := by
    rw [word,digit ok small,eq,← packed,← code,Nat.succ_eq_add_one,hj]
  dsimp only at test
  rw [e,hj] at test
  refine both w all f hf _ _ top bot _ test ?_ hc
  rw [finish_price f (by omega),c]
  change _ ≤ partialPrice f j + 17*(VX f j:Int) + leftCorner f true
  unfold excess at fee ⊢
  omega
#print axioms initial
end
end RectangleAudit.Sparse

