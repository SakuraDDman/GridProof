import Assemble
import Init14
import Loop14
import Cycle14_0
import Cycle14_1
import Cycle14_2
import Cycle14_3
import Early14_17
import Early14_16
import Early14_15
import Early14_14
import Early14_13
import Early14_12
import Early14_11
import Early14_10
import Early14_9
import Early14_8
import Early14_7
import Early14_6
import Early14_5
import Early14_4
import Early14_3
import Early14_2
import Early14_1
import Early14_0
namespace RectangleAudit.Double
open Filter Topology
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 2000000
def phases14 : Nat → Catalog
  | 0 => stage14_0
  | 1 => stage14_1
  | 2 => stage14_2
  | 3 => stage14_3
  | 4 => stage14_4
  | 5 => stage14_5
  | 6 => stage14_6
  | 7 => stage14_7
  | 8 => stage14_8
  | 9 => stage14_9
  | 10 => stage14_10
  | 11 => stage14_11
  | 12 => stage14_12
  | 13 => stage14_13
  | 14 => stage14_14
  | 15 => stage14_15
  | 16 => stage14_16
  | 17 => stage14_17
  | 18 => last14_3
  | 19 => last14_4
  | 20 => last14_0
  | 21 => last14_1
  | 22 => last14_2
  | 23 => last14_3
  | 24 => last14_4
  | 25 => last14_0
  | 26 => last14_1
  | 27 => last14_2
  | 28 => last14_3
  | 29 => last14_4
  | 30 => last14_0
  | 31 => last14_1
  | 32 => last14_2
  | 33 => last14_3
  | 34 => last14_4
  | _ => .nil
theorem done14 : LayersDone 14 11540 phases14 := by
  refine ⟨init14,?_,?_⟩
  · intro r hr
    rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 ∨ r=15 ∨ r=16 ∨ r=17 ∨ r=18 ∨ r=19 ∨ r=20 ∨ r=21 ∨ r=22 ∨ r=23 ∨ r=24 ∨ r=25 ∨ r=26 ∨ r=27 ∨ r=28 ∨ r=29 ∨ r=30 ∨ r=31 ∨ r=32 ∨ r=33 ∨ r=34 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact early14_0
    · exact early14_1
    · exact early14_2
    · exact early14_3
    · exact early14_4
    · exact early14_5
    · exact early14_6
    · exact early14_7
    · exact early14_8
    · exact early14_9
    · exact early14_10
    · exact early14_11
    · exact early14_12
    · exact early14_13
    · exact early14_14
    · exact early14_15
    · exact early14_16
    · exact early14_17
    · exact cycle14_3
    · exact loop14
    · exact cycle14_0
    · exact cycle14_1
    · exact cycle14_2
    · exact cycle14_3
    · exact loop14
    · exact cycle14_0
    · exact cycle14_1
    · exact cycle14_2
    · exact cycle14_3
    · exact loop14
    · exact cycle14_0
    · exact cycle14_1
    · exact cycle14_2
    · exact cycle14_3
    · exact loop14
  intro i p hi
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 by omega) with rfl|rfl|rfl|rfl|rfl <;> rfl

theorem root14 (j : Nat) : Tendsto (fun n : Nat => (A 14 j n:ℝ) ^ (1/(n:ℝ))) atTop
    (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  discharge le_rfl (by decide) done14 j
#print axioms root14
end
end RectangleAudit.Double
