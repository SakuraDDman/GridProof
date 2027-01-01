import Locate
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Cut Diag Pruning
noncomputable section
variable {h : Nat}

theorem decode_join (f : Front h) {u l : Nat} {p : Int}
    (ok : join (9+h+9) (code f h) u l p = true) :
    Has (Early.layer (9+h+9) 0) (u,l,Physical.word (Ledger.cells f) h 8 9) p := by
  simp only [join,List.any_eq_true,decide_eq_true_eq] at ok
  obtain ⟨q,m,a,b,c,d⟩ := ok
  refine ⟨_,d,?_⟩
  rw [Early.layer,if_pos (by decide : 0<6)]
  apply List.mem_map.mpr
  refine ⟨q,m,?_⟩
  simp only [Early.decode,a,b,c,show 9+h+9-18=h by omega,digits]

theorem both (w : Witness) (all : AllChoices w) (f : Front h) (hf : viable f)
    (k b : Nat) (top : Interface (oriented f false) (query k))
    (bot : Interface (oriented f true) (query b))
    (p : Int) (test : pairTest (9+h+9) (code f h) k b p = true)
    (cost : p + excess f false k + excess f true b ≤ seedCost (Label.adjusted Transfer.H) f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ limit (9+h+9)) :
    Has (Early.layer (9+h+9) 0) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have n := nonneg w f hf false k top
  have m := nonneg w f hf true b bot
  simp only [pairTest,if_neg (show ¬p > limit (9+h+9) by omega),Bool.and_eq_true,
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
  obtain ⟨q,x,y⟩ := decode_join f e
  rw [iu,il,lastSeed_eq,lastSeed_eq] at y
  exact ⟨q,by omega,y⟩
#print axioms both
end
end RectangleAudit.Sparse
