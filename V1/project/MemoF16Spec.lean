import MemoFine
namespace RectangleAudit.Fine.H16
open StripGeneral.Rectangle Band Pack
def P : Pack.Fine.Tariff where
  w := fun i => [1500,1500,1500,1500,1500,1500,1350,900,600].getD i 0
  inner := 150
  base := 5100
  fee := 13
  off := 5113
  start := 1723
  hw := by
    intro i h
    rcases nine h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  hi := by decide
  hc := by decide
  hf := by decide
def edges := CutData.selected
end RectangleAudit.Fine.H16
