import SparseEnds
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Ledger Cut
noncomputable section
variable {h : Nat}
def code (f : Front h) : Nat → Nat
  | 0 => 0
  | j+1 => code f j + 9^j * pack (cells f) 8 9 j

theorem vx_small (f : Front h) (j : Nat) : VX f j < 3 :=
  by unfold VX vX; exact Nat.lt_succ_of_le (Corner.cell_le _ _ _)

theorem packed (f : Front h) (j : Nat) :
    pack (cells f) 8 9 j = 3*((VS f j).last 8).val + VX f j := by
  rw [pack,← vCell f 8 _ (by decide),← vCell f 9 _ (by decide)]
  simp only [Int.toNat_natCast]
  rfl

theorem code_bound (f : Front h) (j : Nat) : code f j < 9^j := by
  induction j with
  | zero => simp [code]
  | succ j ih =>
    have t : pack (cells f) 8 9 j ≤ 8 := by
      rw [packed]
      have := ((VS f j).last 8).isLt
      have := vx_small f j
      omega
    have := Nat.mul_le_mul_left (9^j) t
    rw [code,pow_succ]
    omega

theorem code_digit (f : Front h) (j i : Nat) (hi : i < j) :
    code f j / 9^i % 9 = pack (cells f) 8 9 i := by
  induction j with
  | zero => omega
  | succ j ih =>
    rw [code]
    by_cases e : i=j
    · subst i
      rw [Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt (code_bound f j),zero_add]
      apply Nat.mod_eq_of_lt
      rw [packed]
      have := ((VS f j).last 8).isLt
      have := vx_small f j
      omega
    obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
    rw [← ih (by omega),show (9:Nat)^j = 9^i * (9*9^a) by
      conv => lhs; rw [ha,pow_add,pow_succ,Nat.mul_assoc]]
    rw [Nat.mul_assoc,Nat.add_mul_div_left _ _ (by positivity),Nat.mul_assoc,Nat.add_mul_mod_self_left]

theorem digits (f : Front h) :
    ((List.range h).map fun i => code f h / 9^i % 9) = Physical.word (cells f) h 8 9 :=
  List.map_congr_left fun i hi => code_digit f h i (List.mem_range.mp hi)
#print axioms digits
end
end RectangleAudit.Sparse


