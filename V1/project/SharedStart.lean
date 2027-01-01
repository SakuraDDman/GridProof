import BucketStart
import CertifiedCycles
namespace RectangleAudit.Double
noncomputable section
def lhsC : Catalog → Catalog
  | .nil => .nil
  | .node _ _ a _ => a
def rhsC : Catalog → Catalog
  | .nil => .nil
  | .node _ _ _ b => b
def rootC : Catalog → Catalog
  | .nil => .nil
  | .node k v _ _ => .node k v .nil .nil
theorem all3 {ok : Nat → Bool} (c : Catalog)
    (a : (lhsC c).all ok = true) (b : (rhsC c).all ok = true)
    (d : (rootC c).all ok = true) : c.all ok = true := by
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [lhsC] at a
    simp only [rhsC] at b
    simp only [rootC,Catalog.all,Bool.and_true] at d
    simp only [Catalog.all,d,a,b,Bool.and_true]
theorem pass3 {m L : Nat} {t : Catalog} (c : Catalog)
    (a : passLayer m L (lhsC c) t = true) (b : passLayer m L (rhsC c) t = true)
    (d : passLayer m L (rootC c) t = true) : passLayer m L c t = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [lhsC] at a
    simp only [rhsC] at b
    simp only [rootC,Catalog.check,Bool.and_true] at d
    simp only [Catalog.check,d,a,b,Bool.and_true]

theorem universal_init {m L : Nat} {d F : Catalog}
    (cap : L ≤ 12854)
    (index : catalog17.all (fun w => stored m d (seedState w)) = true)
    (rows : catalog17.all (fun w => startRow m L d F (seedState w)) = true)
    (p : Duo) (h : beginPair m p) (bound : atPrice L F p ≤ (L:Int)+1) :
    atPrice L F p ≤ balance m p := by
  by_cases cheap : balance m p ≤ (L:Int)
  · obtain ⟨a,b⟩ := all_initial h (by omega)
    exact row_sound h cheap (start_cases b (ok:=stored m d) index)
      (start_cases a (ok:=startRow m L d F) rows)
  omega
#print axioms universal_init
end
end RectangleAudit.Double
