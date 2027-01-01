import TraceSound
import DiagReal
namespace RectangleAudit.Diag
open Pack
set_option maxHeartbeats 12000000
set_option maxRecDepth 35000
def route : Schedule := fun n => ([(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(1,0),(1,1),(2,0),(1,2),(2,1),(2,0),(1,3),(2,2),(2,1),(2,0),(1,4),(2,3),(2,2),(2,1),(2,0),(1,5),(2,4),(2,3),(2,2),(2,1),(2,0),(1,6),(2,5),(2,4),(2,3),(2,2),(2,1),(2,0),(1,7),(2,6),(2,5),(2,4),(2,3),(2,2),(2,1),(2,0),(1,8),(2,7),(2,6),(2,5),(2,4),(2,3),(2,2),(2,1),(2,0),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(3,7),(4,8),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(4,7),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(4,6),(3,0),(3,1),(3,2),(3,3),(3,4),(4,5),(3,0),(3,1),(3,2),(3,3),(4,4),(3,0),(3,1),(3,2),(4,3),(3,0),(3,1),(4,2),(3,0),(4,1),(4,0),(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8)] : List (Nat × Nat)).getD n (0,0)
theorem ordered : Order route := by
  constructor
  · intro i hi j hj
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · have cases : j=0 := by omega
      rcases cases with rfl <;> rfl
    · have cases : j=0 ∨ j=1 := by omega
      rcases cases with rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases cases with rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
      rcases cases with rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  · intro i hi j hj
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · have cases : j=0 := by omega
      rcases cases with rfl <;> rfl
    · have cases : j=0 ∨ j=1 := by omega
      rcases cases with rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases cases with rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
      rcases cases with rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  · intro i hi
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
def query (k i : Nat) := k / 6^i % 6
def slack : Nat → Int
  | 425143 => 9
  | 5350576 => 26
  | 425145 => 9
  | 5350555 => 26
  | 471892 => 9
  | 443685 => 26
  | 470596 => 9
  | 471856 => 9
  | 470560 => 9
  | 331816 => 9
  | 895327 => 0
  | 353953 => 26
  | 1131553 => 26
  | 1131556 => 26
  | 6027487 => 9
  | 350248 => 9
  | 6019711 => 9
  | 1128607 => 26
  | 5370769 => 9
  | 5392801 => 9
  | 5346145 => 9
  | 5370085 => 9
  | 468004 => 9
  | 1125073 => 0
  | 1125075 => 0
  | 6789321 => 9
  | 6789336 => 9
  | 2661033 => 9
  | 988977 => 2
  | 2661360 => 9
  | 307297 => 9
  | 353917 => 9
  | 307261 => 9
  | 163749 => 9
  | 2661576 => 9
  | 468544 => 9
  | 5350975 => 9
  | 333112 => 9
  | 5071039 => 9
  | 353956 => 9
  | 351364 => 9
  | 188608 => 9
  | 350608 => 9
  | 981760 => 9
  | 353848 => 9
  | 2661016 => 9
  | 6788811 => 9
  | 5136195 => 9
  | 2661051 => 9
  | 443469 => 9
  | _ => -1
def options : Nat → List (Nat × Int)
  | 425143 => [(321415,0),(321421,0)]
  | 5350576 => [(326741,0)]
  | 425145 => [(321415,0),(321421,0)]
  | 5350555 => [(326741,0)]
  | 471892 => [(142473,0)]
  | 443685 => [(316845,0),(87383,0)]
  | 470596 => [(142473,0)]
  | 471856 => [(142473,0)]
  | 470560 => [(142473,0)]
  | 331816 => [(142473,0)]
  | 895327 => [(302811,0),(300806,0)]
  | 353953 => [(154083,0),(288681,0)]
  | 1131553 => [(153935,0),(153958,17),(158468,17),(158491,17),(288533,17)]
  | 1131556 => [(288533,17),(153935,0),(153958,17),(158468,17),(158491,17)]
  | 6027487 => [(307862,0),(317465,0)]
  | 350248 => [(154083,0),(288681,0)]
  | 6019711 => [(307862,0),(317465,0)]
  | 1128607 => [(306025,17),(289316,17),(365484,17),(303425,17),(307327,0),(288533,17),(147932,17),(147955,17),(289551,17),(303271,0),(288432,17),(288702,17),(292965,17),(293235,17),(307862,17),(317465,17),(303309,17),(290160,17),(288483,17),(288753,17)]
  | 5370769 => [(154083,0),(288681,0),(369188,0),(131620,0)]
  | 5392801 => [(154083,0),(288681,0)]
  | 5346145 => [(154083,0),(288681,0)]
  | 5370085 => [(369188,0),(131620,0)]
  | 468004 => [(142473,0)]
  | 1125073 => [(121075,0)]
  | 1125075 => [(121075,0)]
  | 6789321 => [(325240,0)]
  | 6789336 => [(325240,0)]
  | 2661033 => [(358224,0),(180290,0)]
  | 988977 => [(303378,0),(90057,0)]
  | 2661360 => [(358224,0),(180290,0)]
  | 307297 => [(154083,0),(288681,0)]
  | 353917 => [(154083,0),(288681,0)]
  | 307261 => [(154083,0),(288681,0)]
  | 163749 => [(316845,0),(87383,0)]
  | 2661576 => [(358224,0),(180290,0)]
  | 468544 => [(142473,0)]
  | 5350975 => [(326741,0)]
  | 333112 => [(142473,0),(89190,0)]
  | 5071039 => [(326741,0)]
  | 353956 => [(154083,0),(288681,0)]
  | 351364 => [(142473,0)]
  | 188608 => [(142473,0)]
  | 350608 => [(142473,0)]
  | 981760 => [(142906,0)]
  | 353848 => [(142473,0)]
  | 2661016 => [(358224,0),(180290,0)]
  | 6788811 => [(325240,0)]
  | 5136195 => [(364674,0),(153908,0)]
  | 2661051 => [(358224,0),(180290,0)]
  | 443469 => [(316845,0),(87383,0)]
  | _ => []
def queries : List Nat := [425143,5350576,425145,5350555,471892,443685,470596,471856,470560,331816,895327,353953,1131553,1131556,6027487,350248,6019711,1128607,5370769,5392801,5346145,5370085,468004,1125073,1125075,6789321,6789336,2661033,988977,2661360,307297,353917,307261,163749,2661576,468544,5350975,333112,5071039,353956,351364,188608,350608,981760,353848,2661016,6788811,5136195,2661051,443469]
def endpoint (r : Digits) := ((Label.fetch (Transfer.tagOf r)).map Label.Entry.id).getD 0
def covered (k : Nat) (id : Nat) (extra : Int) : Prop :=
  ∃ u ∈ options k, u.1 = id ∧ u.2 ≤ extra
def terminal (k : Nat) (base : Int) : EndTest := fun r p =>
  (options k).any fun u => u.1 == endpoint r && decide (u.2 ≤ p-base)
noncomputable def rate (k : Nat) : Int := price Angle.d9 (query k)
noncomputable def validQuery (M : Run) (k : Nat) :=
  scan M route (rate k + slack k) (terminal k (rate k)) 99 (query k) 0
#print axioms ordered
end RectangleAudit.Diag
