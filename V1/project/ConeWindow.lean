import Cone
namespace RectangleAudit.Cone
open Pruning.ReplayStep
noncomputable section
theorem ends_view (s : Word) :
    (view s).top = s.take 5 ∧ (view s).bot = s.reverse.take 11 := by
  induction s using List.reverseRecOn with
  | nil => exact ⟨rfl,rfl⟩
  | append_singleton xs d ih =>
    rw [update]
    simp only [advance,ih.1,ih.2,List.reverse_append,List.reverse_singleton,List.singleton_append]
    constructor
    · split
      · next h =>
        rw [List.take_of_length_le (by omega),List.take_of_length_le (by simp; omega)]
      · next h => rw [List.take_append_of_le_length (by omega)]
    · rw [List.take_succ_cons,List.take_succ_cons,List.take_take]; rfl

theorem conflict (s : Word) (bad : (view s).dirty = true) :
    ∃ w : Word, w <:+: s ∧ blocked 4 w = true := by
  induction s using List.reverseRecOn with
  | nil => contradiction
  | append_singleton xs d ih =>
    rw [update] at bad
    simp only [advance,Bool.or_eq_true,Bool.and_eq_true] at bad
    rcases bad with b|⟨_,b⟩
    · obtain ⟨w,t,hw⟩ := ih b
      exact ⟨w,List.infix_append_of_infix_left t,hw⟩
    · refine ⟨_,List.infix_append_of_infix_left ?_,b⟩
      apply (List.take_prefix _ _).isInfix.trans
      rw [(ends_view xs).2]
      simpa only [List.reverse_reverse] using (List.take_prefix 11 xs.reverse).reverse.isInfix

theorem slide_tail (xs : Word) (a : Nat) {d e : Nat} {ys rest : Word}
    (z : Center d (a%3) (xs++rest) ys e) (zero : e = 0) :
    over (a::xs) = false ∧ slide (a::xs) <+: ys := by
  induction xs generalizing a ys e with
  | nil => exact ⟨rfl,List.nil_prefix⟩
  | cons b xs ih =>
    cases xs with
    | nil => exact ⟨rfl,List.nil_prefix⟩
    | cons c xs =>
      rw [List.cons_append] at z
      cases z with
      | @cons u v y f t l tail hy eq z =>
        obtain ⟨h,g⟩ := ih b z (by omega)
        have r : force a b c + y = 2 := by
          simp only [cross,List.cons_append,left,List.headD_cons] at eq
          unfold force
          omega
        rw [over,slide,h]
        exact ⟨by simp [show ¬2 < force a b c by omega],
          by rw [show 2-force a b c=y by omega]; exact List.cons_prefix_cons.mpr ⟨rfl,g⟩⟩

theorem slide_window (w : Word) {xs ys : Word} {d a e : Nat}
    (z : Center d a xs ys e) (zero : e = 0) (sub : w <:+: xs) :
    over w = false ∧ slide w <:+: ys := by
  obtain ⟨l,r,rfl⟩ := sub
  induction l generalizing a ys e with
  | nil =>
    cases w with
    | nil => exact ⟨rfl,List.nil_infix⟩
    | cons b bs =>
      simp only [List.nil_append,List.cons_append] at z
      cases z with
      | cons _ _ z =>
        obtain ⟨h,g⟩ := slide_tail bs b z (by omega)
        exact ⟨h,g.isInfix.trans (List.infix_append_right (l₁ := [_]))⟩
  | cons b l ih =>
    simp only [List.cons_append] at z
    cases z with
    | cons _ _ z =>
      obtain ⟨h,g⟩ := ih (by omega) z
      exact ⟨h,g.trans (List.infix_append_right (l₁ := [_]))⟩
#print axioms slide_window
end
end RectangleAudit.Cone

