import AngleBounds
import ByChunks
import DataAngle0
import DataAngle9
import DataVert9
namespace Pack.Angle
set_option maxHeartbeats 100000000
set_option maxRecDepth 20000
def heads : List (Nat × Nat) := [(10,3564),
  (136,5400),
  (679,4537),
  (931,1297),
  (715,1513),
  (715,4537),
  (139,5401),
  (355,5401),
  (31,5941),
  (31,6157),
  (37,5527),
  (685,1639),
  (109,5311),
  (325,2719),
  (325,5311),
  (109,5527),
  (325,2935),
  (649,1675),
  (55,5527),
  (325,2725),
  (325,2941),
  (705,649),
  (381,3889),
  (381,5185),
  (711,649),
  (0,3369),
  (324,2721),
  (648,1677),
  (0,3405),
  (366,2613),
  (42,3297),
  (738,1317),
  (684,711),
  (360,2655),
  (0,3375),
  (0,3411),
  (61,3243),
  (277,3243),
  (709,1947),
  (745,1299),
  (133,5403),
  (385,2595),
  (217,2997),
  (259,2925),
  (331,2709),
  (9,3567),
  (687,3933),
  (687,693),
  (111,3285),
  (327,3285),
  (117,3285),
  (687,705),
  (687,2001),
  (657,2001),
  (378,3898),
  (378,5194),
  (684,706),
  (360,3946),
  (684,1642),
  (252,5350)]
theorem top0 : chunk (testTop d0 Vert.d9 heads) 0 = true := by decide +kernel
theorem top1 : chunk (testTop d0 Vert.d9 heads) 1 = true := by decide +kernel
theorem top2 : chunk (testTop d0 Vert.d9 heads) 2 = true := by decide +kernel
theorem top3 : chunk (testTop d0 Vert.d9 heads) 3 = true := by decide +kernel
theorem top4 : chunk (testTop d0 Vert.d9 heads) 4 = true := by decide +kernel
theorem top5 : chunk (testTop d0 Vert.d9 heads) 5 = true := by decide +kernel
theorem top6 : chunk (testTop d0 Vert.d9 heads) 6 = true := by decide +kernel
theorem top7 : chunk (testTop d0 Vert.d9 heads) 7 = true := by decide +kernel
theorem top8 : chunk (testTop d0 Vert.d9 heads) 8 = true := by decide +kernel
theorem top9 : chunk (testTop d0 Vert.d9 heads) 9 = true := by decide +kernel
theorem top10 : chunk (testTop d0 Vert.d9 heads) 10 = true := by decide +kernel
theorem top11 : chunk (testTop d0 Vert.d9 heads) 11 = true := by decide +kernel
theorem top12 : chunk (testTop d0 Vert.d9 heads) 12 = true := by decide +kernel
theorem top13 : chunk (testTop d0 Vert.d9 heads) 13 = true := by decide +kernel
theorem top14 : chunk (testTop d0 Vert.d9 heads) 14 = true := by decide +kernel
theorem top15 : chunk (testTop d0 Vert.d9 heads) 15 = true := by decide +kernel
theorem top16 : chunk (testTop d0 Vert.d9 heads) 16 = true := by decide +kernel
theorem top17 : chunk (testTop d0 Vert.d9 heads) 17 = true := by decide +kernel
theorem top18 : chunk (testTop d0 Vert.d9 heads) 18 = true := by decide +kernel
theorem top19 : chunk (testTop d0 Vert.d9 heads) 19 = true := by decide +kernel
theorem top20 : chunk (testTop d0 Vert.d9 heads) 20 = true := by decide +kernel
theorem top21 : chunk (testTop d0 Vert.d9 heads) 21 = true := by decide +kernel
theorem top22 : chunk (testTop d0 Vert.d9 heads) 22 = true := by decide +kernel
theorem top23 : chunk (testTop d0 Vert.d9 heads) 23 = true := by decide +kernel
theorem top24 : chunk (testTop d0 Vert.d9 heads) 24 = true := by decide +kernel
theorem top25 : chunk (testTop d0 Vert.d9 heads) 25 = true := by decide +kernel
theorem top26 : chunk (testTop d0 Vert.d9 heads) 26 = true := by decide +kernel
theorem top27 : chunk (testTop d0 Vert.d9 heads) 27 = true := by decide +kernel
theorem top28 : chunk (testTop d0 Vert.d9 heads) 28 = true := by decide +kernel
theorem top29 : chunk (testTop d0 Vert.d9 heads) 29 = true := by decide +kernel
theorem top30 : chunk (testTop d0 Vert.d9 heads) 30 = true := by decide +kernel
theorem top31 : chunk (testTop d0 Vert.d9 heads) 31 = true := by decide +kernel
theorem top32 : chunk (testTop d0 Vert.d9 heads) 32 = true := by decide +kernel
theorem top33 : chunk (testTop d0 Vert.d9 heads) 33 = true := by decide +kernel
theorem top34 : chunk (testTop d0 Vert.d9 heads) 34 = true := by decide +kernel
theorem top35 : chunk (testTop d0 Vert.d9 heads) 35 = true := by decide +kernel
theorem topOK : (List.range 1296).all (testTop d0 Vert.d9 heads) = true :=
  byChunks _ top0 top1 top2 top3 top4 top5 top6 top7 top8 top9 top10 top11 top12 top13 top14 top15 top16 top17 top18 top19 top20 top21 top22 top23 top24 top25 top26 top27 top28 top29 top30 top31 top32 top33 top34 top35
#print axioms topOK
theorem bot0 : chunk (testBot d9 Vert.d9) 0 = true := by decide +kernel
theorem bot1 : chunk (testBot d9 Vert.d9) 1 = true := by decide +kernel
theorem bot2 : chunk (testBot d9 Vert.d9) 2 = true := by decide +kernel
theorem bot3 : chunk (testBot d9 Vert.d9) 3 = true := by decide +kernel
theorem bot4 : chunk (testBot d9 Vert.d9) 4 = true := by decide +kernel
theorem bot5 : chunk (testBot d9 Vert.d9) 5 = true := by decide +kernel
theorem bot6 : chunk (testBot d9 Vert.d9) 6 = true := by decide +kernel
theorem bot7 : chunk (testBot d9 Vert.d9) 7 = true := by decide +kernel
theorem bot8 : chunk (testBot d9 Vert.d9) 8 = true := by decide +kernel
theorem bot9 : chunk (testBot d9 Vert.d9) 9 = true := by decide +kernel
theorem bot10 : chunk (testBot d9 Vert.d9) 10 = true := by decide +kernel
theorem bot11 : chunk (testBot d9 Vert.d9) 11 = true := by decide +kernel
theorem bot12 : chunk (testBot d9 Vert.d9) 12 = true := by decide +kernel
theorem bot13 : chunk (testBot d9 Vert.d9) 13 = true := by decide +kernel
theorem bot14 : chunk (testBot d9 Vert.d9) 14 = true := by decide +kernel
theorem bot15 : chunk (testBot d9 Vert.d9) 15 = true := by decide +kernel
theorem bot16 : chunk (testBot d9 Vert.d9) 16 = true := by decide +kernel
theorem bot17 : chunk (testBot d9 Vert.d9) 17 = true := by decide +kernel
theorem bot18 : chunk (testBot d9 Vert.d9) 18 = true := by decide +kernel
theorem bot19 : chunk (testBot d9 Vert.d9) 19 = true := by decide +kernel
theorem bot20 : chunk (testBot d9 Vert.d9) 20 = true := by decide +kernel
theorem bot21 : chunk (testBot d9 Vert.d9) 21 = true := by decide +kernel
theorem bot22 : chunk (testBot d9 Vert.d9) 22 = true := by decide +kernel
theorem bot23 : chunk (testBot d9 Vert.d9) 23 = true := by decide +kernel
theorem bot24 : chunk (testBot d9 Vert.d9) 24 = true := by decide +kernel
theorem bot25 : chunk (testBot d9 Vert.d9) 25 = true := by decide +kernel
theorem bot26 : chunk (testBot d9 Vert.d9) 26 = true := by decide +kernel
theorem bot27 : chunk (testBot d9 Vert.d9) 27 = true := by decide +kernel
theorem bot28 : chunk (testBot d9 Vert.d9) 28 = true := by decide +kernel
theorem bot29 : chunk (testBot d9 Vert.d9) 29 = true := by decide +kernel
theorem bot30 : chunk (testBot d9 Vert.d9) 30 = true := by decide +kernel
theorem bot31 : chunk (testBot d9 Vert.d9) 31 = true := by decide +kernel
theorem bot32 : chunk (testBot d9 Vert.d9) 32 = true := by decide +kernel
theorem bot33 : chunk (testBot d9 Vert.d9) 33 = true := by decide +kernel
theorem bot34 : chunk (testBot d9 Vert.d9) 34 = true := by decide +kernel
theorem bot35 : chunk (testBot d9 Vert.d9) 35 = true := by decide +kernel
theorem botOK : (List.range 1296).all (testBot d9 Vert.d9) = true :=
  byChunks _ bot0 bot1 bot2 bot3 bot4 bot5 bot6 bot7 bot8 bot9 bot10 bot11 bot12 bot13 bot14 bot15 bot16 bot17 bot18 bot19 bot20 bot21 bot22 bot23 bot24 bot25 bot26 bot27 bot28 bot29 bot30 bot31 bot32 bot33 bot34 bot35
#print axioms botOK
end Pack.Angle
