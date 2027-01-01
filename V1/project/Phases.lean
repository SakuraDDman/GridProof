import BandPath
import CutData
namespace RectangleAudit.Phases
open StripGeneral.Rectangle CutData Band
set_option maxHeartbeats 50000000
set_option maxRecDepth 16000
def labels : List (Nat × Nat) := [
  (tag s45926,2280),
  (tag s71371,7320),
  (tag s75330,8776),
  (tag s80431,816),
  (tag s87383,6832),
  (tag s89155,19776),
  (tag s89873,6672),
  (tag s90057,840),
  (tag s121075,2920),
  (tag s128761,7536),
  (tag s128996,2280),
  (tag s129068,2928),
  (tag s131620,8992),
  (tag s131795,4384),
  (tag s141356,976),
  (tag s142463,816),
  (tag s147805,2272),
  (tag s153908,7048),
  (tag s154083,2440),
  (tag s155504,6888),
  (tag s164510,328),
  (tag s180290,20496),
  (tag s180446,19776),
  (tag s180525,20424),
  (tag s181243,7320),
  (tag s183876,21880),
  (tag s195929,19936),
  (tag s223989,7536),
  (tag s280525,2944),
  (tag s288681,2440),
  (tag s289323,7560),
  (tag s289646,2952),
  (tag s292587,21960),
  (tag s293195,4384),
  (tag s295005,9000),
  (tag s300806,1000),
  (tag s303378,840),
  (tag s307862,7344),
  (tag s315519,19936),
  (tag s316154,20520),
  (tag s316471,20448),
  (tag s316845,6832),
  (tag s317465,7344),
  (tag s321419,39456),
  (tag s322047,21880),
  (tag s322626,26352),
  (tag s323373,8776),
  (tag s325240,26496),
  (tag s326741,8784),
  (tag s334863,26280),
  (tag s354644,39456),
  (tag s358224,20496),
  (tag s360768,21952),
  (tag s364674,7048),
  (tag s365491,7560),
  (tag s368432,26568),
  (tag s368755,21960),
  (tag s369188,8992),
  (tag s381922,20008),
  (tag s398860,20520)]
def code (s : State 9) := (labels.lookup (tag s)).getD 0
def atPos (s : State 9) (j : Nat) := code s / 9^(j%5) % 9
def check (e : State 9 × State 9) :=
  decide (atPos e.1 0 = 3*(e.1.last 8).val + z e.1 e.2) &&
  (List.range 5).all fun j => atPos e.1 (j+1) == atPos e.2 j
theorem verified : selected.all check = true := by decide +kernel

theorem edge {s t : State 9} (e : (s,t) ∈ selected) :
    atPos s 0 = 3*(s.last 8).val + z s t ∧ ∀ j, atPos s (j+1) = atPos t j := by
  have p := List.all_eq_true.mp verified _ e
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range,beq_iff_eq] at p
  refine ⟨p.1,fun j => ?_⟩
  have q := p.2 (j%5) (by omega)
  simpa only [atPos,Nat.mod_mod,show (j%5+1)%5=(j+1)%5 by omega] using q

theorem period (s : Nat → State 9) (e : ∀ j, j<5 → (s j,s (j+1)) ∈ selected) :
    atPos (s 0) 0 = atPos (s 5) 0 := by
  change atPos (s 0) (4+1) = _
  exact ((edge (e 0 (by decide))).2 4).trans (((edge (e 1 (by decide))).2 3).trans
    (((edge (e 2 (by decide))).2 2).trans (((edge (e 3 (by decide))).2 1).trans
      ((edge (e 4 (by decide))).2 0))))
#print axioms verified
#print axioms period
end RectangleAudit.Phases
