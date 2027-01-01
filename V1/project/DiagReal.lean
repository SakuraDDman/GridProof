import DiagPlan
import VertNecessary
namespace RectangleAudit.Diag
open Pack StripGeneral.Rectangle Cut
noncomputable section
variable {h : Nat}

theorem upper (f : Front h) :
    Interface (oriented f false) (dual (VS f 0)) := by
  constructor
  · intro i hi
    exact (dual_ok _ ⟨i,hi⟩).1
  · intro i hi
    simp [dual,show ¬ i<9 by omega]
  · intro i hi
    exact (dual_ok _ ⟨i,hi⟩).2.1
  · intro i hi
    rw [(dual_ok (VS f 0) ⟨i,hi⟩).2.2]
    exact Corner.horizontal_bound (oriented f false) ⟨i,hi⟩

theorem reduced (s : State 9) (x i : Nat) :
    let d := Angle.drop (Transfer.enc s) x i
    d < 6 ∧ Pack.cell d = value s.last i ∧
      need d = Transfer.req s i - (if i=8 then x else 0) := by
  have e : Angle.drop (Transfer.enc s) x i =
      base (value s.last i) + (Transfer.req s i - (if i=8 then x else 0)) := by
    unfold Angle.drop
    split
    · subst i
      rw [Transfer.need_enc]
      unfold Transfer.enc; omega
    simp [Transfer.enc]
  dsimp only
  rw [e]
  apply Transfer.pair
  have := Transfer.req_le s i
  omega

theorem lower (f : Front h) (hf : viable f) (hh : 1≤h) :
    Interface (oriented f true)
      (Angle.drop (Transfer.enc (VS f (h-1))) (VX f (h-1))) := by
  unfold VS VX
  rw [show 9+(h-1)=8+h by omega]
  constructor
  · intro i _
    exact (reduced _ _ _).1
  · intro i hi
    simp [Angle.drop,show i ≠ 8 by omega,Transfer.enc,value,Transfer.req,
      show ¬ i<9 by omega,base]
  · intro i hi
    rw [(reduced _ _ _).2.1,← (lower_interface f).2,value,dif_pos hi]
    rfl
  · intro i hi
    rw [(reduced _ _ _).2.2,Transfer.req,dif_pos hi]
    exact lower_query f hf ⟨i,hi⟩

structure Witness where
  M : Run
  plan : Plan M
  start : M 0 = Angle.d0
  middle : M 9 = Angle.d9
  finish : M 108 = Pack.Ord.d9

theorem angle_bound (w : Witness) (f : Front h) (hf : viable f) (bot : Bool)
    (q : Digits) (hq : Interface (oriented f bot) q) :
    (price Angle.d9 q : Int) ≤ leftCorner f bot + 4407 := by
  have t := corner _ q (oriented_legal f hf bot) (by omega) (by omega) w.M w.plan hq
  unfold P at t
  rw [w.middle,w.finish] at t
  rw [leftCorner,cornerCost,seedPrice_eq,Transfer.actual]
  unfold Transfer.H Transfer.potential
  change _ ≤ Corner.total (oriented f bot) +
    (17*Band.D (Corner.lastSeed (oriented f bot)) +
    ((price Pack.Ord.d9 (Transfer.enc (Corner.lastSeed (oriented f bot))) : Int)-1024)) -3060 +4407
  omega

theorem top_bound (w : Witness) (f : Front h) (hf : viable f) : TopBound f := by
  have t := swaps w.M 0 (VS f 0) false w.plan.first
  simp only [Bool.false_eq_true,if_false,Nat.zero_add,w.start,w.middle] at t
  have e := angle_bound w f hf false _ (upper f)
  unfold TopBound
  omega

theorem bottom_bound (w : Witness) (f : Front h) (hf : viable f) (hh : 1≤h) : LastBound f :=
  angle_bound w f hf true _ (lower f hf hh)

theorem vertical (w : Witness) (f : Front h) (hf : viable f) (hh : 1≤h)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ Pruning.limit (9+h+9)) :
    (hi (Transfer.enc (VS f 0)),lo (Transfer.enc (VS f 0))) ∈ Angle.heads ∧
    ∀ j < h, partialPrice f j + W (VS f j) ≤ Pruning.limit (9+h+9) :=
  necessary f hf hh (top_bound w f hf) (bottom_bound w f hf hh) hc

#print axioms top_bound
#print axioms bottom_bound
#print axioms vertical
end
end RectangleAudit.Diag
