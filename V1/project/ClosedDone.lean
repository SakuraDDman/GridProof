import ExceptionData
import EndLink
import ClosedStart
import ClosedEnd

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Pack Band
noncomputable section
variable {s t : State 9}

theorem addr_unique (eq : address s = address t) : s=t := by
  obtain ⟨hk,hl⟩ := Prod.mk.inj eq
  have e : enc s = enc t := by
    funext i
    by_cases h : i < 9
    · rw [digit_at (enc_ok s) i h,digit_at (enc_ok t) i h,hl,hk]
    · simp [enc,value,req,h]
  apply Label.tag_unique
  rw [← tagOf_enc,← tagOf_enc,e]

theorem from_exception (h : address s ∈ sources) : exits s = true := by
  rw [exact_sources] at h
  obtain ⟨p,hp,e⟩ := List.mem_map.mp h
  have q := addr_unique e
  rw [← q]
  exact List.all_eq_true.mp covered_exits p hp

theorem zero_selected (h : adjacent s t) (hs : address s ∈ sources)
    (low : price (Closed.layers 9) (enc t) + 15*rest s t 9 ≤
      price (Closed.layers 9) (enc s) + 285) :
    (s,t) ∈ CutData.selected := by
  have zle : z s t ≤ 3 := by
    have := s.valid 8
    have := cap_le s.last 8
    unfold z; omega
  have a := covered (by decide) Closed.certified h zle (from_exception hs)
    (by simpa [extra] using low)
  unfold authorized at a
  obtain ⟨p,hp,e⟩ := List.any_eq_true.mp a
  simp only [Bool.and_eq_true,beq_iff_eq,tagOf_enc] at e
  rw [← Label.tag_unique e.1,← Label.tag_unique e.2]
  exact hp

theorem closed_step (s t : State 9) (h : adjacent s t) :
    potential Closed.layers s + Stationary.fine s t ≤
      15 * (D t + z s t) + potential Closed.layers t := by
  have e := Pack.charge (enc_ok s) exceptions
  change price (Closed.layers 9) (enc s) + 286 ≤ price (Closed.layers 0) (enc s) +
    if address s ∈ sources then 1 else 0 at e
  have a := start_le (by decide) Closed.certified h
  by_cases hs : address s ∈ sources
  · rw [if_pos hs] at e
    by_cases sel : (s,t) ∈ CutData.selected
    · unfold Stationary.fine
      rw [if_pos sel]
      exact slack (by decide) Closed.certified h (by omega)
    · have costly := mt (zero_selected h hs) sel
      have r := rest_full s t
      unfold potential Stationary.fine
      rw [if_neg sel]
      omega
  · rw [if_neg hs] at e
    apply slack (by decide) Closed.certified h
    unfold Stationary.fine
    split <;> omega

def closed : Stationary.ClosedBand where
  V := potential Closed.layers
  start := start_closed (M:=Closed.layers) ClosedStart.valid
  finish := end_closed (M:=Closed.layers) ClosedEnd.valid
  step := closed_step

#print axioms addr_unique
#print axioms zero_selected
#print axioms closed_step
#print axioms closed
end
end RectangleAudit.Transfer
