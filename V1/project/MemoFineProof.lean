import MemoFine
import JoinCheck
namespace RectangleAudit.Fine
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section
set_option maxHeartbeats 1800000
abbrev Picks := List (State 9 × State 9)
variable (P : Pack.Fine.Tariff) (M : Layers) (E : Picks)
def tickets (E : Picks) := E.map (fun p => address p.1)
def allowedPair (s : State 9) (r : Digits) :=
  E.any fun p => CutData.tag p.1 == CutData.tag s && CutData.tag p.2 == tagOf r
def cheap (s : State 9) :=
  search P M (Wide.val (M 9) (enc s)+P.base+P.fee-1) (allowedPair E s) 9 (enc s) 0
def D (s : State 9) : Int :=
  (∑ i : Fin 9, (P.w i.val : Int) * (s.last i).val) - P.base
def V (s : State 9) : Int := (Wide.val (M 9) (enc s) : Int) - P.off
theorem full_cost (s t : State 9) :
    (rest P s t 9 : Int) = D P t + P.base + (P.inner:Int)*(z s t:Int) := by
  simp [rest,Pack.Fine.pay,current,need_enc,req,value,D,z,Fin.sum_univ_succ]
  ring

def plain : List Nat := [0,3,5]
def indices : List Nat :=
  plain.flatMap fun a => plain.flatMap fun b => plain.flatMap fun c =>
    plain.map fun d => a + 6*b + 36*c + 216*d
theorem index_mem {a b c d : Nat} (ha : a ∈ plain) (hb : b ∈ plain)
    (hc : c ∈ plain) (hd : d ∈ plain) : a + 6*b + 36*c + 216*d ∈ indices :=
  List.mem_flatMap.mpr ⟨a,ha,List.mem_flatMap.mpr ⟨b,hb,List.mem_flatMap.mpr
    ⟨c,hc,List.mem_map.mpr ⟨d,hd,rfl⟩⟩⟩⟩
def finalOK (L : Layer) :=
  indices.all fun k => indices.all fun r => (List.range 6).all fun d =>
    decide (Wide.value (word L k) (r+1296*d) ≤ P.off+P.inner*need d)
def noNeed (s : State 9) := ∀ i : Fin 9, i.val < 8 → s.need i = 0
theorem terminal (s : State 9) (h : noNeed s)
    (pass : finalOK P (M 9) = true) :
    V P M s ≤ (P.inner:Int)*(s.need 8:Int) := by
  have ok (i : Nat) (hi : i<8) : enc s i ∈ plain := by
    have a := enc_ok s i (by omega)
    have b : need (enc s i) = 0 := by
      rw [need_enc,req,dif_pos (by omega)]
      exact h _ hi
    generalize enc s i = u at a b ⊢
    rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 ∨ u=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;> first | decide | (revert b; decide)
  have e := List.all_eq_true.mp pass _ (index_mem (ok 1 (by decide)) (ok 3 (by decide))
    (ok 5 (by decide)) (ok 7 (by decide)))
  have f := List.all_eq_true.mp e _ (index_mem (ok 0 (by decide)) (ok 2 (by decide))
    (ok 4 (by decide)) (ok 6 (by decide)))
  have g := of_decide_eq_true (List.all_eq_true.mp f _ (List.mem_range.mpr (enc_ok s 8 (by decide))))
  change Wide.val (M 9) (enc s) ≤ P.off + P.inner * need (enc s 8) at g
  rw [need_enc,req,dif_pos (by decide)] at g
  have z := Int.ofNat_le.mpr g
  push_cast at z
  unfold V
  omega

structure Validated : Prop where
  chain : Chain P M
  fees : Pack.Fine.initial P (M 0) (M 9) (tickets E) = true
  exits : E.all (fun p => cheap P M E p.1) = true
  init : P.start + P.off + P.base ≤ Wide.val (M 0) (enc origin)
  last : finalOK P (M 9) = true

variable {P M E}
theorem start_bound (v : Validated P M E) {s : State 9} (h : initial s) :
    (P.start:Int) ≤ D P s + V P M s := by
  have u := suffix P v.chain (from_origin h) (by decide : 9 ≤ 9)
  rw [Nat.sub_self,at_zero] at u
  have q := v.init
  have a := full_cost P origin s
  rw [show z origin s = 0 by simp [z,origin]] at a
  simp only [Nat.cast_zero,mul_zero] at a
  unfold V
  omega

theorem cheap_mem (v : Validated P M E) {s t : State 9} (h : adjacent s t)
    (hs : address s ∈ tickets E)
    (low : Wide.val (M 9) (enc t) + rest P s t 9 < Wide.val (M 9) (enc s)+P.base+P.fee) :
    (s,t) ∈ E := by
  obtain ⟨p,hp,e⟩ := List.mem_map.mp hs
  have pass := List.all_eq_true.mp v.exits p hp
  change cheap P M E p.1 = true at pass
  rw [addr_unique e] at pass
  have a := sound P v.chain h (by decide : 9 ≤ 9) 0
    (by rw [Nat.sub_self,at_zero]; exact pass :
      search P M (Wide.val (M 9) (enc s)+P.base+P.fee-1) (allowedPair E s)
        9 (mixed s t (9-9)) 0 = true) (by omega)
  unfold allowedPair at a
  obtain ⟨q,hq,e⟩ := List.any_eq_true.mp a
  simp only [Bool.and_eq_true,beq_iff_eq,tagOf_enc] at e
  rw [← Label.tag_unique e.1,← Label.tag_unique e.2]
  exact hq

open Classical in
def penalty (P : Pack.Fine.Tariff) (E : Picks) (s t : State 9) : Int :=
  if (s,t) ∈ E then 0 else P.fee

theorem advance_bound (v : Validated P M E) {s t : State 9} (h : adjacent s t) :
    V P M s + penalty P E s t ≤ D P t + (P.inner:Int)*(z s t:Int) + V P M t := by
  have a := Pack.Fine.charged P (enc_ok s) v.fees
  change Wide.val (M 9) (enc s) + (P.base+P.fee) ≤ Wide.val (M 0) (enc s) +
    if address s ∈ tickets E then P.fee else 0 at a
  have b := suffix P v.chain h (by decide : 9 ≤ 9)
  rw [Nat.sub_self,at_zero] at b
  have c := full_cost P s t
  unfold V penalty
  split
  · split at a <;> omega
  next ne =>
    by_cases hs : address s ∈ tickets E
    · have := mt (cheap_mem v h hs) ne
      omega
    rw [if_neg hs] at a
    omega
#print axioms advance_bound
#print axioms start_bound
#print axioms terminal
end
end RectangleAudit.Fine

