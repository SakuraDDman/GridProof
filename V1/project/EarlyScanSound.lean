import EarlyScanCore
namespace RectangleAudit.EarlyScan
open Meeting Pruning Pruning.ReplayData Pruning.ReplayStep Early

theorem go_sound {a d e : ℕ} {xs ys : Row} {p cap : ℤ}
    {f : Row → ℤ → Bool} (r : Center d a xs ys e)
    (afford : p+17*(e:ℤ) ≤ cap) (h : go d cap a xs p f = true) :
    f ys (p+17*(e:ℤ)) = true := by
  induction r generalizing p f with
  | nil => simpa [go] using h
  | @cons up b c e t xs ys bound eq _ ih =>
    rw [go] at h
    have next := List.all_eq_true.mp h c (List.mem_range.mpr (by omega))
    dsimp only at next
    rw [show cross up b xs d + c - 2 = e by omega,if_pos (by omega)] at next
    have out := ih (by omega : p + 17*(e:ℤ)+17*(t:ℤ) ≤ cap) next

    rwa [show p+17*((e+t:ℕ):ℤ) = p+17*(e:ℤ)+17*(t:ℤ) by omega]

variable {m k u v e : ℕ} {s t : Key} {p : ℤ} {rel : ArcRel}

theorem checked_row (ok : check m = true) (hk : k < 11)
    (src : (s,p) ∈ layer m k) :
    testRow (limit m) (layer m (k+1)) (s,p) = true :=
  List.all_eq_true.mp (List.all_eq_true.mp ok k (List.mem_range.mpr hk)) (s,p) src

theorem get_ids (ok : check m = true) (hk : k < 11)
    (src : (s,p) ∈ layer m k) : s.1 ∈ ids ∧ s.2.1 ∈ ids := by
  have h := checked_row ok hk src
  simp only [testRow,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨h.1.1,h.1.2.1⟩

theorem sound (ok : check m = true) (hk : k < 11)
    (full : Complete rel) (src : (s,p) ∈ layer m k)
    (top : rel s.1 (left s.2.2 0) t.1 u)
    (bot : rel s.2.1 ((s.2.2.getLastD 0)%3) t.2.1 v)
    (central : Center (b9 s.2.1) (b9 s.1) s.2.2 t.2.2 e)
    (cap : p+(u:ℤ)+v+17*e ≤ limit m) :
    Has (layer m (k+1)) t (p+(u:ℤ)+v+17*e) := by
  have h := checked_row ok hk src
  simp only [testRow,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨_,_,cu,cv⟩,h⟩ := h
  have l : (t.1,u) ∈ (topEntry s).2 := full _ _ _ _ top (by
    change (u:ℤ) ≤ (topEntry s).1
    omega)
  have r : (t.2.1,v) ∈ (botEntry s).2 := full _ _ _ _ bot (by
    change (v:ℤ) ≤ (botEntry s).1
    omega)
  have hp := List.all_eq_true.mp (List.all_eq_true.mp h (t.1,u) l) (t.2.1,v) r
  simp only [pairTest, if_pos (show p+(u:ℤ)+v ≤ limit m by omega)] at hp
  have hit := go_sound central cap hp
  obtain ⟨⟨q,w⟩,mem,he⟩ := List.any_eq_true.mp hit
  obtain ⟨eq,le⟩ := of_decide_eq_true he
  change q = t at eq
  subst q
  exact ⟨w,le,mem⟩

#print axioms sound
end RectangleAudit.EarlyScan

