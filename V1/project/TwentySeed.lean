import TwentyData
namespace RectangleAudit.Twenty
open StripGeneral.Rectangle Cut Diag Pruning Sparse
noncomputable section
set_option maxHeartbeats 3000000
theorem valid (k : Nat) (hk : k ∈ qs) : valid20 witness.M k = true := by
  by_cases a : k=5934837
  · subst k; exact first
  by_cases b : k=2661141
  · subst k; exact second
  have q : k ∈ queries := by simpa only [qs,List.mem_cons,a,b,false_or] using hk
  have v : opts k = options k := by simp [opts,a,b]
  have e : endTest k = terminal k (rate k) := by unfold endTest terminal; rw [v]
  have f : budget k = slack k := by simp [budget,a,b]
  unfold valid20
  rw [e,f]
  exact all_valid k q
theorem choice (f : Front 2) (hf : viable f) (bot : Bool) (k : Nat) (hk : k ∈ qs)
    (hq : Interface (oriented f bot) (query k)) (cheap : excess f bot k ≤ budget k) :
    ∃ u ∈ opts k, u.1 = Label.id (Corner.lastSeed (oriented f bot)) ∧ u.2 ≤ excess f bot k := by
  unfold excess at cheap
  have a := complete (oriented f bot) (query k) (oriented_legal f hf bot)
    (by omega) (by omega) hq witness.plan ordered (cap:=rate k + budget k)
    (test:=endTest k) (valid k hk) (by rw [real_cost]; omega)
  rw [real_cost] at a
  unfold endTest endpoint at a
  rw [Transfer.tagOf_enc] at a
  simpa [excess,Label.id] using a
theorem both20 (f : Front 2) (hf : viable f)
    (k b : Nat) (top : Interface (oriented f false) (query k))
    (bot : Interface (oriented f true) (query b))
    (p : Int) (test : at20 (code f 2) k b p = true)
    (cost : p + excess f false k + excess f true b ≤ seedCost (Label.adjusted Transfer.H) f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ -43) :
    Has (start) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have n := nonneg witness f hf false k top
  have m := nonneg witness f hf true b bot
  simp only [at20,if_neg (show ¬p > -43 by omega),Bool.and_eq_true,
    decide_eq_true_eq,List.all_eq_true] at test
  obtain ⟨⟨ak,ab,sk,sb⟩,pairs⟩ := test
  have a : excess f false k ≤ budget k := by omega
  have d : excess f true b ≤ budget b := by omega
  obtain ⟨u,mu,iu,cu⟩ := choice f hf false k ak top a
  obtain ⟨l,ml,il,cl⟩ := choice f hf true b ab bot d
  change u.2 ≤ excess f false k at cu
  change l.2 ≤ excess f true b at cl
  have e := pairs u mu l ml
  rw [if_neg (by omega)] at e

  obtain ⟨q,mem,z⟩ := List.any_eq_true.mp e
  obtain ⟨eq,pr⟩ := of_decide_eq_true z
  have dig : [code f 2%9,code f 2/9%9] = Physical.word (Ledger.cells f) 2 8 9 := by
    simpa [List.range_succ] using digits f
  rw [iu,il,lastSeed_eq,lastSeed_eq,dig] at eq
  refine ⟨q.2,by omega,?_⟩
  change (q.1,q.2) ∈ start at mem
  rw [eq] at mem
  exact mem

theorem seed (f : Front 2) (hf : viable f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ -43) :
    Has (start) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have ok := Sparse.verified
  obtain ⟨u,hu⟩ := short_locate witness ok prices checkedRoots book f hf
    (show seedCost (Label.adjusted Transfer.H) f ≤ limit 20 from hc) 1 (by decide) (by decide)
  let r := f1.get u
  change r.i < 326 ∧ (graph r.i).s = VS f 1 ∧ (graph r.i).floor ≤ partialPrice f 1 ∧
    Interface (oriented f false) (query r.k) ∧ r.a = code f 1 ∧
    r.p + excess f false r.k ≤ partialPrice f 1 at hu
  obtain ⟨small,eq,_,top,word,fee⟩ := hu
  have hx := vx_small f 1
  obtain ⟨b,c⟩ := exact_stop prices small hx
  rw [eq] at b
  have bot := lower f hf (by omega)
  rw [show 2-1=1 from rfl,b] at bot
  have z : finish20 r = true := get_ok first20 u
  unfold finish20 at z
  have test := List.all_eq_true.mp z _ (List.mem_range.mpr hx)
  have e : r.a + 9^1*(3*(graph r.i).b + VX f 1) = code f 2 := by
    rw [word,digit ok small,eq,← packed]
    rfl
  dsimp only at test
  rw [e] at test
  refine both20 f hf _ _ top bot _ test ?_ hc
  rw [finish_price f (by omega),c]
  change _ ≤ partialPrice f 1 + 17*(VX f 1:Int) + leftCorner f true
  unfold excess at fee ⊢
  omega
#print axioms seed
end
end RectangleAudit.Twenty





