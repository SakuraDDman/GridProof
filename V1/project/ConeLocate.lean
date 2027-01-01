import ShortLocate
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Diag Pruning Sparse
noncomputable section
variable {h : Nat} {ts : Nat → Tree} {out : Nat → Ends}
def pre (f : Front h) (j : Nat) := (List.range j).map (Ledger.pack (Ledger.cells f) 8 9)
theorem grow (f : Front h) (j : Nat) :
    view (pre f (j+1)) = advance j (view (pre f j)) (3*((VS f j).last 8).val + VX f j) := by
  simp only [pre,List.range_succ,List.map_append,List.map_singleton,update,List.length_map,
    List.length_range,packed]
theorem periodic {j : Nat} (hj : 40 ≤ j) (v : View) (d : Nat) :
    advance (stage j) v d = advance j v d := by
  unfold stage advance
  simp only [if_neg (show ¬40+j%5<5 by omega),if_neg (show ¬j<5 by omega),
    decide_eq_true (show 14≤40+j%5 by omega),decide_eq_true (show 14≤j by omega),
    decide_eq_false (show ¬40+j%5<5 by omega),decide_eq_false (show ¬j<5 by omega),
    show (40+j%5)%5=j%5 by omega]
def Found (ts : Nat → Tree) (f : Front h) (j : Nat) :=
  ∃ u, let r := (ts (stage j)).get u
       r.i < 326 ∧ (graph r.i).s = VS f j ∧ (graph r.i).floor ≤ partialPrice f j ∧
         Interface (oriented f false) (query r.k) ∧ r.v = view (pre f j) ∧
         r.p + excess f false r.k ≤ partialPrice f j

theorem find_hit {j : Nat} {f : Front h} (r : Item) (a : hit (ts (stage j)) r = true)
    (hi : r.i < 326) (hs : (graph r.i).s = VS f j) (hp : (graph r.i).floor ≤ partialPrice f j)
    (hq : Interface (oriented f false) (query r.k)) (ha : r.v = view (pre f j))
    (hc : r.p + excess f false r.k ≤ partialPrice f j) : Found ts f j := by
  simp only [hit,decide_eq_true_eq] at a
  refine ⟨r.key,?_⟩
  dsimp only
  rw [a.1,a.2.1,a.2.2.1]
  exact ⟨hi,hs,hp,hq,ha,by have := a.2.2.2; omega⟩


theorem locate_long (w : Witness) (chk : Checks ts out)
    (f : Front h) (hf : viable f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ limit (9+h+9))
    (j : Nat) (hj : j < h) (lb : 40 ≤ j) : Found ts f j := by
  have ok := Sparse.verified
  have pr := Sparse.prices
  obtain ⟨_,low⟩ := vertical w f hf (by omega) hc
  induction j, lb using Nat.le_induction with
  | base =>
    obtain ⟨u,hu⟩ := short_locate w ok pr checkedRoots book f hf hc 40 hj (by decide)
    let r := f40.get u
    change r.i < 326 ∧ (graph r.i).s = VS f 40 ∧ (graph r.i).floor ≤ partialPrice f 40 ∧
      Interface (oriented f false) (query r.k) ∧ r.a = code f 40 ∧
      r.p + excess f false r.k ≤ partialPrice f 40 at hu
    obtain ⟨hi,hs,hp,hq,ha,hr⟩ := hu
    have z : enter (ts (stage 40)) r = true := Sparse.get_ok chk.base u
    unfold enter at z
    refine find_hit _ z hi hs hp hq ?_ hr
    dsimp only
    rw [ha]
    exact congrArg view (List.map_congr_left fun i hi => code_digit f 40 i (List.mem_range.mp hi))
  | succ j lb ih =>
    obtain ⟨u,hu⟩ := ih (by omega)
    let r := (ts (stage j)).get u
    change r.i < 326 ∧ (graph r.i).s = VS f j ∧ (graph r.i).floor ≤ partialPrice f j ∧
      Interface (oriented f false) (query r.k) ∧ r.v = view (pre f j) ∧
      r.p + excess f false r.k ≤ partialPrice f j at hu
    obtain ⟨hi,hs,hp,hq,ha,hr⟩ := hu
    have a : Band.adjacent (graph r.i).s (VS f (j+1)) ∧
        Band.z (graph r.i).s (VS f (j+1)) ≤ VX f j := by
      rw [hs]
      unfold VS VX
      rw [show 9+(j+1)=9+j+1 by omega]
      exact vAdj f hf (9+j) (by omega)
    have b := low (j+1) hj
    rw [partial_next] at b
    have lim : limit (9+h+9) ≤ -43 := by unfold limit; split <;> omega
    obtain ⟨e,mem,ex,small,eq,fl,cost⟩ :=
      Sparse.advance ok hi (vx_small f j) a.1 a.2 (by omega)
    have p : step (stage j) (ts (stage (j+1))) r = true := by
      rw [show stage (j+1)=stage (stage j+1) by unfold stage; omega]
      exact get_ok (chk.push _ (by unfold stage; omega) (by unfold stage; omega)) u
    unfold step at p
    have pass := List.all_eq_true.mp p e mem
    have z := nonneg w f hf false _ hq
    have le : ¬ r.p + e.cost + (costs e.dst).w > -43 := by
      rw [exact_w pr small,eq,cost]
      omega
    try dsimp only at pass
    rw [if_neg le] at pass
    refine find_hit _ pass small eq ?_ hq ?_ ?_
    · change (graph e.dst).floor ≤ partialPrice f (j+1)
      rw [partial_next]; omega
    · try dsimp only
      rw [periodic lb,ha,ex,digit ok hi,hs,grow]
    · try dsimp only
      rw [partial_next,cost]
      omega
#print axioms locate_long
end
end RectangleAudit.Cone


