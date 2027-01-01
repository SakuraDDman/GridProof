import Stored14
import BeginParts14
namespace RectangleAudit.Double
noncomputable section
theorem init14 (p : Duo) (h : beginPair 14 p)
    (b : atPrice 11540 stage14_0 p ≤ 11541) :
    atPrice 11540 stage14_0 p ≤ balance 14 p := by
  by_cases cheap : balance 14 p ≤ 11540
  · have a := initial_book h.2.1
    have c := initial_book h.2.2
    have u := start_pair_price h
    have s : Known catalog14 p.1 := start_found starts14 h.2.1 (by omega)
    have t : Known catalog14 p.2 := start_found starts14 h.2.2 (by omega)
    exact row_sound h cheap (start_cases t (ok:=stored 14 bottom14) stored14)
      (start_cases s (ok:=startRow 14 11540 bottom14 stage14_0) begin14)
  omega
#print axioms init14
end
end RectangleAudit.Double

