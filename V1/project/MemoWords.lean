import MemoAbstract
import MemoDigits
import MemoShortcut
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band CutData Pack Transfer
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def fastWords (p code m k lim a d n packed : Nat) :=
  let s := recover k
  let f := slot p code
  (tag s == k) && decide ((a:Int) ≤ feeA m s + 32768) &&
    decide ((d:Int) ≤ feeB m s + 32768) && indexed f 0 0 (inflate n packed) &&
    checkExits s lim (fun u =>
      let keyU := tagOf u
      let j := f keyU
      let w := atWord packed j
      decide (j < n) && (key w == keyU) &&
        decide (price w ≤ (payload u + 72*((s.need 8 - cell (u 8):Nat):Int) - Weighted.V s).toNat) &&
        decide ((winA w:Int) ≤ bonusA m u + 32768) &&
        decide ((winB w:Int) ≤ bonusB m u + 32768))

theorem words_ok (p code : Nat) {m k lim a d n packed : Nat} (lo : 15 ≤ m) (hi : m ≤ 17)
    (ok : fastWords p code m k lim a d n packed = true) :
    certifiedRow m k lim a d (inflate n packed) := by
  simp only [fastWords,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  refine ⟨ok.1.1.1.1,ok.1.1.1.2,ok.1.1.2,?_⟩
  intro t adj cheap
  have h := exit_found adj ok.2 cheap
  simp only [tagOf_enc,payload_eq,book_eq,bonusA_eq,bonusB_eq lo hi,cell_enc,
    Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  refine (listed_index ok.1.2 h.1.1.1.1 (Nat.zero_add _).symm ?_).2
  simp only [matchesWord,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq]
  exact ⟨⟨⟨h.1.1.1.2,h.1.1.2⟩,h.1.2⟩,h.2⟩

#print axioms words_ok
end
end RectangleAudit.Double.Rapid
