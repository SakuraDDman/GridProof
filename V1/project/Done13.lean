import Rows13
import Run13_34
import Run13_33
import Run13_32
import Run13_31
import Run13_30
import Run13_23
import Run13_22
import Run13_21
import Run13_20
import Run13_19
import Run13_18
import Run13_17
import Run13_16
import Run13_15
import Run13_14
import Run13_13
import Run13_12
import Run13_11
import Run13_10
import Run13_9
import Run13_8
import Run13_7
import Run13_6
import Run13_5
import Run13_4
import Run13_3
import Run13_2
import Run13_1
import Run13_0
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
open Filter Topology
def phases : Nat → Catalog
  | 0 => stage13_0
  | 1 => stage13_1
  | 2 => stage13_2
  | 3 => stage13_3
  | 4 => stage13_4
  | 5 => stage13_5
  | 6 => stage13_6
  | 7 => stage13_7
  | 8 => stage13_8
  | 9 => stage13_9
  | 10 => stage13_10
  | 11 => stage13_11
  | 12 => stage13_12
  | 13 => stage13_13
  | 14 => stage13_14
  | 15 => stage13_15
  | 16 => stage13_16
  | 17 => stage13_17
  | 18 => stage13_18
  | 19 => stage13_19
  | 20 => stage13_20
  | 21 => stage13_21
  | 22 => stage13_22
  | 23 => stage13_23
  | 24 => stage13_34
  | 25 => stage13_30
  | 26 => stage13_31
  | 27 => stage13_32
  | 28 => stage13_33
  | 29 => stage13_34
  | 30 => stage13_30
  | 31 => stage13_31
  | 32 => stage13_32
  | 33 => stage13_33
  | 34 => stage13_34
  | _ => .nil
theorem transitions (r : Nat) (h : r<35) : passLayer 13 11340 (phases r) (phases (nextPhase r)) = true := by
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 ∨ r=15 ∨ r=16 ∨ r=17 ∨ r=18 ∨ r=19 ∨ r=20 ∨ r=21 ∨ r=22 ∨ r=23 ∨ r=24 ∨ r=25 ∨ r=26 ∨ r=27 ∨ r=28 ∨ r=29 ∨ r=30 ∨ r=31 ∨ r=32 ∨ r=33 ∨ r=34 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Run13_0
  · exact Run13_1
  · exact Run13_2
  · exact Run13_3
  · exact Run13_4
  · exact Run13_5
  · exact Run13_6
  · exact Run13_7
  · exact Run13_8
  · exact Run13_9
  · exact Run13_10
  · exact Run13_11
  · exact Run13_12
  · exact Run13_13
  · exact Run13_14
  · exact Run13_15
  · exact Run13_16
  · exact Run13_17
  · exact Run13_18
  · exact Run13_19
  · exact Run13_20
  · exact Run13_21
  · exact Run13_22
  · exact Run13_23
  · exact Run13_34
  · exact Run13_30
  · exact Run13_31
  · exact Run13_32
  · exact Run13_33
  · exact Run13_34
  · exact Run13_30
  · exact Run13_31
  · exact Run13_32
  · exact Run13_33
  · exact Run13_34
def table13 : PrefixTable 13 where
  limit := 11340
  lookup r := atPrice 11340 (phases r)
  bounded r p h := passBound (transitions r h) p
  init p h := init13_of Rows13 p h (passBound (transitions 0 (by decide)) p)
  cover r p q h u v := passCover le_rfl le_rfl (transitions r h)
    (passBound (transitions (nextPhase r) (by unfold nextPhase; split <;> omega)) q) u v
theorem end13 : Finish table13 := by
  refine finish_ok table13 ?_ seam13
  intro r p h
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 by omega) with rfl|rfl|rfl|rfl|rfl <;> rfl
theorem root13 (j : Nat) : Tendsto (fun n : Nat => (A 13 j n:ℝ) ^ (1/(n:ℝ))) atTop
    (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := root_table le_rfl le_rfl table13 end13 j
#print axioms root13

end
end RectangleAudit.Thirteen
