import Left05Chunk000
import Left05Chunk006
import Left05Chunk012
import Left05Chunk018
import Left05Chunk024
import Left05Chunk030
import Left05Chunk036
import Left05Chunk042
import Left05Chunk048
import Left05Chunk054
import Left05Chunk060
import Left05Chunk066
import Left05Chunk072
import Left05Chunk078
import Left05Chunk084
import Left05Chunk090
import Left05Chunk096
import Left05Chunk102
import Left05Chunk108
import Left05Chunk114
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem seed : Seed 5 := by
  apply sound (C:=C) (by decide) (by decide) (fun j hj s hs => of_rect prices (by omega) hj hs) (by simpa using ini)
  intro j hj i hi c hc; interval_cases j
  · change i<47 at hi
    by_cases h0 : i<8
    · exact of_rect b0_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b0_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b0_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b0_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b0_32 (by omega) (by omega) hc
    exact of_rect b0_40 (by omega) (by omega) hc
  · change i<273 at hi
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
    by_cases h168 : i<176
    · exact of_rect b1_168 (by omega) (by omega) hc
    by_cases h176 : i<184
    · exact of_rect b1_176 (by omega) (by omega) hc
    by_cases h184 : i<192
    · exact of_rect b1_184 (by omega) (by omega) hc
    by_cases h192 : i<200
    · exact of_rect b1_192 (by omega) (by omega) hc
    by_cases h200 : i<208
    · exact of_rect b1_200 (by omega) (by omega) hc
    by_cases h208 : i<216
    · exact of_rect b1_208 (by omega) (by omega) hc
    by_cases h216 : i<224
    · exact of_rect b1_216 (by omega) (by omega) hc
    by_cases h224 : i<232
    · exact of_rect b1_224 (by omega) (by omega) hc
    by_cases h232 : i<240
    · exact of_rect b1_232 (by omega) (by omega) hc
    by_cases h240 : i<248
    · exact of_rect b1_240 (by omega) (by omega) hc
    by_cases h248 : i<256
    · exact of_rect b1_248 (by omega) (by omega) hc
    by_cases h256 : i<264
    · exact of_rect b1_256 (by omega) (by omega) hc
    by_cases h264 : i<272
    · exact of_rect b1_264 (by omega) (by omega) hc
    exact of_rect b1_272 (by omega) (by omega) hc
  · change i<50 at hi
    by_cases h0 : i<8
    · exact of_rect b2_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b2_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b2_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b2_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b2_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b2_40 (by omega) (by omega) hc
    exact of_rect b2_48 (by omega) (by omega) hc
  · change i<133 at hi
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
  · change i<310 at hi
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
    by_cases h184 : i<192
    · exact of_rect b4_184 (by omega) (by omega) hc
    by_cases h192 : i<200
    · exact of_rect b4_192 (by omega) (by omega) hc
    by_cases h200 : i<208
    · exact of_rect b4_200 (by omega) (by omega) hc
    by_cases h208 : i<216
    · exact of_rect b4_208 (by omega) (by omega) hc
    by_cases h216 : i<224
    · exact of_rect b4_216 (by omega) (by omega) hc
    by_cases h224 : i<232
    · exact of_rect b4_224 (by omega) (by omega) hc
    by_cases h232 : i<240
    · exact of_rect b4_232 (by omega) (by omega) hc
    by_cases h240 : i<248
    · exact of_rect b4_240 (by omega) (by omega) hc
    by_cases h248 : i<256
    · exact of_rect b4_248 (by omega) (by omega) hc
    by_cases h256 : i<264
    · exact of_rect b4_256 (by omega) (by omega) hc
    by_cases h264 : i<272
    · exact of_rect b4_264 (by omega) (by omega) hc
    by_cases h272 : i<280
    · exact of_rect b4_272 (by omega) (by omega) hc
    by_cases h280 : i<288
    · exact of_rect b4_280 (by omega) (by omega) hc
    by_cases h288 : i<296
    · exact of_rect b4_288 (by omega) (by omega) hc
    by_cases h296 : i<304
    · exact of_rect b4_296 (by omega) (by omega) hc
    exact of_rect b4_304 (by omega) (by omega) hc
  · change i<90 at hi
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
    exact of_rect b5_88 (by omega) (by omega) hc
#print axioms seed
end WagonLeft.R05
