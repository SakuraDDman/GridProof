import BandTransfer
namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack Finset
abbrev Layers := Nat → Layer

def Chain (K : Nat) (M : Layers) := ∀ a, a < 9 → check K a (M a) (M (a+1)) = true

def rest (s t : State 9) : Nat → Nat
  | 0 => 0
  | n+1 =>
    let a := 8-n
    fee a (mixed s t a) (value t.last a) + rest s t n

def potential (M : Layers) (s : State 9) : Int := (price (M 9) (enc s) : Int) - 1024

variable {K n : Nat} {M : Layers} {s t : State 9}

theorem rest_full (s t : State 9) : (rest s t 9 : Int) = 19 + D t + z s t := by
  simp [rest,fee,current,need_enc,req,value,D,z,Fin.sum_univ_succ]
  omega

theorem suffix (hK : K ≤ 17) (ch : Chain K M) (h : adjacent s t) (hn : n ≤ 9) :
    price (M (9-n)) (mixed s t (9-n)) ≤ price (M 9) (enc t) + K * rest s t n := by
  induction n with
  | zero => simp [at_nine h,rest]
  | succ n ih =>
    have ha : 8-n < 9 := by omega
    have b := Pack.step hK ha (ch _ ha) (valid s t _) (vlt _ _) (compatible h ha)
    rw [push h ha,show 8-n+1 = 9-n by omega] at b
    have i := ih (by omega)
    rw [rest,show 9-(n+1) = 8-n by omega]
    rw [Nat.mul_add]
    omega

theorem start_le (hK : K ≤ 17) (ch : Chain K M) (h : adjacent s t) :
    price (M 0) (enc s) ≤ price (M 9) (enc t) + K * rest s t 9 := by
  simpa only [Nat.sub_self, at_zero] using suffix (n:=9) hK ch h le_rfl

theorem slack (hK : K ≤ 17) (ch : Chain K M) (h : adjacent s t)
    {a : Nat} (hc : price (M 9) (enc s) + 19*K + a ≤ price (M 0) (enc s)) :
    potential M s + a ≤ (K:Int)*(D t + z s t) + potential M t := by
  have le := hc.trans (start_le hK ch h)
  have ei := Int.ofNat_le.mpr le
  simp only [Int.natCast_add,Int.natCast_mul,rest_full] at ei
  unfold potential
  push_cast at ei
  linarith

theorem bellman (hK : K ≤ 17) (ch : Chain K M)
    (hc : checkCycle K (M 0) (M 9) = true) (h : adjacent s t) :
    potential M s ≤ (K:Int)*(D t + z s t) + potential M t := by
  simpa only [Nat.cast_zero,Int.add_zero] using slack hK ch h
    (a:=0) (by simpa only [Nat.add_zero] using Pack.cycle hK hc (enc_ok s))

#print axioms rest_full
#print axioms suffix
#print axioms bellman
end RectangleAudit.Transfer

