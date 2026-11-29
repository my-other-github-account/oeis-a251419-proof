import A251PhaseBatch000
import A251PhaseBatch001
import A251PhaseBatch002
import A251PhaseBatch003
import A251PhaseBatch004
import A251PhaseBatch005
import A251PhaseBatch006
import A251PhaseBatch007
import A251PhaseBatch008
import A251PhaseBatch009
import A251PhaseBatch010
import A251PhaseBatch011
import A251PhaseBatch012
import A251PhaseBatch013
import A251PhaseBatch014
import A251PhaseBatch015
import A251PhaseBatch016
import A251PhaseBatch017
import A251PhaseBatch018
import A251PhaseBatch019
import A251PhaseBatch020
import A251PhaseBatch021
import A251PhaseBatch022
import A251PhaseBatch023
import A251PhaseBatch024
import A251PhaseBatch025
import A251PhaseBatch026
import A251PhaseBatch027
import A251PhaseBatch028
import A251PhaseBatch029
import A251PhaseBatch030
import A251PhaseBatch031
import A251PhaseBatch032
import A251PhaseBatch033
import A251PhaseBatch034
import A251PhaseBatch035
import A251PhaseBatch036
import A251PhaseBatch037
import A251PhaseBatch038
import A251PhaseBatch039
import A251PhaseBatch040
import A251PhaseBatch041
import A251PhaseBatch042
import A251PhaseBatch043
import A251PhaseBatch044
import A251PhaseBatch045
import A251PhaseBatch046
import A251PhaseBatch047
import A251PhaseBatch048
import A251PhaseBatch049
import A251PhaseBatch050
import A251PhaseBatch051
import A251PhaseBatch052
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H12 : Rect 0 1 0 64 := mergeC H13 H14
theorem H15 : Rect 0 1 64 64 := mergeC H16 H17
theorem H11 : Rect 0 1 0 128 := mergeC H12 H15
theorem H19 : Rect 0 1 128 64 := mergeC H20 H21
theorem H22 : Rect 0 1 192 64 := mergeC H23 H24
theorem H18 : Rect 0 1 128 128 := mergeC H19 H22
theorem H10 : Rect 0 1 0 256 := mergeC H11 H18
theorem H27 : Rect 0 1 256 64 := mergeC H28 H29
theorem H30 : Rect 0 1 320 64 := mergeC H31 H32
theorem H26 : Rect 0 1 256 128 := mergeC H27 H30
theorem H34 : Rect 0 1 384 64 := mergeC H35 H36
theorem H37 : Rect 0 1 448 64 := mergeC H38 H39
theorem H33 : Rect 0 1 384 128 := mergeC H34 H37
theorem H25 : Rect 0 1 256 256 := mergeC H26 H33
theorem H9 : Rect 0 1 0 512 := mergeC H10 H25
theorem H42 : Rect 1 1 0 128 := mergeC H43 H44
theorem H45 : Rect 1 1 128 128 := mergeC H46 H47
theorem H41 : Rect 1 1 0 256 := mergeC H42 H45
theorem H49 : Rect 1 1 256 128 := mergeC H50 H51
theorem H52 : Rect 1 1 384 128 := mergeC H53 H54
theorem H48 : Rect 1 1 256 256 := mergeC H49 H52
theorem H40 : Rect 1 1 0 512 := mergeC H41 H48
theorem H8 : Rect 0 2 0 512 := mergeB H9 H40
theorem H57 : Rect 2 1 0 256 := mergeC H58 H59
theorem H60 : Rect 2 1 256 256 := mergeC H61 H62
theorem H56 : Rect 2 1 0 512 := mergeC H57 H60
theorem H64 : Rect 3 1 0 256 := mergeC H65 H66
theorem H67 : Rect 3 1 256 256 := mergeC H68 H69
theorem H63 : Rect 3 1 0 512 := mergeC H64 H67
theorem H55 : Rect 2 2 0 512 := mergeB H56 H63
theorem H7 : Rect 0 4 0 512 := mergeB H8 H55
theorem H73 : Rect 4 1 0 256 := mergeC H74 H75
theorem H76 : Rect 4 1 256 256 := mergeC H77 H78
theorem H72 : Rect 4 1 0 512 := mergeC H73 H76
theorem H79 : Rect 5 1 0 512 := mergeC H80 H81
theorem H71 : Rect 4 2 0 512 := mergeB H72 H79
theorem H83 : Rect 6 1 0 512 := mergeC H84 H85
theorem H86 : Rect 7 1 0 512 := mergeC H87 H88
theorem H82 : Rect 6 2 0 512 := mergeB H83 H86
theorem H70 : Rect 4 4 0 512 := mergeB H71 H82
theorem H6 : Rect 0 8 0 512 := mergeB H7 H70
theorem H93 : Rect 8 1 0 256 := mergeC H94 H95
theorem H96 : Rect 8 1 256 256 := mergeC H97 H98
theorem H92 : Rect 8 1 0 512 := mergeC H93 H96
theorem H91 : Rect 8 2 0 512 := mergeB H92 H99
theorem H100 : Rect 10 2 0 512 := mergeB H101 H102
theorem H90 : Rect 8 4 0 512 := mergeB H91 H100
theorem H105 : Rect 12 1 0 512 := mergeC H106 H107
theorem H104 : Rect 12 2 0 512 := mergeB H105 H108
theorem H109 : Rect 14 2 0 512 := mergeB H110 H111
theorem H103 : Rect 12 4 0 512 := mergeB H104 H109
theorem H89 : Rect 8 8 0 512 := mergeB H90 H103
theorem H5 : Rect 0 16 0 512 := mergeB H6 H89
theorem H117 : Rect 16 1 0 256 := mergeC H118 H119
theorem H120 : Rect 16 1 256 256 := mergeC H121 H122
theorem H116 : Rect 16 1 0 512 := mergeC H117 H120
theorem H115 : Rect 16 2 0 512 := mergeB H116 H123
theorem H114 : Rect 16 4 0 512 := mergeB H115 H124
theorem H126 : Rect 20 2 0 512 := mergeB H127 H128
theorem H125 : Rect 20 4 0 512 := mergeB H126 H129
theorem H113 : Rect 16 8 0 512 := mergeB H114 H125
theorem H133 : Rect 24 1 0 512 := mergeC H134 H135
theorem H132 : Rect 24 2 0 512 := mergeB H133 H136
theorem H131 : Rect 24 4 0 512 := mergeB H132 H137
theorem H139 : Rect 28 2 0 512 := mergeB H140 H141
theorem H138 : Rect 28 4 0 512 := mergeB H139 H142
theorem H130 : Rect 24 8 0 512 := mergeB H131 H138
theorem H112 : Rect 16 16 0 512 := mergeB H113 H130
theorem H4 : Rect 0 32 0 512 := mergeB H5 H112
theorem H149 : Rect 32 1 0 256 := mergeC H150 H151
theorem H152 : Rect 32 1 256 256 := mergeC H153 H154
theorem H148 : Rect 32 1 0 512 := mergeC H149 H152
theorem H147 : Rect 32 2 0 512 := mergeB H148 H155
theorem H146 : Rect 32 4 0 512 := mergeB H147 H156
theorem H157 : Rect 36 4 0 512 := mergeB H158 H159
theorem H145 : Rect 32 8 0 512 := mergeB H146 H157
theorem H162 : Rect 40 2 0 512 := mergeB H163 H164
theorem H161 : Rect 40 4 0 512 := mergeB H162 H165
theorem H166 : Rect 44 4 0 512 := mergeB H167 H168
theorem H160 : Rect 40 8 0 512 := mergeB H161 H166
theorem H144 : Rect 32 16 0 512 := mergeB H145 H160
theorem H173 : Rect 48 1 0 512 := mergeC H174 H175
theorem H172 : Rect 48 2 0 512 := mergeB H173 H176
theorem H171 : Rect 48 4 0 512 := mergeB H172 H177
theorem H178 : Rect 52 4 0 512 := mergeB H179 H180
theorem H170 : Rect 48 8 0 512 := mergeB H171 H178
theorem H183 : Rect 56 2 0 512 := mergeB H184 H185
theorem H182 : Rect 56 4 0 512 := mergeB H183 H186
theorem H187 : Rect 60 4 0 512 := mergeB H188 H189
theorem H181 : Rect 56 8 0 512 := mergeB H182 H187
theorem H169 : Rect 48 16 0 512 := mergeB H170 H181
theorem H143 : Rect 32 32 0 512 := mergeB H144 H169
theorem H3 : Rect 0 64 0 512 := mergeB H4 H143
theorem H197 : Rect 64 1 0 256 := mergeC H198 H199
theorem H200 : Rect 64 1 256 256 := mergeC H201 H202
theorem H196 : Rect 64 1 0 512 := mergeC H197 H200
theorem H195 : Rect 64 2 0 512 := mergeB H196 H203
theorem H194 : Rect 64 4 0 512 := mergeB H195 H204
theorem H205 : Rect 68 4 0 512 := mergeB H206 H207
theorem H193 : Rect 64 8 0 512 := mergeB H194 H205
theorem H208 : Rect 72 8 0 512 := mergeB H209 H210
theorem H192 : Rect 64 16 0 512 := mergeB H193 H208
theorem H214 : Rect 80 2 0 512 := mergeB H215 H216
theorem H213 : Rect 80 4 0 512 := mergeB H214 H217
theorem H212 : Rect 80 8 0 512 := mergeB H213 H218
theorem H219 : Rect 88 8 0 512 := mergeB H220 H221
theorem H211 : Rect 80 16 0 512 := mergeB H212 H219
theorem H191 : Rect 64 32 0 512 := mergeB H192 H211
theorem H227 : Rect 96 1 0 512 := mergeC H228 H229
theorem H226 : Rect 96 2 0 512 := mergeB H227 H230
theorem H225 : Rect 96 4 0 512 := mergeB H226 H231
theorem H224 : Rect 96 8 0 512 := mergeB H225 H232
theorem H233 : Rect 104 8 0 512 := mergeB H234 H235
theorem H223 : Rect 96 16 0 512 := mergeB H224 H233
theorem H239 : Rect 112 2 0 512 := mergeB H240 H241
theorem H238 : Rect 112 4 0 512 := mergeB H239 H242
theorem H237 : Rect 112 8 0 512 := mergeB H238 H243
theorem H244 : Rect 120 8 0 512 := mergeB H245 H246
theorem H236 : Rect 112 16 0 512 := mergeB H237 H244
theorem H222 : Rect 96 32 0 512 := mergeB H223 H236
theorem H190 : Rect 64 64 0 512 := mergeB H191 H222
theorem H2 : Rect 0 128 0 512 := mergeB H3 H190
theorem H256 : Rect 128 1 0 128 := mergeC H257 H258
theorem H259 : Rect 128 1 128 128 := mergeC H260 H261
theorem H255 : Rect 128 1 0 256 := mergeC H256 H259
theorem H263 : Rect 128 1 256 128 := mergeC H264 H265
theorem H266 : Rect 128 1 384 128 := mergeC H267 H268
theorem H262 : Rect 128 1 256 256 := mergeC H263 H266
theorem H254 : Rect 128 1 0 512 := mergeC H255 H262
theorem H269 : Rect 129 1 0 512 := mergeC H270 H271
theorem H253 : Rect 128 2 0 512 := mergeB H254 H269
theorem H272 : Rect 130 2 0 512 := mergeB H273 H274
theorem H252 : Rect 128 4 0 512 := mergeB H253 H272
theorem H276 : Rect 132 2 0 512 := mergeB H277 H278
theorem H275 : Rect 132 4 0 512 := mergeB H276 H279
theorem H251 : Rect 128 8 0 512 := mergeB H252 H275
theorem H282 : Rect 136 2 0 512 := mergeB H283 H284
theorem H281 : Rect 136 4 0 512 := mergeB H282 H285
theorem H286 : Rect 140 4 0 512 := mergeB H287 H288
theorem H280 : Rect 136 8 0 512 := mergeB H281 H286
theorem H250 : Rect 128 16 0 512 := mergeB H251 H280
theorem H292 : Rect 144 2 0 512 := mergeB H293 H294
theorem H291 : Rect 144 4 0 512 := mergeB H292 H295
theorem H290 : Rect 144 8 0 512 := mergeB H291 H296
theorem H297 : Rect 152 8 0 512 := mergeB H298 H299
theorem H289 : Rect 144 16 0 512 := mergeB H290 H297
theorem H249 : Rect 128 32 0 512 := mergeB H250 H289
theorem H305 : Rect 160 1 0 512 := mergeC H306 H307
theorem H304 : Rect 160 2 0 512 := mergeB H305 H308
theorem H303 : Rect 160 4 0 512 := mergeB H304 H309
theorem H302 : Rect 160 8 0 512 := mergeB H303 H310
theorem H311 : Rect 168 8 0 512 := mergeB H312 H313
theorem H301 : Rect 160 16 0 512 := mergeB H302 H311
theorem H317 : Rect 176 2 0 512 := mergeB H318 H319
theorem H316 : Rect 176 4 0 512 := mergeB H317 H320
theorem H315 : Rect 176 8 0 512 := mergeB H316 H321
theorem H322 : Rect 184 8 0 512 := mergeB H323 H324
theorem H314 : Rect 176 16 0 512 := mergeB H315 H322
theorem H300 : Rect 160 32 0 512 := mergeB H301 H314
theorem H248 : Rect 128 64 0 512 := mergeB H249 H300
theorem H332 : Rect 192 1 0 256 := mergeC H333 H334
theorem H335 : Rect 192 1 256 256 := mergeC H336 H337
theorem H331 : Rect 192 1 0 512 := mergeC H332 H335
theorem H330 : Rect 192 2 0 512 := mergeB H331 H338
theorem H329 : Rect 192 4 0 512 := mergeB H330 H339
theorem H340 : Rect 196 4 0 512 := mergeB H341 H342
theorem H328 : Rect 192 8 0 512 := mergeB H329 H340
theorem H343 : Rect 200 8 0 512 := mergeB H344 H345
theorem H327 : Rect 192 16 0 512 := mergeB H328 H343
theorem H349 : Rect 208 2 0 512 := mergeB H350 H351
theorem H348 : Rect 208 4 0 512 := mergeB H349 H352
theorem H347 : Rect 208 8 0 512 := mergeB H348 H353
theorem H354 : Rect 216 8 0 512 := mergeB H355 H356
theorem H346 : Rect 208 16 0 512 := mergeB H347 H354
theorem H326 : Rect 192 32 0 512 := mergeB H327 H346
theorem H362 : Rect 224 1 0 512 := mergeC H363 H364
theorem H361 : Rect 224 2 0 512 := mergeB H362 H365
theorem H360 : Rect 224 4 0 512 := mergeB H361 H366
theorem H359 : Rect 224 8 0 512 := mergeB H360 H367
theorem H368 : Rect 232 8 0 512 := mergeB H369 H370
theorem H358 : Rect 224 16 0 512 := mergeB H359 H368
theorem H374 : Rect 240 2 0 512 := mergeB H375 H376
theorem H373 : Rect 240 4 0 512 := mergeB H374 H377
theorem H372 : Rect 240 8 0 512 := mergeB H373 H378
theorem H379 : Rect 248 8 0 512 := mergeB H380 H381
theorem H371 : Rect 240 16 0 512 := mergeB H372 H379
theorem H357 : Rect 224 32 0 512 := mergeB H358 H371
theorem H325 : Rect 192 64 0 512 := mergeB H326 H357
theorem H247 : Rect 128 128 0 512 := mergeB H248 H325
theorem H1 : Rect 0 256 0 512 := mergeB H2 H247
theorem H393 : Rect 256 1 0 64 := mergeC H394 H395
theorem H396 : Rect 256 1 64 64 := mergeC H397 H398
theorem H392 : Rect 256 1 0 128 := mergeC H393 H396
theorem H400 : Rect 256 1 128 64 := mergeC H401 H402
theorem H403 : Rect 256 1 192 64 := mergeC H404 H405
theorem H399 : Rect 256 1 128 128 := mergeC H400 H403
theorem H391 : Rect 256 1 0 256 := mergeC H392 H399
theorem H408 : Rect 256 1 256 64 := mergeC H409 H410
theorem H411 : Rect 256 1 320 64 := mergeC H412 H413
theorem H407 : Rect 256 1 256 128 := mergeC H408 H411
theorem H415 : Rect 256 1 384 64 := mergeC H416 H417
theorem H418 : Rect 256 1 448 64 := mergeC H419 H420
theorem H414 : Rect 256 1 384 128 := mergeC H415 H418
theorem H406 : Rect 256 1 256 256 := mergeC H407 H414
theorem H390 : Rect 256 1 0 512 := mergeC H391 H406
theorem H422 : Rect 257 1 0 256 := mergeC H423 H424
theorem H425 : Rect 257 1 256 256 := mergeC H426 H427
theorem H421 : Rect 257 1 0 512 := mergeC H422 H425
theorem H389 : Rect 256 2 0 512 := mergeB H390 H421
theorem H429 : Rect 258 1 0 512 := mergeC H430 H431
theorem H432 : Rect 259 1 0 512 := mergeC H433 H434
theorem H428 : Rect 258 2 0 512 := mergeB H429 H432
theorem H388 : Rect 256 4 0 512 := mergeB H389 H428
theorem H437 : Rect 260 1 0 512 := mergeC H438 H439
theorem H436 : Rect 260 2 0 512 := mergeB H437 H440
theorem H441 : Rect 262 2 0 512 := mergeB H442 H443
theorem H435 : Rect 260 4 0 512 := mergeB H436 H441
theorem H387 : Rect 256 8 0 512 := mergeB H388 H435
theorem H447 : Rect 264 1 0 512 := mergeC H448 H449
theorem H446 : Rect 264 2 0 512 := mergeB H447 H450
theorem H445 : Rect 264 4 0 512 := mergeB H446 H451
theorem H453 : Rect 268 2 0 512 := mergeB H454 H455
theorem H452 : Rect 268 4 0 512 := mergeB H453 H456
theorem H444 : Rect 264 8 0 512 := mergeB H445 H452
theorem H386 : Rect 256 16 0 512 := mergeB H387 H444
theorem H461 : Rect 272 1 0 512 := mergeC H462 H463
theorem H460 : Rect 272 2 0 512 := mergeB H461 H464
theorem H459 : Rect 272 4 0 512 := mergeB H460 H465
theorem H466 : Rect 276 4 0 512 := mergeB H467 H468
theorem H458 : Rect 272 8 0 512 := mergeB H459 H466
theorem H471 : Rect 280 2 0 512 := mergeB H472 H473
theorem H470 : Rect 280 4 0 512 := mergeB H471 H474
theorem H475 : Rect 284 4 0 512 := mergeB H476 H477
theorem H469 : Rect 280 8 0 512 := mergeB H470 H475
theorem H457 : Rect 272 16 0 512 := mergeB H458 H469
theorem H385 : Rect 256 32 0 512 := mergeB H386 H457
theorem H483 : Rect 288 1 0 512 := mergeC H484 H485
theorem H482 : Rect 288 2 0 512 := mergeB H483 H486
theorem H481 : Rect 288 4 0 512 := mergeB H482 H487
theorem H480 : Rect 288 8 0 512 := mergeB H481 H488
theorem H489 : Rect 296 8 0 512 := mergeB H490 H491
theorem H479 : Rect 288 16 0 512 := mergeB H480 H489
theorem H495 : Rect 304 2 0 512 := mergeB H496 H497
theorem H494 : Rect 304 4 0 512 := mergeB H495 H498
theorem H493 : Rect 304 8 0 512 := mergeB H494 H499
theorem H500 : Rect 312 8 0 512 := mergeB H501 H502
theorem H492 : Rect 304 16 0 512 := mergeB H493 H500
theorem H478 : Rect 288 32 0 512 := mergeB H479 H492
theorem H384 : Rect 256 64 0 512 := mergeB H385 H478
theorem H510 : Rect 320 1 0 256 := mergeC H511 H512
theorem H513 : Rect 320 1 256 256 := mergeC H514 H515
theorem H509 : Rect 320 1 0 512 := mergeC H510 H513
theorem H508 : Rect 320 2 0 512 := mergeB H509 H516
theorem H507 : Rect 320 4 0 512 := mergeB H508 H517
theorem H518 : Rect 324 4 0 512 := mergeB H519 H520
theorem H506 : Rect 320 8 0 512 := mergeB H507 H518
theorem H521 : Rect 328 8 0 512 := mergeB H522 H523
theorem H505 : Rect 320 16 0 512 := mergeB H506 H521
theorem H527 : Rect 336 2 0 512 := mergeB H528 H529
theorem H526 : Rect 336 4 0 512 := mergeB H527 H530
theorem H525 : Rect 336 8 0 512 := mergeB H526 H531
theorem H532 : Rect 344 8 0 512 := mergeB H533 H534
theorem H524 : Rect 336 16 0 512 := mergeB H525 H532
theorem H504 : Rect 320 32 0 512 := mergeB H505 H524
theorem H540 : Rect 352 1 0 512 := mergeC H541 H542
theorem H539 : Rect 352 2 0 512 := mergeB H540 H543
theorem H538 : Rect 352 4 0 512 := mergeB H539 H544
theorem H537 : Rect 352 8 0 512 := mergeB H538 H545
theorem H546 : Rect 360 8 0 512 := mergeB H547 H548
theorem H536 : Rect 352 16 0 512 := mergeB H537 H546
theorem H552 : Rect 368 2 0 512 := mergeB H553 H554
theorem H551 : Rect 368 4 0 512 := mergeB H552 H555
theorem H550 : Rect 368 8 0 512 := mergeB H551 H556
theorem H557 : Rect 376 8 0 512 := mergeB H558 H559
theorem H549 : Rect 368 16 0 512 := mergeB H550 H557
theorem H535 : Rect 352 32 0 512 := mergeB H536 H549
theorem H503 : Rect 320 64 0 512 := mergeB H504 H535
theorem H383 : Rect 256 128 0 512 := mergeB H384 H503
theorem H569 : Rect 384 1 0 128 := mergeC H570 H571
theorem H572 : Rect 384 1 128 128 := mergeC H573 H574
theorem H568 : Rect 384 1 0 256 := mergeC H569 H572
theorem H576 : Rect 384 1 256 128 := mergeC H577 H578
theorem H579 : Rect 384 1 384 128 := mergeC H580 H581
theorem H575 : Rect 384 1 256 256 := mergeC H576 H579
theorem H567 : Rect 384 1 0 512 := mergeC H568 H575
theorem H582 : Rect 385 1 0 512 := mergeC H583 H584
theorem H566 : Rect 384 2 0 512 := mergeB H567 H582
theorem H585 : Rect 386 2 0 512 := mergeB H586 H587
theorem H565 : Rect 384 4 0 512 := mergeB H566 H585
theorem H589 : Rect 388 2 0 512 := mergeB H590 H591
theorem H588 : Rect 388 4 0 512 := mergeB H589 H592
theorem H564 : Rect 384 8 0 512 := mergeB H565 H588
theorem H595 : Rect 392 2 0 512 := mergeB H596 H597
theorem H594 : Rect 392 4 0 512 := mergeB H595 H598
theorem H599 : Rect 396 4 0 512 := mergeB H600 H601
theorem H593 : Rect 392 8 0 512 := mergeB H594 H599
theorem H563 : Rect 384 16 0 512 := mergeB H564 H593
theorem H605 : Rect 400 2 0 512 := mergeB H606 H607
theorem H604 : Rect 400 4 0 512 := mergeB H605 H608
theorem H603 : Rect 400 8 0 512 := mergeB H604 H609
theorem H610 : Rect 408 8 0 512 := mergeB H611 H612
theorem H602 : Rect 400 16 0 512 := mergeB H603 H610
theorem H562 : Rect 384 32 0 512 := mergeB H563 H602
theorem H618 : Rect 416 1 0 512 := mergeC H619 H620
theorem H617 : Rect 416 2 0 512 := mergeB H618 H621
theorem H616 : Rect 416 4 0 512 := mergeB H617 H622
theorem H615 : Rect 416 8 0 512 := mergeB H616 H623
theorem H624 : Rect 424 8 0 512 := mergeB H625 H626
theorem H614 : Rect 416 16 0 512 := mergeB H615 H624
theorem H630 : Rect 432 2 0 512 := mergeB H631 H632
theorem H629 : Rect 432 4 0 512 := mergeB H630 H633
theorem H628 : Rect 432 8 0 512 := mergeB H629 H634
theorem H635 : Rect 440 8 0 512 := mergeB H636 H637
theorem H627 : Rect 432 16 0 512 := mergeB H628 H635
theorem H613 : Rect 416 32 0 512 := mergeB H614 H627
theorem H561 : Rect 384 64 0 512 := mergeB H562 H613
theorem H645 : Rect 448 1 0 256 := mergeC H646 H647
theorem H648 : Rect 448 1 256 256 := mergeC H649 H650
theorem H644 : Rect 448 1 0 512 := mergeC H645 H648
theorem H643 : Rect 448 2 0 512 := mergeB H644 H651
theorem H642 : Rect 448 4 0 512 := mergeB H643 H652
theorem H653 : Rect 452 4 0 512 := mergeB H654 H655
theorem H641 : Rect 448 8 0 512 := mergeB H642 H653
theorem H656 : Rect 456 8 0 512 := mergeB H657 H658
theorem H640 : Rect 448 16 0 512 := mergeB H641 H656
theorem H662 : Rect 464 2 0 512 := mergeB H663 H664
theorem H661 : Rect 464 4 0 512 := mergeB H662 H665
theorem H660 : Rect 464 8 0 512 := mergeB H661 H666
theorem H667 : Rect 472 8 0 512 := mergeB H668 H669
theorem H659 : Rect 464 16 0 512 := mergeB H660 H667
theorem H639 : Rect 448 32 0 512 := mergeB H640 H659
theorem H675 : Rect 480 1 0 512 := mergeC H676 H677
theorem H674 : Rect 480 2 0 512 := mergeB H675 H678
theorem H673 : Rect 480 4 0 512 := mergeB H674 H679
theorem H672 : Rect 480 8 0 512 := mergeB H673 H680
theorem H681 : Rect 488 8 0 512 := mergeB H682 H683
theorem H671 : Rect 480 16 0 512 := mergeB H672 H681
theorem H687 : Rect 496 2 0 512 := mergeB H688 H689
theorem H686 : Rect 496 4 0 512 := mergeB H687 H690
theorem H685 : Rect 496 8 0 512 := mergeB H686 H691
theorem H692 : Rect 504 8 0 512 := mergeB H693 H694
theorem H684 : Rect 496 16 0 512 := mergeB H685 H692
theorem H670 : Rect 480 32 0 512 := mergeB H671 H684
theorem H638 : Rect 448 64 0 512 := mergeB H639 H670
theorem H560 : Rect 384 128 0 512 := mergeB H561 H638
theorem H382 : Rect 256 256 0 512 := mergeB H383 H560
theorem H0 : Rect 0 512 0 512 := mergeB H1 H382
theorem actualEdge (a b c : Fin 512) (h : need a b &&& cover c = need a b) :
    (g (label b (need a b)) (label c (need b c)) : Int) ≤ Q8 b + d b (need a b) - d c (need b c) := by
 have h₁ := Bool.and_eq_true_iff.mp (H0 b a (Nat.zero_le _) b.isLt (Nat.zero_le _) a.isLt)
 have h₂ := Bool.and_eq_true_iff.mp (H0 b c (Nat.zero_le _) b.isLt (Nat.zero_le _) c.isLt)
 have hm : need a b ∈ ts b := List.contains_iff_mem.mp h₁.1
 have e := List.all_eq_true.mp h₂.2 (need a b) hm
 simpa [edge,h] using e
#print axioms actualEdge
end A251Phase
