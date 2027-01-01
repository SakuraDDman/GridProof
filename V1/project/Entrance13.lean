import StageData13
namespace RectangleAudit.Thirteen
open Double (Duo Catalog Known beginPair start_cases atPrice seedState)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
theorem starts13 : checkStarts seeds13 6998 = true := by decide +kernel
def check13 (w : Nat) := stored 13 bottom13 (seedState w) &&
    startRow 13 11340 bottom13 stage13_0 (seedState w)
theorem init13_of (pass : seeds13.all check13 = true) (p : Duo) (h : beginPair 13 p)
    (b : atPrice 11340 stage13_0 p ≤ 11341) :
    atPrice 11340 stage13_0 p ≤ balance 13 p := by
  by_cases cheap : balance 13 p ≤ 11340
  · have a := initial_book h.2.1
    have c := initial_book h.2.2
    have v := cheap
    unfold balance at v
    have s : Known seeds13 p.1 := start_found starts13 h.2.1 (by omega)
    have t : Known seeds13 p.2 := start_found starts13 h.2.2 (by omega)
    let ok := fun z => stored 13 bottom13 z && startRow 13 11340 bottom13 stage13_0 z
    have u := (start_cases s (ok:=ok) pass)
    have w := (start_cases t (ok:=ok) pass)
    simp only [ok,Bool.and_eq_true] at u w
    exact row_sound h cheap w.1 u.2
  omega
def phase13 : Nat → Catalog
  | 0 => stage13_30
  | 1 => stage13_31
  | 2 => stage13_32
  | 3 => stage13_33
  | _ => stage13_34
theorem seam13 : allJoins 13 (fun i => atPrice 11340 (phase13 i)) = true := by decide +kernel
#print axioms seam13
#print axioms starts13
#print axioms init13_of
end
end RectangleAudit.Thirteen

