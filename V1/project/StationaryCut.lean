import Stationary
import ScanLink
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Finset Cut
noncomputable section
variable {h w : ℕ}

theorem from_board (P : ClosedBand) (Q : OpenBand) (C : Checks h)
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63) (hn : 470 ≤ 9+w+9)
    (x : B h w) (hx : Legal x) (hw : wt x < target (9+h+9) (9+w+9)) :
    Nonempty (HalfCertificate (9+h+9) (9+w+9) (wt x)) := by
  obtain ⟨i,j,il,jl,len,zero,good⟩ := locate P Q x hx (by omega) (by omega) hn hw
  let l := track x false C.id C.rest
  let r := track x true C.id C.rest
  have h₁ : EndBound (9+h+9) i (l.key i) (l.cost i) := finish C x hx lo hi false i il (by omega)
  have h₂ : EndBound (9+h+9) j (r.key j) (r.cost j) := finish C x hx lo hi true j jl (by omega)
  refine ⟨⟨l.cost i,r.cost j,?_, fun hm => ⟨h₁.1 hm,h₂.1 hm⟩,
    fun hm => ⟨(h₁.2 hm).1,(h₂.2 hm).1⟩,?_⟩⟩
  · simp only [Track.cost,Bool.false_eq_true,if_false,if_true]
    rw [show w-1-j=i by omega]
    exact Ledger.budget x hx i j len _ _
      (cut_both x hx C.id C.rest i j len good)
  · intro hm hl hr
    obtain ⟨p,hp,ep,mp⟩ := (h₁.2 hm).2 hl
    obtain ⟨q,hq,eq,mq⟩ := (h₂.2 hm).2 hr
    refine ⟨p,hp,q,hq,_,mp,_,mq,?_,by omega⟩
    have hh : 6 ≤ h := by omega
    simp only [project,Track.key,prior,index,if_true,if_false,Bool.false_eq_true,take_word _ h _ _ hh]
    rw [show 9+w-j=10+i by omega,show 8+w-j=9+i by omega]
    exact match_board x hx hh (by omega) zero

theorem lower (P : ClosedBand) (Q : OpenBand) (C : Checks h)
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63) (hn : 470 ≤ 9+w+9) :
    target (9+h+9) (9+w+9) ≤ G (9+h+9) (9+w+9) := by
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=9+h+9) (n:=9+w+9) _).mp rfl).2
  by_contra! he
  obtain ⟨c⟩ := from_board P Q C lo hi hn x hx (eq.trans_lt he)
  have bound := Closure.exclude (9+h+9) (9+w+9) (wt x) _ rfl c.left c.right
    c.budget c.empty c.floor4 (by
      intro hm hl hr
      obtain ⟨p,hp,q,hq,a,ha,b,hb,t,e⟩ := c.cover hm hl hr
      exact e.trans (Meeting.residue p q a b hp hq ha hb t))
  exact (not_lt_of_ge bound) (eq.trans_lt he)

theorem lower_general (m n : ℕ) (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n)
    (P : ClosedBand) (Q : OpenBand) (C : Checks (m-18)) : target m n ≤ G m n := by
  simpa only [show 9+(m-18)+9=m by omega,show 9+(n-18)+9=n by omega] using
    (lower (w:=n-18) P Q C (by omega) (by omega) (by omega))

theorem reduce (m n : ℕ) (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n)
    (P : ClosedBand) (Q : OpenBand) (r : Cut.H) (hp : OrdinaryPotential (Label.adjusted r))
    (start : Initial (m-18) r) : target m n ≤ G m n :=
  lower_general m n lo hi hn P Q (checks (by omega) (by omega) hp start)

#print axioms reduce
#print axioms finish
#print axioms from_board
#print axioms lower_general
end
end RectangleAudit.Stationary

