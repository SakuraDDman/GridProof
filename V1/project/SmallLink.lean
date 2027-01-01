import SmallBoundary
open Pack RectangleAudit.Matrix RectangleAudit.Small StripGeneral.Rectangle
namespace RectangleAudit.Half
variable {m k : Nat}

def atCost (H : Rows) (k : Nat) (s : State m) : Int :=
  (small (H (up s k)) (lo s k) : Int) - 1800

def Match (D : Graph m) (k : Nat) (H : Rows) : Prop :=
  ∀ i, atCost H k (D.st i) = D.score i ∧
    atCost H k (opposite (D.st i)) = D.revScore i

def Charges (D : Graph m) (k : Nat) (H U : Rows) : Prop :=
  ∀ a, a<count k 0 2 → feeRow m a (points D k) H U

theorem allowed_eq {D : Graph m} {s : State m} (hm : k+6=m) (a : allowed D k s) :
    ∃ i, D.st i=s := by
  obtain ⟨i,_,e⟩ := List.mem_map.mp (of_decide_eq_true a)
  exact ⟨i,identify hm (congrArg Prod.fst e) (congrArg Prod.snd e)⟩

theorem realize (D : Graph m) (T : Transfer k) (hk : k=5 ∨ k=6) (hm : k+6=m)
    (seams : D.seams) (edges : D.edges) (stops : Stops k T.H)
    (a : Match D k T.H) (q : Charges D k T.H (T.U 0)) :
    ∃ P : Price m, Linked P D := by
  have stop (s : State m) (h : ∀ i, s.need i=0) : atCost T.H k s ≤ 0 := by
    have r := stop_ok stops (by omega : k≤m) s h
    unfold atCost
    omega
  have pass (s : State m) (b : Col m) (e : Edge s (appendCol s b)) :
      atCost T.H k s + (if allowed D k s then 0 else 1) ≤
      64 * RectangleAudit.Small.charge b + atCost T.H k (appendCol s b) := by
    have x := transfer T hk hm e
    have y := fee_ok (by omega : m≤12) (low s k) (q _ (high s k (by omega)))
    unfold atCost allowed RectangleAudit.Small.charge
    simp only [decide_eq_true_eq]
    by_cases w : (up s k,lo s k) ∈ points D k
    · rw [if_pos w] at y ⊢; omega
    · rw [if_neg w] at y ⊢; omega
  have seam (s : State m) (h : allowed D k s) :
      960 < atCost T.H k (opposite s) + 64 * RectangleAudit.Small.charge s.last + atCost T.H k s := by
    obtain ⟨i,rfl⟩ := allowed_eq hm h
    rw [(a i).1,(a i).2]
    exact seams i
  let P : Price m := ⟨atCost T.H k,allowed D k,fun s => by unfold atCost;omega,
    stop,pass,seam⟩
  exact ⟨P,fun s h => allowed_eq hm h,fun i => (a i).1,edges⟩
#print axioms realize
end RectangleAudit.Half


