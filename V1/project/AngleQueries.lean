import AngleRun
namespace RectangleAudit.Diag
open Pack
noncomputable section
set_option maxRecDepth 60000
set_option maxHeartbeats 600000000
theorem valid425143 : validQuery tables 425143 = true := by decide +kernel
#print axioms valid425143
theorem valid5350576 : validQuery tables 5350576 = true := by decide +kernel
#print axioms valid5350576
theorem valid425145 : validQuery tables 425145 = true := by decide +kernel
#print axioms valid425145
theorem valid5350555 : validQuery tables 5350555 = true := by decide +kernel
#print axioms valid5350555
theorem valid471892 : validQuery tables 471892 = true := by decide +kernel
#print axioms valid471892
theorem valid443685 : validQuery tables 443685 = true := by decide +kernel
#print axioms valid443685
theorem valid470596 : validQuery tables 470596 = true := by decide +kernel
#print axioms valid470596
theorem valid471856 : validQuery tables 471856 = true := by decide +kernel
#print axioms valid471856
theorem valid470560 : validQuery tables 470560 = true := by decide +kernel
#print axioms valid470560
theorem valid331816 : validQuery tables 331816 = true := by decide +kernel
#print axioms valid331816
theorem valid895327 : validQuery tables 895327 = true := by decide +kernel
#print axioms valid895327
theorem valid353953 : validQuery tables 353953 = true := by decide +kernel
#print axioms valid353953
theorem valid1131553 : validQuery tables 1131553 = true := by decide +kernel
#print axioms valid1131553
theorem valid1131556 : validQuery tables 1131556 = true := by decide +kernel
#print axioms valid1131556
theorem valid6027487 : validQuery tables 6027487 = true := by decide +kernel
#print axioms valid6027487
theorem valid350248 : validQuery tables 350248 = true := by decide +kernel
#print axioms valid350248
theorem valid6019711 : validQuery tables 6019711 = true := by decide +kernel
#print axioms valid6019711
theorem valid1128607 : validQuery tables 1128607 = true := by decide +kernel
#print axioms valid1128607
theorem valid5370769 : validQuery tables 5370769 = true := by decide +kernel
#print axioms valid5370769
theorem valid5392801 : validQuery tables 5392801 = true := by decide +kernel
#print axioms valid5392801
theorem valid5346145 : validQuery tables 5346145 = true := by decide +kernel
#print axioms valid5346145
theorem valid5370085 : validQuery tables 5370085 = true := by decide +kernel
#print axioms valid5370085
theorem valid468004 : validQuery tables 468004 = true := by decide +kernel
#print axioms valid468004
theorem valid1125073 : validQuery tables 1125073 = true := by decide +kernel
#print axioms valid1125073
theorem valid1125075 : validQuery tables 1125075 = true := by decide +kernel
#print axioms valid1125075
theorem valid6789321 : validQuery tables 6789321 = true := by decide +kernel
#print axioms valid6789321
theorem valid6789336 : validQuery tables 6789336 = true := by decide +kernel
#print axioms valid6789336
theorem valid2661033 : validQuery tables 2661033 = true := by decide +kernel
#print axioms valid2661033
theorem valid988977 : validQuery tables 988977 = true := by decide +kernel
#print axioms valid988977
theorem valid2661360 : validQuery tables 2661360 = true := by decide +kernel
#print axioms valid2661360
theorem valid307297 : validQuery tables 307297 = true := by decide +kernel
#print axioms valid307297
theorem valid353917 : validQuery tables 353917 = true := by decide +kernel
#print axioms valid353917
theorem valid307261 : validQuery tables 307261 = true := by decide +kernel
#print axioms valid307261
theorem valid163749 : validQuery tables 163749 = true := by decide +kernel
#print axioms valid163749
theorem valid2661576 : validQuery tables 2661576 = true := by decide +kernel
#print axioms valid2661576
theorem valid468544 : validQuery tables 468544 = true := by decide +kernel
#print axioms valid468544
theorem valid5350975 : validQuery tables 5350975 = true := by decide +kernel
#print axioms valid5350975
theorem valid333112 : validQuery tables 333112 = true := by decide +kernel
#print axioms valid333112
theorem valid5071039 : validQuery tables 5071039 = true := by decide +kernel
#print axioms valid5071039
theorem valid353956 : validQuery tables 353956 = true := by decide +kernel
#print axioms valid353956
theorem valid351364 : validQuery tables 351364 = true := by decide +kernel
#print axioms valid351364
theorem valid188608 : validQuery tables 188608 = true := by decide +kernel
#print axioms valid188608
theorem valid350608 : validQuery tables 350608 = true := by decide +kernel
#print axioms valid350608
theorem valid981760 : validQuery tables 981760 = true := by decide +kernel
#print axioms valid981760
theorem valid353848 : validQuery tables 353848 = true := by decide +kernel
#print axioms valid353848
theorem valid2661016 : validQuery tables 2661016 = true := by decide +kernel
#print axioms valid2661016
theorem valid6788811 : validQuery tables 6788811 = true := by decide +kernel
#print axioms valid6788811
theorem valid5136195 : validQuery tables 5136195 = true := by decide +kernel
#print axioms valid5136195
theorem valid2661051 : validQuery tables 2661051 = true := by decide +kernel
#print axioms valid2661051
theorem valid443469 : validQuery tables 443469 = true := by decide +kernel
#print axioms valid443469
theorem all_valid : ∀ k ∈ queries, validQuery tables k = true := by
  intro k hk
  simp only [queries,List.mem_cons,List.not_mem_nil,or_false] at hk
  rcases hk with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact valid425143
  · exact valid5350576
  · exact valid425145
  · exact valid5350555
  · exact valid471892
  · exact valid443685
  · exact valid470596
  · exact valid471856
  · exact valid470560
  · exact valid331816
  · exact valid895327
  · exact valid353953
  · exact valid1131553
  · exact valid1131556
  · exact valid6027487
  · exact valid350248
  · exact valid6019711
  · exact valid1128607
  · exact valid5370769
  · exact valid5392801
  · exact valid5346145
  · exact valid5370085
  · exact valid468004
  · exact valid1125073
  · exact valid1125075
  · exact valid6789321
  · exact valid6789336
  · exact valid2661033
  · exact valid988977
  · exact valid2661360
  · exact valid307297
  · exact valid353917
  · exact valid307261
  · exact valid163749
  · exact valid2661576
  · exact valid468544
  · exact valid5350975
  · exact valid333112
  · exact valid5071039
  · exact valid353956
  · exact valid351364
  · exact valid188608
  · exact valid350608
  · exact valid981760
  · exact valid353848
  · exact valid2661016
  · exact valid6788811
  · exact valid5136195
  · exact valid2661051
  · exact valid443469
#print axioms all_valid
end
end RectangleAudit.Diag
