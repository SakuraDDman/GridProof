import Frames40
namespace RectangleAudit.Sparse
noncomputable section
set_option maxRecDepth 50000
set_option maxHeartbeats 700000000
def frames : Nat → Rows
  | 0 => f0
  | 1 => f1
  | 2 => f2
  | 3 => f3
  | 4 => f4
  | 5 => f5
  | 6 => f6
  | 7 => f7
  | 8 => f8
  | 9 => f9
  | 10 => f10
  | 11 => f11
  | 12 => f12
  | 13 => f13
  | 14 => f14
  | 15 => f15
  | 16 => f16
  | 17 => f17
  | 18 => f18
  | 19 => f19
  | 20 => f20
  | 21 => f21
  | 22 => f22
  | 23 => f23
  | 24 => f24
  | 25 => f25
  | 26 => f26
  | 27 => f27
  | 28 => f28
  | 29 => f29
  | 30 => f30
  | 31 => f31
  | 32 => f32
  | 33 => f33
  | 34 => f34
  | 35 => f35
  | 36 => f36
  | 37 => f37
  | 38 => f38
  | 39 => f39
  | 40 => f40
  | 41 => f41
  | 42 => f42
  | 43 => f43
  | 44 => f44
  | _ => f0
theorem book : Book graph costs roots frames := by
  refine ⟨begin0,?_,?_⟩
  · intro j hi
    have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 ∨ j=26 ∨ j=27 ∨ j=28 ∨ j=29 ∨ j=30 ∨ j=31 ∨ j=32 ∨ j=33 ∨ j=34 ∨ j=35 ∨ j=36 ∨ j=37 ∨ j=38 ∨ j=39 ∨ j=40 ∨ j=41 ∨ j=42 ∨ j=43 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact move0
    · exact move1
    · exact move2
    · exact move3
    · exact move4
    · exact move5
    · exact move6
    · exact move7
    · exact move8
    · exact move9
    · exact move10
    · exact move11
    · exact move12
    · exact move13
    · exact move14
    · exact move15
    · exact move16
    · exact move17
    · exact move18
    · exact move19
    · exact move20
    · exact move21
    · exact move22
    · exact move23
    · exact move24
    · exact move25
    · exact move26
    · exact move27
    · exact move28
    · exact move29
    · exact move30
    · exact move31
    · exact move32
    · exact move33
    · exact move34
    · exact move35
    · exact move36
    · exact move37
    · exact move38
    · exact move39
    · exact move40
    · exact move41
    · exact move42
    · exact move43
  · intro j lo hi
    have h : j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 ∨ j=26 ∨ j=27 ∨ j=28 ∨ j=29 ∨ j=30 ∨ j=31 ∨ j=32 ∨ j=33 ∨ j=34 ∨ j=35 ∨ j=36 ∨ j=37 ∨ j=38 ∨ j=39 ∨ j=40 ∨ j=41 ∨ j=42 ∨ j=43 ∨ j=44 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact end2
    · exact end3
    · exact end4
    · exact end5
    · exact end6
    · exact end7
    · exact end8
    · exact end9
    · exact end10
    · exact end11
    · exact end12
    · exact end13
    · exact end14
    · exact end15
    · exact end16
    · exact end17
    · exact end18
    · exact end19
    · exact end20
    · exact end21
    · exact end22
    · exact end23
    · exact end24
    · exact end25
    · exact end26
    · exact end27
    · exact end28
    · exact end29
    · exact end30
    · exact end31
    · exact end32
    · exact end33
    · exact end34
    · exact end35
    · exact end36
    · exact end37
    · exact end38
    · exact end39
    · exact end40
    · exact end41
    · exact end42
    · exact end43
    · exact end44
#print axioms book
end
end RectangleAudit.Sparse
