import ZeroStep
namespace Grid.Encoding
open Fast
set_option maxHeartbeats 32000000
set_option maxRecDepth 8192
def zeroCheck (i k : Nat) := decide (cert (i+2) k =
  shift (reduce (cert (i+1)) [243*(242-k)]) (cost zero))
def window (j : Nat) := (List.range 9).all (fun i => (List.range 243).all (zeroCheck (9*j+i)))
theorem win0 : window 0 = true := by decide +kernel
theorem win1 : window 1 = true := by decide +kernel
theorem win2 : window 2 = true := by decide +kernel
theorem win3 : window 3 = true := by decide +kernel
theorem win4 : window 4 = true := by decide +kernel
theorem win5 : window 5 = true := by decide +kernel
theorem win6 : window 6 = true := by decide +kernel
theorem win7 : window 7 = true := by decide +kernel
theorem win8 : window 8 = true := by decide +kernel
theorem win9 : window 9 = true := by decide +kernel
theorem win10 : window 10 = true := by decide +kernel
theorem win11 : window 11 = true := by decide +kernel
theorem win12 : window 12 = true := by decide +kernel
theorem windows (j : Nat) (h : j < 13) : window j = true := by
  have cases : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 ∨ j = 12 := by omega
  rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact win0
  · exact win1
  · exact win2
  · exact win3
  · exact win4
  · exact win5
  · exact win6
  · exact win7
  · exact win8
  · exact win9
  · exact win10
  · exact win11
  · exact win12

theorem zeroStep (n k : Nat) (l : 1 ≤ n) (u : n < 118) (h : k < 243) :
    cert (n+1) k = step (cert n) k := by
  have z : colOf k = zero := by
    unfold colOf
    rw [Nat.div_eq_of_lt h]
    exact col_round_trip zero
  rw [step,zeroIncoming k h,z]
  cases n with
  | zero => omega
  | succ i =>
    have t := List.all_eq_true.mp (windows (i/9) (by omega)) (i%9)
      (List.mem_range.mpr (by omega))
    rw [Nat.div_add_mod] at t
    exact of_decide_eq_true (List.all_eq_true.mp t k (List.mem_range.mpr h))

theorem remaining_nonzero
    (next : ∀ n, 1 ≤ n → n < 118 → ∀ k ∈ keys, 243 ≤ k →
      cert (n+1) k = step (cert n) k) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 := by
  apply remaining
  intro n l u k hk
  by_cases h : k < 243
  · exact zeroStep n k l u h
  · exact next n l u k hk (by omega)
#print axioms zeroStep
#print axioms remaining_nonzero
end Grid.Encoding
