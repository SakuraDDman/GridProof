import Closure
namespace RectangleAudit.CutData
open StripGeneral.Rectangle
def word (n : Nat) : Col 9 := fun i => ⟨n / 3^i.val % 3, Nat.mod_lt _ (by decide)⟩
def s45926 : State 9 := stateOf (word 488) (word 8784)
def s195929 : State 9 := stateOf (word 8784) (word 813)
def s315519 : State 9 := stateOf (word 8784) (word 814)
def s71371 : State 9 := stateOf (word 814) (word 7320)
def s180290 : State 9 := stateOf (word 7320) (word 6834)
def s358224 : State 9 := stateOf (word 7320) (word 6832)
def s75330 : State 9 := stateOf (word 814) (word 813)
def s223989 : State 9 := stateOf (word 813) (word 8784)
def s80431 : State 9 := stateOf (word 973) (word 13188)
def s354644 : State 9 := stateOf (word 13188) (word 973)
def s87383 : State 9 := stateOf (word 2278) (word 813)
def s181243 : State 9 := stateOf (word 813) (word 7320)
def s89155 : State 9 := stateOf (word 6832) (word 7320)
def s183876 : State 9 := stateOf (word 7320) (word 813)
def s322047 : State 9 := stateOf (word 7317) (word 814)
def s89873 : State 9 := stateOf (word 325) (word 7320)
def s180525 : State 9 := stateOf (word 7320) (word 7320)
def s90057 : State 9 := stateOf (word 2431) (word 6834)
def s180446 : State 9 := stateOf (word 6834) (word 7320)
def s121075 : State 9 := stateOf (word 1465) (word 6669)
def s368432 : State 9 := stateOf (word 6669) (word 2440)
def s128761 : State 9 := stateOf (word 814) (word 8784)
def s316154 : State 9 := stateOf (word 8784) (word 490)
def s398860 : State 9 := stateOf (word 8784) (word 488)
def s128996 : State 9 := stateOf (word 490) (word 8784)
def s129068 : State 9 := stateOf (word 976) (word 8784)
def s381922 : State 9 := stateOf (word 8784) (word 325)
def s131620 : State 9 := stateOf (word 814) (word 2277)
def s365491 : State 9 := stateOf (word 2277) (word 2440)
def s131795 : State 9 := stateOf (word 976) (word 2277)
def s364674 : State 9 := stateOf (word 2277) (word 2278)
def s141356 : State 9 := stateOf (word 2929) (word 6669)
def s322626 : State 9 := stateOf (word 6669) (word 976)
def s142463 : State 9 := stateOf (word 976) (word 13176)
def s321419 : State 9 := stateOf (word 13176) (word 976)
def s147805 : State 9 := stateOf (word 976) (word 6669)
def s325240 : State 9 := stateOf (word 6669) (word 2929)
def s153908 : State 9 := stateOf (word 2278) (word 2277)
def s317465 : State 9 := stateOf (word 2277) (word 976)
def s154083 : State 9 := stateOf (word 2440) (word 2277)
def s316845 : State 9 := stateOf (word 2277) (word 814)
def s155504 : State 9 := stateOf (word 325) (word 8784)
def s316471 : State 9 := stateOf (word 8784) (word 976)
def s164510 : State 9 := stateOf (word 2440) (word 6669)
def s334863 : State 9 := stateOf (word 6669) (word 1465)
def s368755 : State 9 := stateOf (word 6831) (word 2440)
def s360768 : State 9 := stateOf (word 7320) (word 325)
def s369188 : State 9 := stateOf (word 810) (word 2278)
def s323373 : State 9 := stateOf (word 810) (word 814)
def s280525 : State 9 := stateOf (word 2929) (word 325)
def s288681 : State 9 := stateOf (word 2440) (word 2278)
def s289323 : State 9 := stateOf (word 2278) (word 2440)
def s303378 : State 9 := stateOf (word 2440) (word 6832)
def s289646 : State 9 := stateOf (word 2440) (word 2440)
def s292587 : State 9 := stateOf (word 6832) (word 2440)
def s293195 : State 9 := stateOf (word 973) (word 2278)
def s295005 : State 9 := stateOf (word 325) (word 4393)
def s300806 : State 9 := stateOf (word 4393) (word 325)
def s307862 : State 9 := stateOf (word 2278) (word 973)
def s326741 : State 9 := stateOf (word 324) (word 2929)
def selected : List (State 9 × State 9) := [
  (s45926,s195929),
  (s45926,s315519),
  (s71371,s180290),
  (s71371,s358224),
  (s75330,s223989),
  (s80431,s354644),
  (s87383,s181243),
  (s89155,s183876),
  (s89155,s322047),
  (s89873,s180525),
  (s90057,s180446),
  (s121075,s368432),
  (s128761,s316154),
  (s128761,s398860),
  (s128996,s315519),
  (s129068,s381922),
  (s131620,s365491),
  (s131795,s364674),
  (s141356,s322626),
  (s142463,s321419),
  (s147805,s325240),
  (s153908,s317465),
  (s154083,s316845),
  (s155504,s316471),
  (s164510,s334863),
  (s180290,s368755),
  (s180446,s322047),
  (s180525,s360768),
  (s181243,s358224),
  (s183876,s369188),
  (s195929,s323373),
  (s223989,s398860),
  (s280525,s155504),
  (s288681,s87383),
  (s289323,s90057),
  (s289323,s303378),
  (s289646,s164510),
  (s292587,s154083),
  (s292587,s288681),
  (s293195,s153908),
  (s295005,s300806),
  (s300806,s89873),
  (s303378,s89155),
  (s307862,s80431),
  (s315519,s75330),
  (s316154,s128996),
  (s316471,s147805),
  (s316845,s71371),
  (s317465,s142463),
  (s321419,s131795),
  (s321419,s293195),
  (s322047,s131620),
  (s322626,s129068),
  (s323373,s128761),
  (s325240,s280525),
  (s326741,s141356),
  (s334863,s121075),
  (s354644,s293195),
  (s358224,s292587),
  (s360768,s295005),
  (s364674,s307862),
  (s364674,s317465),
  (s365491,s303378),
  (s368432,s289646),
  (s368755,s288681),
  (s369188,s289323),
  (s381922,s326741),
  (s398860,s45926)]
def tag (s : State 9) : Nat :=
  (List.ofFn fun i => (s.last i).val * 3 + s.need i).foldl (fun k d => 9*k+d) 0
def fixed (t : Nat) : Option Int :=
  (if t < 130796479 then (if t < 48184800 then (if t < 19370344 then (if t < 16298340 then (if t < 14586079 then (if t < 6561111 then none else if t = 6561111 then some (-9) else none) else if t = 14586079 then some (-9) else (if t < 14959334 then none else if t = 14959334 then some (25) else none)) else if t = 16298340 then some (-77) else (if t < 19315911 then (if t < 19210934 then none else if t = 19210934 then some (8) else none) else if t = 19315911 then some (8) else (if t < 19368400 then none else if t = 19368400 then some (0) else none))) else if t = 19370344 then some (8) else (if t < 44825511 then (if t < 44819679 then (if t < 43775734 then none else if t = 43775734 then some (34) else none) else if t = 44819679 then some (8) else (if t < 44824863 then none else if t = 44824863 then some (-9) else none)) else if t = 44825511 then some (-9) else (if t < 45198766 then (if t < 45192934 then none else if t = 45192934 then some (42) else none) else if t = 45198766 then some (59) else (if t < 48027334 then none else if t = 48027334 then some (25) else none)))) else if t = 48184800 then some (8) else (if t < 57580311 then (if t < 49602000 then (if t < 49444534 then (if t < 48558055 then none else if t = 48558055 then some (76) else none) else if t = 49444534 then some (25) else (if t < 49450366 then none else if t = 49450366 then some (42) else none)) else if t = 49602000 then some (8) else (if t < 57575703 then (if t < 52809655 then none else if t = 52809655 then some (68) else none) else if t = 57575703 then some (-9) else (if t < 57579663 then none else if t = 57579663 then some (8) else none))) else if t = 57580311 then some (0) else (if t < 87866400 then (if t < 57953566 then (if t < 57632800 then none else if t = 57632800 then some (-9) else none) else if t = 57953566 then some (76) else (if t < 62205166 then none else if t = 62205166 then some (59) else none)) else if t = 87866400 then some (8) else (if t < 130760839 then (if t < 129752534 then none else if t = 129752534 then some (25) else none) else if t = 130760839 then some (-43) else none)))) else if t = 130796479 then some (8) else (if t < 144082000 then (if t < 143515639 then (if t < 132336153 then (if t < 131274711 then (if t < 130802311 then none else if t = 130802311 then some (-17) else none) else if t = 131274711 then some (-26) else (if t < 131292208 then none else if t = 131292208 then some (-26) else none)) else if t = 132336153 then some (-51) else (if t < 134161600 then (if t < 134004134 then none else if t = 134004134 then some (17) else none) else if t = 134161600 then some (8) else (if t < 134575103 then none else if t = 134575103 then some (76) else none))) else if t = 143515639 then some (-26) else (if t < 143609600 then (if t < 143557111 then (if t < 143552503 then none else if t = 143552503 then some (-9) else none) else if t = 143557111 then some (-9) else (if t < 143568128 then none else if t = 143568128 then some (8) else none)) else if t = 143609600 then some (-9) else (if t < 144047008 then (if t < 144029511 then none else if t = 144029511 then some (-9) else none) else if t = 144047008 then some (-9) else none))) else if t = 144082000 then some (-9) else (if t < 173801728 then (if t < 157904074 then (if t < 145090953 then (if t < 144099497 then none else if t = 144099497 then some (25) else none) else if t = 145090953 then some (-43) else (if t < 145149274 then none else if t = 145149274 then some (-60) else none)) else if t = 157904074 then some (-51) else (if t < 172898400 then (if t < 172727325 then none else if t = 172727325 then some (-9) else none) else if t = 172898400 then some (-9) else (if t < 173271655 then none else if t = 173271655 then some (68) else none))) else if t = 173801728 then some (25) else (if t < 174333097 then (if t < 174315600 then (if t < 173843200 then none else if t = 173843200 then some (8) else none) else if t = 174315600 then some (0) else (if t < 174321432 then none else if t = 174321432 then some (-26) else none)) else if t = 174333097 then some (42) else (if t < 258875200 then (if t < 177523255 then none else if t = 177523255 then some (59) else none) else if t = 258875200 then some (-9) else none)))))
def potential (rest : State 9 → Int) (s : State 9) :=
  (fixed (tag s)).getD (rest s)
def fee (s : State 9) : Int :=
  5*(List.ofFn fun i => ((s.last i).val : Int)).sum - (s.last 8).val - 19
def needed (s t : State 9) := s.need 8 - (t.last 8).val
def back (s t : State 9) := stateOf t.last s.last
def validPair (p : State 9 × State 9) : Bool :=
  match fixed (tag p.1), fixed (tag (back p.1 p.2)) with
  | some a, some b => decide (a+b+17*(fee p.1 - needed p.1 p.2) ≤ 0)
  | _,_ => false

set_option maxRecDepth 10000
set_option maxHeartbeats 16000000 in
theorem verified : selected.all validPair = true := by decide +kernel

theorem meet (rest : State 9 → Int) (s t : State 9) (h : (s,t) ∈ selected) :
    potential rest s + potential rest (back s t) + 17*(fee s - needed s t) ≤ 0 := by
  have e := List.all_eq_true.mp verified (s,t) h
  unfold potential
  simp only [validPair] at e
  cases ha : fixed (tag s) <;> cases hb : fixed (tag (back s t)) <;>
    simp [ha,hb] at e ⊢
  exact e

#print axioms meet
end RectangleAudit.CutData
