import ConeData
namespace RectangleAudit.Cone
noncomputable section
set_option maxHeartbeats 900000000
set_option maxRecDepth 50000
theorem next0 : t0.all (step 40 t1) = true := by decide +kernel
#print axioms next0
theorem close0 : t0.all (finish 40 o4) = true := by decide +kernel
#print axioms close0
theorem next1 : t1.all (step 41 t2) = true := by decide +kernel
#print axioms next1
theorem close1 : t1.all (finish 41 o0) = true := by decide +kernel
#print axioms close1
theorem next2 : t2.all (step 42 t3) = true := by decide +kernel
#print axioms next2
theorem close2 : t2.all (finish 42 o1) = true := by decide +kernel
#print axioms close2
theorem next3 : t3.all (step 43 t4) = true := by decide +kernel
#print axioms next3
theorem close3 : t3.all (finish 43 o2) = true := by decide +kernel
#print axioms close3
theorem next4 : t4.all (step 44 t0) = true := by decide +kernel
#print axioms next4
theorem close4 : t4.all (finish 44 o3) = true := by decide +kernel
#print axioms close4
theorem from40 : Sparse.f40.all (enter t0) = true := by decide +kernel
#print axioms from40
theorem checked : Checks tables ends := by
  refine ⟨from40,?_,?_⟩
  · intro j l u
    rcases (show j=40 ∨ j=41 ∨ j=42 ∨ j=43 ∨ j=44 by omega) with rfl|rfl|rfl|rfl|rfl
    · exact next0
    · exact next1
    · exact next2
    · exact next3
    · exact next4
  · intro j l u
    rcases (show j=40 ∨ j=41 ∨ j=42 ∨ j=43 ∨ j=44 by omega) with rfl|rfl|rfl|rfl|rfl
    · exact close0
    · exact close1
    · exact close2
    · exact close3
    · exact close4
#print axioms checked
end
end RectangleAudit.Cone
