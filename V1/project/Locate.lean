import Profiles
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Cut Diag Pruning
noncomputable section
variable {h : Nat} {g : Graph} {v : Costs} {rs : List (Nat × Nat)} {t : Nat → Rows}
def excess (f : Front h) (bot : Bool) (k : Nat) := leftCorner f bot + 4407 - rate k

theorem nonneg (w : Witness) (f : Front h) (hf : viable f) (bot : Bool) (k : Nat)
    (u : Interface (oriented f bot) (query k)) : 0 ≤ excess f bot k :=
  sub_nonneg.mpr (angle_bound w f hf bot _ u)

def Located (g : Graph) (t : Nat → Rows) (f : Front h) (j : Nat) :=
  ∃ u, let r := (t j).get u
       r.i < 326 ∧ (g r.i).s = VS f j ∧ (g r.i).floor ≤ partialPrice f j ∧
         Interface (oriented f false) (query r.k) ∧ r.a = code f j ∧
         r.p + excess f false r.k ≤ partialPrice f j

theorem locate_hit {j : Nat} {f : Front h} (r : Row) (a : hit (t j) r = true)
    (hi : r.i < 326) (hs : (g r.i).s = VS f j) (hp : (g r.i).floor ≤ partialPrice f j)
    (hq : Interface (oriented f false) (query r.k)) (ha : r.a = code f j)
    (hc : r.p + excess f false r.k ≤ partialPrice f j) : Located g t f j := by
  simp only [hit,decide_eq_true_eq] at a
  refine ⟨r.key,?_⟩
  dsimp only
  rw [a.1,a.2.1,a.2.2.1]
  exact ⟨hi,hs,hp,hq,ha,by have := a.2.2.2; omega⟩

theorem locate (w : Witness) (ok : Checked g) (pr : Prices g v)
    (root : rootsCheck g rs = true) (bk : Book g v rs t)
    (f : Front h) (hf : viable f) (hh : h ≤ 45)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ limit (9+h+9))
    (j : Nat) (hj : j < h) : Located g t f j := by
  obtain ⟨first,low⟩ := vertical w f hf (by omega) hc
  induction j with
  | zero =>
    obtain ⟨r,m,i,e,q,c⟩ := start root f first
    have a := List.all_eq_true.mp bk.base r m
    unfold rootHit at a
    have z := nonneg w f hf false _ q
    unfold excess at z
    refine locate_hit _ a i e ?_ q rfl ?_
    · simp only [partialPrice,Finset.range_zero,Finset.sum_empty,add_zero]
      omega
    · simp only [excess,partialPrice,Finset.range_zero,Finset.sum_empty,add_zero,e]
      omega
  | succ j ih =>
    obtain ⟨u,hu⟩ := ih (by omega)
    let r := (t j).get u
    change r.i < 326 ∧ (g r.i).s = VS f j ∧ (g r.i).floor ≤ partialPrice f j ∧
      Interface (oriented f false) (query r.k) ∧ r.a = code f j ∧
      r.p + excess f false r.k ≤ partialPrice f j at hu
    obtain ⟨hi,hs,hp,hq,ha,hr⟩ := hu
    have a : Band.adjacent (g r.i).s (VS f (j+1)) ∧
        Band.z (g r.i).s (VS f (j+1)) ≤ VX f j := by
      rw [hs]
      unfold VS VX
      rw [show 9+(j+1)=9+j+1 by omega]
      exact vAdj f hf (9+j) (by omega)
    have b := low (j+1) hj
    rw [partial_next] at b
    have lim : limit (9+h+9) ≤ -43 := by unfold limit; split <;> omega
    obtain ⟨e,mem,ex,small,eq,fl,cost⟩ :=
      advance ok hi (vx_small f j) a.1 a.2 (by omega)
    have p : push g v j (t (j+1)) r = true := get_ok (bk.step j (by omega)) u
    unfold push at p
    have pass := List.all_eq_true.mp p e mem
    have z := nonneg w f hf false _ hq
    have le : ¬ r.p + e.cost + (v e.dst).w > -43 := by
      rw [exact_w pr small,eq,cost]
      omega
    try dsimp only at pass
    rw [if_neg le] at pass
    refine locate_hit _ pass small eq ?_ hq ?_ ?_
    · change (g e.dst).floor ≤ partialPrice f (j+1)
      rw [partial_next]; omega
    · try dsimp only
      rw [ha,code,packed,ex,digit ok hi,hs]
    · try dsimp only
      rw [partial_next,cost]
      omega
#print axioms locate
end
end RectangleAudit.Sparse


