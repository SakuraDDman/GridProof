import StageData14
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def start14 (w : Nat) := startRow 14 11540 bottom14 stage14_0 (seedState w)

def leftC : Catalog → Catalog
 | .nil => .nil
 | .node _ _ a _ => a
def rightC : Catalog → Catalog
 | .nil => .nil
 | .node _ _ _ b => b
def singletonC : Catalog → Catalog
 | .nil => .nil
 | .node k v _ _ => .node k v .nil .nil
theorem glueC (c : Catalog) (a : (leftC c).all start14 = true)
    (b : (rightC c).all start14 = true) (e : (singletonC c).all start14 = true) :
    c.all start14 = true := by
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.all,Bool.and_true] at e
    simp only [Catalog.all,e,a,b,Bool.and_true]
theorem begin14LLLL : (leftC (leftC (leftC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LLLR : (rightC (leftC (leftC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LLL : (leftC (leftC (leftC catalog14))).all start14 = true := glueC (leftC (leftC (leftC catalog14))) begin14LLLL begin14LLLR (by decide +kernel)
theorem begin14LLRL : (leftC (rightC (leftC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LLRR : (rightC (rightC (leftC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LLR : (rightC (leftC (leftC catalog14))).all start14 = true := glueC (rightC (leftC (leftC catalog14))) begin14LLRL begin14LLRR (by decide +kernel)
theorem begin14LL : (leftC (leftC catalog14)).all start14 = true := glueC (leftC (leftC catalog14)) begin14LLL begin14LLR (by decide +kernel)
theorem begin14LRLL : (leftC (leftC (rightC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LRLR : (rightC (leftC (rightC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LRL : (leftC (rightC (leftC catalog14))).all start14 = true := glueC (leftC (rightC (leftC catalog14))) begin14LRLL begin14LRLR (by decide +kernel)
theorem begin14LRRL : (leftC (rightC (rightC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LRRR : (rightC (rightC (rightC (leftC catalog14)))).all start14 = true := by decide +kernel
theorem begin14LRR : (rightC (rightC (leftC catalog14))).all start14 = true := glueC (rightC (rightC (leftC catalog14))) begin14LRRL begin14LRRR (by decide +kernel)
theorem begin14LR : (rightC (leftC catalog14)).all start14 = true := glueC (rightC (leftC catalog14)) begin14LRL begin14LRR (by decide +kernel)
theorem begin14L : (leftC catalog14).all start14 = true := glueC (leftC catalog14) begin14LL begin14LR (by decide +kernel)
theorem begin14RLLL : (leftC (leftC (leftC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RLLR : (rightC (leftC (leftC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RLL : (leftC (leftC (rightC catalog14))).all start14 = true := glueC (leftC (leftC (rightC catalog14))) begin14RLLL begin14RLLR (by decide +kernel)
theorem begin14RLRL : (leftC (rightC (leftC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RLRR : (rightC (rightC (leftC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RLR : (rightC (leftC (rightC catalog14))).all start14 = true := glueC (rightC (leftC (rightC catalog14))) begin14RLRL begin14RLRR (by decide +kernel)
theorem begin14RL : (leftC (rightC catalog14)).all start14 = true := glueC (leftC (rightC catalog14)) begin14RLL begin14RLR (by decide +kernel)
theorem begin14RRLL : (leftC (leftC (rightC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RRLR : (rightC (leftC (rightC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RRL : (leftC (rightC (rightC catalog14))).all start14 = true := glueC (leftC (rightC (rightC catalog14))) begin14RRLL begin14RRLR (by decide +kernel)
theorem begin14RRRL : (leftC (rightC (rightC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RRRR : (rightC (rightC (rightC (rightC catalog14)))).all start14 = true := by decide +kernel
theorem begin14RRR : (rightC (rightC (rightC catalog14))).all start14 = true := glueC (rightC (rightC (rightC catalog14))) begin14RRRL begin14RRRR (by decide +kernel)
theorem begin14RR : (rightC (rightC catalog14)).all start14 = true := glueC (rightC (rightC catalog14)) begin14RRL begin14RRR (by decide +kernel)
theorem begin14R : (rightC catalog14).all start14 = true := glueC (rightC catalog14) begin14RL begin14RR (by decide +kernel)
theorem begin14 : catalog14.all start14 = true := glueC catalog14 begin14L begin14R (by decide +kernel)
#print axioms begin14
end
end RectangleAudit.Double

