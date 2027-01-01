import SampleCert
namespace Grid.Encoding
set_option maxRecDepth 8192
set_option maxHeartbeats 16000000
theorem samples : (List.range 117).all sampleOK = true := by decide +kernel
#print axioms samples
theorem remaining
    (next : ∀ n, 1 ≤ n → n < 118 → ∀ k ∈ keys, cert (n+1) k = step (cert n) k) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 := by
  apply sufficient next
  intro n l u
  rw [ends_eq]
  cases n with
  | zero => omega
  | succ i =>
    exact of_decide_eq_true (List.all_eq_true.mp samples i (List.mem_range.mpr (by omega)))
#print axioms remaining
end Grid.Encoding
