import Left12Chunk000
import Left12Chunk006
import Left12Chunk012
import Left12Chunk018
import Left12Chunk024
import Left12Chunk030
import Left12Chunk036
import Left12Chunk042
import Left12Chunk048
import Left12Chunk054
import Left12Chunk060
import Left12Chunk066
import Left12Chunk072
import Left12Chunk078
import Left12Chunk084
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem seed : Seed 12 := by
  apply sound (C:=C) (by decide) (by decide) (fun j hj s hs => of_rect prices (by omega) hj hs) (by simpa using ini)
  intro j hj i hi c hc; interval_cases j
  · change i<28 at hi
    by_cases h0 : i<8
    · exact of_rect b0_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b0_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b0_16 (by omega) (by omega) hc
    exact of_rect b0_24 (by omega) (by omega) hc
  · change i<174 at hi
    by_cases h0 : i<8
    · exact of_rect b1_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b1_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b1_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b1_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b1_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b1_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b1_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b1_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b1_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b1_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b1_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b1_88 (by omega) (by omega) hc
    by_cases h96 : i<104
    · exact of_rect b1_96 (by omega) (by omega) hc
    by_cases h104 : i<112
    · exact of_rect b1_104 (by omega) (by omega) hc
    by_cases h112 : i<120
    · exact of_rect b1_112 (by omega) (by omega) hc
    by_cases h120 : i<128
    · exact of_rect b1_120 (by omega) (by omega) hc
    by_cases h128 : i<136
    · exact of_rect b1_128 (by omega) (by omega) hc
    by_cases h136 : i<144
    · exact of_rect b1_136 (by omega) (by omega) hc
    by_cases h144 : i<152
    · exact of_rect b1_144 (by omega) (by omega) hc
    by_cases h152 : i<160
    · exact of_rect b1_152 (by omega) (by omega) hc
    by_cases h160 : i<168
    · exact of_rect b1_160 (by omega) (by omega) hc
    exact of_rect b1_168 (by omega) (by omega) hc
  · change i<36 at hi
    by_cases h0 : i<8
    · exact of_rect b2_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b2_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b2_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b2_24 (by omega) (by omega) hc
    exact of_rect b2_32 (by omega) (by omega) hc
  · change i<130 at hi
    by_cases h0 : i<8
    · exact of_rect b3_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b3_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b3_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b3_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b3_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b3_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b3_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b3_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b3_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b3_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b3_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b3_88 (by omega) (by omega) hc
    by_cases h96 : i<104
    · exact of_rect b3_96 (by omega) (by omega) hc
    by_cases h104 : i<112
    · exact of_rect b3_104 (by omega) (by omega) hc
    by_cases h112 : i<120
    · exact of_rect b3_112 (by omega) (by omega) hc
    by_cases h120 : i<128
    · exact of_rect b3_120 (by omega) (by omega) hc
    exact of_rect b3_128 (by omega) (by omega) hc
  · change i<187 at hi
    by_cases h0 : i<8
    · exact of_rect b4_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b4_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b4_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b4_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b4_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b4_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b4_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b4_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b4_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b4_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b4_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b4_88 (by omega) (by omega) hc
    by_cases h96 : i<104
    · exact of_rect b4_96 (by omega) (by omega) hc
    by_cases h104 : i<112
    · exact of_rect b4_104 (by omega) (by omega) hc
    by_cases h112 : i<120
    · exact of_rect b4_112 (by omega) (by omega) hc
    by_cases h120 : i<128
    · exact of_rect b4_120 (by omega) (by omega) hc
    by_cases h128 : i<136
    · exact of_rect b4_128 (by omega) (by omega) hc
    by_cases h136 : i<144
    · exact of_rect b4_136 (by omega) (by omega) hc
    by_cases h144 : i<152
    · exact of_rect b4_144 (by omega) (by omega) hc
    by_cases h152 : i<160
    · exact of_rect b4_152 (by omega) (by omega) hc
    by_cases h160 : i<168
    · exact of_rect b4_160 (by omega) (by omega) hc
    by_cases h168 : i<176
    · exact of_rect b4_168 (by omega) (by omega) hc
    by_cases h176 : i<184
    · exact of_rect b4_176 (by omega) (by omega) hc
    exact of_rect b4_184 (by omega) (by omega) hc
  · change i<101 at hi
    by_cases h0 : i<8
    · exact of_rect b5_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b5_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b5_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b5_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b5_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b5_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b5_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b5_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b5_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b5_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b5_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b5_88 (by omega) (by omega) hc
    exact of_rect b5_96 (by omega) (by omega) hc
#print axioms seed
end WagonLeft.R12
