import MemoRapid
namespace RectangleAudit.Double.Rapid
def inflate : Nat → Nat → List Nat
 | 0, _ => []
 | n+1, packed => packed % 1208925819614629174706176 :: inflate n (packed >>> 80)
end RectangleAudit.Double.Rapid
