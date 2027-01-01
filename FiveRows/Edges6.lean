import Checks6
namespace Grid.Encoding.W6.Edges6
set_option maxHeartbeats 64000000
set_option maxRecDepth 32768
def test (k : Nat) := if k < 243 then true else check k
def l0 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 246, 247, 252, 253, 255, 256, 261, 262, 264, 265, 270, 271, 273, 274, 279, 280, 282, 283, 288, 289, 291, 292, 297, 298, 300, 301, 306, 307, 309, 310, 315, 316, 318, 319, 324, 325, 327, 328, 333, 334, 336, 337, 342, 343, 345, 346, 351, 352, 354, 355, 360, 361, 363, 364, 369, 370, 372, 373, 378, 379, 381, 382, 387, 388, 390, 391, 396, 397, 399, 400, 405, 406, 408, 409, 414, 415, 417, 418, 423, 424, 426, 427, 432, 433, 435, 436, 441, 442, 444, 445, 450, 451, 453, 454, 459, 460, 462, 463, 468, 469, 471, 472]
theorem t0 : l0.all test = true := by decide +kernel
def l1 : List Nat := [477, 478, 480, 481, 486, 495, 504, 513, 522, 531, 540, 549, 558, 567, 576, 585, 594, 603, 612, 621, 630, 639, 648, 657, 666, 675, 684, 693, 702, 711, 720, 729, 730, 732, 733, 738, 739, 741, 742, 756, 757, 759, 760, 765, 766, 768, 769, 783, 784, 786, 787, 792, 793, 795, 796, 810, 811, 813, 814, 819, 820, 822, 823, 837, 838, 840, 841, 846, 847, 849, 850, 864, 865, 867, 868, 873, 874, 876, 877, 891, 892, 894, 895, 900, 901, 903, 904, 918, 919, 921]
theorem t1 : l1.all test = true := by decide +kernel
def l2 : List Nat := [922, 927, 928, 930, 931, 945, 946, 948, 949, 954, 955, 957, 958, 972, 981, 999, 1008, 1026, 1035, 1053, 1062, 1080, 1089, 1107, 1116, 1134, 1143, 1161, 1170, 1188, 1197, 1215, 1224, 1242, 1251, 1269, 1278, 1296, 1305, 1323, 1332, 1350, 1359, 1377, 1386, 1404, 1413, 1431, 1440, 1458, 1485, 1512, 1539, 1566, 1593, 1620, 1647, 1674, 1701]
theorem t2 : l2.all test = true := by decide +kernel
def l3 : List Nat := [1728, 1755, 1782, 1809, 1836, 1863, 1890, 1917, 1944, 1971, 1998, 2025, 2052, 2079, 2106, 2133, 2160, 2187, 2188, 2189, 2190, 2191, 2192, 2196, 2197, 2198, 2199, 2200, 2201, 2214, 2215, 2216, 2217, 2218, 2219, 2223, 2224, 2225, 2226, 2227, 2228, 2268, 2269, 2270, 2271, 2272, 2273, 2277, 2278, 2279, 2280, 2281, 2282, 2295, 2296, 2297, 2298, 2299, 2300, 2304, 2305, 2306, 2307, 2308, 2309, 2349, 2350]
theorem t3 : l3.all test = true := by decide +kernel
def l4 : List Nat := [2351, 2352, 2353, 2354, 2358, 2359, 2360, 2361, 2362, 2363, 2376, 2377, 2378, 2379, 2380, 2381, 2385, 2386, 2387, 2388, 2389, 2390, 2430, 2431, 2439, 2440, 2457, 2458, 2466, 2467, 2511, 2512, 2520, 2521, 2538, 2539, 2547, 2548, 2592, 2593, 2601, 2602, 2619, 2620, 2628, 2629, 2673, 2682, 2700, 2709, 2754, 2763, 2781, 2790, 2835, 2844, 2862, 2871, 2916, 2917, 2943, 2944, 2997, 2998, 3024]
theorem t4 : l4.all test = true := by decide +kernel
def l5 : List Nat := [3025, 3078, 3079, 3105, 3106, 3159, 3186, 3240, 3267, 3321, 3348, 3402, 3429, 3483, 3510, 3564, 3591, 3645, 3672, 3726, 3753, 3807, 3834, 3888, 3915, 3969]
theorem t5 : l5.all test = true := by decide +kernel
def l6 : List Nat := [3996, 4050, 4077, 4131, 4158, 4212, 4239, 4293, 4320, 4374, 4375, 4376, 4455, 4456, 4457, 4536, 4537, 4538, 4617, 4618, 4698, 4699, 4779, 4780, 4860, 4941]
theorem t6 : l6.all test = true := by decide +kernel
def l7 : List Nat := [5022, 5103, 5104, 5184, 5185, 5265, 5266, 5346, 5427, 5508, 5589, 5670, 5751, 5832, 5913, 5994]
theorem t7 : l7.all test = true := by decide +kernel
def l8 : List Nat := [6075, 6156, 6237, 6318, 6399, 6480, 6561, 6562, 6563, 6564, 6565, 6566, 6567, 6568, 6569, 6570, 6571, 6572, 6573, 6574, 6575, 6576, 6577, 6578, 6588, 6589, 6590, 6591, 6592, 6593, 6594, 6595, 6596, 6597, 6598, 6599, 6600, 6601, 6602, 6603, 6604, 6605, 6642, 6643, 6644, 6645, 6646, 6647, 6648, 6649]
theorem t8 : l8.all test = true := by decide +kernel
def l9 : List Nat := [6650, 6651, 6652, 6653, 6654, 6655, 6656, 6657, 6658, 6659, 6669, 6670, 6671, 6672, 6673, 6674, 6675, 6676, 6677, 6678, 6679, 6680, 6681, 6682, 6683, 6684, 6685, 6686, 6804, 6805, 6807, 6808, 6813, 6814, 6816, 6817, 6831, 6832, 6834, 6835, 6840, 6841, 6843, 6844, 6885, 6886, 6888, 6889, 6894, 6895, 6897, 6898, 6912, 6913, 6915, 6916, 6921, 6922, 6924, 6925, 7047, 7056, 7074, 7083, 7128, 7137, 7155, 7164, 7290, 7291, 7293]
theorem t9 : l9.all test = true := by decide +kernel
def l10 : List Nat := [7294, 7317, 7318, 7320, 7321, 7371, 7372, 7374, 7375, 7398, 7399, 7401, 7402, 7533, 7560, 7614, 7641, 7776, 7803, 7857, 7884, 8019, 8046, 8100, 8127, 8262, 8289]
theorem t10 : l10.all test = true := by decide +kernel
def l11 : List Nat := [8343, 8370, 8505, 8532, 8586, 8613, 8748, 8749, 8750, 8751, 8752, 8753, 8829, 8830, 8831, 8832, 8833, 8834, 8991, 8992, 9072, 9073, 9234]
theorem t11 : l11.all test = true := by decide +kernel
def l12 : List Nat := [9315, 9477, 9478, 9558, 9559, 9720, 9801, 9963, 10044, 10206]
theorem t12 : l12.all test = true := by decide +kernel
def l13 : List Nat := [10287, 10449, 10530, 10692, 10773, 10935, 10936, 10937, 11016, 11017, 11018, 11178]
theorem t13 : l13.all test = true := by decide +kernel
def l14 : List Nat := [11179, 11259, 11260, 11421, 11502, 11664, 11665, 11745, 11746, 11907, 11988]
theorem t14 : l14.all test = true := by decide +kernel
def l15 : List Nat := [12150, 12231, 12393, 12474, 12636, 12717]
theorem t15 : l15.all test = true := by decide +kernel
def l16 : List Nat := [12879, 12960, 13122, 13123, 13124, 13125, 13126, 13127, 13128, 13129, 13130, 13365, 13366, 13368, 13369, 13608, 13851]
theorem t16 : l16.all test = true := by decide +kernel
def l17 : List Nat := [13852, 13854, 13855, 14094, 14337, 14580, 14823]
theorem t17 : l17.all test = true := by decide +kernel
def l18 : List Nat := [15066, 15309, 15310, 15311, 15312, 15313, 15314, 15552, 15553, 15795]
theorem t18 : l18.all test = true := by decide +kernel
def l19 : List Nat := [16038, 16039, 16281, 16524, 16767]
theorem t19 : l19.all test = true := by decide +kernel
def l20 : List Nat := [17010, 17253, 17496, 17497, 17498, 17739]
theorem t20 : l20.all test = true := by decide +kernel
def l21 : List Nat := [17740, 17982, 18225, 18226, 18468]
theorem t21 : l21.all test = true := by decide +kernel
def l22 : List Nat := [18711, 18954, 19197]
theorem t22 : l22.all test = true := by decide +kernel
def l23 : List Nat := [19440, 19683, 19684, 19685, 19686, 19687, 19688, 19689, 19690, 19691, 19692, 19693, 19694, 19695, 19696, 19697, 19698, 19699, 19700, 19701, 19702, 19703, 19704, 19705, 19706, 19707, 19708, 19709, 19710, 19711, 19712, 19713, 19714, 19715, 19716, 19717, 19718, 19719, 19720, 19721, 19722, 19723, 19724, 19725, 19726, 19727, 19728, 19729, 19730, 19731, 19732, 19733, 19734, 19735, 19736, 19764, 19765, 19766, 19767, 19768, 19769, 19770, 19771, 19772, 19773]
theorem t23 : l23.all test = true := by decide +kernel
def l24 : List Nat := [19774, 19775, 19776, 19777, 19778, 19779, 19780, 19781, 19782, 19783, 19784, 19785, 19786, 19787, 19788, 19789, 19790, 19791, 19792, 19793, 19794, 19795, 19796, 19797, 19798, 19799, 19800, 19801, 19802, 19803, 19804, 19805, 19806, 19807, 19808, 19809, 19810, 19811, 19812, 19813, 19814, 19815, 19816, 19817, 19926, 19927, 19929, 19930, 19935, 19936, 19938, 19939, 19944, 19945, 19947, 19948, 19953, 19954, 19956, 19957, 19962, 19963, 19965, 19966, 19971, 19972, 19974, 19975, 20007, 20008, 20010, 20011, 20016, 20017, 20019, 20020, 20025, 20026, 20028, 20029, 20034, 20035, 20037, 20038, 20043, 20044, 20046, 20047, 20052, 20053, 20055, 20056]
theorem t24 : l24.all test = true := by decide +kernel
def l25 : List Nat := [20169, 20178, 20187, 20196, 20205, 20214, 20250, 20259, 20268, 20277, 20286, 20295, 20412, 20413, 20415, 20416, 20421, 20422, 20424, 20425, 20439, 20440, 20442, 20443, 20448, 20449, 20451, 20452, 20493, 20494, 20496, 20497, 20502, 20503, 20505, 20506, 20520, 20521, 20523, 20524, 20529, 20530, 20532, 20533, 20655, 20664, 20682, 20691, 20736, 20745, 20763]
theorem t25 : l25.all test = true := by decide +kernel
def l26 : List Nat := [20772, 20898, 20907, 20925, 20934, 20979, 20988, 21006, 21015, 21141, 21168, 21222, 21249, 21384, 21411, 21465, 21492, 21627, 21654]
theorem t26 : l26.all test = true := by decide +kernel
def l27 : List Nat := [21708, 21735, 21870, 21871, 21872, 21873, 21874, 21875, 21879, 21880, 21881, 21882, 21883, 21884, 21951, 21952, 21953, 21954, 21955, 21956, 21960, 21961, 21962, 21963, 21964, 21965, 22113, 22114, 22122, 22123, 22194, 22195, 22203, 22204, 22356, 22365, 22437]
theorem t27 : l27.all test = true := by decide +kernel
def l28 : List Nat := [22446, 22599, 22600, 22680, 22681, 22842, 22923, 23085, 23166]
theorem t28 : l28.all test = true := by decide +kernel
def l29 : List Nat := [23328, 23409, 23571, 23652, 23814, 23895, 24057, 24058]
theorem t29 : l29.all test = true := by decide +kernel
def l30 : List Nat := [24059, 24138, 24139, 24140, 24300, 24301, 24381, 24382, 24543, 24624, 24786, 24787, 24867, 24868]
theorem t30 : l30.all test = true := by decide +kernel
def l31 : List Nat := [25029, 25110, 25272, 25353, 25515, 25596]
theorem t31 : l31.all test = true := by decide +kernel
def l32 : List Nat := [25758, 25839, 26001, 26082, 26244, 26245, 26246, 26247, 26248, 26249, 26250, 26251, 26252, 26253, 26254, 26255, 26256, 26257, 26258]
theorem t32 : l32.all test = true := by decide +kernel
def l33 : List Nat := [26259, 26260, 26261, 26487, 26488, 26490, 26491, 26496, 26497, 26499, 26500, 26730, 26739, 26973, 26974, 26976, 26977]
theorem t33 : l33.all test = true := by decide +kernel
def l34 : List Nat := [27216, 27459, 27702]
theorem t34 : l34.all test = true := by decide +kernel
def l35 : List Nat := [27945, 28188, 28431, 28432, 28433, 28434, 28435, 28436]
theorem t35 : l35.all test = true := by decide +kernel
def l36 : List Nat := [28674, 28675, 28917, 29160, 29161]
theorem t36 : l36.all test = true := by decide +kernel
def l37 : List Nat := [29403, 29646]
theorem t37 : l37.all test = true := by decide +kernel
def l38 : List Nat := [29889, 30132]
theorem t38 : l38.all test = true := by decide +kernel
def l39 : List Nat := [30375, 30618, 30619, 30620, 30861]
theorem t39 : l39.all test = true := by decide +kernel
def l40 : List Nat := [30862, 31104, 31347, 31348]
theorem t40 : l40.all test = true := by decide +kernel
def l41 : List Nat := [31590, 31833]
theorem t41 : l41.all test = true := by decide +kernel
def l42 : List Nat := [32076, 32319]
theorem t42 : l42.all test = true := by decide +kernel
def l43 : List Nat := [32562, 32805, 32806, 32807, 32808, 32809, 32810, 32811, 32812, 32813, 33048, 33049, 33051]
theorem t43 : l43.all test = true := by decide +kernel
def l44 : List Nat := [33052, 33291, 33534, 33535, 33537, 33538, 33777]
theorem t44 : l44.all test = true := by decide +kernel
def l45 : List Nat := [34020, 34263, 34506]
theorem t45 : l45.all test = true := by decide +kernel
def l46 : List Nat := [34749, 34992, 34993, 34994, 34995, 34996, 34997, 35235, 35236]
theorem t46 : l46.all test = true := by decide +kernel
def l47 : List Nat := [35478, 35721, 35722]
theorem t47 : l47.all test = true := by decide +kernel
def l48 : List Nat := [35964, 36207]
theorem t48 : l48.all test = true := by decide +kernel
def l49 : List Nat := [36450, 36693]
theorem t49 : l49.all test = true := by decide +kernel
def l50 : List Nat := [36936, 37179, 37180, 37181, 37422]
theorem t50 : l50.all test = true := by decide +kernel
def l51 : List Nat := [37423, 37665, 37908, 37909]
theorem t51 : l51.all test = true := by decide +kernel
def l52 : List Nat := [38151, 38394]
theorem t52 : l52.all test = true := by decide +kernel
def l53 : List Nat := [38637, 38880]
theorem t53 : l53.all test = true := by decide +kernel
def l54 : List Nat := [39123, 39366, 39367, 39368, 39369, 39370, 39371, 39372, 39373, 39374, 39375, 39376, 39377, 39378, 39379, 39380, 39381, 39382, 39383, 39384, 39385, 39386, 39387, 39388, 39389, 39390, 39391, 39392, 39609]
theorem t54 : l54.all test = true := by decide +kernel
def l55 : List Nat := [39610, 39612, 39613, 39618, 39619, 39621, 39622, 39627, 39628, 39630, 39631, 39852, 39861, 39870, 40095, 40096, 40098, 40099, 40104, 40105, 40107, 40108, 40338, 40347]
theorem t55 : l55.all test = true := by decide +kernel
def l56 : List Nat := [40581, 40590, 40824, 41067]
theorem t56 : l56.all test = true := by decide +kernel
def l57 : List Nat := [41310, 41553, 41554, 41555, 41556, 41557, 41558, 41562, 41563, 41564, 41565, 41566, 41567, 41796, 41797, 41805, 41806, 42039]
theorem t57 : l57.all test = true := by decide +kernel
def l58 : List Nat := [42048, 42282, 42283, 42525]
theorem t58 : l58.all test = true := by decide +kernel
def l59 : List Nat := [42768, 43011, 43254]
theorem t59 : l59.all test = true := by decide +kernel
def l60 : List Nat := [43497, 43740, 43741, 43742, 43983, 43984]
theorem t60 : l60.all test = true := by decide +kernel
def l61 : List Nat := [44226, 44469, 44470, 44712]
theorem t61 : l61.all test = true := by decide +kernel
def l62 : List Nat := [44955, 45198, 45441]
theorem t62 : l62.all test = true := by decide +kernel
def l63 : List Nat := [45684, 45927, 45928, 45929, 45930, 45931, 45932, 45933, 45934, 45935, 45936, 45937, 45938, 45939, 45940, 45941, 45942, 45943, 45944, 46170, 46171, 46173, 46174, 46179]
theorem t63 : l63.all test = true := by decide +kernel
def l64 : List Nat := [46180, 46182, 46183, 46413, 46422, 46656, 46657, 46659, 46660, 46899]
theorem t64 : l64.all test = true := by decide +kernel
def l65 : List Nat := [47142, 47385, 47628]
theorem t65 : l65.all test = true := by decide +kernel
def l66 : List Nat := [47871, 48114, 48115, 48116, 48117, 48118, 48119, 48357, 48358]
theorem t66 : l66.all test = true := by decide +kernel
def l67 : List Nat := [48600, 48843, 48844]
theorem t67 : l67.all test = true := by decide +kernel
def l68 : List Nat := [49086, 49329]
theorem t68 : l68.all test = true := by decide +kernel
def l69 : List Nat := [49572, 49815]
theorem t69 : l69.all test = true := by decide +kernel
def l70 : List Nat := [50058, 50301, 50302, 50303]
theorem t70 : l70.all test = true := by decide +kernel
def l71 : List Nat := [50544, 50545, 50787, 51030]
theorem t71 : l71.all test = true := by decide +kernel
def l72 : List Nat := [51031, 51273]
theorem t72 : l72.all test = true := by decide +kernel
def l73 : List Nat := [51516, 51759]
theorem t73 : l73.all test = true := by decide +kernel
def l74 : List Nat := [52002]
theorem t74 : l74.all test = true := by decide +kernel
def l75 : List Nat := [52245, 52488, 52489, 52490, 52491, 52492, 52493, 52494, 52495, 52496, 52731]
theorem t75 : l75.all test = true := by decide +kernel
def l76 : List Nat := [52732, 52734, 52735, 52974, 53217, 53218, 53220, 53221]
theorem t76 : l76.all test = true := by decide +kernel
def l77 : List Nat := [53460, 53703, 53946]
theorem t77 : l77.all test = true := by decide +kernel
def l78 : List Nat := [54189, 54432, 54675, 54676, 54677, 54678]
theorem t78 : l78.all test = true := by decide +kernel
def l79 : List Nat := [54679, 54680, 54918, 54919, 55161]
theorem t79 : l79.all test = true := by decide +kernel
def l80 : List Nat := [55404, 55405, 55647]
theorem t80 : l80.all test = true := by decide +kernel
def l81 : List Nat := [55890, 56133]
theorem t81 : l81.all test = true := by decide +kernel
def l82 : List Nat := [56376]
theorem t82 : l82.all test = true := by decide +kernel
def l83 : List Nat := [56619, 56862, 56863, 56864]
theorem t83 : l83.all test = true := by decide +kernel
def l84 : List Nat := [57105, 57106, 57348]
theorem t84 : l84.all test = true := by decide +kernel
def l85 : List Nat := [57591, 57592, 57834]
theorem t85 : l85.all test = true := by decide +kernel
def l86 : List Nat := [58077, 58320]
theorem t86 : l86.all test = true := by decide +kernel
def l87 : List Nat := [58563]
theorem t87 : l87.all test = true := by decide +kernel
def l88 : List Nat := [58806]
theorem t88 : l88.all test = true := by decide +kernel
theorem join {l r : List Nat} (a : l.all test = true) (b : r.all test = true) :
    (l ++ r).all test = true := by rw [List.all_append,a,b]; rfl
def listed := ((((((l0 ++ l1) ++ (l2 ++ (l3 ++ l4))) ++ ((l5 ++ (l6 ++ l7)) ++ (l8 ++ (l9 ++ l10)))) ++ (((l11 ++ l12) ++ (l13 ++ (l14 ++ l15))) ++ ((l16 ++ (l17 ++ l18)) ++ (l19 ++ (l20 ++ l21))))) ++ ((((l22 ++ l23) ++ (l24 ++ (l25 ++ l26))) ++ ((l27 ++ (l28 ++ l29)) ++ (l30 ++ (l31 ++ l32)))) ++ (((l33 ++ l34) ++ (l35 ++ (l36 ++ l37))) ++ ((l38 ++ (l39 ++ l40)) ++ (l41 ++ (l42 ++ l43)))))) ++ (((((l44 ++ l45) ++ (l46 ++ (l47 ++ l48))) ++ ((l49 ++ (l50 ++ l51)) ++ (l52 ++ (l53 ++ l54)))) ++ (((l55 ++ l56) ++ (l57 ++ (l58 ++ l59))) ++ ((l60 ++ (l61 ++ l62)) ++ (l63 ++ (l64 ++ l65))))) ++ ((((l66 ++ l67) ++ (l68 ++ (l69 ++ l70))) ++ ((l71 ++ (l72 ++ l73)) ++ (l74 ++ (l75 ++ l76)))) ++ (((l77 ++ (l78 ++ l79)) ++ (l80 ++ (l81 ++ l82))) ++ ((l83 ++ (l84 ++ l85)) ++ (l86 ++ (l87 ++ l88)))))))
theorem cover : listed = (List.range 243).flatMap group := by
  apply eq_of_beq
  decide +kernel
theorem verifiedAll (k : Nat) (hk : k ∈ keys) : test k = true := by
  have h : listed.all test = true := (join (join (join (join (join (join t0 t1) (join t2 (join t3 t4))) (join (join t5 (join t6 t7)) (join t8 (join t9 t10)))) (join (join (join t11 t12) (join t13 (join t14 t15))) (join (join t16 (join t17 t18)) (join t19 (join t20 t21))))) (join (join (join (join t22 t23) (join t24 (join t25 t26))) (join (join t27 (join t28 t29)) (join t30 (join t31 t32)))) (join (join (join t33 t34) (join t35 (join t36 t37))) (join (join t38 (join t39 t40)) (join t41 (join t42 t43)))))) (join (join (join (join (join t44 t45) (join t46 (join t47 t48))) (join (join t49 (join t50 t51)) (join t52 (join t53 t54)))) (join (join (join t55 t56) (join t57 (join t58 t59))) (join (join t60 (join t61 t62)) (join t63 (join t64 t65))))) (join (join (join (join t66 t67) (join t68 (join t69 t70))) (join (join t71 (join t72 t73)) (join t74 (join t75 t76)))) (join (join (join t77 (join t78 t79)) (join t80 (join t81 t82))) (join (join t83 (join t84 t85)) (join t86 (join t87 t88)))))))
  rw [cover] at h
  obtain ⟨s,rfl⟩ := (keys_spec _).mp hk
  exact List.all_eq_true.mp h _ (List.mem_flatMap.mpr ⟨_,List.mem_range.mpr
    (encode_lt (lastCol s)),covers_key s⟩)
#print axioms verifiedAll
end Grid.Encoding.W6.Edges6
