-- Generated from checks/data by checks/emit.py. See AUDIT.md for trust assumptions.
import Cyclic
namespace Cyclic
set_option maxRecDepth 4096
set_option maxHeartbeats 800000

def spring : Table :=
  { wp := 3791685, wm := 5000000, cap5 := 107741387, cap7 := 308375159,
    lin := #[
    211143, 1949846, -1204833, 2691719, 3819045, 790857, 1260502, 4869994, 1835315, 0,
    0, 0, 332672, 3512345, 2299401, -2799305, 327234, 149887],
    quad := #[
    16000000, 16000000, 16000000, -16000000, 16000000, 16000000, -16000000, -16000000, 16000000, 0,
    0, 0, -16000000, -16000000, -16000000, -16000000, -16000000, -16000000],
    prices := #[
    21, 485, 39624, 273193, 355780, 380821, 807101, 1141258, 1283995, 949,
    40088, 202305, 280280, 299617, 644916, 963864, 1084850, 79227, 201961, 278282,
    295853, 523354, 831252, 938526, 203761, 248902, 334444, 478410, 631620, 808237,
    284243, 358426, 440659, 581889, 739980, 422561, 456052, 586736, 732294, 625755,
    657381, 763682, 670050, 756115, 828681, 1414, 40552, 142140, 216088, 230679,
    506188, 813373, 919349, 79691, 146549, 218655, 231309, 402827, 700510, 795584,
    203761, 248902, 334444, 335083, 484560, 654794, 284243, 358426, 308331, 447542,
    602321, 422561, 334744, 463067, 605000, 733035, 766001, 873336, 780775, 868220,
    942052, 118830, 153881, 223849, 234277, 315817, 604604, 690027, 203761, 248902,
    334444, 158261, 305105, 470965, 284243, 358426, 140092, 277876, 430280, 422561,
    177126, 303634, 442800, 421060, 457667, 568133, 478402, 570295, 648464, 0,
    0, 0, 296200, 296200, 296200, 0, 0, 243818, 243818, 243818,
    0, 198154, 198154, 198154, 63270, 46631, 79589, 26017, 54473, 77362,
    0, 0, 197341, 197341, 197341, 0, 157074, 157074, 157074, 159170,
    141154, 172664, 119075, 145919, 166905, 0, 122172, 122172, 122172, 117566,
    100667, 133308, 79731, 107783, 130134, 3367, 2485, 2251, 1604, 1370,
    1136, 723, 489, 255, 20],
    words := #[
    704, 56805347, 71180690, 13659654, 50046240, 31126788, 29580918, 20222120, 48397335, 17789004,
    62339999, 4, 33123840, 4, 4, -3741958, -9479453, 2989823, 53425618, 73252368,
    56415438, -29821586, 4, 12582757, 47137, 2004037, 58279090, 34625188, 4, 4,
    97772135, 28424304, 3128459, 68312406, 81945538, 40880170, 49622875, 27925894, 41559025, 35510847,
    78445533, 55225127, -26741157, 40978881, 44053594, 21548275, 83926047, 53167204, -40829496, -66304525,
    4, -13431160, -33142965, 4, 24375133, 32250527, 51904661, 35524133, 34944283, 3791088,
    -16454367, 4, 19539559, 19407259, 22668459, 28943909, 1406961, -579225, 56471, 140650104,
    108320590, 4, 19693954, 4, 9957159, 8378799, 19734104, 19693954, 2260104, 4,
    4, 8345254, 68353461, 43775533, 95789180, 29134849, 33759949, 20190304, 10094821, 671],
    edge := #[
    -2, 0, -86597888, -42939238, -23432734, 34498633, -65237768, -59629709, 2, -2,
    0, 2, 11142327, -25375521, -3986548, 50151608, 0, 2] }

private theorem springF0 : Span (faceOK spring) 0 27 :=
  segment (faceOK spring) 0 (by decide +kernel)
private theorem springF1 : Span (faceOK spring) 27 54 :=
  segment (faceOK spring) 27 (by decide +kernel)
private theorem springF2 : Span (faceOK spring) 54 81 :=
  segment (faceOK spring) 54 (by decide +kernel)
private theorem springF3 : Span (faceOK spring) 81 108 :=
  segment (faceOK spring) 81 (by decide +kernel)
private theorem springF4 : Span (faceOK spring) 108 135 :=
  segment (faceOK spring) 108 (by decide +kernel)
private theorem springF5 : Span (faceOK spring) 135 162 :=
  segment (faceOK spring) 135 (by decide +kernel)
private theorem springF6 : Span (faceOK spring) 162 189 :=
  segment (faceOK spring) 162 (by decide +kernel)
private theorem springF7 : Span (faceOK spring) 189 216 :=
  segment (faceOK spring) 189 (by decide +kernel)
private theorem springF8 : Span (faceOK spring) 216 243 :=
  segment (faceOK spring) 216 (by decide +kernel)
private theorem springF9 : Span (faceOK spring) 243 270 :=
  segment (faceOK spring) 243 (by decide +kernel)
private theorem springF10 : Span (faceOK spring) 270 297 :=
  segment (faceOK spring) 270 (by decide +kernel)
private theorem springF11 : Span (faceOK spring) 297 324 :=
  segment (faceOK spring) 297 (by decide +kernel)
private theorem springF12 : Span (faceOK spring) 324 351 :=
  segment (faceOK spring) 324 (by decide +kernel)
private theorem springF13 : Span (faceOK spring) 351 378 :=
  segment (faceOK spring) 351 (by decide +kernel)
private theorem springF14 : Span (faceOK spring) 378 405 :=
  segment (faceOK spring) 378 (by decide +kernel)
private theorem springF15 : Span (faceOK spring) 405 432 :=
  segment (faceOK spring) 405 (by decide +kernel)
private theorem springF16 : Span (faceOK spring) 432 459 :=
  segment (faceOK spring) 432 (by decide +kernel)
private theorem springF17 : Span (faceOK spring) 459 486 :=
  segment (faceOK spring) 459 (by decide +kernel)
private theorem springF18 : Span (faceOK spring) 486 513 :=
  segment (faceOK spring) 486 (by decide +kernel)
private theorem springF19 : Span (faceOK spring) 513 540 :=
  segment (faceOK spring) 513 (by decide +kernel)
private theorem springF20 : Span (faceOK spring) 540 567 :=
  segment (faceOK spring) 540 (by decide +kernel)
private theorem springF21 : Span (faceOK spring) 567 594 :=
  segment (faceOK spring) 567 (by decide +kernel)
private theorem springF22 : Span (faceOK spring) 594 621 :=
  segment (faceOK spring) 594 (by decide +kernel)
private theorem springF23 : Span (faceOK spring) 621 648 :=
  segment (faceOK spring) 621 (by decide +kernel)
private theorem springF24 : Span (faceOK spring) 648 675 :=
  segment (faceOK spring) 648 (by decide +kernel)
private theorem springF25 : Span (faceOK spring) 675 702 :=
  segment (faceOK spring) 675 (by decide +kernel)
private theorem springF26 : Span (faceOK spring) 702 729 :=
  segment (faceOK spring) 702 (by decide +kernel)

private theorem springP0 : Span (linkOK spring 5 2 spring.cap5) 0 27 :=
  segment (linkOK spring 5 2 spring.cap5) 0 (by decide +kernel)
private theorem springP1 : Span (linkOK spring 5 2 spring.cap5) 27 54 :=
  segment (linkOK spring 5 2 spring.cap5) 27 (by decide +kernel)
private theorem springP2 : Span (linkOK spring 5 2 spring.cap5) 54 81 :=
  segment (linkOK spring 5 2 spring.cap5) 54 (by decide +kernel)
private theorem springP3 : Span (linkOK spring 5 2 spring.cap5) 81 108 :=
  segment (linkOK spring 5 2 spring.cap5) 81 (by decide +kernel)
private theorem springP4 : Span (linkOK spring 5 2 spring.cap5) 108 135 :=
  segment (linkOK spring 5 2 spring.cap5) 108 (by decide +kernel)
private theorem springP5 : Span (linkOK spring 5 2 spring.cap5) 135 162 :=
  segment (linkOK spring 5 2 spring.cap5) 135 (by decide +kernel)
private theorem springP6 : Span (linkOK spring 5 2 spring.cap5) 162 189 :=
  segment (linkOK spring 5 2 spring.cap5) 162 (by decide +kernel)
private theorem springP7 : Span (linkOK spring 5 2 spring.cap5) 189 216 :=
  segment (linkOK spring 5 2 spring.cap5) 189 (by decide +kernel)
private theorem springP8 : Span (linkOK spring 5 2 spring.cap5) 216 243 :=
  segment (linkOK spring 5 2 spring.cap5) 216 (by decide +kernel)

private theorem springM0 : Span (linkOK spring 7 0 spring.cap7) 0 27 :=
  segment (linkOK spring 7 0 spring.cap7) 0 (by decide +kernel)
private theorem springM1 : Span (linkOK spring 7 0 spring.cap7) 27 54 :=
  segment (linkOK spring 7 0 spring.cap7) 27 (by decide +kernel)
private theorem springM2 : Span (linkOK spring 7 0 spring.cap7) 54 81 :=
  segment (linkOK spring 7 0 spring.cap7) 54 (by decide +kernel)
private theorem springM3 : Span (linkOK spring 7 0 spring.cap7) 81 108 :=
  segment (linkOK spring 7 0 spring.cap7) 81 (by decide +kernel)
private theorem springM4 : Span (linkOK spring 7 0 spring.cap7) 108 135 :=
  segment (linkOK spring 7 0 spring.cap7) 108 (by decide +kernel)
private theorem springM5 : Span (linkOK spring 7 0 spring.cap7) 135 162 :=
  segment (linkOK spring 7 0 spring.cap7) 135 (by decide +kernel)
private theorem springM6 : Span (linkOK spring 7 0 spring.cap7) 162 189 :=
  segment (linkOK spring 7 0 spring.cap7) 162 (by decide +kernel)
private theorem springM7 : Span (linkOK spring 7 0 spring.cap7) 189 216 :=
  segment (linkOK spring 7 0 spring.cap7) 189 (by decide +kernel)
private theorem springM8 : Span (linkOK spring 7 0 spring.cap7) 216 243 :=
  segment (linkOK spring 7 0 spring.cap7) 216 (by decide +kernel)
private theorem springM9 : Span (linkOK spring 7 0 spring.cap7) 243 270 :=
  segment (linkOK spring 7 0 spring.cap7) 243 (by decide +kernel)
private theorem springM10 : Span (linkOK spring 7 0 spring.cap7) 270 297 :=
  segment (linkOK spring 7 0 spring.cap7) 270 (by decide +kernel)
private theorem springM11 : Span (linkOK spring 7 0 spring.cap7) 297 324 :=
  segment (linkOK spring 7 0 spring.cap7) 297 (by decide +kernel)
private theorem springM12 : Span (linkOK spring 7 0 spring.cap7) 324 351 :=
  segment (linkOK spring 7 0 spring.cap7) 324 (by decide +kernel)
private theorem springM13 : Span (linkOK spring 7 0 spring.cap7) 351 378 :=
  segment (linkOK spring 7 0 spring.cap7) 351 (by decide +kernel)
private theorem springM14 : Span (linkOK spring 7 0 spring.cap7) 378 405 :=
  segment (linkOK spring 7 0 spring.cap7) 378 (by decide +kernel)
private theorem springM15 : Span (linkOK spring 7 0 spring.cap7) 405 432 :=
  segment (linkOK spring 7 0 spring.cap7) 405 (by decide +kernel)
private theorem springM16 : Span (linkOK spring 7 0 spring.cap7) 432 459 :=
  segment (linkOK spring 7 0 spring.cap7) 432 (by decide +kernel)
private theorem springM17 : Span (linkOK spring 7 0 spring.cap7) 459 486 :=
  segment (linkOK spring 7 0 spring.cap7) 459 (by decide +kernel)
private theorem springM18 : Span (linkOK spring 7 0 spring.cap7) 486 513 :=
  segment (linkOK spring 7 0 spring.cap7) 486 (by decide +kernel)
private theorem springM19 : Span (linkOK spring 7 0 spring.cap7) 513 540 :=
  segment (linkOK spring 7 0 spring.cap7) 513 (by decide +kernel)
private theorem springM20 : Span (linkOK spring 7 0 spring.cap7) 540 567 :=
  segment (linkOK spring 7 0 spring.cap7) 540 (by decide +kernel)
private theorem springM21 : Span (linkOK spring 7 0 spring.cap7) 567 594 :=
  segment (linkOK spring 7 0 spring.cap7) 567 (by decide +kernel)
private theorem springM22 : Span (linkOK spring 7 0 spring.cap7) 594 621 :=
  segment (linkOK spring 7 0 spring.cap7) 594 (by decide +kernel)
private theorem springM23 : Span (linkOK spring 7 0 spring.cap7) 621 648 :=
  segment (linkOK spring 7 0 spring.cap7) 621 (by decide +kernel)
private theorem springM24 : Span (linkOK spring 7 0 spring.cap7) 648 675 :=
  segment (linkOK spring 7 0 spring.cap7) 648 (by decide +kernel)
private theorem springM25 : Span (linkOK spring 7 0 spring.cap7) 675 702 :=
  segment (linkOK spring 7 0 spring.cap7) 675 (by decide +kernel)
private theorem springM26 : Span (linkOK spring 7 0 spring.cap7) 702 729 :=
  segment (linkOK spring 7 0 spring.cap7) 702 (by decide +kernel)
private theorem springM27 : Span (linkOK spring 7 0 spring.cap7) 729 756 :=
  segment (linkOK spring 7 0 spring.cap7) 729 (by decide +kernel)
private theorem springM28 : Span (linkOK spring 7 0 spring.cap7) 756 783 :=
  segment (linkOK spring 7 0 spring.cap7) 756 (by decide +kernel)
private theorem springM29 : Span (linkOK spring 7 0 spring.cap7) 783 810 :=
  segment (linkOK spring 7 0 spring.cap7) 783 (by decide +kernel)
private theorem springM30 : Span (linkOK spring 7 0 spring.cap7) 810 837 :=
  segment (linkOK spring 7 0 spring.cap7) 810 (by decide +kernel)
private theorem springM31 : Span (linkOK spring 7 0 spring.cap7) 837 864 :=
  segment (linkOK spring 7 0 spring.cap7) 837 (by decide +kernel)
private theorem springM32 : Span (linkOK spring 7 0 spring.cap7) 864 891 :=
  segment (linkOK spring 7 0 spring.cap7) 864 (by decide +kernel)
private theorem springM33 : Span (linkOK spring 7 0 spring.cap7) 891 918 :=
  segment (linkOK spring 7 0 spring.cap7) 891 (by decide +kernel)
private theorem springM34 : Span (linkOK spring 7 0 spring.cap7) 918 945 :=
  segment (linkOK spring 7 0 spring.cap7) 918 (by decide +kernel)
private theorem springM35 : Span (linkOK spring 7 0 spring.cap7) 945 972 :=
  segment (linkOK spring 7 0 spring.cap7) 945 (by decide +kernel)
private theorem springM36 : Span (linkOK spring 7 0 spring.cap7) 972 999 :=
  segment (linkOK spring 7 0 spring.cap7) 972 (by decide +kernel)
private theorem springM37 : Span (linkOK spring 7 0 spring.cap7) 999 1026 :=
  segment (linkOK spring 7 0 spring.cap7) 999 (by decide +kernel)
private theorem springM38 : Span (linkOK spring 7 0 spring.cap7) 1026 1053 :=
  segment (linkOK spring 7 0 spring.cap7) 1026 (by decide +kernel)
private theorem springM39 : Span (linkOK spring 7 0 spring.cap7) 1053 1080 :=
  segment (linkOK spring 7 0 spring.cap7) 1053 (by decide +kernel)
private theorem springM40 : Span (linkOK spring 7 0 spring.cap7) 1080 1107 :=
  segment (linkOK spring 7 0 spring.cap7) 1080 (by decide +kernel)
private theorem springM41 : Span (linkOK spring 7 0 spring.cap7) 1107 1134 :=
  segment (linkOK spring 7 0 spring.cap7) 1107 (by decide +kernel)
private theorem springM42 : Span (linkOK spring 7 0 spring.cap7) 1134 1161 :=
  segment (linkOK spring 7 0 spring.cap7) 1134 (by decide +kernel)
private theorem springM43 : Span (linkOK spring 7 0 spring.cap7) 1161 1188 :=
  segment (linkOK spring 7 0 spring.cap7) 1161 (by decide +kernel)
private theorem springM44 : Span (linkOK spring 7 0 spring.cap7) 1188 1215 :=
  segment (linkOK spring 7 0 spring.cap7) 1188 (by decide +kernel)
private theorem springM45 : Span (linkOK spring 7 0 spring.cap7) 1215 1242 :=
  segment (linkOK spring 7 0 spring.cap7) 1215 (by decide +kernel)
private theorem springM46 : Span (linkOK spring 7 0 spring.cap7) 1242 1269 :=
  segment (linkOK spring 7 0 spring.cap7) 1242 (by decide +kernel)
private theorem springM47 : Span (linkOK spring 7 0 spring.cap7) 1269 1296 :=
  segment (linkOK spring 7 0 spring.cap7) 1269 (by decide +kernel)
private theorem springM48 : Span (linkOK spring 7 0 spring.cap7) 1296 1323 :=
  segment (linkOK spring 7 0 spring.cap7) 1296 (by decide +kernel)
private theorem springM49 : Span (linkOK spring 7 0 spring.cap7) 1323 1350 :=
  segment (linkOK spring 7 0 spring.cap7) 1323 (by decide +kernel)
private theorem springM50 : Span (linkOK spring 7 0 spring.cap7) 1350 1377 :=
  segment (linkOK spring 7 0 spring.cap7) 1350 (by decide +kernel)
private theorem springM51 : Span (linkOK spring 7 0 spring.cap7) 1377 1404 :=
  segment (linkOK spring 7 0 spring.cap7) 1377 (by decide +kernel)
private theorem springM52 : Span (linkOK spring 7 0 spring.cap7) 1404 1431 :=
  segment (linkOK spring 7 0 spring.cap7) 1404 (by decide +kernel)
private theorem springM53 : Span (linkOK spring 7 0 spring.cap7) 1431 1458 :=
  segment (linkOK spring 7 0 spring.cap7) 1431 (by decide +kernel)
private theorem springM54 : Span (linkOK spring 7 0 spring.cap7) 1458 1485 :=
  segment (linkOK spring 7 0 spring.cap7) 1458 (by decide +kernel)
private theorem springM55 : Span (linkOK spring 7 0 spring.cap7) 1485 1512 :=
  segment (linkOK spring 7 0 spring.cap7) 1485 (by decide +kernel)
private theorem springM56 : Span (linkOK spring 7 0 spring.cap7) 1512 1539 :=
  segment (linkOK spring 7 0 spring.cap7) 1512 (by decide +kernel)
private theorem springM57 : Span (linkOK spring 7 0 spring.cap7) 1539 1566 :=
  segment (linkOK spring 7 0 spring.cap7) 1539 (by decide +kernel)
private theorem springM58 : Span (linkOK spring 7 0 spring.cap7) 1566 1593 :=
  segment (linkOK spring 7 0 spring.cap7) 1566 (by decide +kernel)
private theorem springM59 : Span (linkOK spring 7 0 spring.cap7) 1593 1620 :=
  segment (linkOK spring 7 0 spring.cap7) 1593 (by decide +kernel)
private theorem springM60 : Span (linkOK spring 7 0 spring.cap7) 1620 1647 :=
  segment (linkOK spring 7 0 spring.cap7) 1620 (by decide +kernel)
private theorem springM61 : Span (linkOK spring 7 0 spring.cap7) 1647 1674 :=
  segment (linkOK spring 7 0 spring.cap7) 1647 (by decide +kernel)
private theorem springM62 : Span (linkOK spring 7 0 spring.cap7) 1674 1701 :=
  segment (linkOK spring 7 0 spring.cap7) 1674 (by decide +kernel)
private theorem springM63 : Span (linkOK spring 7 0 spring.cap7) 1701 1728 :=
  segment (linkOK spring 7 0 spring.cap7) 1701 (by decide +kernel)
private theorem springM64 : Span (linkOK spring 7 0 spring.cap7) 1728 1755 :=
  segment (linkOK spring 7 0 spring.cap7) 1728 (by decide +kernel)
private theorem springM65 : Span (linkOK spring 7 0 spring.cap7) 1755 1782 :=
  segment (linkOK spring 7 0 spring.cap7) 1755 (by decide +kernel)
private theorem springM66 : Span (linkOK spring 7 0 spring.cap7) 1782 1809 :=
  segment (linkOK spring 7 0 spring.cap7) 1782 (by decide +kernel)
private theorem springM67 : Span (linkOK spring 7 0 spring.cap7) 1809 1836 :=
  segment (linkOK spring 7 0 spring.cap7) 1809 (by decide +kernel)
private theorem springM68 : Span (linkOK spring 7 0 spring.cap7) 1836 1863 :=
  segment (linkOK spring 7 0 spring.cap7) 1836 (by decide +kernel)
private theorem springM69 : Span (linkOK spring 7 0 spring.cap7) 1863 1890 :=
  segment (linkOK spring 7 0 spring.cap7) 1863 (by decide +kernel)
private theorem springM70 : Span (linkOK spring 7 0 spring.cap7) 1890 1917 :=
  segment (linkOK spring 7 0 spring.cap7) 1890 (by decide +kernel)
private theorem springM71 : Span (linkOK spring 7 0 spring.cap7) 1917 1944 :=
  segment (linkOK spring 7 0 spring.cap7) 1917 (by decide +kernel)
private theorem springM72 : Span (linkOK spring 7 0 spring.cap7) 1944 1971 :=
  segment (linkOK spring 7 0 spring.cap7) 1944 (by decide +kernel)
private theorem springM73 : Span (linkOK spring 7 0 spring.cap7) 1971 1998 :=
  segment (linkOK spring 7 0 spring.cap7) 1971 (by decide +kernel)
private theorem springM74 : Span (linkOK spring 7 0 spring.cap7) 1998 2025 :=
  segment (linkOK spring 7 0 spring.cap7) 1998 (by decide +kernel)
private theorem springM75 : Span (linkOK spring 7 0 spring.cap7) 2025 2052 :=
  segment (linkOK spring 7 0 spring.cap7) 2025 (by decide +kernel)
private theorem springM76 : Span (linkOK spring 7 0 spring.cap7) 2052 2079 :=
  segment (linkOK spring 7 0 spring.cap7) 2052 (by decide +kernel)
private theorem springM77 : Span (linkOK spring 7 0 spring.cap7) 2079 2106 :=
  segment (linkOK spring 7 0 spring.cap7) 2079 (by decide +kernel)
private theorem springM78 : Span (linkOK spring 7 0 spring.cap7) 2106 2133 :=
  segment (linkOK spring 7 0 spring.cap7) 2106 (by decide +kernel)
private theorem springM79 : Span (linkOK spring 7 0 spring.cap7) 2133 2160 :=
  segment (linkOK spring 7 0 spring.cap7) 2133 (by decide +kernel)
private theorem springM80 : Span (linkOK spring 7 0 spring.cap7) 2160 2187 :=
  segment (linkOK spring 7 0 spring.cap7) 2160 (by decide +kernel)

theorem springValid : Valid spring :=
  ⟨complete (merge (merge (merge (merge springF0 (merge springF1 springF2)) (merge springF3 (merge springF4 springF5))) (merge (merge springF6 (merge springF7 springF8)) (merge (merge springF9 springF10) (merge springF11 springF12)))) (merge (merge (merge springF13 (merge springF14 springF15)) (merge (merge springF16 springF17) (merge springF18 springF19))) (merge (merge springF20 (merge springF21 springF22)) (merge (merge springF23 springF24) (merge springF25 springF26))))),
   complete (merge (merge (merge springP0 springP1) (merge springP2 springP3)) (merge (merge springP4 springP5) (merge springP6 (merge springP7 springP8)))),
   complete (merge (merge (merge (merge (merge (merge springM0 springM1) (merge springM2 (merge springM3 springM4))) (merge (merge springM5 springM6) (merge springM7 (merge springM8 springM9)))) (merge (merge (merge springM10 springM11) (merge springM12 (merge springM13 springM14))) (merge (merge springM15 springM16) (merge springM17 (merge springM18 springM19))))) (merge (merge (merge (merge springM20 springM21) (merge springM22 (merge springM23 springM24))) (merge (merge springM25 springM26) (merge springM27 (merge springM28 springM29)))) (merge (merge (merge springM30 springM31) (merge springM32 (merge springM33 springM34))) (merge (merge springM35 springM36) (merge springM37 (merge springM38 springM39)))))) (merge (merge (merge (merge (merge springM40 springM41) (merge springM42 (merge springM43 springM44))) (merge (merge springM45 springM46) (merge springM47 (merge springM48 springM49)))) (merge (merge (merge springM50 springM51) (merge springM52 (merge springM53 springM54))) (merge (merge springM55 springM56) (merge springM57 (merge springM58 springM59))))) (merge (merge (merge (merge springM60 springM61) (merge springM62 (merge springM63 springM64))) (merge (merge springM65 springM66) (merge springM67 (merge springM68 springM69)))) (merge (merge (merge springM70 springM71) (merge springM72 (merge springM73 springM74))) (merge (merge springM75 (merge springM76 springM77)) (merge springM78 (merge springM79 springM80)))))))⟩

def universal : Table :=
  { wp := 3710356, wm := 4084250, cap5 := 104999601, cap7 := 217287816,
    lin := #[
    99841, 163555, -1641164, 1042727, 1325299, -150966, 1623042, 2240817, 872152, 0,
    0, 0, 2677355, 1714861, 1069450, -1787189, 51650, 8312],
    quad := #[
    6500000, 6500000, 6500000, -5390217, 6500000, 6500000, 2316883, -3988144, 4293074, 0,
    0, 0, 6500000, -6500000, -6157524, -6500000, -6500000, -6500000],
    prices := #[
    20, 733, 1931, 161077, 225468, 122590, 673862, 984341, 938249, 1445,
    2643, 115976, 177564, 75463, 494483, 794741, 764304, 3842, 114551, 175911,
    73860, 440798, 731674, 668537, 145383, 174368, 207081, 468351, 598542, 701365,
    199335, 225946, 380122, 503215, 596261, 246474, 382280, 499137, 584474, 565287,
    583432, 662518, 588183, 654205, 711481, 2157, 3355, 76809, 135922, 34759,
    335633, 625801, 562709, 4554, 76700, 135137, 34249, 299996, 582674, 513720,
    145383, 174368, 207081, 193755, 323384, 425705, 199335, 225946, 111415, 233208,
    324466, 246474, 122964, 237616, 319949, 637878, 659256, 740849, 668683, 737855,
    798117, 5753, 77342, 134800, 34345, 275188, 552540, 479816, 145383, 174368,
    207081, 169999, 296492, 393258, 199335, 225946, 105264, 225065, 313005, 246474,
    129047, 242115, 321916, 318449, 343564, 428439, 358477, 431877, 496287, 0,
    0, 0, 586462, 586462, 586462, 0, 0, 382554, 382554, 382554,
    0, 337472, 337472, 337472, 64268, 43246, 76559, 10253, 37113, 59519,
    0, 0, 184394, 184394, 184394, 0, 145190, 145190, 145190, 179524,
    156173, 188427, 120001, 145090, 165020, 0, 111228, 111228, 111228, 124959,
    104099, 137374, 70831, 97362, 119153, 592, 407, 402, 221, 216,
    211, 35, 30, 25, 20],
    words := #[
    671, 67374367, 12257109, 8053854, 11109604, 8370271, 35723028, 31031637, 82629087, 11273404,
    51669537, 4, 20193184, 4, 4, 23716583, 2128864, 4, 36412497, 30961221,
    27804571, -25699772, 4, 1596487, 71904, 131821, 44225361, 11243171, 4, 4,
    54547137, 19933504, 24126268, 39342618, 43917639, 42385437, 35208268, 24616880, 28438777, 191771,
    51760454, 48353878, -2230496, 25918930, 24322447, 20999918, 62694318, 52489923, -20694482, -46912932,
    4, -29160094, -46840606, 4, 24417840, 32528478, 56163904, 37014254, 36047604, 18993416,
    3723354, 4, 17100716, 23412833, 18375616, 24157766, 19737, 10487, 10237, 97552875,
    100616342, 4, 3471190, 4, 5615416, 7317128, 18439404, 18060554, 2716454, 4,
    6562821, 8251004, 68878475, 43396840, 104979109, 13141028, 29077094, 18205904, 9102621, 671],
    edge := #[
    -2, 0, -91080065, -7269152, -4503167, 13438952, -63026421, -70402586, 2, -2,
    0, 2, -1241152, -6868350, -3541548, 42363622, 0, 2] }

private theorem universalF0 : Span (faceOK universal) 0 27 :=
  segment (faceOK universal) 0 (by decide +kernel)
private theorem universalF1 : Span (faceOK universal) 27 54 :=
  segment (faceOK universal) 27 (by decide +kernel)
private theorem universalF2 : Span (faceOK universal) 54 81 :=
  segment (faceOK universal) 54 (by decide +kernel)
private theorem universalF3 : Span (faceOK universal) 81 108 :=
  segment (faceOK universal) 81 (by decide +kernel)
private theorem universalF4 : Span (faceOK universal) 108 135 :=
  segment (faceOK universal) 108 (by decide +kernel)
private theorem universalF5 : Span (faceOK universal) 135 162 :=
  segment (faceOK universal) 135 (by decide +kernel)
private theorem universalF6 : Span (faceOK universal) 162 189 :=
  segment (faceOK universal) 162 (by decide +kernel)
private theorem universalF7 : Span (faceOK universal) 189 216 :=
  segment (faceOK universal) 189 (by decide +kernel)
private theorem universalF8 : Span (faceOK universal) 216 243 :=
  segment (faceOK universal) 216 (by decide +kernel)
private theorem universalF9 : Span (faceOK universal) 243 270 :=
  segment (faceOK universal) 243 (by decide +kernel)
private theorem universalF10 : Span (faceOK universal) 270 297 :=
  segment (faceOK universal) 270 (by decide +kernel)
private theorem universalF11 : Span (faceOK universal) 297 324 :=
  segment (faceOK universal) 297 (by decide +kernel)
private theorem universalF12 : Span (faceOK universal) 324 351 :=
  segment (faceOK universal) 324 (by decide +kernel)
private theorem universalF13 : Span (faceOK universal) 351 378 :=
  segment (faceOK universal) 351 (by decide +kernel)
private theorem universalF14 : Span (faceOK universal) 378 405 :=
  segment (faceOK universal) 378 (by decide +kernel)
private theorem universalF15 : Span (faceOK universal) 405 432 :=
  segment (faceOK universal) 405 (by decide +kernel)
private theorem universalF16 : Span (faceOK universal) 432 459 :=
  segment (faceOK universal) 432 (by decide +kernel)
private theorem universalF17 : Span (faceOK universal) 459 486 :=
  segment (faceOK universal) 459 (by decide +kernel)
private theorem universalF18 : Span (faceOK universal) 486 513 :=
  segment (faceOK universal) 486 (by decide +kernel)
private theorem universalF19 : Span (faceOK universal) 513 540 :=
  segment (faceOK universal) 513 (by decide +kernel)
private theorem universalF20 : Span (faceOK universal) 540 567 :=
  segment (faceOK universal) 540 (by decide +kernel)
private theorem universalF21 : Span (faceOK universal) 567 594 :=
  segment (faceOK universal) 567 (by decide +kernel)
private theorem universalF22 : Span (faceOK universal) 594 621 :=
  segment (faceOK universal) 594 (by decide +kernel)
private theorem universalF23 : Span (faceOK universal) 621 648 :=
  segment (faceOK universal) 621 (by decide +kernel)
private theorem universalF24 : Span (faceOK universal) 648 675 :=
  segment (faceOK universal) 648 (by decide +kernel)
private theorem universalF25 : Span (faceOK universal) 675 702 :=
  segment (faceOK universal) 675 (by decide +kernel)
private theorem universalF26 : Span (faceOK universal) 702 729 :=
  segment (faceOK universal) 702 (by decide +kernel)

private theorem universalP0 : Span (linkOK universal 5 2 universal.cap5) 0 27 :=
  segment (linkOK universal 5 2 universal.cap5) 0 (by decide +kernel)
private theorem universalP1 : Span (linkOK universal 5 2 universal.cap5) 27 54 :=
  segment (linkOK universal 5 2 universal.cap5) 27 (by decide +kernel)
private theorem universalP2 : Span (linkOK universal 5 2 universal.cap5) 54 81 :=
  segment (linkOK universal 5 2 universal.cap5) 54 (by decide +kernel)
private theorem universalP3 : Span (linkOK universal 5 2 universal.cap5) 81 108 :=
  segment (linkOK universal 5 2 universal.cap5) 81 (by decide +kernel)
private theorem universalP4 : Span (linkOK universal 5 2 universal.cap5) 108 135 :=
  segment (linkOK universal 5 2 universal.cap5) 108 (by decide +kernel)
private theorem universalP5 : Span (linkOK universal 5 2 universal.cap5) 135 162 :=
  segment (linkOK universal 5 2 universal.cap5) 135 (by decide +kernel)
private theorem universalP6 : Span (linkOK universal 5 2 universal.cap5) 162 189 :=
  segment (linkOK universal 5 2 universal.cap5) 162 (by decide +kernel)
private theorem universalP7 : Span (linkOK universal 5 2 universal.cap5) 189 216 :=
  segment (linkOK universal 5 2 universal.cap5) 189 (by decide +kernel)
private theorem universalP8 : Span (linkOK universal 5 2 universal.cap5) 216 243 :=
  segment (linkOK universal 5 2 universal.cap5) 216 (by decide +kernel)

private theorem universalM0 : Span (linkOK universal 7 0 universal.cap7) 0 27 :=
  segment (linkOK universal 7 0 universal.cap7) 0 (by decide +kernel)
private theorem universalM1 : Span (linkOK universal 7 0 universal.cap7) 27 54 :=
  segment (linkOK universal 7 0 universal.cap7) 27 (by decide +kernel)
private theorem universalM2 : Span (linkOK universal 7 0 universal.cap7) 54 81 :=
  segment (linkOK universal 7 0 universal.cap7) 54 (by decide +kernel)
private theorem universalM3 : Span (linkOK universal 7 0 universal.cap7) 81 108 :=
  segment (linkOK universal 7 0 universal.cap7) 81 (by decide +kernel)
private theorem universalM4 : Span (linkOK universal 7 0 universal.cap7) 108 135 :=
  segment (linkOK universal 7 0 universal.cap7) 108 (by decide +kernel)
private theorem universalM5 : Span (linkOK universal 7 0 universal.cap7) 135 162 :=
  segment (linkOK universal 7 0 universal.cap7) 135 (by decide +kernel)
private theorem universalM6 : Span (linkOK universal 7 0 universal.cap7) 162 189 :=
  segment (linkOK universal 7 0 universal.cap7) 162 (by decide +kernel)
private theorem universalM7 : Span (linkOK universal 7 0 universal.cap7) 189 216 :=
  segment (linkOK universal 7 0 universal.cap7) 189 (by decide +kernel)
private theorem universalM8 : Span (linkOK universal 7 0 universal.cap7) 216 243 :=
  segment (linkOK universal 7 0 universal.cap7) 216 (by decide +kernel)
private theorem universalM9 : Span (linkOK universal 7 0 universal.cap7) 243 270 :=
  segment (linkOK universal 7 0 universal.cap7) 243 (by decide +kernel)
private theorem universalM10 : Span (linkOK universal 7 0 universal.cap7) 270 297 :=
  segment (linkOK universal 7 0 universal.cap7) 270 (by decide +kernel)
private theorem universalM11 : Span (linkOK universal 7 0 universal.cap7) 297 324 :=
  segment (linkOK universal 7 0 universal.cap7) 297 (by decide +kernel)
private theorem universalM12 : Span (linkOK universal 7 0 universal.cap7) 324 351 :=
  segment (linkOK universal 7 0 universal.cap7) 324 (by decide +kernel)
private theorem universalM13 : Span (linkOK universal 7 0 universal.cap7) 351 378 :=
  segment (linkOK universal 7 0 universal.cap7) 351 (by decide +kernel)
private theorem universalM14 : Span (linkOK universal 7 0 universal.cap7) 378 405 :=
  segment (linkOK universal 7 0 universal.cap7) 378 (by decide +kernel)
private theorem universalM15 : Span (linkOK universal 7 0 universal.cap7) 405 432 :=
  segment (linkOK universal 7 0 universal.cap7) 405 (by decide +kernel)
private theorem universalM16 : Span (linkOK universal 7 0 universal.cap7) 432 459 :=
  segment (linkOK universal 7 0 universal.cap7) 432 (by decide +kernel)
private theorem universalM17 : Span (linkOK universal 7 0 universal.cap7) 459 486 :=
  segment (linkOK universal 7 0 universal.cap7) 459 (by decide +kernel)
private theorem universalM18 : Span (linkOK universal 7 0 universal.cap7) 486 513 :=
  segment (linkOK universal 7 0 universal.cap7) 486 (by decide +kernel)
private theorem universalM19 : Span (linkOK universal 7 0 universal.cap7) 513 540 :=
  segment (linkOK universal 7 0 universal.cap7) 513 (by decide +kernel)
private theorem universalM20 : Span (linkOK universal 7 0 universal.cap7) 540 567 :=
  segment (linkOK universal 7 0 universal.cap7) 540 (by decide +kernel)
private theorem universalM21 : Span (linkOK universal 7 0 universal.cap7) 567 594 :=
  segment (linkOK universal 7 0 universal.cap7) 567 (by decide +kernel)
private theorem universalM22 : Span (linkOK universal 7 0 universal.cap7) 594 621 :=
  segment (linkOK universal 7 0 universal.cap7) 594 (by decide +kernel)
private theorem universalM23 : Span (linkOK universal 7 0 universal.cap7) 621 648 :=
  segment (linkOK universal 7 0 universal.cap7) 621 (by decide +kernel)
private theorem universalM24 : Span (linkOK universal 7 0 universal.cap7) 648 675 :=
  segment (linkOK universal 7 0 universal.cap7) 648 (by decide +kernel)
private theorem universalM25 : Span (linkOK universal 7 0 universal.cap7) 675 702 :=
  segment (linkOK universal 7 0 universal.cap7) 675 (by decide +kernel)
private theorem universalM26 : Span (linkOK universal 7 0 universal.cap7) 702 729 :=
  segment (linkOK universal 7 0 universal.cap7) 702 (by decide +kernel)
private theorem universalM27 : Span (linkOK universal 7 0 universal.cap7) 729 756 :=
  segment (linkOK universal 7 0 universal.cap7) 729 (by decide +kernel)
private theorem universalM28 : Span (linkOK universal 7 0 universal.cap7) 756 783 :=
  segment (linkOK universal 7 0 universal.cap7) 756 (by decide +kernel)
private theorem universalM29 : Span (linkOK universal 7 0 universal.cap7) 783 810 :=
  segment (linkOK universal 7 0 universal.cap7) 783 (by decide +kernel)
private theorem universalM30 : Span (linkOK universal 7 0 universal.cap7) 810 837 :=
  segment (linkOK universal 7 0 universal.cap7) 810 (by decide +kernel)
private theorem universalM31 : Span (linkOK universal 7 0 universal.cap7) 837 864 :=
  segment (linkOK universal 7 0 universal.cap7) 837 (by decide +kernel)
private theorem universalM32 : Span (linkOK universal 7 0 universal.cap7) 864 891 :=
  segment (linkOK universal 7 0 universal.cap7) 864 (by decide +kernel)
private theorem universalM33 : Span (linkOK universal 7 0 universal.cap7) 891 918 :=
  segment (linkOK universal 7 0 universal.cap7) 891 (by decide +kernel)
private theorem universalM34 : Span (linkOK universal 7 0 universal.cap7) 918 945 :=
  segment (linkOK universal 7 0 universal.cap7) 918 (by decide +kernel)
private theorem universalM35 : Span (linkOK universal 7 0 universal.cap7) 945 972 :=
  segment (linkOK universal 7 0 universal.cap7) 945 (by decide +kernel)
private theorem universalM36 : Span (linkOK universal 7 0 universal.cap7) 972 999 :=
  segment (linkOK universal 7 0 universal.cap7) 972 (by decide +kernel)
private theorem universalM37 : Span (linkOK universal 7 0 universal.cap7) 999 1026 :=
  segment (linkOK universal 7 0 universal.cap7) 999 (by decide +kernel)
private theorem universalM38 : Span (linkOK universal 7 0 universal.cap7) 1026 1053 :=
  segment (linkOK universal 7 0 universal.cap7) 1026 (by decide +kernel)
private theorem universalM39 : Span (linkOK universal 7 0 universal.cap7) 1053 1080 :=
  segment (linkOK universal 7 0 universal.cap7) 1053 (by decide +kernel)
private theorem universalM40 : Span (linkOK universal 7 0 universal.cap7) 1080 1107 :=
  segment (linkOK universal 7 0 universal.cap7) 1080 (by decide +kernel)
private theorem universalM41 : Span (linkOK universal 7 0 universal.cap7) 1107 1134 :=
  segment (linkOK universal 7 0 universal.cap7) 1107 (by decide +kernel)
private theorem universalM42 : Span (linkOK universal 7 0 universal.cap7) 1134 1161 :=
  segment (linkOK universal 7 0 universal.cap7) 1134 (by decide +kernel)
private theorem universalM43 : Span (linkOK universal 7 0 universal.cap7) 1161 1188 :=
  segment (linkOK universal 7 0 universal.cap7) 1161 (by decide +kernel)
private theorem universalM44 : Span (linkOK universal 7 0 universal.cap7) 1188 1215 :=
  segment (linkOK universal 7 0 universal.cap7) 1188 (by decide +kernel)
private theorem universalM45 : Span (linkOK universal 7 0 universal.cap7) 1215 1242 :=
  segment (linkOK universal 7 0 universal.cap7) 1215 (by decide +kernel)
private theorem universalM46 : Span (linkOK universal 7 0 universal.cap7) 1242 1269 :=
  segment (linkOK universal 7 0 universal.cap7) 1242 (by decide +kernel)
private theorem universalM47 : Span (linkOK universal 7 0 universal.cap7) 1269 1296 :=
  segment (linkOK universal 7 0 universal.cap7) 1269 (by decide +kernel)
private theorem universalM48 : Span (linkOK universal 7 0 universal.cap7) 1296 1323 :=
  segment (linkOK universal 7 0 universal.cap7) 1296 (by decide +kernel)
private theorem universalM49 : Span (linkOK universal 7 0 universal.cap7) 1323 1350 :=
  segment (linkOK universal 7 0 universal.cap7) 1323 (by decide +kernel)
private theorem universalM50 : Span (linkOK universal 7 0 universal.cap7) 1350 1377 :=
  segment (linkOK universal 7 0 universal.cap7) 1350 (by decide +kernel)
private theorem universalM51 : Span (linkOK universal 7 0 universal.cap7) 1377 1404 :=
  segment (linkOK universal 7 0 universal.cap7) 1377 (by decide +kernel)
private theorem universalM52 : Span (linkOK universal 7 0 universal.cap7) 1404 1431 :=
  segment (linkOK universal 7 0 universal.cap7) 1404 (by decide +kernel)
private theorem universalM53 : Span (linkOK universal 7 0 universal.cap7) 1431 1458 :=
  segment (linkOK universal 7 0 universal.cap7) 1431 (by decide +kernel)
private theorem universalM54 : Span (linkOK universal 7 0 universal.cap7) 1458 1485 :=
  segment (linkOK universal 7 0 universal.cap7) 1458 (by decide +kernel)
private theorem universalM55 : Span (linkOK universal 7 0 universal.cap7) 1485 1512 :=
  segment (linkOK universal 7 0 universal.cap7) 1485 (by decide +kernel)
private theorem universalM56 : Span (linkOK universal 7 0 universal.cap7) 1512 1539 :=
  segment (linkOK universal 7 0 universal.cap7) 1512 (by decide +kernel)
private theorem universalM57 : Span (linkOK universal 7 0 universal.cap7) 1539 1566 :=
  segment (linkOK universal 7 0 universal.cap7) 1539 (by decide +kernel)
private theorem universalM58 : Span (linkOK universal 7 0 universal.cap7) 1566 1593 :=
  segment (linkOK universal 7 0 universal.cap7) 1566 (by decide +kernel)
private theorem universalM59 : Span (linkOK universal 7 0 universal.cap7) 1593 1620 :=
  segment (linkOK universal 7 0 universal.cap7) 1593 (by decide +kernel)
private theorem universalM60 : Span (linkOK universal 7 0 universal.cap7) 1620 1647 :=
  segment (linkOK universal 7 0 universal.cap7) 1620 (by decide +kernel)
private theorem universalM61 : Span (linkOK universal 7 0 universal.cap7) 1647 1674 :=
  segment (linkOK universal 7 0 universal.cap7) 1647 (by decide +kernel)
private theorem universalM62 : Span (linkOK universal 7 0 universal.cap7) 1674 1701 :=
  segment (linkOK universal 7 0 universal.cap7) 1674 (by decide +kernel)
private theorem universalM63 : Span (linkOK universal 7 0 universal.cap7) 1701 1728 :=
  segment (linkOK universal 7 0 universal.cap7) 1701 (by decide +kernel)
private theorem universalM64 : Span (linkOK universal 7 0 universal.cap7) 1728 1755 :=
  segment (linkOK universal 7 0 universal.cap7) 1728 (by decide +kernel)
private theorem universalM65 : Span (linkOK universal 7 0 universal.cap7) 1755 1782 :=
  segment (linkOK universal 7 0 universal.cap7) 1755 (by decide +kernel)
private theorem universalM66 : Span (linkOK universal 7 0 universal.cap7) 1782 1809 :=
  segment (linkOK universal 7 0 universal.cap7) 1782 (by decide +kernel)
private theorem universalM67 : Span (linkOK universal 7 0 universal.cap7) 1809 1836 :=
  segment (linkOK universal 7 0 universal.cap7) 1809 (by decide +kernel)
private theorem universalM68 : Span (linkOK universal 7 0 universal.cap7) 1836 1863 :=
  segment (linkOK universal 7 0 universal.cap7) 1836 (by decide +kernel)
private theorem universalM69 : Span (linkOK universal 7 0 universal.cap7) 1863 1890 :=
  segment (linkOK universal 7 0 universal.cap7) 1863 (by decide +kernel)
private theorem universalM70 : Span (linkOK universal 7 0 universal.cap7) 1890 1917 :=
  segment (linkOK universal 7 0 universal.cap7) 1890 (by decide +kernel)
private theorem universalM71 : Span (linkOK universal 7 0 universal.cap7) 1917 1944 :=
  segment (linkOK universal 7 0 universal.cap7) 1917 (by decide +kernel)
private theorem universalM72 : Span (linkOK universal 7 0 universal.cap7) 1944 1971 :=
  segment (linkOK universal 7 0 universal.cap7) 1944 (by decide +kernel)
private theorem universalM73 : Span (linkOK universal 7 0 universal.cap7) 1971 1998 :=
  segment (linkOK universal 7 0 universal.cap7) 1971 (by decide +kernel)
private theorem universalM74 : Span (linkOK universal 7 0 universal.cap7) 1998 2025 :=
  segment (linkOK universal 7 0 universal.cap7) 1998 (by decide +kernel)
private theorem universalM75 : Span (linkOK universal 7 0 universal.cap7) 2025 2052 :=
  segment (linkOK universal 7 0 universal.cap7) 2025 (by decide +kernel)
private theorem universalM76 : Span (linkOK universal 7 0 universal.cap7) 2052 2079 :=
  segment (linkOK universal 7 0 universal.cap7) 2052 (by decide +kernel)
private theorem universalM77 : Span (linkOK universal 7 0 universal.cap7) 2079 2106 :=
  segment (linkOK universal 7 0 universal.cap7) 2079 (by decide +kernel)
private theorem universalM78 : Span (linkOK universal 7 0 universal.cap7) 2106 2133 :=
  segment (linkOK universal 7 0 universal.cap7) 2106 (by decide +kernel)
private theorem universalM79 : Span (linkOK universal 7 0 universal.cap7) 2133 2160 :=
  segment (linkOK universal 7 0 universal.cap7) 2133 (by decide +kernel)
private theorem universalM80 : Span (linkOK universal 7 0 universal.cap7) 2160 2187 :=
  segment (linkOK universal 7 0 universal.cap7) 2160 (by decide +kernel)

theorem universalValid : Valid universal :=
  ⟨complete (merge (merge (merge (merge universalF0 (merge universalF1 universalF2)) (merge universalF3 (merge universalF4 universalF5))) (merge (merge universalF6 (merge universalF7 universalF8)) (merge (merge universalF9 universalF10) (merge universalF11 universalF12)))) (merge (merge (merge universalF13 (merge universalF14 universalF15)) (merge (merge universalF16 universalF17) (merge universalF18 universalF19))) (merge (merge universalF20 (merge universalF21 universalF22)) (merge (merge universalF23 universalF24) (merge universalF25 universalF26))))),
   complete (merge (merge (merge universalP0 universalP1) (merge universalP2 universalP3)) (merge (merge universalP4 universalP5) (merge universalP6 (merge universalP7 universalP8)))),
   complete (merge (merge (merge (merge (merge (merge universalM0 universalM1) (merge universalM2 (merge universalM3 universalM4))) (merge (merge universalM5 universalM6) (merge universalM7 (merge universalM8 universalM9)))) (merge (merge (merge universalM10 universalM11) (merge universalM12 (merge universalM13 universalM14))) (merge (merge universalM15 universalM16) (merge universalM17 (merge universalM18 universalM19))))) (merge (merge (merge (merge universalM20 universalM21) (merge universalM22 (merge universalM23 universalM24))) (merge (merge universalM25 universalM26) (merge universalM27 (merge universalM28 universalM29)))) (merge (merge (merge universalM30 universalM31) (merge universalM32 (merge universalM33 universalM34))) (merge (merge universalM35 universalM36) (merge universalM37 (merge universalM38 universalM39)))))) (merge (merge (merge (merge (merge universalM40 universalM41) (merge universalM42 (merge universalM43 universalM44))) (merge (merge universalM45 universalM46) (merge universalM47 (merge universalM48 universalM49)))) (merge (merge (merge universalM50 universalM51) (merge universalM52 (merge universalM53 universalM54))) (merge (merge universalM55 universalM56) (merge universalM57 (merge universalM58 universalM59))))) (merge (merge (merge (merge universalM60 universalM61) (merge universalM62 (merge universalM63 universalM64))) (merge (merge universalM65 universalM66) (merge universalM67 (merge universalM68 universalM69)))) (merge (merge (merge universalM70 universalM71) (merge universalM72 (merge universalM73 universalM74))) (merge (merge universalM75 (merge universalM76 universalM77)) (merge universalM78 (merge universalM79 universalM80)))))))⟩

def lengths : Table :=
  { wp := 3896314, wm := 4654929, cap5 := 116967009, cap7 := 278852252,
    lin := #[
    -9999, 85250, -1966218, 1409748, 1448605, -539927, 1832172, 2400134, 1680102, 0,
    0, 0, 2767954, 1163345, 1124213, -1671176, 11279, 26041],
    quad := #[
    8000000, 8000000, 8000000, 3758952, 8000000, 8000000, 2208069, -3453923, -6762814, 0,
    0, 0, 5688964, -8000000, -3741465, -8000000, -8000000, -8000000],
    prices := #[
    7, 20, 916, 213046, 297262, 184190, 821815, 1193654, 1185811, 32,
    928, 150834, 230494, 113937, 585273, 940637, 910378, 1824, 151616, 233115,
    118786, 521953, 864855, 818622, 191231, 228303, 249238, 571595, 757610, 857420,
    257794, 268474, 461084, 635495, 721219, 269893, 477986, 643472, 718428, 687094,
    700329, 800497, 688934, 779554, 854805, 45, 941, 98730, 173684, 54562,
    382770, 723085, 675456, 1837, 98976, 173599, 54600, 344149, 675436, 617651,
    191231, 228303, 249238, 239971, 424395, 522340, 257794, 268474, 140197, 312300,
    395094, 269893, 167687, 331368, 404009, 643956, 666644, 768694, 662613, 756391,
    839790, 2733, 99668, 173519, 121783, 317352, 642405, 578370, 191231, 228303,
    249238, 243125, 423493, 514940, 257794, 268474, 163309, 333015, 412272, 269893,
    200334, 362975, 434110, 356671, 385151, 488084, 385807, 481434, 569137, 0,
    0, 0, 667855, 667855, 667855, 0, 0, 432006, 432006, 432006,
    0, 380714, 380714, 380714, 59362, 57613, 85489, 54616, 79189, 98868,
    0, 0, 204235, 204235, 204235, 0, 160359, 160359, 160359, 134711,
    133880, 163586, 132420, 159570, 181678, 0, 122514, 122514, 122514, 71479,
    71077, 102104, 70353, 99461, 123755, 55, 124, 39, 193, 108,
    23, 262, 177, 92, 7],
    words := #[
    239, 77943283, 34338209, 10652306, 14498056, 44182247, 29394060, 26764600, 74964892, 14863106,
    68131118, 6, 34095083, 6, 6, -20377718, -24510432, 6, 47593860, 85165583,
    67781347, -24790224, 6, 10205006, 1506, 46306, 50882053, 47874797, 6, 6,
    62466294, 25779406, 6047435, 63627459, 77107798, 20537265, 44834624, 22872536, 36352874, 91106,
    95464636, 56633517, -27741165, 38320609, 39836036, 23393399, 88843142, 58482571, -42056344, -70417326,
    6, -25327871, -49828907, 6, 27287288, 33522203, 57182670, 38399188, 36787638, 3633223,
    -14769062, 6, 23010441, 22822241, 21529341, 27014891, 1839, 5289, 1039, 146505106,
    116961687, 6, 19553556, 6, 7854091, 6881721, 20423506, 19553556, 3355456, 6,
    6, 9083906, 77859870, 48840138, 108587914, 27388771, 35660336, 19286706, 9643239, 239],
    edge := #[
    -3, 0, -100353274, -9561553, -39198841, 27365238, -60017012, -72350342, 3, -3,
    0, 3, -4801421, -22043768, -3517647, 44142967, 0, 3] }

private theorem lengthsF0 : Span (faceOK lengths) 0 27 :=
  segment (faceOK lengths) 0 (by decide +kernel)
private theorem lengthsF1 : Span (faceOK lengths) 27 54 :=
  segment (faceOK lengths) 27 (by decide +kernel)
private theorem lengthsF2 : Span (faceOK lengths) 54 81 :=
  segment (faceOK lengths) 54 (by decide +kernel)
private theorem lengthsF3 : Span (faceOK lengths) 81 108 :=
  segment (faceOK lengths) 81 (by decide +kernel)
private theorem lengthsF4 : Span (faceOK lengths) 108 135 :=
  segment (faceOK lengths) 108 (by decide +kernel)
private theorem lengthsF5 : Span (faceOK lengths) 135 162 :=
  segment (faceOK lengths) 135 (by decide +kernel)
private theorem lengthsF6 : Span (faceOK lengths) 162 189 :=
  segment (faceOK lengths) 162 (by decide +kernel)
private theorem lengthsF7 : Span (faceOK lengths) 189 216 :=
  segment (faceOK lengths) 189 (by decide +kernel)
private theorem lengthsF8 : Span (faceOK lengths) 216 243 :=
  segment (faceOK lengths) 216 (by decide +kernel)
private theorem lengthsF9 : Span (faceOK lengths) 243 270 :=
  segment (faceOK lengths) 243 (by decide +kernel)
private theorem lengthsF10 : Span (faceOK lengths) 270 297 :=
  segment (faceOK lengths) 270 (by decide +kernel)
private theorem lengthsF11 : Span (faceOK lengths) 297 324 :=
  segment (faceOK lengths) 297 (by decide +kernel)
private theorem lengthsF12 : Span (faceOK lengths) 324 351 :=
  segment (faceOK lengths) 324 (by decide +kernel)
private theorem lengthsF13 : Span (faceOK lengths) 351 378 :=
  segment (faceOK lengths) 351 (by decide +kernel)
private theorem lengthsF14 : Span (faceOK lengths) 378 405 :=
  segment (faceOK lengths) 378 (by decide +kernel)
private theorem lengthsF15 : Span (faceOK lengths) 405 432 :=
  segment (faceOK lengths) 405 (by decide +kernel)
private theorem lengthsF16 : Span (faceOK lengths) 432 459 :=
  segment (faceOK lengths) 432 (by decide +kernel)
private theorem lengthsF17 : Span (faceOK lengths) 459 486 :=
  segment (faceOK lengths) 459 (by decide +kernel)
private theorem lengthsF18 : Span (faceOK lengths) 486 513 :=
  segment (faceOK lengths) 486 (by decide +kernel)
private theorem lengthsF19 : Span (faceOK lengths) 513 540 :=
  segment (faceOK lengths) 513 (by decide +kernel)
private theorem lengthsF20 : Span (faceOK lengths) 540 567 :=
  segment (faceOK lengths) 540 (by decide +kernel)
private theorem lengthsF21 : Span (faceOK lengths) 567 594 :=
  segment (faceOK lengths) 567 (by decide +kernel)
private theorem lengthsF22 : Span (faceOK lengths) 594 621 :=
  segment (faceOK lengths) 594 (by decide +kernel)
private theorem lengthsF23 : Span (faceOK lengths) 621 648 :=
  segment (faceOK lengths) 621 (by decide +kernel)
private theorem lengthsF24 : Span (faceOK lengths) 648 675 :=
  segment (faceOK lengths) 648 (by decide +kernel)
private theorem lengthsF25 : Span (faceOK lengths) 675 702 :=
  segment (faceOK lengths) 675 (by decide +kernel)
private theorem lengthsF26 : Span (faceOK lengths) 702 729 :=
  segment (faceOK lengths) 702 (by decide +kernel)

private theorem lengthsP0 : Span (linkOK lengths 5 2 lengths.cap5) 0 27 :=
  segment (linkOK lengths 5 2 lengths.cap5) 0 (by decide +kernel)
private theorem lengthsP1 : Span (linkOK lengths 5 2 lengths.cap5) 27 54 :=
  segment (linkOK lengths 5 2 lengths.cap5) 27 (by decide +kernel)
private theorem lengthsP2 : Span (linkOK lengths 5 2 lengths.cap5) 54 81 :=
  segment (linkOK lengths 5 2 lengths.cap5) 54 (by decide +kernel)
private theorem lengthsP3 : Span (linkOK lengths 5 2 lengths.cap5) 81 108 :=
  segment (linkOK lengths 5 2 lengths.cap5) 81 (by decide +kernel)
private theorem lengthsP4 : Span (linkOK lengths 5 2 lengths.cap5) 108 135 :=
  segment (linkOK lengths 5 2 lengths.cap5) 108 (by decide +kernel)
private theorem lengthsP5 : Span (linkOK lengths 5 2 lengths.cap5) 135 162 :=
  segment (linkOK lengths 5 2 lengths.cap5) 135 (by decide +kernel)
private theorem lengthsP6 : Span (linkOK lengths 5 2 lengths.cap5) 162 189 :=
  segment (linkOK lengths 5 2 lengths.cap5) 162 (by decide +kernel)
private theorem lengthsP7 : Span (linkOK lengths 5 2 lengths.cap5) 189 216 :=
  segment (linkOK lengths 5 2 lengths.cap5) 189 (by decide +kernel)
private theorem lengthsP8 : Span (linkOK lengths 5 2 lengths.cap5) 216 243 :=
  segment (linkOK lengths 5 2 lengths.cap5) 216 (by decide +kernel)

private theorem lengthsM0 : Span (linkOK lengths 7 0 lengths.cap7) 0 27 :=
  segment (linkOK lengths 7 0 lengths.cap7) 0 (by decide +kernel)
private theorem lengthsM1 : Span (linkOK lengths 7 0 lengths.cap7) 27 54 :=
  segment (linkOK lengths 7 0 lengths.cap7) 27 (by decide +kernel)
private theorem lengthsM2 : Span (linkOK lengths 7 0 lengths.cap7) 54 81 :=
  segment (linkOK lengths 7 0 lengths.cap7) 54 (by decide +kernel)
private theorem lengthsM3 : Span (linkOK lengths 7 0 lengths.cap7) 81 108 :=
  segment (linkOK lengths 7 0 lengths.cap7) 81 (by decide +kernel)
private theorem lengthsM4 : Span (linkOK lengths 7 0 lengths.cap7) 108 135 :=
  segment (linkOK lengths 7 0 lengths.cap7) 108 (by decide +kernel)
private theorem lengthsM5 : Span (linkOK lengths 7 0 lengths.cap7) 135 162 :=
  segment (linkOK lengths 7 0 lengths.cap7) 135 (by decide +kernel)
private theorem lengthsM6 : Span (linkOK lengths 7 0 lengths.cap7) 162 189 :=
  segment (linkOK lengths 7 0 lengths.cap7) 162 (by decide +kernel)
private theorem lengthsM7 : Span (linkOK lengths 7 0 lengths.cap7) 189 216 :=
  segment (linkOK lengths 7 0 lengths.cap7) 189 (by decide +kernel)
private theorem lengthsM8 : Span (linkOK lengths 7 0 lengths.cap7) 216 243 :=
  segment (linkOK lengths 7 0 lengths.cap7) 216 (by decide +kernel)
private theorem lengthsM9 : Span (linkOK lengths 7 0 lengths.cap7) 243 270 :=
  segment (linkOK lengths 7 0 lengths.cap7) 243 (by decide +kernel)
private theorem lengthsM10 : Span (linkOK lengths 7 0 lengths.cap7) 270 297 :=
  segment (linkOK lengths 7 0 lengths.cap7) 270 (by decide +kernel)
private theorem lengthsM11 : Span (linkOK lengths 7 0 lengths.cap7) 297 324 :=
  segment (linkOK lengths 7 0 lengths.cap7) 297 (by decide +kernel)
private theorem lengthsM12 : Span (linkOK lengths 7 0 lengths.cap7) 324 351 :=
  segment (linkOK lengths 7 0 lengths.cap7) 324 (by decide +kernel)
private theorem lengthsM13 : Span (linkOK lengths 7 0 lengths.cap7) 351 378 :=
  segment (linkOK lengths 7 0 lengths.cap7) 351 (by decide +kernel)
private theorem lengthsM14 : Span (linkOK lengths 7 0 lengths.cap7) 378 405 :=
  segment (linkOK lengths 7 0 lengths.cap7) 378 (by decide +kernel)
private theorem lengthsM15 : Span (linkOK lengths 7 0 lengths.cap7) 405 432 :=
  segment (linkOK lengths 7 0 lengths.cap7) 405 (by decide +kernel)
private theorem lengthsM16 : Span (linkOK lengths 7 0 lengths.cap7) 432 459 :=
  segment (linkOK lengths 7 0 lengths.cap7) 432 (by decide +kernel)
private theorem lengthsM17 : Span (linkOK lengths 7 0 lengths.cap7) 459 486 :=
  segment (linkOK lengths 7 0 lengths.cap7) 459 (by decide +kernel)
private theorem lengthsM18 : Span (linkOK lengths 7 0 lengths.cap7) 486 513 :=
  segment (linkOK lengths 7 0 lengths.cap7) 486 (by decide +kernel)
private theorem lengthsM19 : Span (linkOK lengths 7 0 lengths.cap7) 513 540 :=
  segment (linkOK lengths 7 0 lengths.cap7) 513 (by decide +kernel)
private theorem lengthsM20 : Span (linkOK lengths 7 0 lengths.cap7) 540 567 :=
  segment (linkOK lengths 7 0 lengths.cap7) 540 (by decide +kernel)
private theorem lengthsM21 : Span (linkOK lengths 7 0 lengths.cap7) 567 594 :=
  segment (linkOK lengths 7 0 lengths.cap7) 567 (by decide +kernel)
private theorem lengthsM22 : Span (linkOK lengths 7 0 lengths.cap7) 594 621 :=
  segment (linkOK lengths 7 0 lengths.cap7) 594 (by decide +kernel)
private theorem lengthsM23 : Span (linkOK lengths 7 0 lengths.cap7) 621 648 :=
  segment (linkOK lengths 7 0 lengths.cap7) 621 (by decide +kernel)
private theorem lengthsM24 : Span (linkOK lengths 7 0 lengths.cap7) 648 675 :=
  segment (linkOK lengths 7 0 lengths.cap7) 648 (by decide +kernel)
private theorem lengthsM25 : Span (linkOK lengths 7 0 lengths.cap7) 675 702 :=
  segment (linkOK lengths 7 0 lengths.cap7) 675 (by decide +kernel)
private theorem lengthsM26 : Span (linkOK lengths 7 0 lengths.cap7) 702 729 :=
  segment (linkOK lengths 7 0 lengths.cap7) 702 (by decide +kernel)
private theorem lengthsM27 : Span (linkOK lengths 7 0 lengths.cap7) 729 756 :=
  segment (linkOK lengths 7 0 lengths.cap7) 729 (by decide +kernel)
private theorem lengthsM28 : Span (linkOK lengths 7 0 lengths.cap7) 756 783 :=
  segment (linkOK lengths 7 0 lengths.cap7) 756 (by decide +kernel)
private theorem lengthsM29 : Span (linkOK lengths 7 0 lengths.cap7) 783 810 :=
  segment (linkOK lengths 7 0 lengths.cap7) 783 (by decide +kernel)
private theorem lengthsM30 : Span (linkOK lengths 7 0 lengths.cap7) 810 837 :=
  segment (linkOK lengths 7 0 lengths.cap7) 810 (by decide +kernel)
private theorem lengthsM31 : Span (linkOK lengths 7 0 lengths.cap7) 837 864 :=
  segment (linkOK lengths 7 0 lengths.cap7) 837 (by decide +kernel)
private theorem lengthsM32 : Span (linkOK lengths 7 0 lengths.cap7) 864 891 :=
  segment (linkOK lengths 7 0 lengths.cap7) 864 (by decide +kernel)
private theorem lengthsM33 : Span (linkOK lengths 7 0 lengths.cap7) 891 918 :=
  segment (linkOK lengths 7 0 lengths.cap7) 891 (by decide +kernel)
private theorem lengthsM34 : Span (linkOK lengths 7 0 lengths.cap7) 918 945 :=
  segment (linkOK lengths 7 0 lengths.cap7) 918 (by decide +kernel)
private theorem lengthsM35 : Span (linkOK lengths 7 0 lengths.cap7) 945 972 :=
  segment (linkOK lengths 7 0 lengths.cap7) 945 (by decide +kernel)
private theorem lengthsM36 : Span (linkOK lengths 7 0 lengths.cap7) 972 999 :=
  segment (linkOK lengths 7 0 lengths.cap7) 972 (by decide +kernel)
private theorem lengthsM37 : Span (linkOK lengths 7 0 lengths.cap7) 999 1026 :=
  segment (linkOK lengths 7 0 lengths.cap7) 999 (by decide +kernel)
private theorem lengthsM38 : Span (linkOK lengths 7 0 lengths.cap7) 1026 1053 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1026 (by decide +kernel)
private theorem lengthsM39 : Span (linkOK lengths 7 0 lengths.cap7) 1053 1080 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1053 (by decide +kernel)
private theorem lengthsM40 : Span (linkOK lengths 7 0 lengths.cap7) 1080 1107 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1080 (by decide +kernel)
private theorem lengthsM41 : Span (linkOK lengths 7 0 lengths.cap7) 1107 1134 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1107 (by decide +kernel)
private theorem lengthsM42 : Span (linkOK lengths 7 0 lengths.cap7) 1134 1161 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1134 (by decide +kernel)
private theorem lengthsM43 : Span (linkOK lengths 7 0 lengths.cap7) 1161 1188 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1161 (by decide +kernel)
private theorem lengthsM44 : Span (linkOK lengths 7 0 lengths.cap7) 1188 1215 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1188 (by decide +kernel)
private theorem lengthsM45 : Span (linkOK lengths 7 0 lengths.cap7) 1215 1242 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1215 (by decide +kernel)
private theorem lengthsM46 : Span (linkOK lengths 7 0 lengths.cap7) 1242 1269 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1242 (by decide +kernel)
private theorem lengthsM47 : Span (linkOK lengths 7 0 lengths.cap7) 1269 1296 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1269 (by decide +kernel)
private theorem lengthsM48 : Span (linkOK lengths 7 0 lengths.cap7) 1296 1323 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1296 (by decide +kernel)
private theorem lengthsM49 : Span (linkOK lengths 7 0 lengths.cap7) 1323 1350 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1323 (by decide +kernel)
private theorem lengthsM50 : Span (linkOK lengths 7 0 lengths.cap7) 1350 1377 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1350 (by decide +kernel)
private theorem lengthsM51 : Span (linkOK lengths 7 0 lengths.cap7) 1377 1404 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1377 (by decide +kernel)
private theorem lengthsM52 : Span (linkOK lengths 7 0 lengths.cap7) 1404 1431 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1404 (by decide +kernel)
private theorem lengthsM53 : Span (linkOK lengths 7 0 lengths.cap7) 1431 1458 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1431 (by decide +kernel)
private theorem lengthsM54 : Span (linkOK lengths 7 0 lengths.cap7) 1458 1485 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1458 (by decide +kernel)
private theorem lengthsM55 : Span (linkOK lengths 7 0 lengths.cap7) 1485 1512 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1485 (by decide +kernel)
private theorem lengthsM56 : Span (linkOK lengths 7 0 lengths.cap7) 1512 1539 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1512 (by decide +kernel)
private theorem lengthsM57 : Span (linkOK lengths 7 0 lengths.cap7) 1539 1566 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1539 (by decide +kernel)
private theorem lengthsM58 : Span (linkOK lengths 7 0 lengths.cap7) 1566 1593 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1566 (by decide +kernel)
private theorem lengthsM59 : Span (linkOK lengths 7 0 lengths.cap7) 1593 1620 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1593 (by decide +kernel)
private theorem lengthsM60 : Span (linkOK lengths 7 0 lengths.cap7) 1620 1647 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1620 (by decide +kernel)
private theorem lengthsM61 : Span (linkOK lengths 7 0 lengths.cap7) 1647 1674 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1647 (by decide +kernel)
private theorem lengthsM62 : Span (linkOK lengths 7 0 lengths.cap7) 1674 1701 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1674 (by decide +kernel)
private theorem lengthsM63 : Span (linkOK lengths 7 0 lengths.cap7) 1701 1728 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1701 (by decide +kernel)
private theorem lengthsM64 : Span (linkOK lengths 7 0 lengths.cap7) 1728 1755 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1728 (by decide +kernel)
private theorem lengthsM65 : Span (linkOK lengths 7 0 lengths.cap7) 1755 1782 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1755 (by decide +kernel)
private theorem lengthsM66 : Span (linkOK lengths 7 0 lengths.cap7) 1782 1809 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1782 (by decide +kernel)
private theorem lengthsM67 : Span (linkOK lengths 7 0 lengths.cap7) 1809 1836 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1809 (by decide +kernel)
private theorem lengthsM68 : Span (linkOK lengths 7 0 lengths.cap7) 1836 1863 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1836 (by decide +kernel)
private theorem lengthsM69 : Span (linkOK lengths 7 0 lengths.cap7) 1863 1890 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1863 (by decide +kernel)
private theorem lengthsM70 : Span (linkOK lengths 7 0 lengths.cap7) 1890 1917 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1890 (by decide +kernel)
private theorem lengthsM71 : Span (linkOK lengths 7 0 lengths.cap7) 1917 1944 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1917 (by decide +kernel)
private theorem lengthsM72 : Span (linkOK lengths 7 0 lengths.cap7) 1944 1971 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1944 (by decide +kernel)
private theorem lengthsM73 : Span (linkOK lengths 7 0 lengths.cap7) 1971 1998 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1971 (by decide +kernel)
private theorem lengthsM74 : Span (linkOK lengths 7 0 lengths.cap7) 1998 2025 :=
  segment (linkOK lengths 7 0 lengths.cap7) 1998 (by decide +kernel)
private theorem lengthsM75 : Span (linkOK lengths 7 0 lengths.cap7) 2025 2052 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2025 (by decide +kernel)
private theorem lengthsM76 : Span (linkOK lengths 7 0 lengths.cap7) 2052 2079 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2052 (by decide +kernel)
private theorem lengthsM77 : Span (linkOK lengths 7 0 lengths.cap7) 2079 2106 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2079 (by decide +kernel)
private theorem lengthsM78 : Span (linkOK lengths 7 0 lengths.cap7) 2106 2133 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2106 (by decide +kernel)
private theorem lengthsM79 : Span (linkOK lengths 7 0 lengths.cap7) 2133 2160 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2133 (by decide +kernel)
private theorem lengthsM80 : Span (linkOK lengths 7 0 lengths.cap7) 2160 2187 :=
  segment (linkOK lengths 7 0 lengths.cap7) 2160 (by decide +kernel)

theorem lengthsValid : Valid lengths :=
  ⟨complete (merge (merge (merge (merge lengthsF0 (merge lengthsF1 lengthsF2)) (merge lengthsF3 (merge lengthsF4 lengthsF5))) (merge (merge lengthsF6 (merge lengthsF7 lengthsF8)) (merge (merge lengthsF9 lengthsF10) (merge lengthsF11 lengthsF12)))) (merge (merge (merge lengthsF13 (merge lengthsF14 lengthsF15)) (merge (merge lengthsF16 lengthsF17) (merge lengthsF18 lengthsF19))) (merge (merge lengthsF20 (merge lengthsF21 lengthsF22)) (merge (merge lengthsF23 lengthsF24) (merge lengthsF25 lengthsF26))))),
   complete (merge (merge (merge lengthsP0 lengthsP1) (merge lengthsP2 lengthsP3)) (merge (merge lengthsP4 lengthsP5) (merge lengthsP6 (merge lengthsP7 lengthsP8)))),
   complete (merge (merge (merge (merge (merge (merge lengthsM0 lengthsM1) (merge lengthsM2 (merge lengthsM3 lengthsM4))) (merge (merge lengthsM5 lengthsM6) (merge lengthsM7 (merge lengthsM8 lengthsM9)))) (merge (merge (merge lengthsM10 lengthsM11) (merge lengthsM12 (merge lengthsM13 lengthsM14))) (merge (merge lengthsM15 lengthsM16) (merge lengthsM17 (merge lengthsM18 lengthsM19))))) (merge (merge (merge (merge lengthsM20 lengthsM21) (merge lengthsM22 (merge lengthsM23 lengthsM24))) (merge (merge lengthsM25 lengthsM26) (merge lengthsM27 (merge lengthsM28 lengthsM29)))) (merge (merge (merge lengthsM30 lengthsM31) (merge lengthsM32 (merge lengthsM33 lengthsM34))) (merge (merge lengthsM35 lengthsM36) (merge lengthsM37 (merge lengthsM38 lengthsM39)))))) (merge (merge (merge (merge (merge lengthsM40 lengthsM41) (merge lengthsM42 (merge lengthsM43 lengthsM44))) (merge (merge lengthsM45 lengthsM46) (merge lengthsM47 (merge lengthsM48 lengthsM49)))) (merge (merge (merge lengthsM50 lengthsM51) (merge lengthsM52 (merge lengthsM53 lengthsM54))) (merge (merge lengthsM55 lengthsM56) (merge lengthsM57 (merge lengthsM58 lengthsM59))))) (merge (merge (merge (merge lengthsM60 lengthsM61) (merge lengthsM62 (merge lengthsM63 lengthsM64))) (merge (merge lengthsM65 lengthsM66) (merge lengthsM67 (merge lengthsM68 lengthsM69)))) (merge (merge (merge lengthsM70 lengthsM71) (merge lengthsM72 (merge lengthsM73 lengthsM74))) (merge (merge lengthsM75 (merge lengthsM76 lengthsM77)) (merge lengthsM78 (merge lengthsM79 lengthsM80)))))))⟩

def shear : Table :=
  { wp := 2872764, wm := 3302077, cap5 := 85278280, cap7 := 195400055,
    lin := #[
    28242, 304181, 2670192, 1071910, 1411627, 235323, 362057, 2112806, 736891, 0,
    0, 0, 2036974, 1377047, 903321, -782037, 503448, 63023],
    quad := #[
    4000000, 4000000, -4000000, 1230653, 3905261, 4000000, -3520584, 238251, 4000000, 0,
    0, 0, 4000000, -4000000, -4000000, -4000000, -4000000, -4000000],
    prices := #[
    5, 58, 6074, 153852, 205106, 546049, 580055, 425089, 860330, 96,
    6028, 111938, 156676, 487586, 464290, 292747, 695992, 10504, 117626, 158962,
    484931, 368643, 193719, 574344, 121609, 155827, 227095, 321876, 435131, 578042,
    178503, 234456, 301620, 402796, 519821, 274036, 321320, 408789, 509022, 456411,
    482524, 572237, 490980, 560748, 614644, 123, 5982, 72259, 111287, 432387,
    366242, 191356, 571074, 10477, 78982, 114936, 430978, 283435, 110049, 467360,
    121609, 155827, 227095, 88303, 193595, 323849, 178503, 234456, 73503, 168313,
    276321, 274036, 100142, 181024, 272026, 430618, 456194, 543948, 465028, 534099,
    588159, 13662, 86170, 119208, 430073, 213113, 45434, 377470, 121609, 155827,
    227095, 85508, 184083, 298277, 178503, 234456, 73855, 164153, 263826, 274036,
    104195, 181498, 266166, 215172, 240291, 326416, 249427, 317886, 372049, 0,
    0, 0, 495738, 495738, 495738, 0, 0, 322893, 322893, 322893,
    0, 286026, 286026, 286026, 75690, 70123, 105440, 54497, 81794, 100070,
    0, 0, 152838, 152838, 152838, 0, 118017, 118017, 118017, 113235,
    107252, 142099, 91271, 118055, 135691, 0, 84568, 84568, 84568, 79521,
    72141, 105660, 55133, 80614, 96814, 37415, 28835, 29071, 16475, 16653,
    16818, 592, 458, 267, 5],
    words := #[
    171, 35040835, 42736333, 7692604, 50476652, 10780017, 20474929, 21470929, 27376657, 10255304,
    40029079, 4, 3257387, 4, 4, 3608629, 2475479, 4, 34488679, 28181200,
    32088117, -19184771, 4, 13629890, 4104, 297054, 47221319, 12431917, 4, 4,
    46671296, 17850304, 14236716, 30581925, 39769568, 31712529, 31900242, 17510579, 26698547, 16495479,
    40701792, 35624311, 6635237, 25144092, 27914293, 17055654, 60108741, 39608523, -29909496, -50536958,
    4, -13231177, -29062690, 4, 20081866, 25758116, 44114129, 29559466, 28629416, 2783629,
    -9827634, 4, 15793716, 16775059, 14915366, 19499616, 6061217, -1588852, 840821, 104933529,
    86867110, 4, 14558354, 4, 3716066, 4788354, 15283804, 14558354, 2264304, 4,
    954697, 6784554, 56161554, 35654079, 78190506, 18725504, 22833467, 13970104, 6984971, 171],
    edge := #[
    -2, 0, -25453248, -12325319, -6471513, 10384185, -55625589, -45689869, 2, -2,
    0, 2, -2729840, -17252988, -2756648, 28992223, 0, 2] }

private theorem shearF0 : Span (faceOK shear) 0 27 :=
  segment (faceOK shear) 0 (by decide +kernel)
private theorem shearF1 : Span (faceOK shear) 27 54 :=
  segment (faceOK shear) 27 (by decide +kernel)
private theorem shearF2 : Span (faceOK shear) 54 81 :=
  segment (faceOK shear) 54 (by decide +kernel)
private theorem shearF3 : Span (faceOK shear) 81 108 :=
  segment (faceOK shear) 81 (by decide +kernel)
private theorem shearF4 : Span (faceOK shear) 108 135 :=
  segment (faceOK shear) 108 (by decide +kernel)
private theorem shearF5 : Span (faceOK shear) 135 162 :=
  segment (faceOK shear) 135 (by decide +kernel)
private theorem shearF6 : Span (faceOK shear) 162 189 :=
  segment (faceOK shear) 162 (by decide +kernel)
private theorem shearF7 : Span (faceOK shear) 189 216 :=
  segment (faceOK shear) 189 (by decide +kernel)
private theorem shearF8 : Span (faceOK shear) 216 243 :=
  segment (faceOK shear) 216 (by decide +kernel)
private theorem shearF9 : Span (faceOK shear) 243 270 :=
  segment (faceOK shear) 243 (by decide +kernel)
private theorem shearF10 : Span (faceOK shear) 270 297 :=
  segment (faceOK shear) 270 (by decide +kernel)
private theorem shearF11 : Span (faceOK shear) 297 324 :=
  segment (faceOK shear) 297 (by decide +kernel)
private theorem shearF12 : Span (faceOK shear) 324 351 :=
  segment (faceOK shear) 324 (by decide +kernel)
private theorem shearF13 : Span (faceOK shear) 351 378 :=
  segment (faceOK shear) 351 (by decide +kernel)
private theorem shearF14 : Span (faceOK shear) 378 405 :=
  segment (faceOK shear) 378 (by decide +kernel)
private theorem shearF15 : Span (faceOK shear) 405 432 :=
  segment (faceOK shear) 405 (by decide +kernel)
private theorem shearF16 : Span (faceOK shear) 432 459 :=
  segment (faceOK shear) 432 (by decide +kernel)
private theorem shearF17 : Span (faceOK shear) 459 486 :=
  segment (faceOK shear) 459 (by decide +kernel)
private theorem shearF18 : Span (faceOK shear) 486 513 :=
  segment (faceOK shear) 486 (by decide +kernel)
private theorem shearF19 : Span (faceOK shear) 513 540 :=
  segment (faceOK shear) 513 (by decide +kernel)
private theorem shearF20 : Span (faceOK shear) 540 567 :=
  segment (faceOK shear) 540 (by decide +kernel)
private theorem shearF21 : Span (faceOK shear) 567 594 :=
  segment (faceOK shear) 567 (by decide +kernel)
private theorem shearF22 : Span (faceOK shear) 594 621 :=
  segment (faceOK shear) 594 (by decide +kernel)
private theorem shearF23 : Span (faceOK shear) 621 648 :=
  segment (faceOK shear) 621 (by decide +kernel)
private theorem shearF24 : Span (faceOK shear) 648 675 :=
  segment (faceOK shear) 648 (by decide +kernel)
private theorem shearF25 : Span (faceOK shear) 675 702 :=
  segment (faceOK shear) 675 (by decide +kernel)
private theorem shearF26 : Span (faceOK shear) 702 729 :=
  segment (faceOK shear) 702 (by decide +kernel)

private theorem shearP0 : Span (linkOK shear 5 2 shear.cap5) 0 27 :=
  segment (linkOK shear 5 2 shear.cap5) 0 (by decide +kernel)
private theorem shearP1 : Span (linkOK shear 5 2 shear.cap5) 27 54 :=
  segment (linkOK shear 5 2 shear.cap5) 27 (by decide +kernel)
private theorem shearP2 : Span (linkOK shear 5 2 shear.cap5) 54 81 :=
  segment (linkOK shear 5 2 shear.cap5) 54 (by decide +kernel)
private theorem shearP3 : Span (linkOK shear 5 2 shear.cap5) 81 108 :=
  segment (linkOK shear 5 2 shear.cap5) 81 (by decide +kernel)
private theorem shearP4 : Span (linkOK shear 5 2 shear.cap5) 108 135 :=
  segment (linkOK shear 5 2 shear.cap5) 108 (by decide +kernel)
private theorem shearP5 : Span (linkOK shear 5 2 shear.cap5) 135 162 :=
  segment (linkOK shear 5 2 shear.cap5) 135 (by decide +kernel)
private theorem shearP6 : Span (linkOK shear 5 2 shear.cap5) 162 189 :=
  segment (linkOK shear 5 2 shear.cap5) 162 (by decide +kernel)
private theorem shearP7 : Span (linkOK shear 5 2 shear.cap5) 189 216 :=
  segment (linkOK shear 5 2 shear.cap5) 189 (by decide +kernel)
private theorem shearP8 : Span (linkOK shear 5 2 shear.cap5) 216 243 :=
  segment (linkOK shear 5 2 shear.cap5) 216 (by decide +kernel)

private theorem shearM0 : Span (linkOK shear 7 0 shear.cap7) 0 27 :=
  segment (linkOK shear 7 0 shear.cap7) 0 (by decide +kernel)
private theorem shearM1 : Span (linkOK shear 7 0 shear.cap7) 27 54 :=
  segment (linkOK shear 7 0 shear.cap7) 27 (by decide +kernel)
private theorem shearM2 : Span (linkOK shear 7 0 shear.cap7) 54 81 :=
  segment (linkOK shear 7 0 shear.cap7) 54 (by decide +kernel)
private theorem shearM3 : Span (linkOK shear 7 0 shear.cap7) 81 108 :=
  segment (linkOK shear 7 0 shear.cap7) 81 (by decide +kernel)
private theorem shearM4 : Span (linkOK shear 7 0 shear.cap7) 108 135 :=
  segment (linkOK shear 7 0 shear.cap7) 108 (by decide +kernel)
private theorem shearM5 : Span (linkOK shear 7 0 shear.cap7) 135 162 :=
  segment (linkOK shear 7 0 shear.cap7) 135 (by decide +kernel)
private theorem shearM6 : Span (linkOK shear 7 0 shear.cap7) 162 189 :=
  segment (linkOK shear 7 0 shear.cap7) 162 (by decide +kernel)
private theorem shearM7 : Span (linkOK shear 7 0 shear.cap7) 189 216 :=
  segment (linkOK shear 7 0 shear.cap7) 189 (by decide +kernel)
private theorem shearM8 : Span (linkOK shear 7 0 shear.cap7) 216 243 :=
  segment (linkOK shear 7 0 shear.cap7) 216 (by decide +kernel)
private theorem shearM9 : Span (linkOK shear 7 0 shear.cap7) 243 270 :=
  segment (linkOK shear 7 0 shear.cap7) 243 (by decide +kernel)
private theorem shearM10 : Span (linkOK shear 7 0 shear.cap7) 270 297 :=
  segment (linkOK shear 7 0 shear.cap7) 270 (by decide +kernel)
private theorem shearM11 : Span (linkOK shear 7 0 shear.cap7) 297 324 :=
  segment (linkOK shear 7 0 shear.cap7) 297 (by decide +kernel)
private theorem shearM12 : Span (linkOK shear 7 0 shear.cap7) 324 351 :=
  segment (linkOK shear 7 0 shear.cap7) 324 (by decide +kernel)
private theorem shearM13 : Span (linkOK shear 7 0 shear.cap7) 351 378 :=
  segment (linkOK shear 7 0 shear.cap7) 351 (by decide +kernel)
private theorem shearM14 : Span (linkOK shear 7 0 shear.cap7) 378 405 :=
  segment (linkOK shear 7 0 shear.cap7) 378 (by decide +kernel)
private theorem shearM15 : Span (linkOK shear 7 0 shear.cap7) 405 432 :=
  segment (linkOK shear 7 0 shear.cap7) 405 (by decide +kernel)
private theorem shearM16 : Span (linkOK shear 7 0 shear.cap7) 432 459 :=
  segment (linkOK shear 7 0 shear.cap7) 432 (by decide +kernel)
private theorem shearM17 : Span (linkOK shear 7 0 shear.cap7) 459 486 :=
  segment (linkOK shear 7 0 shear.cap7) 459 (by decide +kernel)
private theorem shearM18 : Span (linkOK shear 7 0 shear.cap7) 486 513 :=
  segment (linkOK shear 7 0 shear.cap7) 486 (by decide +kernel)
private theorem shearM19 : Span (linkOK shear 7 0 shear.cap7) 513 540 :=
  segment (linkOK shear 7 0 shear.cap7) 513 (by decide +kernel)
private theorem shearM20 : Span (linkOK shear 7 0 shear.cap7) 540 567 :=
  segment (linkOK shear 7 0 shear.cap7) 540 (by decide +kernel)
private theorem shearM21 : Span (linkOK shear 7 0 shear.cap7) 567 594 :=
  segment (linkOK shear 7 0 shear.cap7) 567 (by decide +kernel)
private theorem shearM22 : Span (linkOK shear 7 0 shear.cap7) 594 621 :=
  segment (linkOK shear 7 0 shear.cap7) 594 (by decide +kernel)
private theorem shearM23 : Span (linkOK shear 7 0 shear.cap7) 621 648 :=
  segment (linkOK shear 7 0 shear.cap7) 621 (by decide +kernel)
private theorem shearM24 : Span (linkOK shear 7 0 shear.cap7) 648 675 :=
  segment (linkOK shear 7 0 shear.cap7) 648 (by decide +kernel)
private theorem shearM25 : Span (linkOK shear 7 0 shear.cap7) 675 702 :=
  segment (linkOK shear 7 0 shear.cap7) 675 (by decide +kernel)
private theorem shearM26 : Span (linkOK shear 7 0 shear.cap7) 702 729 :=
  segment (linkOK shear 7 0 shear.cap7) 702 (by decide +kernel)
private theorem shearM27 : Span (linkOK shear 7 0 shear.cap7) 729 756 :=
  segment (linkOK shear 7 0 shear.cap7) 729 (by decide +kernel)
private theorem shearM28 : Span (linkOK shear 7 0 shear.cap7) 756 783 :=
  segment (linkOK shear 7 0 shear.cap7) 756 (by decide +kernel)
private theorem shearM29 : Span (linkOK shear 7 0 shear.cap7) 783 810 :=
  segment (linkOK shear 7 0 shear.cap7) 783 (by decide +kernel)
private theorem shearM30 : Span (linkOK shear 7 0 shear.cap7) 810 837 :=
  segment (linkOK shear 7 0 shear.cap7) 810 (by decide +kernel)
private theorem shearM31 : Span (linkOK shear 7 0 shear.cap7) 837 864 :=
  segment (linkOK shear 7 0 shear.cap7) 837 (by decide +kernel)
private theorem shearM32 : Span (linkOK shear 7 0 shear.cap7) 864 891 :=
  segment (linkOK shear 7 0 shear.cap7) 864 (by decide +kernel)
private theorem shearM33 : Span (linkOK shear 7 0 shear.cap7) 891 918 :=
  segment (linkOK shear 7 0 shear.cap7) 891 (by decide +kernel)
private theorem shearM34 : Span (linkOK shear 7 0 shear.cap7) 918 945 :=
  segment (linkOK shear 7 0 shear.cap7) 918 (by decide +kernel)
private theorem shearM35 : Span (linkOK shear 7 0 shear.cap7) 945 972 :=
  segment (linkOK shear 7 0 shear.cap7) 945 (by decide +kernel)
private theorem shearM36 : Span (linkOK shear 7 0 shear.cap7) 972 999 :=
  segment (linkOK shear 7 0 shear.cap7) 972 (by decide +kernel)
private theorem shearM37 : Span (linkOK shear 7 0 shear.cap7) 999 1026 :=
  segment (linkOK shear 7 0 shear.cap7) 999 (by decide +kernel)
private theorem shearM38 : Span (linkOK shear 7 0 shear.cap7) 1026 1053 :=
  segment (linkOK shear 7 0 shear.cap7) 1026 (by decide +kernel)
private theorem shearM39 : Span (linkOK shear 7 0 shear.cap7) 1053 1080 :=
  segment (linkOK shear 7 0 shear.cap7) 1053 (by decide +kernel)
private theorem shearM40 : Span (linkOK shear 7 0 shear.cap7) 1080 1107 :=
  segment (linkOK shear 7 0 shear.cap7) 1080 (by decide +kernel)
private theorem shearM41 : Span (linkOK shear 7 0 shear.cap7) 1107 1134 :=
  segment (linkOK shear 7 0 shear.cap7) 1107 (by decide +kernel)
private theorem shearM42 : Span (linkOK shear 7 0 shear.cap7) 1134 1161 :=
  segment (linkOK shear 7 0 shear.cap7) 1134 (by decide +kernel)
private theorem shearM43 : Span (linkOK shear 7 0 shear.cap7) 1161 1188 :=
  segment (linkOK shear 7 0 shear.cap7) 1161 (by decide +kernel)
private theorem shearM44 : Span (linkOK shear 7 0 shear.cap7) 1188 1215 :=
  segment (linkOK shear 7 0 shear.cap7) 1188 (by decide +kernel)
private theorem shearM45 : Span (linkOK shear 7 0 shear.cap7) 1215 1242 :=
  segment (linkOK shear 7 0 shear.cap7) 1215 (by decide +kernel)
private theorem shearM46 : Span (linkOK shear 7 0 shear.cap7) 1242 1269 :=
  segment (linkOK shear 7 0 shear.cap7) 1242 (by decide +kernel)
private theorem shearM47 : Span (linkOK shear 7 0 shear.cap7) 1269 1296 :=
  segment (linkOK shear 7 0 shear.cap7) 1269 (by decide +kernel)
private theorem shearM48 : Span (linkOK shear 7 0 shear.cap7) 1296 1323 :=
  segment (linkOK shear 7 0 shear.cap7) 1296 (by decide +kernel)
private theorem shearM49 : Span (linkOK shear 7 0 shear.cap7) 1323 1350 :=
  segment (linkOK shear 7 0 shear.cap7) 1323 (by decide +kernel)
private theorem shearM50 : Span (linkOK shear 7 0 shear.cap7) 1350 1377 :=
  segment (linkOK shear 7 0 shear.cap7) 1350 (by decide +kernel)
private theorem shearM51 : Span (linkOK shear 7 0 shear.cap7) 1377 1404 :=
  segment (linkOK shear 7 0 shear.cap7) 1377 (by decide +kernel)
private theorem shearM52 : Span (linkOK shear 7 0 shear.cap7) 1404 1431 :=
  segment (linkOK shear 7 0 shear.cap7) 1404 (by decide +kernel)
private theorem shearM53 : Span (linkOK shear 7 0 shear.cap7) 1431 1458 :=
  segment (linkOK shear 7 0 shear.cap7) 1431 (by decide +kernel)
private theorem shearM54 : Span (linkOK shear 7 0 shear.cap7) 1458 1485 :=
  segment (linkOK shear 7 0 shear.cap7) 1458 (by decide +kernel)
private theorem shearM55 : Span (linkOK shear 7 0 shear.cap7) 1485 1512 :=
  segment (linkOK shear 7 0 shear.cap7) 1485 (by decide +kernel)
private theorem shearM56 : Span (linkOK shear 7 0 shear.cap7) 1512 1539 :=
  segment (linkOK shear 7 0 shear.cap7) 1512 (by decide +kernel)
private theorem shearM57 : Span (linkOK shear 7 0 shear.cap7) 1539 1566 :=
  segment (linkOK shear 7 0 shear.cap7) 1539 (by decide +kernel)
private theorem shearM58 : Span (linkOK shear 7 0 shear.cap7) 1566 1593 :=
  segment (linkOK shear 7 0 shear.cap7) 1566 (by decide +kernel)
private theorem shearM59 : Span (linkOK shear 7 0 shear.cap7) 1593 1620 :=
  segment (linkOK shear 7 0 shear.cap7) 1593 (by decide +kernel)
private theorem shearM60 : Span (linkOK shear 7 0 shear.cap7) 1620 1647 :=
  segment (linkOK shear 7 0 shear.cap7) 1620 (by decide +kernel)
private theorem shearM61 : Span (linkOK shear 7 0 shear.cap7) 1647 1674 :=
  segment (linkOK shear 7 0 shear.cap7) 1647 (by decide +kernel)
private theorem shearM62 : Span (linkOK shear 7 0 shear.cap7) 1674 1701 :=
  segment (linkOK shear 7 0 shear.cap7) 1674 (by decide +kernel)
private theorem shearM63 : Span (linkOK shear 7 0 shear.cap7) 1701 1728 :=
  segment (linkOK shear 7 0 shear.cap7) 1701 (by decide +kernel)
private theorem shearM64 : Span (linkOK shear 7 0 shear.cap7) 1728 1755 :=
  segment (linkOK shear 7 0 shear.cap7) 1728 (by decide +kernel)
private theorem shearM65 : Span (linkOK shear 7 0 shear.cap7) 1755 1782 :=
  segment (linkOK shear 7 0 shear.cap7) 1755 (by decide +kernel)
private theorem shearM66 : Span (linkOK shear 7 0 shear.cap7) 1782 1809 :=
  segment (linkOK shear 7 0 shear.cap7) 1782 (by decide +kernel)
private theorem shearM67 : Span (linkOK shear 7 0 shear.cap7) 1809 1836 :=
  segment (linkOK shear 7 0 shear.cap7) 1809 (by decide +kernel)
private theorem shearM68 : Span (linkOK shear 7 0 shear.cap7) 1836 1863 :=
  segment (linkOK shear 7 0 shear.cap7) 1836 (by decide +kernel)
private theorem shearM69 : Span (linkOK shear 7 0 shear.cap7) 1863 1890 :=
  segment (linkOK shear 7 0 shear.cap7) 1863 (by decide +kernel)
private theorem shearM70 : Span (linkOK shear 7 0 shear.cap7) 1890 1917 :=
  segment (linkOK shear 7 0 shear.cap7) 1890 (by decide +kernel)
private theorem shearM71 : Span (linkOK shear 7 0 shear.cap7) 1917 1944 :=
  segment (linkOK shear 7 0 shear.cap7) 1917 (by decide +kernel)
private theorem shearM72 : Span (linkOK shear 7 0 shear.cap7) 1944 1971 :=
  segment (linkOK shear 7 0 shear.cap7) 1944 (by decide +kernel)
private theorem shearM73 : Span (linkOK shear 7 0 shear.cap7) 1971 1998 :=
  segment (linkOK shear 7 0 shear.cap7) 1971 (by decide +kernel)
private theorem shearM74 : Span (linkOK shear 7 0 shear.cap7) 1998 2025 :=
  segment (linkOK shear 7 0 shear.cap7) 1998 (by decide +kernel)
private theorem shearM75 : Span (linkOK shear 7 0 shear.cap7) 2025 2052 :=
  segment (linkOK shear 7 0 shear.cap7) 2025 (by decide +kernel)
private theorem shearM76 : Span (linkOK shear 7 0 shear.cap7) 2052 2079 :=
  segment (linkOK shear 7 0 shear.cap7) 2052 (by decide +kernel)
private theorem shearM77 : Span (linkOK shear 7 0 shear.cap7) 2079 2106 :=
  segment (linkOK shear 7 0 shear.cap7) 2079 (by decide +kernel)
private theorem shearM78 : Span (linkOK shear 7 0 shear.cap7) 2106 2133 :=
  segment (linkOK shear 7 0 shear.cap7) 2106 (by decide +kernel)
private theorem shearM79 : Span (linkOK shear 7 0 shear.cap7) 2133 2160 :=
  segment (linkOK shear 7 0 shear.cap7) 2133 (by decide +kernel)
private theorem shearM80 : Span (linkOK shear 7 0 shear.cap7) 2160 2187 :=
  segment (linkOK shear 7 0 shear.cap7) 2160 (by decide +kernel)

theorem shearValid : Valid shear :=
  ⟨complete (merge (merge (merge (merge shearF0 (merge shearF1 shearF2)) (merge shearF3 (merge shearF4 shearF5))) (merge (merge shearF6 (merge shearF7 shearF8)) (merge (merge shearF9 shearF10) (merge shearF11 shearF12)))) (merge (merge (merge shearF13 (merge shearF14 shearF15)) (merge (merge shearF16 shearF17) (merge shearF18 shearF19))) (merge (merge shearF20 (merge shearF21 shearF22)) (merge (merge shearF23 shearF24) (merge shearF25 shearF26))))),
   complete (merge (merge (merge shearP0 shearP1) (merge shearP2 shearP3)) (merge (merge shearP4 shearP5) (merge shearP6 (merge shearP7 shearP8)))),
   complete (merge (merge (merge (merge (merge (merge shearM0 shearM1) (merge shearM2 (merge shearM3 shearM4))) (merge (merge shearM5 shearM6) (merge shearM7 (merge shearM8 shearM9)))) (merge (merge (merge shearM10 shearM11) (merge shearM12 (merge shearM13 shearM14))) (merge (merge shearM15 shearM16) (merge shearM17 (merge shearM18 shearM19))))) (merge (merge (merge (merge shearM20 shearM21) (merge shearM22 (merge shearM23 shearM24))) (merge (merge shearM25 shearM26) (merge shearM27 (merge shearM28 shearM29)))) (merge (merge (merge shearM30 shearM31) (merge shearM32 (merge shearM33 shearM34))) (merge (merge shearM35 shearM36) (merge shearM37 (merge shearM38 shearM39)))))) (merge (merge (merge (merge (merge shearM40 shearM41) (merge shearM42 (merge shearM43 shearM44))) (merge (merge shearM45 shearM46) (merge shearM47 (merge shearM48 shearM49)))) (merge (merge (merge shearM50 shearM51) (merge shearM52 (merge shearM53 shearM54))) (merge (merge shearM55 shearM56) (merge shearM57 (merge shearM58 shearM59))))) (merge (merge (merge (merge shearM60 shearM61) (merge shearM62 (merge shearM63 shearM64))) (merge (merge shearM65 shearM66) (merge shearM67 (merge shearM68 shearM69)))) (merge (merge (merge shearM70 shearM71) (merge shearM72 (merge shearM73 shearM74))) (merge (merge shearM75 (merge shearM76 shearM77)) (merge shearM78 (merge shearM79 shearM80)))))))⟩

end Cyclic
