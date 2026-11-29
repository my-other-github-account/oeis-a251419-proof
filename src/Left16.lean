import Left16Chunk000
import Left16Chunk006
import Left16Chunk012
import Left16Chunk018
import Left16Chunk024
import Left16Chunk030
import Left16Chunk036
import Left16Chunk042
import Left16Chunk048
import Left16Chunk054
import Left16Chunk060
import Left16Chunk066
import Left16Chunk072
import Left16Chunk078
import Left16Chunk084
import Left16Chunk090
import Left16Chunk096
import Left16Chunk102
import Left16Chunk108
import Left16Chunk114
import Left16Chunk120
import Left16Chunk126
import Left16Chunk132
import Left16Chunk138
import Left16Chunk144
import Left16Chunk150
import Left16Chunk156
import Left16Chunk162
import Left16Chunk168
import Left16Chunk174
import Left16Chunk180
import Left16Chunk186
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem seed : Seed 16 := by
  apply sound (C:=C) (by decide) (by decide) (fun j hj s hs => of_rect prices (by omega) hj hs) (by simpa using ini)
  intro j hj i hi c hc; interval_cases j
  · change i<83 at hi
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
    by_cases h40 : i<48
    · exact of_rect b0_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b0_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b0_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b0_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b0_72 (by omega) (by omega) hc
    exact of_rect b0_80 (by omega) (by omega) hc
  · change i<320 at hi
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
    by_cases h272 : i<280
    · exact of_rect b1_272 (by omega) (by omega) hc
    by_cases h280 : i<288
    · exact of_rect b1_280 (by omega) (by omega) hc
    by_cases h288 : i<296
    · exact of_rect b1_288 (by omega) (by omega) hc
    by_cases h296 : i<304
    · exact of_rect b1_296 (by omega) (by omega) hc
    by_cases h304 : i<312
    · exact of_rect b1_304 (by omega) (by omega) hc
    exact of_rect b1_312 (by omega) (by omega) hc
  · change i<108 at hi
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
    by_cases h48 : i<56
    · exact of_rect b2_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b2_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b2_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b2_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b2_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b2_88 (by omega) (by omega) hc
    by_cases h96 : i<104
    · exact of_rect b2_96 (by omega) (by omega) hc
    exact of_rect b2_104 (by omega) (by omega) hc
  · change i<248 at hi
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
    by_cases h128 : i<136
    · exact of_rect b3_128 (by omega) (by omega) hc
    by_cases h136 : i<144
    · exact of_rect b3_136 (by omega) (by omega) hc
    by_cases h144 : i<152
    · exact of_rect b3_144 (by omega) (by omega) hc
    by_cases h152 : i<160
    · exact of_rect b3_152 (by omega) (by omega) hc
    by_cases h160 : i<168
    · exact of_rect b3_160 (by omega) (by omega) hc
    by_cases h168 : i<176
    · exact of_rect b3_168 (by omega) (by omega) hc
    by_cases h176 : i<184
    · exact of_rect b3_176 (by omega) (by omega) hc
    by_cases h184 : i<192
    · exact of_rect b3_184 (by omega) (by omega) hc
    by_cases h192 : i<200
    · exact of_rect b3_192 (by omega) (by omega) hc
    by_cases h200 : i<208
    · exact of_rect b3_200 (by omega) (by omega) hc
    by_cases h208 : i<216
    · exact of_rect b3_208 (by omega) (by omega) hc
    by_cases h216 : i<224
    · exact of_rect b3_216 (by omega) (by omega) hc
    by_cases h224 : i<232
    · exact of_rect b3_224 (by omega) (by omega) hc
    by_cases h232 : i<240
    · exact of_rect b3_232 (by omega) (by omega) hc
    exact of_rect b3_240 (by omega) (by omega) hc
  · change i<499 at hi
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
    by_cases h304 : i<312
    · exact of_rect b4_304 (by omega) (by omega) hc
    by_cases h312 : i<320
    · exact of_rect b4_312 (by omega) (by omega) hc
    by_cases h320 : i<328
    · exact of_rect b4_320 (by omega) (by omega) hc
    by_cases h328 : i<336
    · exact of_rect b4_328 (by omega) (by omega) hc
    by_cases h336 : i<344
    · exact of_rect b4_336 (by omega) (by omega) hc
    by_cases h344 : i<352
    · exact of_rect b4_344 (by omega) (by omega) hc
    by_cases h352 : i<360
    · exact of_rect b4_352 (by omega) (by omega) hc
    by_cases h360 : i<368
    · exact of_rect b4_360 (by omega) (by omega) hc
    by_cases h368 : i<376
    · exact of_rect b4_368 (by omega) (by omega) hc
    by_cases h376 : i<384
    · exact of_rect b4_376 (by omega) (by omega) hc
    by_cases h384 : i<392
    · exact of_rect b4_384 (by omega) (by omega) hc
    by_cases h392 : i<400
    · exact of_rect b4_392 (by omega) (by omega) hc
    by_cases h400 : i<408
    · exact of_rect b4_400 (by omega) (by omega) hc
    by_cases h408 : i<416
    · exact of_rect b4_408 (by omega) (by omega) hc
    by_cases h416 : i<424
    · exact of_rect b4_416 (by omega) (by omega) hc
    by_cases h424 : i<432
    · exact of_rect b4_424 (by omega) (by omega) hc
    by_cases h432 : i<440
    · exact of_rect b4_432 (by omega) (by omega) hc
    by_cases h440 : i<448
    · exact of_rect b4_440 (by omega) (by omega) hc
    by_cases h448 : i<456
    · exact of_rect b4_448 (by omega) (by omega) hc
    by_cases h456 : i<464
    · exact of_rect b4_456 (by omega) (by omega) hc
    by_cases h464 : i<472
    · exact of_rect b4_464 (by omega) (by omega) hc
    by_cases h472 : i<480
    · exact of_rect b4_472 (by omega) (by omega) hc
    by_cases h480 : i<488
    · exact of_rect b4_480 (by omega) (by omega) hc
    by_cases h488 : i<496
    · exact of_rect b4_488 (by omega) (by omega) hc
    exact of_rect b4_496 (by omega) (by omega) hc
  · change i<207 at hi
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
    by_cases h96 : i<104
    · exact of_rect b5_96 (by omega) (by omega) hc
    by_cases h104 : i<112
    · exact of_rect b5_104 (by omega) (by omega) hc
    by_cases h112 : i<120
    · exact of_rect b5_112 (by omega) (by omega) hc
    by_cases h120 : i<128
    · exact of_rect b5_120 (by omega) (by omega) hc
    by_cases h128 : i<136
    · exact of_rect b5_128 (by omega) (by omega) hc
    by_cases h136 : i<144
    · exact of_rect b5_136 (by omega) (by omega) hc
    by_cases h144 : i<152
    · exact of_rect b5_144 (by omega) (by omega) hc
    by_cases h152 : i<160
    · exact of_rect b5_152 (by omega) (by omega) hc
    by_cases h160 : i<168
    · exact of_rect b5_160 (by omega) (by omega) hc
    by_cases h168 : i<176
    · exact of_rect b5_168 (by omega) (by omega) hc
    by_cases h176 : i<184
    · exact of_rect b5_176 (by omega) (by omega) hc
    by_cases h184 : i<192
    · exact of_rect b5_184 (by omega) (by omega) hc
    by_cases h192 : i<200
    · exact of_rect b5_192 (by omega) (by omega) hc
    exact of_rect b5_200 (by omega) (by omega) hc
#print axioms seed
end WagonLeft.R16
