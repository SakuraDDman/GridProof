import ConeLocate
import SafeEnds
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Diag Pruning Sparse Pruning.ReplayData Band
noncomputable section
set_option maxHeartbeats 2000000
variable {h : Nat} {ts : Nat → Tree} {out : Nat → Ends}
def Covers (os : Ends) (m : Nat) (s : Key) (p : Int) :=
  let v := view s.2.2
  (m%5=4 → v.cyc=true ∧ v.dirty=false) ∧
    (p+surcharge v ≤ limit m → matchesEnd os v s.1 s.2.1 p = true)

theorem pair (w : Witness) (all : AllChoices w) (f : Front h) (hf : viable f)
    (k b : Nat) (top : Interface (oriented f false) (query k))
    (bot : Interface (oriented f true) (query b))
    (p : Int) (os : Ends) (test : safePair os (9+h+9) (view (pre f h)) k b p = true)
    (cost : p + excess f false k + excess f true b ≤ seedCost (Label.adjusted Transfer.H) f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ limit (9+h+9)) :
    Covers os (9+h+9) (seedKey Label.id f) (seedCost (Label.adjusted Transfer.H) f) := by
  have n := nonneg w f hf false k top
  have m := nonneg w f hf true b bot
  simp only [safePair,if_neg (show ¬p > limit (9+h+9) by omega),Bool.and_eq_true,
    decide_eq_true_eq,List.all_eq_true] at test
  obtain ⟨⟨cy,ak,ab,sk,sb⟩,pairs⟩ := test
  refine ⟨cy,?_⟩
  change seedCost (Label.adjusted Transfer.H) f + surcharge (view (pre f h)) ≤ _ → matchesEnd os (view (pre f h))
    (Label.id (seq f false 10)) (Label.id (seq f true 10)) (seedCost (Label.adjusted Transfer.H) f) = true
  intro he
  obtain ⟨u,mu,iu,cu⟩ := real_choice w all f hf false k ak top (show excess f false k ≤ slack k by omega)
  obtain ⟨l,ml,il,cl⟩ := real_choice w all f hf true b ab bot (show excess f true b ≤ slack b by omega)
  change u.2 ≤ excess f false k at cu
  change l.2 ≤ excess f true b at cl
  have e := pairs u mu l ml
  rw [if_neg (by omega),iu,il,lastSeed_eq,lastSeed_eq] at e
  simp only [matchesEnd,List.any_eq_true,decide_eq_true_eq] at e ⊢
  obtain ⟨q,a,c,d,g,i,z⟩ := e
  exact ⟨q,a,c,d,g,i,by omega⟩

theorem cover (w : Witness) (all : AllChoices w)
    (lo : 46 ≤ h) (f : Front h) (hf : viable f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ limit (9+h+9)) :
    Covers (safeEnds ((9+h+9)%5)) (9+h+9) (seedKey Label.id f)
      (seedCost (Label.adjusted Transfer.H) f) := by
  let j := h-1
  have hj : j+1=h := by unfold j; omega
  obtain ⟨u,hu⟩ := locate_long w checked f hf hc j (by omega) (by omega)
  let r := (tables (stage j)).get u
  change r.i < 326 ∧ (graph r.i).s = VS f j ∧ (graph r.i).floor ≤ partialPrice f j ∧
    Interface (oriented f false) (query r.k) ∧ r.v = view (pre f j) ∧
    r.p + excess f false r.k ≤ partialPrice f j at hu
  obtain ⟨small,eq,_,top,word,fee⟩ := hu
  have hx := vx_small f j
  obtain ⟨b,c⟩ := exact_stop prices small hx
  rw [eq] at b
  have bot := lower f hf (by omega)
  rw [show h-1=j from rfl,b] at bot
  have z : safeFinish (stage j) (safeEnds ((stage j+19)%5)) r = true :=
    get_ok (safe _ (by unfold stage; omega) (by unfold stage; omega)) u
  unfold safeFinish at z
  have test := List.all_eq_true.mp z _ (List.mem_range.mpr hx)
  dsimp only at test
  have res : (stage j+19)%5=(9+h+9)%5 := by unfold stage; omega
  rw [periodic (by omega),word,digit Sparse.verified small,eq,← grow,hj] at test
  have test' : safePair (safeEnds ((9+h+9)%5)) (9+h+9) (view (pre f h)) r.k
      ((costs r.i).stop (VX f j)).1 (r.p+((costs r.i).stop (VX f j)).2) = true := by
    simp only [safePair,limit,res] at test ⊢
    exact test
  refine pair w all f hf _ _ top bot _ _ test' ?_ hc
  rw [finish_price f (by omega),c]
  change _ ≤ partialPrice f j + 17*(VX f j:Int) + leftCorner f true
  unfold excess at fee ⊢
  omega
#print axioms cover
end
end RectangleAudit.Cone


