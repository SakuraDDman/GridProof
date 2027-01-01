import MemoFine
namespace RectangleAudit.Fine.H14
open StripGeneral.Rectangle Band Pack
def P : Pack.Fine.Tariff where
  w := fun i => [1500,1500,1500,1500,1425,1140,855,645,360].getD i 0
  inner := 75
  base := 4500
  fee := 12
  off := 4512
  start := 1248
  hw := by
    intro i h
    rcases nine h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  hi := by decide
  hc := by decide
  hf := by decide
def s45926 : State 9 := stateOf (CutData.word 488) (CutData.word 8784)
def s195929 : State 9 := stateOf (CutData.word 8784) (CutData.word 813)
def s315519 : State 9 := stateOf (CutData.word 8784) (CutData.word 814)
def s71371 : State 9 := stateOf (CutData.word 814) (CutData.word 7320)
def s180290 : State 9 := stateOf (CutData.word 7320) (CutData.word 6834)
def s358224 : State 9 := stateOf (CutData.word 7320) (CutData.word 6832)
def s75330 : State 9 := stateOf (CutData.word 814) (CutData.word 813)
def s223989 : State 9 := stateOf (CutData.word 813) (CutData.word 8784)
def s80431 : State 9 := stateOf (CutData.word 973) (CutData.word 13188)
def s354644 : State 9 := stateOf (CutData.word 13188) (CutData.word 973)
def s87383 : State 9 := stateOf (CutData.word 2278) (CutData.word 813)
def s181243 : State 9 := stateOf (CutData.word 813) (CutData.word 7320)
def s89155 : State 9 := stateOf (CutData.word 6832) (CutData.word 7320)
def s183876 : State 9 := stateOf (CutData.word 7320) (CutData.word 813)
def s322047 : State 9 := stateOf (CutData.word 7317) (CutData.word 814)
def s89873 : State 9 := stateOf (CutData.word 325) (CutData.word 7320)
def s180525 : State 9 := stateOf (CutData.word 7320) (CutData.word 7320)
def s90057 : State 9 := stateOf (CutData.word 2431) (CutData.word 6834)
def s180446 : State 9 := stateOf (CutData.word 6834) (CutData.word 7320)
def s121075 : State 9 := stateOf (CutData.word 1465) (CutData.word 6669)
def s368432 : State 9 := stateOf (CutData.word 6669) (CutData.word 2440)
def s128761 : State 9 := stateOf (CutData.word 814) (CutData.word 8784)
def s316154 : State 9 := stateOf (CutData.word 8784) (CutData.word 490)
def s398860 : State 9 := stateOf (CutData.word 8784) (CutData.word 488)
def s128996 : State 9 := stateOf (CutData.word 490) (CutData.word 8784)
def s129068 : State 9 := stateOf (CutData.word 976) (CutData.word 8784)
def s381922 : State 9 := stateOf (CutData.word 8784) (CutData.word 325)
def s131620 : State 9 := stateOf (CutData.word 814) (CutData.word 2277)
def s365491 : State 9 := stateOf (CutData.word 2277) (CutData.word 2440)
def s131795 : State 9 := stateOf (CutData.word 976) (CutData.word 2277)
def s364674 : State 9 := stateOf (CutData.word 2277) (CutData.word 2278)
def s141356 : State 9 := stateOf (CutData.word 2929) (CutData.word 6669)
def s322626 : State 9 := stateOf (CutData.word 6669) (CutData.word 976)
def s142463 : State 9 := stateOf (CutData.word 976) (CutData.word 13176)
def s321419 : State 9 := stateOf (CutData.word 13176) (CutData.word 976)
def s147805 : State 9 := stateOf (CutData.word 976) (CutData.word 6669)
def s325240 : State 9 := stateOf (CutData.word 6669) (CutData.word 2929)
def s153908 : State 9 := stateOf (CutData.word 2278) (CutData.word 2277)
def s317465 : State 9 := stateOf (CutData.word 2277) (CutData.word 976)
def s154083 : State 9 := stateOf (CutData.word 2440) (CutData.word 2277)
def s316845 : State 9 := stateOf (CutData.word 2277) (CutData.word 814)
def s155504 : State 9 := stateOf (CutData.word 325) (CutData.word 8784)
def s316471 : State 9 := stateOf (CutData.word 8784) (CutData.word 976)
def s164510 : State 9 := stateOf (CutData.word 2440) (CutData.word 6669)
def s334863 : State 9 := stateOf (CutData.word 6669) (CutData.word 1465)
def s368755 : State 9 := stateOf (CutData.word 6831) (CutData.word 2440)
def s360768 : State 9 := stateOf (CutData.word 7320) (CutData.word 325)
def s369188 : State 9 := stateOf (CutData.word 810) (CutData.word 2278)
def s323373 : State 9 := stateOf (CutData.word 810) (CutData.word 814)
def s323369 : State 9 := stateOf (CutData.word 810) (CutData.word 7375)
def s280525 : State 9 := stateOf (CutData.word 2929) (CutData.word 325)
def s288681 : State 9 := stateOf (CutData.word 2440) (CutData.word 2278)
def s289323 : State 9 := stateOf (CutData.word 2278) (CutData.word 2440)
def s303378 : State 9 := stateOf (CutData.word 2440) (CutData.word 6832)
def s289646 : State 9 := stateOf (CutData.word 2440) (CutData.word 2440)
def s292587 : State 9 := stateOf (CutData.word 6832) (CutData.word 2440)
def s293195 : State 9 := stateOf (CutData.word 973) (CutData.word 2278)
def s295005 : State 9 := stateOf (CutData.word 325) (CutData.word 4393)
def s300806 : State 9 := stateOf (CutData.word 4393) (CutData.word 325)
def s307862 : State 9 := stateOf (CutData.word 2278) (CutData.word 973)
def s326741 : State 9 := stateOf (CutData.word 324) (CutData.word 2929)
def s358612 : State 9 := stateOf (CutData.word 8751) (CutData.word 838)
def s292491 : State 9 := stateOf (CutData.word 838) (CutData.word 7300)
def s153936 : State 9 := stateOf (CutData.word 7300) (CutData.word 6894)
def s317444 : State 9 := stateOf (CutData.word 6894) (CutData.word 2434)
def s142473 : State 9 := stateOf (CutData.word 2434) (CutData.word 2241)
def s321415 : State 9 := stateOf (CutData.word 2241) (CutData.word 976)
def s131804 : State 9 := stateOf (CutData.word 976) (CutData.word 13212)
def s364620 : State 9 := stateOf (CutData.word 13212) (CutData.word 820)
def s303279 : State 9 := stateOf (CutData.word 91) (CutData.word 2944)
def s88994 : State 9 := stateOf (CutData.word 2944) (CutData.word 6834)
def s180247 : State 9 := stateOf (CutData.word 6834) (CutData.word 6834)
def s358370 : State 9 := stateOf (CutData.word 6834) (CutData.word 2944)
def s293235 : State 9 := stateOf (CutData.word 2917) (CutData.word 820)
def s153898 : State 9 := stateOf (CutData.word 820) (CutData.word 13212)
def s317469 : State 9 := stateOf (CutData.word 13212) (CutData.word 976)
def s142454 : State 9 := stateOf (CutData.word 976) (CutData.word 2241)
def s321457 : State 9 := stateOf (CutData.word 2241) (CutData.word 2434)
def s131685 : State 9 := stateOf (CutData.word 2191) (CutData.word 6894)
def s131689 : State 9 := stateOf (CutData.word 2191) (CutData.word 333)
def s365641 : State 9 := stateOf (CutData.word 6894) (CutData.word 7300)
def s302698 : State 9 := stateOf (CutData.word 7300) (CutData.word 838)
def s88883 : State 9 := stateOf (CutData.word 838) (CutData.word 8778)
def s184521 : State 9 := stateOf (CutData.word 8778) (CutData.word 489)
def s366564 : State 9 := stateOf (CutData.word 486) (CutData.word 8785)
def s305916 : State 9 := stateOf (CutData.word 8785) (CutData.word 811)
def s77668 : State 9 := stateOf (CutData.word 811) (CutData.word 7383)
def s356597 : State 9 := stateOf (CutData.word 7383) (CutData.word 811)
def s290161 : State 9 := stateOf (CutData.word 811) (CutData.word 8785)
def s86692 : State 9 := stateOf (CutData.word 8785) (CutData.word 489)
def s181515 : State 9 := stateOf (CutData.word 489) (CutData.word 8778)
def s325162 : State 9 := stateOf (CutData.word 6669) (CutData.word 1471)
def s141339 : State 9 := stateOf (CutData.word 1471) (CutData.word 6669)
def s322664 : State 9 := stateOf (CutData.word 108) (CutData.word 8995)
def s128832 : State 9 := stateOf (CutData.word 8995) (CutData.word 279)
def s364374 : State 9 := stateOf (CutData.word 279) (CutData.word 2926)
def s306025 : State 9 := stateOf (CutData.word 2926) (CutData.word 163)
def s78404 : State 9 := stateOf (CutData.word 163) (CutData.word 2928)
def s352787 : State 9 := stateOf (CutData.word 2928) (CutData.word 6832)
def s308815 : State 9 := stateOf (CutData.word 6832) (CutData.word 6832)
def s77439 : State 9 := stateOf (CutData.word 6832) (CutData.word 2928)
def s355391 : State 9 := stateOf (CutData.word 2928) (CutData.word 163)
def s293703 : State 9 := stateOf (CutData.word 163) (CutData.word 2926)
def s155678 : State 9 := stateOf (CutData.word 2917) (CutData.word 279)
def s316449 : State 9 := stateOf (CutData.word 279) (CutData.word 8995)
def s147818 : State 9 := stateOf (CutData.word 8995) (CutData.word 6669)
def s364279 : State 9 := stateOf (CutData.word 7326) (CutData.word 6814)
def s307337 : State 9 := stateOf (CutData.word 6571) (CutData.word 2512)
def s79335 : State 9 := stateOf (CutData.word 2512) (CutData.word 2226)
def s178301 : State 9 := stateOf (CutData.word 2226) (CutData.word 975)
def s358571 : State 9 := stateOf (CutData.word 975) (CutData.word 6670)
def s292496 : State 9 := stateOf (CutData.word 6670) (CutData.word 2926)
def s153935 : State 9 := stateOf (CutData.word 2926) (CutData.word 333)
def s317445 : State 9 := stateOf (CutData.word 333) (CutData.word 2434)
def s365632 : State 9 := stateOf (CutData.word 333) (CutData.word 2926)
def s302756 : State 9 := stateOf (CutData.word 2926) (CutData.word 6670)
def s93164 : State 9 := stateOf (CutData.word 6670) (CutData.word 975)
def s189577 : State 9 := stateOf (CutData.word 972) (CutData.word 2226)
def s355105 : State 9 := stateOf (CutData.word 2226) (CutData.word 2512)
def s293802 : State 9 := stateOf (CutData.word 2512) (CutData.word 6814)
def s155835 : State 9 := stateOf (CutData.word 6805) (CutData.word 7326)
def s315505 : State 9 := stateOf (CutData.word 7326) (CutData.word 7375)
def s75329 : State 9 := stateOf (CutData.word 7375) (CutData.word 813)
def s128723 : State 9 := stateOf (CutData.word 7375) (CutData.word 7326)

def edges : List (State 9 × State 9) := [(s45926,s195929),
(s45926,s315519),
(s71371,s180290),
(s71371,s358224),
(s75330,s223989),
(s80431,s354644),
(s87383,s181243),
(s89155,s183876),
(s89155,s322047),
(s89873,s180525),
(s90057,s180446),
(s121075,s368432),
(s128761,s316154),
(s128761,s398860),
(s128996,s315519),
(s129068,s381922),
(s131620,s365491),
(s131795,s364674),
(s141356,s322626),
(s142463,s321419),
(s147805,s325240),
(s153908,s317465),
(s154083,s316845),
(s155504,s316471),
(s164510,s334863),
(s180290,s368755),
(s180446,s322047),
(s180525,s360768),
(s181243,s358224),
(s183876,s369188),
(s195929,s323373),
(s195929,s323369),
(s223989,s398860),
(s280525,s155504),
(s288681,s87383),
(s289323,s90057),
(s289323,s303378),
(s289646,s164510),
(s292587,s154083),
(s292587,s288681),
(s293195,s153908),
(s295005,s300806),
(s300806,s89873),
(s303378,s89155),
(s307862,s80431),
(s315519,s75330),
(s316154,s128996),
(s316471,s147805),
(s316845,s71371),
(s317465,s142463),
(s321419,s131795),
(s321419,s293195),
(s322047,s131620),
(s322626,s129068),
(s323373,s128761),
(s325240,s280525),
(s326741,s141356),
(s334863,s121075),
(s354644,s293195),
(s358224,s292587),
(s360768,s295005),
(s364674,s307862),
(s364674,s317465),
(s365491,s303378),
(s368432,s289646),
(s368755,s288681),
(s369188,s289323),
(s381922,s326741),
(s398860,s45926),
(s358612,s292491),
(s292491,s153936),
(s153936,s317444),
(s317444,s142473),
(s142473,s321415),
(s321415,s131804),
(s131804,s364620),
(s364620,s303279),
(s303279,s88994),
(s88994,s180247),
(s180247,s358370),
(s358370,s293235),
(s293235,s153898),
(s153898,s317469),
(s317469,s142454),
(s142454,s321457),
(s321457,s131685),
(s321457,s131689),
(s131685,s365641),
(s365641,s302698),
(s302698,s88883),
(s88883,s184521),
(s184521,s366564),
(s366564,s305916),
(s305916,s77668),
(s77668,s356597),
(s356597,s290161),
(s290161,s86692),
(s86692,s181515),
(s181515,s358612),
(s325162,s141339),
(s141339,s322664),
(s322664,s128832),
(s128832,s364374),
(s364374,s306025),
(s306025,s78404),
(s78404,s352787),
(s352787,s308815),
(s308815,s77439),
(s77439,s355391),
(s355391,s293703),
(s293703,s155678),
(s155678,s316449),
(s316449,s147818),
(s147818,s325162),
(s364279,s307337),
(s307337,s79335),
(s79335,s178301),
(s178301,s358571),
(s358571,s292496),
(s292496,s153935),
(s153935,s317445),
(s317445,s142473),
(s131689,s365632),
(s365632,s302756),
(s302756,s93164),
(s93164,s189577),
(s189577,s355105),
(s355105,s293802),
(s293802,s155835),
(s155835,s315505),
(s315505,s75329),
(s75329,s223989),
(s323369,s128723),
(s128723,s364279)]
end RectangleAudit.Fine.H14
