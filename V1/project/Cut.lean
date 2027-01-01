import Physical
import CutData
import BandPath
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band
open CutData
noncomputable section
variable {h w : ℕ}
abbrev B (h w : ℕ) := Board (9+h+9) (9+w+9)
abbrev Ids := State 9 → ℕ
abbrev H := State 9 → ℤ

def atStep (x : B h w) (rev bot : Bool) (k : ℕ) :=
  stateOf (vec x bot (prior w rev k+1)) (vec x bot (index w rev k+1))

def track (x : B h w) (rev : Bool) (id : Ids) (rest : H) :
    Track (cells x) h w rev where
  top k := id (atStep x rev false k)
  bottom k := id (atStep x rev true k)
  pot k := potential rest (atStep x rev false k) + potential rest (atStep x rev true k)

theorem aligned (x : B h w) (bot : Bool) (i j : ℕ) (len : w=i+1+j) :
    atStep x false bot i = seq x bot (9+i+1) ∧
    atStep x true bot j = back (seq x bot (9+i+1)) (seq x bot (9+i+1+1)) := by
  simp only [atStep,index,prior,seq,back,if_true,Bool.false_eq_true,if_false]
  rw [show 8+i+1=9+i+1-1 by omega,show 8+w-j=9+i by omega,show 9+w-j=9+i+1 by omega]
  exact ⟨rfl,rfl⟩

theorem cut_one (x : B h w) (rest : H) (bot : Bool) (i j : ℕ) (len : w=i+1+j)
    (e : (seq x bot (9+i+1),seq x bot (9+i+1+1)) ∈ selected)
    (paid : z (seq x bot (9+i+1)) (seq x bot (9+i+1+1)) ≤ inner x bot (9+i+1)) :
    potential rest (atStep x false bot i) + potential rest (atStep x true bot j) +
      17*(D (seq x bot (9+i+1)) - inner x bot (9+i+1)) ≤ 0 := by
  rw [(aligned x bot i j len).1,(aligned x bot i j len).2]
  have r := meet rest _ _ e
  simp only [fee,List.sum_ofFn,needed] at r
  unfold D
  unfold z at paid
  omega

theorem cut_both (x : B h w) (hx : Legal x) (id : Ids) (rest : H)
    (i j : ℕ) (len : w=i+1+j)
    (good : ∀ bot, (seq x bot (9+i+1),seq x bot (9+i+1+1)) ∈ selected) :
    (track x false id rest).pot i + (track x true id rest).pot j +
      17*(d (cells x) h (9+i) - tenth (cells x) h (9+i)) ≤ 0 := by
  have e (bot : Bool) := cut_one x rest bot i j len (good bot) (by
    have a := deficit x hx bot (9+i+1) (by omega) (by omega) 8
    simp at a
    change (seq x bot (9+i+1)).need 8 - (vec x bot (9+i+1+1) 8).val ≤ _
    omega)
  rw [← D_pair,← inner_pair]
  simp only [track]
  have := e true
  have := e false
  omega

def half {sys : System Key} (x : B h w) (hx : Legal x)
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63) (link : Matches sys (9+h+9))
    (id : Ids) (rest : H)
    (lc : (track x false id rest).Local sys) (rc : (track x true id rest).Local sys)
    (i j : ℕ) (il : 6 ≤ i) (jl : 6 ≤ j) (len : w=i+1+j)
    (zero : center (cells x) h (9+i) = 0)
    (good : ∀ bot, (seq x bot (9+i+1),seq x bot (9+i+1+1)) ∈ selected) :
    HalfCertificate (9+h+9) (9+w+9) (wt x) :=
  (Physical.join x hx (by omega) link.view _ _ lc rc i j il jl len zero
    (cut_both x hx id rest i j len good)).toHalfCertificate (checked lo hi link)

#print axioms cut_both
#print axioms half
end
end RectangleAudit.Cut
