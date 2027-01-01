import NarrowData
namespace RectangleAudit.Narrow
open StripGeneral.Rectangle Cut Diag Pruning Sparse
noncomputable section
set_option maxHeartbeats 3000000
theorem both19 (w : Witness) (all : AllChoices w) (f : Front 1) (hf : viable f)
    (k b : Nat) (top : Interface (oriented f false) (query k))
    (bot : Interface (oriented f true) (query b))
    (p : Int) (test : at19 (code f 1) k b p = true)
    (cost : p + excess f false k + excess f true b ≤ seedCost (Label.adjusted Transfer.H) f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ -67) :
    Has (data 0) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have n := nonneg w f hf false k top
  have m := nonneg w f hf true b bot
  simp only [at19,if_neg (show ¬p > -67 by omega),Bool.and_eq_true,
    decide_eq_true_eq,List.all_eq_true] at test
  obtain ⟨⟨ak,ab,sk,sb⟩,pairs⟩ := test
  have a : excess f false k ≤ slack k := by omega
  have d : excess f true b ≤ slack b := by omega
  obtain ⟨u,mu,iu,cu⟩ := real_choice w all f hf false k ak top a
  obtain ⟨l,ml,il,cl⟩ := real_choice w all f hf true b ab bot d
  change u.2 ≤ excess f false k at cu
  change l.2 ≤ excess f true b at cl
  have e := pairs u mu l ml
  rw [if_neg (by omega)] at e

  obtain ⟨q,mem,z⟩ := List.any_eq_true.mp e
  obtain ⟨eq,pr⟩ := of_decide_eq_true z
  have dig : [code f 1] = Physical.word (Ledger.cells f) 1 8 9 := by
    simp [code,Physical.word]
  rw [iu,il,lastSeed_eq,lastSeed_eq,dig] at eq
  refine ⟨q.2,by omega,?_⟩
  change (q.1,q.2) ∈ data 0 at mem
  rw [eq] at mem
  exact mem

theorem seed (f : Front 1) (hf : viable f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ -67) :
    Has (data 0) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have ok := Sparse.verified
  obtain ⟨u,hu⟩ := short_locate witness ok prices checkedRoots book f hf
    (show seedCost (Label.adjusted Transfer.H) f ≤ limit 19 from hc) 0 (by decide) (by decide)
  let r := f0.get u
  change r.i < 326 ∧ (graph r.i).s = VS f 0 ∧ (graph r.i).floor ≤ partialPrice f 0 ∧
    Interface (oriented f false) (query r.k) ∧ r.a = code f 0 ∧
    r.p + excess f false r.k ≤ partialPrice f 0 at hu
  obtain ⟨small,eq,_,top,word,fee⟩ := hu
  have hx := vx_small f 0
  obtain ⟨b,c⟩ := exact_stop prices small hx
  rw [eq] at b
  have bot := lower f hf (by omega)
  rw [show 1-1=0 from rfl,b] at bot
  have z : finish19 r = true := get_ok first19 u
  unfold finish19 at z
  have test := List.all_eq_true.mp z _ (List.mem_range.mpr hx)
  have e : r.a + 9^0*(3*(graph r.i).b + VX f 0) = code f 1 := by
    rw [word,digit ok small,eq,← packed]
    rfl
  dsimp only at test
  rw [e] at test
  refine both19 witness all_valid f hf _ _ top bot _ test ?_ hc
  rw [finish_price f (by omega),c]
  change _ ≤ partialPrice f 0 + 17*(VX f 0:Int) + leftCorner f true
  unfold excess at fee ⊢
  omega
#print axioms seed
end
end RectangleAudit.Narrow



