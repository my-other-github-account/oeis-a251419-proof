import Left09Chunk000
import Left09Chunk006
import Left09Chunk012
import Left09Chunk018
import Left09Chunk024
import Left09Chunk030
import Left09Chunk036
import Left09Chunk042
import Left09Chunk048
import Left09Chunk054
import Left09Chunk060
import Left09Chunk066
import Left09Chunk072
import Left09Chunk078
import Left09Chunk084
import Left09Chunk090
import Left09Chunk096
import Left09Chunk102
import Left09Chunk108
import Left09Chunk114
import Left09Chunk120
import Left09Chunk126
import Left09Chunk132
import Left09Chunk138
import Left09Chunk144
import Left09Chunk150
import Left09Chunk156
import Left09Chunk162
import Left09Chunk168
import Left09Chunk174
import Left09Chunk180
import Left09Chunk186
import Left09Chunk192
import Left09Chunk198
import Left09Chunk204
import Left09Chunk210
import Left09Chunk216
import Left09Chunk222
import Left09Chunk228
import Left09Chunk234
import Left09Chunk240
import Left09Chunk246
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem seed : Seed 9 := by
  apply sound (C:=C) (by decide) (by decide) (fun j hj s hs => of_rect prices (by omega) hj hs) (by simpa using ini)
  intro j hj i hi c hc; interval_cases j
  · change i<74 at hi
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
    exact of_rect b0_72 (by omega) (by omega) hc
  · change i<321 at hi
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
    by_cases h312 : i<320
    · exact of_rect b1_312 (by omega) (by omega) hc
    exact of_rect b1_320 (by omega) (by omega) hc
  · change i<149 at hi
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
    by_cases h104 : i<112
    · exact of_rect b2_104 (by omega) (by omega) hc
    by_cases h112 : i<120
    · exact of_rect b2_112 (by omega) (by omega) hc
    by_cases h120 : i<128
    · exact of_rect b2_120 (by omega) (by omega) hc
    by_cases h128 : i<136
    · exact of_rect b2_128 (by omega) (by omega) hc
    by_cases h136 : i<144
    · exact of_rect b2_136 (by omega) (by omega) hc
    exact of_rect b2_144 (by omega) (by omega) hc
  · change i<293 at hi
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
    by_cases h240 : i<248
    · exact of_rect b3_240 (by omega) (by omega) hc
    by_cases h248 : i<256
    · exact of_rect b3_248 (by omega) (by omega) hc
    by_cases h256 : i<264
    · exact of_rect b3_256 (by omega) (by omega) hc
    by_cases h264 : i<272
    · exact of_rect b3_264 (by omega) (by omega) hc
    by_cases h272 : i<280
    · exact of_rect b3_272 (by omega) (by omega) hc
    by_cases h280 : i<288
    · exact of_rect b3_280 (by omega) (by omega) hc
    exact of_rect b3_288 (by omega) (by omega) hc
  · change i<875 at hi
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
    by_cases h496 : i<504
    · exact of_rect b4_496 (by omega) (by omega) hc
    by_cases h504 : i<512
    · exact of_rect b4_504 (by omega) (by omega) hc
    by_cases h512 : i<520
    · exact of_rect b4_512 (by omega) (by omega) hc
    by_cases h520 : i<528
    · exact of_rect b4_520 (by omega) (by omega) hc
    by_cases h528 : i<536
    · exact of_rect b4_528 (by omega) (by omega) hc
    by_cases h536 : i<544
    · exact of_rect b4_536 (by omega) (by omega) hc
    by_cases h544 : i<552
    · exact of_rect b4_544 (by omega) (by omega) hc
    by_cases h552 : i<560
    · exact of_rect b4_552 (by omega) (by omega) hc
    by_cases h560 : i<568
    · exact of_rect b4_560 (by omega) (by omega) hc
    by_cases h568 : i<576
    · exact of_rect b4_568 (by omega) (by omega) hc
    by_cases h576 : i<584
    · exact of_rect b4_576 (by omega) (by omega) hc
    by_cases h584 : i<592
    · exact of_rect b4_584 (by omega) (by omega) hc
    by_cases h592 : i<600
    · exact of_rect b4_592 (by omega) (by omega) hc
    by_cases h600 : i<608
    · exact of_rect b4_600 (by omega) (by omega) hc
    by_cases h608 : i<616
    · exact of_rect b4_608 (by omega) (by omega) hc
    by_cases h616 : i<624
    · exact of_rect b4_616 (by omega) (by omega) hc
    by_cases h624 : i<632
    · exact of_rect b4_624 (by omega) (by omega) hc
    by_cases h632 : i<640
    · exact of_rect b4_632 (by omega) (by omega) hc
    by_cases h640 : i<648
    · exact of_rect b4_640 (by omega) (by omega) hc
    by_cases h648 : i<656
    · exact of_rect b4_648 (by omega) (by omega) hc
    by_cases h656 : i<664
    · exact of_rect b4_656 (by omega) (by omega) hc
    by_cases h664 : i<672
    · exact of_rect b4_664 (by omega) (by omega) hc
    by_cases h672 : i<680
    · exact of_rect b4_672 (by omega) (by omega) hc
    by_cases h680 : i<688
    · exact of_rect b4_680 (by omega) (by omega) hc
    by_cases h688 : i<696
    · exact of_rect b4_688 (by omega) (by omega) hc
    by_cases h696 : i<704
    · exact of_rect b4_696 (by omega) (by omega) hc
    by_cases h704 : i<712
    · exact of_rect b4_704 (by omega) (by omega) hc
    by_cases h712 : i<720
    · exact of_rect b4_712 (by omega) (by omega) hc
    by_cases h720 : i<728
    · exact of_rect b4_720 (by omega) (by omega) hc
    by_cases h728 : i<736
    · exact of_rect b4_728 (by omega) (by omega) hc
    by_cases h736 : i<744
    · exact of_rect b4_736 (by omega) (by omega) hc
    by_cases h744 : i<752
    · exact of_rect b4_744 (by omega) (by omega) hc
    by_cases h752 : i<760
    · exact of_rect b4_752 (by omega) (by omega) hc
    by_cases h760 : i<768
    · exact of_rect b4_760 (by omega) (by omega) hc
    by_cases h768 : i<776
    · exact of_rect b4_768 (by omega) (by omega) hc
    by_cases h776 : i<784
    · exact of_rect b4_776 (by omega) (by omega) hc
    by_cases h784 : i<792
    · exact of_rect b4_784 (by omega) (by omega) hc
    by_cases h792 : i<800
    · exact of_rect b4_792 (by omega) (by omega) hc
    by_cases h800 : i<808
    · exact of_rect b4_800 (by omega) (by omega) hc
    by_cases h808 : i<816
    · exact of_rect b4_808 (by omega) (by omega) hc
    by_cases h816 : i<824
    · exact of_rect b4_816 (by omega) (by omega) hc
    by_cases h824 : i<832
    · exact of_rect b4_824 (by omega) (by omega) hc
    by_cases h832 : i<840
    · exact of_rect b4_832 (by omega) (by omega) hc
    by_cases h840 : i<848
    · exact of_rect b4_840 (by omega) (by omega) hc
    by_cases h848 : i<856
    · exact of_rect b4_848 (by omega) (by omega) hc
    by_cases h856 : i<864
    · exact of_rect b4_856 (by omega) (by omega) hc
    by_cases h864 : i<872
    · exact of_rect b4_864 (by omega) (by omega) hc
    exact of_rect b4_872 (by omega) (by omega) hc
  · change i<232 at hi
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
    by_cases h200 : i<208
    · exact of_rect b5_200 (by omega) (by omega) hc
    by_cases h208 : i<216
    · exact of_rect b5_208 (by omega) (by omega) hc
    by_cases h216 : i<224
    · exact of_rect b5_216 (by omega) (by omega) hc
    exact of_rect b5_224 (by omega) (by omega) hc
#print axioms seed
end WagonLeft.R09
