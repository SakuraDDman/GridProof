import EarlyScanCore
namespace RectangleAudit.EarlyScan
set_option maxRecDepth 30000
set_option maxHeartbeats 30000000
theorem pass21 : check 21 = true := by decide +kernel
theorem pass22 : check 22 = true := by decide +kernel
theorem pass23 : check 23 = true := by decide +kernel
theorem pass24 : check 24 = true := by decide +kernel
theorem pass25 : check 25 = true := by decide +kernel
theorem pass26 : check 26 = true := by decide +kernel
theorem pass27 : check 27 = true := by decide +kernel
theorem pass28 : check 28 = true := by decide +kernel
theorem pass29 : check 29 = true := by decide +kernel
theorem pass30 : check 30 = true := by decide +kernel
theorem pass31 : check 31 = true := by decide +kernel
theorem pass32 : check 32 = true := by decide +kernel
theorem pass33 : check 33 = true := by decide +kernel
theorem pass34 : check 34 = true := by decide +kernel
theorem pass35 : check 35 = true := by decide +kernel
theorem pass36 : check 36 = true := by decide +kernel
theorem pass37 : check 37 = true := by decide +kernel
theorem pass38 : check 38 = true := by decide +kernel
theorem pass39 : check 39 = true := by decide +kernel
theorem pass40 : check 40 = true := by decide +kernel
theorem pass41 : check 41 = true := by decide +kernel
theorem pass42 : check 42 = true := by decide +kernel
theorem pass43 : check 43 = true := by decide +kernel
theorem pass44 : check 44 = true := by decide +kernel
theorem pass45 : check 45 = true := by decide +kernel
theorem pass46 : check 46 = true := by decide +kernel
theorem pass47 : check 47 = true := by decide +kernel
theorem pass48 : check 48 = true := by decide +kernel
theorem pass49 : check 49 = true := by decide +kernel
theorem pass50 : check 50 = true := by decide +kernel
theorem pass51 : check 51 = true := by decide +kernel
theorem pass52 : check 52 = true := by decide +kernel
theorem pass53 : check 53 = true := by decide +kernel
theorem pass54 : check 54 = true := by decide +kernel
theorem pass55 : check 55 = true := by decide +kernel
theorem pass56 : check 56 = true := by decide +kernel
theorem pass57 : check 57 = true := by decide +kernel
theorem pass58 : check 58 = true := by decide +kernel
theorem pass59 : check 59 = true := by decide +kernel
theorem pass60 : check 60 = true := by decide +kernel
theorem pass61 : check 61 = true := by decide +kernel
theorem pass62 : check 62 = true := by decide +kernel
theorem pass63 : check 63 = true := by decide +kernel
theorem allCases (m : ℕ) (lo : 21 ≤ m) (hi : m ≤ 63) : check m = true := by
  have mem : m ∈ [21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63] := by
    have e : (List.range 43).map (fun n => 21+n) = [21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63] := by decide +kernel
    rw [← e]
    exact List.mem_map.mpr ⟨m-21,List.mem_range.mpr (by omega),by omega⟩
  have checked : ([21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63] : List ℕ).all check = true := by
    rw [List.all_cons,pass21,Bool.true_and]
    rw [List.all_cons,pass22,Bool.true_and]
    rw [List.all_cons,pass23,Bool.true_and]
    rw [List.all_cons,pass24,Bool.true_and]
    rw [List.all_cons,pass25,Bool.true_and]
    rw [List.all_cons,pass26,Bool.true_and]
    rw [List.all_cons,pass27,Bool.true_and]
    rw [List.all_cons,pass28,Bool.true_and]
    rw [List.all_cons,pass29,Bool.true_and]
    rw [List.all_cons,pass30,Bool.true_and]
    rw [List.all_cons,pass31,Bool.true_and]
    rw [List.all_cons,pass32,Bool.true_and]
    rw [List.all_cons,pass33,Bool.true_and]
    rw [List.all_cons,pass34,Bool.true_and]
    rw [List.all_cons,pass35,Bool.true_and]
    rw [List.all_cons,pass36,Bool.true_and]
    rw [List.all_cons,pass37,Bool.true_and]
    rw [List.all_cons,pass38,Bool.true_and]
    rw [List.all_cons,pass39,Bool.true_and]
    rw [List.all_cons,pass40,Bool.true_and]
    rw [List.all_cons,pass41,Bool.true_and]
    rw [List.all_cons,pass42,Bool.true_and]
    rw [List.all_cons,pass43,Bool.true_and]
    rw [List.all_cons,pass44,Bool.true_and]
    rw [List.all_cons,pass45,Bool.true_and]
    rw [List.all_cons,pass46,Bool.true_and]
    rw [List.all_cons,pass47,Bool.true_and]
    rw [List.all_cons,pass48,Bool.true_and]
    rw [List.all_cons,pass49,Bool.true_and]
    rw [List.all_cons,pass50,Bool.true_and]
    rw [List.all_cons,pass51,Bool.true_and]
    rw [List.all_cons,pass52,Bool.true_and]
    rw [List.all_cons,pass53,Bool.true_and]
    rw [List.all_cons,pass54,Bool.true_and]
    rw [List.all_cons,pass55,Bool.true_and]
    rw [List.all_cons,pass56,Bool.true_and]
    rw [List.all_cons,pass57,Bool.true_and]
    rw [List.all_cons,pass58,Bool.true_and]
    rw [List.all_cons,pass59,Bool.true_and]
    rw [List.all_cons,pass60,Bool.true_and]
    rw [List.all_cons,pass61,Bool.true_and]
    rw [List.all_cons,pass62,Bool.true_and]
    rw [List.all_cons,pass63,Bool.true_and]
    rfl
  exact List.all_eq_true.mp checked m mem
#print axioms allCases
end RectangleAudit.EarlyScan
