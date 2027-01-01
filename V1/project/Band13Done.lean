import Band13Checks
namespace RectangleAudit.Weighted13
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section
set_option maxHeartbeats 1000000
theorem special {s t : State 9} (h : adjacent s t) (hs : address s ∈ sources)
    (low : Band13.val (Band13.layers 9) (enc t) + rest s t 9 ≤
      Band13.val (Band13.layers 9) (enc s)+4200) : (s,t) ∈ CutData.selected := by
  rw [exact_sources] at hs
  obtain ⟨p,m,eq⟩ := List.mem_map.mp hs
  have pass := List.all_eq_true.mp covered_exits p m
  rw [addr_unique eq] at pass
  unfold exits at pass
  have a := sound Band13.certified h (by decide : 9 ≤ 9) 0
    (by rw [Nat.sub_self,at_zero]; exact pass :
      search Band13.layers (Band13.val (Band13.layers 9) (enc s)+4200) (authorized s)
        9 (mixed s t (9-9)) 0 = true) (by omega)
  unfold authorized at a
  obtain ⟨q,hq,e⟩ := List.any_eq_true.mp a
  simp only [Bool.and_eq_true,beq_iff_eq,tagOf_enc] at e
  rw [← Label.tag_unique e.1,← Label.tag_unique e.2]
  exact hq

def D (s : State 9) : Int :=
  (∑ i : Fin 9, (Band13.w i.val : Int) * (s.last i).val) - 4200
def V (s : State 9) : Int := Band13.val (Band13.layers 9) (enc s)
theorem rest_all (s t : State 9) : (rest s t 9 : Int) = D t + 4200 + 19*(z s t:Int) := by
  simp [rest,Band13.pay,current,need_enc,req,value,D,z,Fin.sum_univ_succ]
  omega

theorem step (s t : State 9) (h : adjacent s t) :
    V s + Stationary.fine s t ≤ D t + 19*(z s t:Int) + V t := by
  have e := Band13.charged (enc_ok s) exceptions
  change Band13.val (Band13.layers 9) (enc s) + 4201 ≤ Band13.val (Band13.layers 0) (enc s) +
    if address s ∈ sources then 1 else 0 at e
  have b := suffix Band13.certified h (by decide : 9≤9)
  rw [Nat.sub_self,at_zero] at b
  have a := rest_all s t
  unfold V Stationary.fine
  split
  · split at e <;> omega
  next ne =>
    by_cases hs : address s ∈ sources
    · have := mt (special h hs) ne
      omega
    rw [if_neg hs] at e
    omega
#print axioms exceptions
#print axioms covered_exits
#print axioms step
end
end RectangleAudit.Weighted13


