BEGIN C0MAZVAM
BEGIN C0MAZ25W

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",2)~ THEN BMAZZY lt1
@0
END
  ++ @1 + lt1.1
  ++ @2 + lt1.2
  ++ @3 + lt1.3
  ++ @4 + lt1.0

CHAIN BMAZZY lt1.0
@5
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt1.1
@6
EXTERN BMAZZY lt1.3

CHAIN BMAZZY lt1.2
@7
EXTERN BMAZZY lt1.3

CHAIN BMAZZY lt1.3
@8
= @9
END
  ++ @10 + lt1.4
  ++ @11 + lt1.5
  ++ @12 + lt1.6

CHAIN BMAZZY lt1.4
@13
END
  ++ @14 + lt1.5
  ++ @15 + lt1.6

CHAIN BMAZZY lt1.5
@16
== BMAZZY @17
END
  ++ @18 + lt1.7
  ++ @19 + lt1.8
  ++ @20 + lt1.6

CHAIN BMAZZY lt1.6
@21
EXIT

CHAIN BMAZZY lt1.7
@22
EXTERN BMAZZY lt1.8

CHAIN BMAZZY lt1.8
@23
== BMAZZY @24
END
  ++ @25 + lt1.9
  ++ @26 + lt1.10
  ++ @27 + lt1.10
  ++ @28 + lt1.11
  ++ @29 + lt1.12

CHAIN BMAZZY lt1.9
@30
END
  ++ @31 + lt1.10
  ++ @32 + lt1.10
  ++ @33 + lt1.11

CHAIN BMAZZY lt1.10
@34
EXTERN BMAZZY lt1.12

CHAIN BMAZZY lt1.11
@35
= @36
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt1.12
@37
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",4)~ THEN BMAZZY lt2
@38
END
  ++ @39 + lt2.1
  ++ @40 + lt2.2
  ++ @41 + lt2.3
  ++ @42 + lt2.0

CHAIN BMAZZY lt2.0
@43
EXIT

CHAIN BMAZZY lt2.1
@44
EXTERN BMAZZY lt2.4

CHAIN BMAZZY lt2.2
@45
EXTERN BMAZZY lt2.4

CHAIN BMAZZY lt2.3
@46
EXTERN BMAZZY lt2.4

CHAIN BMAZZY lt2.4
@47
END
  ++ @48 + lt2.5
  ++ @49 + lt2.6
  ++ @50 + lt2.7
  ++ @51 + lt2.8

CHAIN BMAZZY lt2.5
@52
EXTERN BMAZZY lt2.9

CHAIN BMAZZY lt2.6
@53
EXTERN BMAZZY lt2.9

CHAIN BMAZZY lt2.7
@54
EXTERN BMAZZY lt2.9

CHAIN BMAZZY lt2.8
@55
EXTERN BMAZZY lt2.9

CHAIN BMAZZY lt2.9
@56
= @57
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",6)~ THEN BMAZZY lt3
@58
END
  ++ @59 + lt3.1
  ++ @60 + lt3.1
  ++ @61 + lt3.0

CHAIN BMAZZY lt3.0
@62
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt3.1
@63
== BMAZZY IF ~!GlobalGT("Chapter","GLOBAL",%bg2_chapter_3%)~ THEN @64
== BMAZZY IF ~!InParty("Imoen")
  GlobalGT("Chapter","GLOBAL",%bg2_chapter_3%)~ THEN @65
== BMAZZY IF ~InParty("Imoen")
  GlobalGT("Chapter","GLOBAL",%bg2_chapter_3%)~ THEN @65
END
  ++ @66 + lt3.2
  ++ @67 + lt3.3
  ++ @68 + lt3.4
  ++ @69 + lt3.5

CHAIN BMAZZY lt3.2
@70
EXTERN BMAZZY lt3.6

CHAIN BMAZZY lt3.3
@71
EXTERN BMAZZY lt3.6

CHAIN BMAZZY lt3.4
@72
EXTERN BMAZZY lt3.6

CHAIN BMAZZY lt3.5
@73
= @74
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt3.6
@75
== BMAZZY @76
== BMAZZY @77
END
  ++ @78 + lt3.7
  ++ @79 + lt3.8
  ++ @80 + lt3.9
  ++ @81 + lt3.5

CHAIN BMAZZY lt3.7
@82
EXTERN BMAZZY lt3.10

CHAIN BMAZZY lt3.8
@83
== BMAZZY @84
EXTERN BMAZZY lt3.10

CHAIN BMAZZY lt3.9
@85
EXTERN BMAZZY lt3.10

CHAIN BMAZZY lt3.10
@86
= @87
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",8)~ THEN BMAZZY lt4
@88
END
  ++ @89 + lt4.1
  ++ @90 + lt4.2
  ++ @91 + lt4.1
  ++ @92 + lt4.1
  ++ @93 + lt4.1
  ++ @94 + lt4.0

CHAIN BMAZZY lt4.0
@95
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt4.1
@96
EXTERN BMAZZY lt4.2

CHAIN BMAZZY lt4.2
@97
== BMAZZY IF ~!InParty("Keldorn")~ THEN @98
== BMAZZY IF ~InParty("Keldorn")~ THEN @99
== BMAZZY @100
END
  ++ @101 + lt4.3
  ++ @102 + lt4.4
  ++ @103 + lt4.4
  ++ @104 + lt4.5

CHAIN BMAZZY lt4.3
@105
EXTERN BMAZZY lt4.4

CHAIN BMAZZY lt4.4
@106
== BMAZZY @107
== BMAZZY @108
END
  ++ @109 + lt4.6
  ++ @110 + lt4.6
  ++ @111 + lt4.7

CHAIN BMAZZY lt4.5
@112
EXIT

CHAIN BMAZZY lt4.6
@113
== BMAZZY @114
== BMAZZY IF ~Class(Player1,PALADIN)~ THEN @115
== BMAZZY IF ~!Class(Player1,PALADIN)~ THEN @116
== BMAZZY @117
END
  ++ @118 + lt4.8
  ++ @119 + lt4.9
  ++ @120 + lt4.10

CHAIN BMAZZY lt4.7
@121
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt4.8
@122
EXTERN BMAZZY lt4.11

CHAIN BMAZZY lt4.9
@123
EXTERN BMAZZY lt4.11

CHAIN BMAZZY lt4.10
@124
EXTERN BMAZZY lt4.11

CHAIN BMAZZY lt4.11
@125
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",10)~ THEN BMAZZY lt5
@126
== BMAZZY @127
END
  + ~!GlobalGT("Chapter","GLOBAL",%bg2_chapter_3%)~ + @128 + lt5.1
  + ~GlobalGT("Chapter","GLOBAL",%bg2_chapter_3%)~ + @129 + lt5.1
  ++ @130 + lt5.2
  ++ @131 + lt5.3
  ++ @132 + lt5.0

CHAIN BMAZZY lt5.0
@133
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt5.1
@134
EXTERN BMAZZY lt5.4

CHAIN BMAZZY lt5.2
@135
EXTERN BMAZZY lt5.4

CHAIN BMAZZY lt5.3
@136
EXTERN BMAZZY lt5.4

CHAIN BMAZZY lt5.4
@137
= @138
= @139
END
  ++ @140 + lt5.5
  ++ @141 + lt5.6
  ++ @142 + lt5.7

CHAIN BMAZZY lt5.5
@143
EXTERN BMAZZY lt5.6

CHAIN BMAZZY lt5.6
@144
= @145
= @146
END
  ++ @147 + lt5.8
  ++ @148 + lt5.8
  ++ @149 + lt5.9

CHAIN BMAZZY lt5.7
@150
EXTERN BMAZZY lt5.6

CHAIN BMAZZY lt5.8
@151
EXTERN BMAZZY lt5.9

CHAIN BMAZZY lt5.9
@152
= @153
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",12)~ THEN BMAZZY lt6
@154
END
  ++ @155 + lt6.1
  ++ @156 + lt6.2
  ++ @157 + lt6.3
  ++ @158 + lt6.4
  ++ @159 + lt6.0

CHAIN BMAZZY lt6.0
@160
EXIT

CHAIN BMAZZY lt6.1
@161
= @162
= @163
= @164
END
  ++ @165 + lt6.5
  ++ @166 + lt6.6
  ++ @167 + lt6.7

CHAIN BMAZZY lt6.5
@168
= @169
= @170
= @171
END
  ++ @172 + lt6.8
  ++ @173 + lt6.8
  ++ @174 + lt6.0

CHAIN BMAZZY lt6.2
@175
EXTERN BMAZZY lt6.1

CHAIN BMAZZY lt6.3
@176
EXTERN BMAZZY lt6.1

CHAIN BMAZZY lt6.4
@177
EXTERN BMAZZY lt6.1

CHAIN BMAZZY lt6.6
@178
EXTERN BMAZZY lt6.5

CHAIN BMAZZY lt6.7
@179
EXTERN BMAZZY lt6.5

CHAIN BMAZZY lt6.8
@180
= @181
= @182
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",14)~ THEN BMAZZY lt7
@183
END
  ++ @184 + lt7.1
  ++ @185 + lt7.2
  ++ @186 + lt7.3
  ++ @187 + lt7.0

CHAIN BMAZZY lt7.0
@188
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt7.1
@189
EXTERN BMAZZY lt7.4

CHAIN BMAZZY lt7.2
@190
EXTERN BMAZZY lt7.4

CHAIN BMAZZY lt7.3
@191
EXTERN BMAZZY lt7.4

CHAIN BMAZZY lt7.4
@192
== BMAZZY @193
== BMAZZY @194
== BMAZZY @195
== BMAZZY @196
== BMAZZY @197
== BMAZZY @198
END
  ++ @199 + lt7.5
  ++ @200 + lt7.6
  ++ @201 + lt7.7

CHAIN BMAZZY lt7.5
@202
EXTERN BMAZZY lt7.8

CHAIN BMAZZY lt7.6
@203
EXTERN BMAZZY lt7.8

CHAIN BMAZZY lt7.7
@204
EXTERN BMAZZY lt7.8

CHAIN BMAZZY lt7.8
@205
== BMAZZY @206
== BMAZZY @207
END
  ++ @208 + lt7.9
  ++ @209 + lt7.10
  ++ @210 + lt7.11
  ++ @211 + lt7.12

CHAIN BMAZZY lt7.9
@212
EXTERN BMAZZY lt7.13

CHAIN BMAZZY lt7.10
@213
EXTERN BMAZZY lt7.13

CHAIN BMAZZY lt7.11
@214
EXTERN BMAZZY lt7.13

CHAIN BMAZZY lt7.12
@215
EXTERN BMAZZY lt7.13

CHAIN BMAZZY lt7.13
@216
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",16)~ THEN BMAZZY lt8
@217
DO ~IncrementGlobal("C0MazzyLoveTalk","GLOBAL",1)~ END
  ++ @218 + lt8.1
  ++ @219 + lt8.2
  ++ @220 + lt8.3
  ++ @221 + lt8.0

CHAIN BMAZZY lt8.0
@222
EXIT

CHAIN BMAZZY lt8.1
@223
EXTERN BMAZZY lt8.4

CHAIN BMAZZY lt8.2
@224
EXTERN BMAZZY lt8.4

CHAIN BMAZZY lt8.3
@225
EXTERN BMAZZY lt8.4

CHAIN BMAZZY lt8.4
@226
= @227
END
  ++ @228 + lt8.5
  ++ @229 + lt8.6
  ++ @230 + lt8.7
  ++ @231 + lt8.8

CHAIN BMAZZY lt8.5
@232
EXTERN BMAZZY lt8.9

CHAIN BMAZZY lt8.6
@233
EXTERN BMAZZY lt8.9

CHAIN BMAZZY lt8.7
@234
EXTERN BMAZZY lt8.9

CHAIN BMAZZY lt8.8
@235
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt8.9
@236
= @237
END
  ++ @238 + lt8.10
  ++ @239 + lt8.11
  ++ @240 + lt8.12

CHAIN BMAZZY lt8.10
@241
EXIT

CHAIN BMAZZY lt8.11
@242
END
  ++ @243 + lt8.13
  ++ @244 + lt8.13
  ++ @245 + lt8.10

CHAIN BMAZZY lt8.12
@246
= @247
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt8.13
@248
= @249
= @250
= @251
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",18)~ THEN BMAZZY lt9
@252
END
  ++ @253 + lt9.1
  ++ @254 + lt9.2
  ++ @255 + lt9.3
  ++ @256 + lt9.0

CHAIN BMAZZY lt9.0
@257
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt9.1
@258
EXTERN BMAZZY lt9.4

CHAIN BMAZZY lt9.2
@259
EXTERN BMAZZY lt9.4

CHAIN BMAZZY lt9.3
@260
EXTERN BMAZZY lt9.4

CHAIN BMAZZY lt9.4
@261
= @262
END
  ++ @263 + lt9.5
  ++ @264 + lt9.6
  ++ @265 + lt9.7
  ++ @266 + lt9.8

CHAIN BMAZZY lt9.5
@267
EXTERN BMAZZY lt9.8

CHAIN BMAZZY lt9.6
@268
== BMAZZY @269
EXTERN BMAZZY lt9.8

CHAIN BMAZZY lt9.7
@270
EXTERN BMAZZY lt9.8

CHAIN BMAZZY lt9.8
@271
== BMAZZY @272
== BMAZZY @273
END
  ++ @274 + lt9.9
  ++ @275 + lt9.10
  ++ @276 + lt9.11

CHAIN BMAZZY lt9.9
@277
EXTERN BMAZZY lt9.12

CHAIN BMAZZY lt9.10
@278
EXTERN BMAZZY lt9.12

CHAIN BMAZZY lt9.11
@279
EXTERN BMAZZY lt9.12

CHAIN BMAZZY lt9.12
@280
== BMAZZY @281
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",20)~ THEN BMAZZY lt10
@282
END
  ++ @283 + lt10.1
  ++ @284 + lt10.2
  ++ @285 + lt10.3
  ++ @286 + lt10.0

CHAIN BMAZZY lt10.0
@287
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt10.1
@288
== BMAZZY @289
== BMAZZY @290
== BMAZZY @291
== BMAZZY @292
END
  ++ @293 + lt10.4
  ++ @294 + lt10.5
  ++ @165 + lt10.6

CHAIN BMAZZY lt10.2
@295
EXTERN BMAZZY lt10.1

CHAIN BMAZZY lt10.3
@296
EXTERN BMAZZY lt10.1

CHAIN BMAZZY lt10.4
@297
EXTERN BMAZZY lt10.6

CHAIN BMAZZY lt10.5
@298
EXTERN BMAZZY lt10.6

CHAIN BMAZZY lt10.6
@299
== BMAZZY @300
END
  ++ @301 + lt10.7
  ++ @302 + lt10.8
  ++ @303 + lt10.7
  ++ @304 + lt10.0

CHAIN BMAZZY lt10.7
@305
== BMAZZY @306
EXIT

CHAIN BMAZZY lt10.8
@307
EXTERN BMAZZY lt10.7

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",22)~ THEN BMAZZY lt11
@308
END
  ++ @309 + lt11.1
  ++ @310 + lt11.2
  ++ @311 + lt11.3
  ++ @312 + lt11.0

CHAIN BMAZZY lt11.0
@313
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY lt11.1
@314
== BMAZZY @315
== BMAZZY @316
END
  ++ @317 + lt11.4
  ++ @318 + lt11.4
  ++ @319 + lt11.4
  ++ @320 + lt11.4
  ++ @321 + lt11.4
  ++ @322 + lt11.0

CHAIN BMAZZY lt11.2
@323
EXTERN BMAZZY lt11.1

CHAIN BMAZZY lt11.3
@324
END
  ++ @325 + lt11.1
  ++ @326 + lt11.0

CHAIN BMAZZY lt11.4
@327
== BMAZZY @328
== BMAZZY @329
END
  ++ @330 + lt11.5
  ++ @331 + lt11.5
  ++ @332 + lt11.6
  ++ @333 + lt11.0

CHAIN BMAZZY lt11.5
@334
== BMAZZY @335
END
  ++ @336 + lt11.7
  ++ @337 + lt11.8
  ++ @338 + lt11.9
  ++ @339 + lt11.12

CHAIN BMAZZY lt11.6
@340
EXTERN BMAZZY lt11.5

CHAIN BMAZZY lt11.7
@341
EXTERN BMAZZY lt11.10

CHAIN BMAZZY lt11.8
@342
EXTERN BMAZZY lt11.10

CHAIN BMAZZY lt11.9
@343
EXTERN BMAZZY lt11.10

CHAIN BMAZZY lt11.10
@344
END
  ++ @345 + lt11.11
  ++ @346 + lt11.12

CHAIN BMAZZY lt11.11
@347
EXTERN BMAZZY lt11.13

CHAIN BMAZZY lt11.12
@348
EXTERN BMAZZY lt11.13

CHAIN BMAZZY lt11.13
@349
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",2)~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",24)~ THEN BMAZZY lt12
@350
= @351
END
  ++ @352 + lt12.1
  ++ @353 + lt12.1
  ++ @354 + lt12.2

CHAIN BMAZZY lt12.1
@355
= @356
= @357
= @358
EXIT

CHAIN BMAZZY lt12.2
@359
EXTERN BMAZZY lt12.1

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",26)~ THEN BMAZZY lt13
@360
END
  ++ @361 + lt13.1
  ++ @362 + lt13.2
  ++ @363 + lt13.3
  ++ @364 + lt13.0

CHAIN BMAZZY lt13.0
@365
EXIT

CHAIN BMAZZY lt13.1
@366
EXTERN BMAZZY lt13.4

CHAIN BMAZZY lt13.2
@367
EXTERN BMAZZY lt13.4

CHAIN BMAZZY lt13.3
@368 
EXTERN BMAZZY lt13.4

CHAIN BMAZZY lt13.4
@369
= @370
END
  ++ @371 + lt13.5
  ++ @372 + lt13.5
  ++ @373 + lt13.6

CHAIN BMAZZY lt13.5
@374
EXTERN BMAZZY lt13.7

CHAIN BMAZZY lt13.6
@375
EXTERN BMAZZY lt13.7

CHAIN BMAZZY lt13.7
@376
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",28)~ THEN BMAZZY lt14
@377
DO ~IncrementGlobal("C0MazzyLoveTalk","GLOBAL",1)~ END
  ++ @378 + lt14.1
  ++ @379 + lt14.2
  ++ @380 + lt14.0

CHAIN BMAZZY lt14.0
@381
DO ~IncrementGlobal("C0MazzyLoveTalk","GLOBAL",2)
RealSetGlobalTimer("C0MazzyLoveTalkTimer","GLOBAL",2500)
RestParty()~ EXIT

CHAIN BMAZZY lt14.1
@382
= @383
EXTERN BMAZZY lt14.3

CHAIN BMAZZY lt14.2
@384
= @385
EXTERN BMAZZY lt14.3

CHAIN BMAZZY lt14.3
@386
= @387
END
  ++ @388 + lt14.4
  ++ @389 + lt14.5
  ++ @390 + lt14.5

CHAIN BMAZZY lt14.4
@391
EXTERN BMAZZY lt14.6

CHAIN BMAZZY lt14.5
@392
EXTERN BMAZZY lt14.6

CHAIN BMAZZY lt14.6
@393
= @394
END
  ++ @395 + lt14.7
  ++ @396 + lt14.0

CHAIN BMAZZY lt14.7
@397
DO ~RestParty()~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",30)~ THEN BMAZZY lt15
@398
== BMAZZY @399
END
  ++ @400 + lt15.1
  ++ @401 + lt15.2
  ++ @402 + lt15.0

CHAIN BMAZZY lt15.0
@403
EXIT

CHAIN BMAZZY lt15.1
@404
EXTERN BMAZZY lt15.2

CHAIN BMAZZY lt15.2
@405
== BMAZZY @406
== BMAZZY @407
END
  ++ @408 + lt15.3
  ++ @409 + lt15.4
  ++ @410 + lt15.5

CHAIN BMAZZY lt15.3
@411
EXTERN BMAZZY lt15.6

CHAIN BMAZZY lt15.4
@412
EXTERN BMAZZY lt15.6

CHAIN BMAZZY lt15.5
@413
EXTERN BMAZZY lt15.6

CHAIN BMAZZY lt15.6
@414
== BMAZZY @415
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",32)~ THEN BMAZZY lt16
@416
END
  ++ @417 + lt16.1
  + ~!InParty("Valygar")~ + @418 + lt16.2
  + ~InParty("Valygar")~ + @419 + lt16.3
  ++ @420 + lt16.4
  ++ @421 + lt16.0

CHAIN BMAZZY lt16.0
@422
EXIT

CHAIN BMAZZY lt16.1
@423
EXTERN BMAZZY lt16.4

CHAIN BMAZZY lt16.2
@424
EXTERN BMAZZY lt16.2

CHAIN BMAZZY lt16.3
@425
EXTERN BMAZZY lt16.2

CHAIN BMAZZY lt16.4
@426
== BMAZZY @427
== BMAZZY @428
END
  ++ @429 + lt16.5
  ++ @430 + lt16.6

CHAIN BMAZZY lt16.5
@431
EXTERN BMAZZY lt16.6

CHAIN BMAZZY lt16.6
@432
EXTERN BMAZZY lt16.7

CHAIN BMAZZY lt16.7
@433
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",34)~ THEN BMAZZY lt17
@434
= @435
END
  + ~!Gender(Player1,MALE)~ + @436 + lt17.1
  + ~Gender(Player1,MALE)
     !Race(Player1,DWARF)
     !Race(Player1,HALFLING)~ + @436 + lt17.1
  + ~Gender(Player1,MALE)
     OR(2)
     Race(Player1,HALFLING)
     Race(Player1,DWARF)~ + @437 + lt17.2
  + ~Gender(Player1,MALE)
     OR(2)
     Race(Player1,HALFLING)
     Race(Player1,DWARF)~ + @438 + lt17.3
  + ~!Gender(Player1,MALE)~ + @439 + lt17.3
  + ~Gender(Player1,MALE)
     !Race(Player1,DWARF)
     !Race(Player1,HALFLING)~ + @439 + lt17.3

CHAIN BMAZZY lt17.1
@440
EXTERN BMAZZY lt17.4

CHAIN BMAZZY lt17.2
@441
EXTERN BMAZZY lt17.4

CHAIN BMAZZY lt17.3
@442
EXTERN BMAZZY lt17.4

CHAIN BMAZZY lt17.4
@443
= @444
END
  + ~!Gender(Player1,MALE)~ + @445 + lt17.5
  + ~Gender(Player1,MALE)
     !Race(Player1,DWARF)
     !Race(Player1,HALFLING)~ + @445 + lt17.5
  + ~Gender(Player1,MALE)
     OR(2)
     Race(Player1,HALFLING)
     Race(Player1,DWARF)~ + @446 + lt17.6
  ++ @447 + lt17.7
  
CHAIN BMAZZY lt17.5
@448
EXTERN BMAZZY lt17.7

CHAIN BMAZZY lt17.6
@449
EXTERN BMAZZY lt17.7

CHAIN BMAZZY lt17.7
@450
= @451
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",36)~ THEN BMAZZY lt18
@452
END
  ++ @453 + lt18.1

CHAIN BMAZZY lt18.0
@454
= @455
EXIT

CHAIN BMAZZY lt18.1
@456
END
  ++ @457 + lt18.2
  ++ @458 + lt18.3
  ++ @459 + lt18.0

CHAIN BMAZZY lt18.2
@460
EXTERN BMAZZY lt18.3

CHAIN BMAZZY lt18.3
@461
== BMAZZY @462
== BMAZZY @463
END
  ++ @464 + lt18.4
  ++ @465 + lt18.5
  ++ @466 + lt18.6

CHAIN BMAZZY lt18.4
@467
EXTERN BMAZZY lt18.7

CHAIN BMAZZY lt18.5
@468
EXTERN BMAZZY lt18.7

CHAIN BMAZZY lt18.6
@469
EXTERN BMAZZY lt18.7

CHAIN BMAZZY lt18.7
@470
== BMAZZY @471
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",38)~ THEN BMAZZY lt19
@472
END
  ++ @473 + lt19.1
  ++ @474 + lt19.2
  ++ @475 + lt19.3

CHAIN BMAZZY lt19.1
@476
EXTERN BMAZZY lt19.4

CHAIN BMAZZY lt19.2
@477
EXTERN BMAZZY lt19.4

CHAIN BMAZZY lt19.3
@478
EXTERN BMAZZY lt19.4

CHAIN BMAZZY lt19.4
@479
== BMAZZY @480
== BMAZZY @481
END
  ++ @482 + lt19.5
  ++ @483 + lt19.6
  ++ @484 + lt19.7
  ++ @485 + lt19.7

CHAIN BMAZZY lt19.5
@486
EXTERN BMAZZY lt19.8

CHAIN BMAZZY lt19.6
@487
EXTERN BMAZZY lt19.8

CHAIN BMAZZY lt19.7
@488
EXTERN BMAZZY lt19.8

CHAIN BMAZZY lt19.8
@489
== BMAZZY @490
== BMAZZY @491
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalk","GLOBAL",40)~ THEN BMAZZY lt20
@492
== BMAZZY @493
END
  ++ @494 + lt20.1
  ++ @495 + lt20.2
  ++ @496 + lt20.3
  ++ @497 + lt20.0

CHAIN BMAZZY lt20.0
@498
EXIT

CHAIN BMAZZY lt20.1
@499
EXTERN BMAZZY lt20.4

CHAIN BMAZZY lt20.2
@500
EXTERN BMAZZY lt20.1

CHAIN BMAZZY lt20.3
@501
EXTERN BMAZZY lt20.1

CHAIN BMAZZY lt20.4
@502
= @503
= @504
END
  ++ @505 + lt20.5
  ++ @506 + lt20.5
  ++ @507 + lt20.5
  ++ @508 + lt20.5

CHAIN BMAZZY lt20.5
@509
= @510
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkTrademeet","GLOBAL",1)~ THEN BMAZZY trademeet
@511
DO ~IncrementGlobal("C0MazzyLoveTalkTrademeet","GLOBAL",1)~
== BMAZZY IF ~Global("C0MazzyTrademeetStatue1","GLOBAL",1)~ THEN @512
== BMAZZY IF ~!Global("C0MazzyTrademeetStatue1","GLOBAL",1)~ THEN @513
== BMAZZY @514
END
  ++ @515 + trademeet.1
  ++ @516 + trademeet.2
  ++ @517 + trademeet.0

CHAIN BMAZZY trademeet.0
@518
EXIT

CHAIN BMAZZY trademeet.1
@519
EXTERN BMAZZY trademeet.3

CHAIN BMAZZY trademeet.2
@520
EXTERN BMAZZY trademeet.3

CHAIN BMAZZY trademeet.3
@521
== BMAZZY @522
== BMAZZY @523
== BMAZZY IF ~Global("C0MazzyTrademeetStatue1","GLOBAL",1)~ THEN @524
== BMAZZY IF ~!Global("C0MazzyTrademeetStatue1","GLOBAL",1)~ THEN @525
== BMAZZY @526
END
  ++ @527 + trademeet.4
  ++ @528 + trademeet.5
  ++ @529 + trademeet.6

CHAIN BMAZZY trademeet.4
@530
EXTERN BMAZZY trademeet.6

CHAIN BMAZZY trademeet.5
@531
EXTERN BMAZZY trademeet.6

CHAIN BMAZZY trademeet.6
@532
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkVyatri","GLOBAL",1)~ THEN BMAZZY vyatri
@533
DO ~IncrementGlobal("C0MazzyLoveTalkVyatri","GLOBAL",1)~
== BMAZZY @534
END
  ++ @535 + vyatri.1
  ++ @536 + vyatri.1
  ++ @537 + vyatri.0

CHAIN BMAZZY vyatri.0
@538
EXIT

CHAIN BMAZZY vyatri.1
@539
DO ~ClearAllActions()
StartCutSceneMode()
Wait(1)
FadeToColor([30.0],0)
Wait(3)
FadeFromColor([30.0],0)
Wait(2)
Interact(Player1)~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkVyatri","GLOBAL",2)~ THEN BMAZZY vyatri2
@540
DO ~IncrementGlobal("C0MazzyLoveTalkVyatri","GLOBAL",1)~
END
  ++ @541 + vyatri2.1
  + ~!Race(Player1,HALFLING)~ + @542 + vyatri2.1
  + ~!Race(Player1,HALFLING)~ + @543 + vyatri2.1
  ++ @544 + vyatri2.1

CHAIN BMAZZY vyatri2.1
@545
== BMAZZY @546
== BMAZZY @547
END
  ++ @548 + vyatri2.2
  ++ @549 + vyatri2.3

CHAIN BMAZZY vyatri2.2
@550
EXTERN BMAZZY vyatri2.4

CHAIN BMAZZY vyatri2.3
@551
EXTERN BMAZZY vyatri2.4

CHAIN BMAZZY vyatri2.4
@552
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkCopperCoronet","GLOBAL",1)~ THEN BMAZZY coronet
@553
DO ~IncrementGlobal("C0MazzyLoveTalkCopperCoronet","GLOBAL",1)~
END
  + ~GlobalGT("HendakReleased","AR0406",2)
Dead("Lehtinan")~ + @554 + coronet.1
  + ~!Dead("Lehtinan")~ + @555 + coronet.1
  ++ @556 + coronet.1
  ++ @557 EXIT

CHAIN BMAZZY coronet.1
@558
== BMAZZY IF ~GlobalGT("HendakReleased","AR0406",2)
Dead("Lehtinan")~ THEN @559
== BMAZZY @560
END
  ++ @561 + coronet.2
  ++ @562 + coronet.2
  ++ @563 + coronet.3

CHAIN BMAZZY coronet.2
@564
EXTERN BMAZZY coronet.4

CHAIN BMAZZY coronet.3
@565
EXTERN BMAZZY coronet.4

CHAIN BMAZZY coronet.4
@566
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkDragon","GLOBAL",1)~ THEN BMAZZY dragon
@567
DO ~IncrementGlobal("C0MazzyLoveTalkDragon","GLOBAL",1)~
== BMAZZY @568
END
  ++ @569 + dragon.1
  ++ @570 + dragon.2
  ++ @571 + dragon.2
  ++ @572 + dragon.0

CHAIN BMAZZY dragon.0
@573
EXIT

CHAIN BMAZZY dragon.1
@574
EXTERN BMAZZY dragon.2

CHAIN BMAZZY dragon.2
@575
== BMAZZY @576
== BMAZZY @577
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkBrynnlaw","GLOBAL",1)~ THEN BMAZZY brynnlaw
@578
DO ~IncrementGlobal("C0MazzyLoveTalkBrynnlaw","GLOBAL",1)~
END
  ++ @579 + brynnlaw.1
  ++ @580 + brynnlaw.2
  ++ @581 + brynnlaw.0

CHAIN BMAZZY brynnlaw.0
@582
== BMAZZY @583
EXIT

CHAIN BMAZZY brynnlaw.1
@584
EXTERN BMAZZY brynnlaw.3

CHAIN BMAZZY brynnlaw.2
@585
EXTERN BMAZZY brynnlaw.3

CHAIN BMAZZY brynnlaw.3
@586
== BMAZZY @587
== BMAZZY @588
END
  ++ @589 + brynnlaw.4
  ++ @590 + brynnlaw.4
  ++ @591 + brynnlaw.4

CHAIN BMAZZY brynnlaw.4
@592
== BMAZZY @593
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkSpellhold","GLOBAL",1)~ THEN BMAZZY spellhold
@594
DO ~IncrementGlobal("C0MazzyLoveTalkSpellhold","GLOBAL",1)~
== BMAZZY @595
END
  ++ @596 + spellhold.1
  ++ @597 + spellhold.2
  ++ @598 + spellhold.3
  ++ @599 + spellhold.0

CHAIN BMAZZY spellhold.0
@600
EXIT

CHAIN BMAZZY spellhold.1
@601
== BMAZZY @602
== BMAZZY @603
EXTERN BMAZZY spellhold.0

CHAIN BMAZZY spellhold.2
@604
EXTERN BMAZZY spellhold.1

CHAIN BMAZZY spellhold.3
@605
EXTERN BMAZZY spellhold.1

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkSuldanessellar","GLOBAL",1)~ THEN BMAZZY suldanessellar
@606
DO ~IncrementGlobal("C0MazzyLoveTalkSuldanessellar","GLOBAL",1)~
== BMAZZY @607
== BMAZZY @608
== BMAZZY @609
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkHell","GLOBAL",1)~ THEN BMAZZY hell
@610
DO ~IncrementGlobal("C0MazzyLoveTalkHell","GLOBAL",1)~
== BMAZZY @611
== BMAZZY @612
END
  ++ @613 + hell.1
  ++ @614 + hell.1
  ++ @615 + hell.0

CHAIN BMAZZY hell.0
@616
EXIT

CHAIN BMAZZY hell.1
@617
== BMAZZY @618
== BMAZZY @619
END
  ++ @620 + hell.2
  ++ @621 + hell.2
  ++ @622 + hell.0

CHAIN BMAZZY hell.2
@623
== BMAZZY @624
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkRadiantHeart","GLOBAL",1)~ THEN BMAZZY radiant
@625
DO ~IncrementGlobal("C0MazzyLoveTalkRadiantHeart","GLOBAL",1)~
= @626
END
  ++ @627 + radiant.1
  ++ @628 + radiant.2
  ++ @629 + radiant.0

CHAIN BMAZZY radiant.0
@630
EXIT

CHAIN BMAZZY radiant.1
@631
= @632
EXTERN BMAZZY radiant.2

CHAIN BMAZZY radiant.2
@633
= @634
= @635
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyLoveTalkRadiantFailed","GLOBAL",1)~ THEN BMAZZY radiantf
@636
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)
IncrementGlobal("C0MazzyLoveTalkRadiantFailed","GLOBAL",1)~
END
  ++ @637 + radiantf.1
  ++ @638 + radiantf.2
  ++ @639 + radiantf.3

CHAIN BMAZZY radiantf.1
@640
= @641
EXIT

CHAIN BMAZZY radiantf.2
@642
EXIT

CHAIN BMAZZY radiantf.3
@643
EXIT

// ROMANCE CONTENT: the second slayer change

INTERJECT Player1 7 C0MazzySecondSlayerChange0
== MAZZYJ IF ~IsValidForPartyDialog("MAZZY") OR(2) Global("C0MazzyRomanceActive","GLOBAL",1) Global("C0MazzyRomanceActive","GLOBAL",2)~ THEN @644
END
++ @645 EXTERN MAZZYJ C0MazzySecondSlayerChange1
++ @646 EXTERN MAZZYJ C0MazzySecondSlayerChange1
++ @647 EXTERN MAZZYJ C0MazzySecondSlayerChange1

CHAIN MAZZYJ C0MazzySecondSlayerChange1
@648
DO ~SetGlobal("C0MazzySecondSlayerChange","GLOBAL",1)
ActionOverride(Player1,ReallyForceSpell(Myself,SLAYER_CHANGE))~
EXIT

INTERJECT Player1 10 C0MazzySlayerSurvived1
== MAZZYJ IF ~IsValidForPartyDialog("MAZZY") OR(2) Global("C0MazzyRomanceActive","GLOBAL",1) Global("C0MazzyRomanceActive","GLOBAL",2)~ THEN @649
== MAZZYJ @650
DO ~SetGlobal("DrowTalk","GLOBAL",5)~ EXIT

EXTEND_BOTTOM Player1 10
IF ~Dead("MAZZY") Global("C0MazzySecondSlayerChange","GLOBAL",1)~ EXTERN Player1 12
END

////// BODHI

EXTEND_BOTTOM BODHIAMB 5
IF ~InParty("MAZZY") InMyArea("MAZZY") !StateCheck("MAZZY",CD_STATE_NOTVALID) Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN BODHIAMB C0MazzyVampire
END

CHAIN BODHIAMB C0MazzyVampire 
@651
== BODHIAMB @652
== MAZZYJ @653
== BODHIAMB @654
== MAZZYJ @655
DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("c0mazvm1",FALSE)~ EXIT

CHAIN IF WEIGHT #-1 ~!Dead("c6bodhi")~ THEN C0MAZVAM mazzy-vampire0
@656
EXIT

CHAIN IF WEIGHT #-1 ~Dead("c6bodhi")~ THEN C0MAZVAM mazzy-vampire
@657
DO ~SetGlobal("C0MazzyVampire","GLOBAL",3)~
== C0MAZVAM @658
END
  ++ @659 + mazzy-vampire.1
  ++ @660 + mazzy-vampire.1
  ++ @661 + mazzy-vampire.2
  ++ @662 + mazzy-vampire.4

CHAIN C0MAZVAM mazzy-vampire.1
@663
= @664
END
  ++ @665 + mazzy-vampire.3
  ++ @666 + mazzy-vampire.2
  ++ @667 + mazzy-vampire.4

CHAIN C0MAZVAM mazzy-vampire.2
@668
EXTERN C0MAZVAM mazzy-vampire.5

CHAIN C0MAZVAM mazzy-vampire.3
@669
EXTERN C0MAZVAM mazzy-vampire.5

CHAIN C0MAZVAM mazzy-vampire.4
@670
= @671
DO ~Kill(Myself)~ EXIT

CHAIN C0MAZVAM mazzy-vampire.5
@672
EXTERN C0MAZVAM mazzy-vampire.4

CHAIN IF WEIGHT #-1 ~Global("C0MazzyVampire","GLOBAL",3)~ THEN VARA1 mazzy-vampire2
@673
END
+ ~PartyHasItem("C0MAZBOD")~ + @674 EXTERN VARA1 mazzy-vampire2.1

CHAIN VARA1 mazzy-vampire2.1
@675
DO ~SetGlobal("C0MazzyVampire","GLOBAL",4)~
== VARA1 @676
== VARA1 @677
== VARA1 @678
END
  ++ @679 + mazzy-vampire2.2
  + ~!Global("C0MazzyRomanceCleanseNoWork","GLOBAL",1)~ + @680 + mazzy-vampire2.2
  + ~Global("C0MazzyRomanceCleanseNoWork","GLOBAL",1)~ + @681 + mazzy-vampire2.2
  ++ @682 + mazzy-vampire2.2

CHAIN VARA1 mazzy-vampire2.2
@683
== VARA1 @684
== VARA1 @685
== VARA1 @686
DO ~ClearAllActions()
StartCutSceneMode()
TakePartyItem("C0MAZBOD")
DestroyItem("C0MAZBOD")
Wait(1)
FadeToColor([30.0],0)
Wait(3)
FadeFromColor([30.0],0)
Wait(2)
StartDialogNoSet(Player1)~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyVampire","GLOBAL",4)~ THEN VARA1 mazzy-vampire3
@687
DO ~GiveItemCreate("C0MAZBO2",Player1,0,0,0)
    GiveItemCreate("C0MAZAMU",Player1,0,0,0)
    SetGlobal("C0MazzyVampire","GLOBAL",5)~
== VARA1 IF ~Global("C0MazzyRomanceCleanseNoWork","GLOBAL",1)~ THEN @688
== VARA1 IF ~!Global("C0MazzyRomanceCleanseNoWork","GLOBAL",1)~ THEN @689
EXTERN VARA1 mazzy-vampire3.3

CHAIN IF WEIGHT #-1 ~Global("C0MazzyVampire","GLOBAL",5)~ THEN PALA mazzy-vampire3.1
@690
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyVampire","GLOBAL",5)~ THEN DANNO1 mazzy-vampire3.2
@691
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyVampire","GLOBAL",5)~ THEN VARA1 mazzy-vampire3.3
@692
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomanceCleanse","GLOBAL",1)~ THEN MAZZYP mazzy-vampire-cured
@693
== MAZZYP @694
END
  ++ @695 + mazzy-vampire-cured.1
  ++ @696 + mazzy-vampire-cured.2
  ++ @697 + mazzy-vampire-cured.3

CHAIN MAZZYP mazzy-vampire-cured.1
@698
EXTERN MAZZYP mazzy-vampire-cured.4

CHAIN MAZZYP mazzy-vampire-cured.2
@699
EXTERN MAZZYP mazzy-vampire-cured.4

CHAIN MAZZYP mazzy-vampire-cured.3
@700
EXTERN MAZZYP mazzy-vampire-cured.4

CHAIN MAZZYP mazzy-vampire-cured.4
@701
= @702
DO ~JoinParty()~ EXIT

EXTEND_BOTTOM C6BODHI 21
IF ~Global("C0MazzyVampire","GLOBAL",2)~ EXTERN C6BODHI C0MazzyVampire2
END

CHAIN C6BODHI C0MazzyVampire2
@703
END
  ++ @704 + C0MazzyVampire2.1
  ++ @705 + C0MazzyVampire2.1
  ++ @706 + C0MazzyVampire2.1
  ++ @707 + C0MazzyVampire2.2

CHAIN C6BODHI C0MazzyVampire2.1
@708
END
  ++ @709 + C0MazzyVampire2.3
  ++ @710 + C0MazzyVampire2.3

CHAIN C6BODHI C0MazzyVampire2.2
@711
EXTERN C6BODHI C0MazzyVampire2.1

CHAIN C6BODHI C0MazzyVampire2.3
@712
== C6BODHI @713
EXTERN C6BODHI 22

EXTEND_BOTTOM C6ELHAN2 70
+ ~OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @714 EXTERN C6ELHAN2 76
END

EXTEND_BOTTOM DOGHMA 0 3 8 10 14
+ ~Global("RevealUmar","GLOBAL",1)
OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @715 EXTERN DOGHMA 10
END

EXTEND_BOTTOM IMNBOOK1 0
+ ~Global("RevealUmar","GLOBAL",1)
OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @716 EXTERN IMNBOOK1 4
END

EXTEND_BOTTOM OGHMONK1 4
+ ~Global("RevealUmar","GLOBAL",1)
OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @715 EXTERN OGHMONK1 6
END

EXTEND_TOP SUDEMIN 2 #1
+ ~OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @717 EXTERN SUDEMIN 3
END

EXTEND_TOP WARSAGE 0 #1
+ ~!Dead("c6bodhi")
OR(2)
Global("C0MazzyVampire","GLOBAL",1)
Global("C0MazzyVampire","GLOBAL",2)~ + @718 EXTERN WARSAGE 6
+ ~OR(2)
PartyHasItem("C0MAZBO2")
PartyHasItem("C0MAZBOD")~ + @719 EXTERN WARSAGE 5
END

/// KORGAN

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomanceKorganJealous","GLOBAL",2)~ THEN BKORGAN korgan
@720
END
  ++ @721 + korgan.1
  ++ @722 + korgan.1
  ++ @723 + korgan.1

CHAIN BKORGAN korgan.1
@724
= @725
= @726
EXIT

I_C_T BMAZZY 85 C0MazzyBreakRomance
== BMAZZY IF ~OR(2)
Global("C0MazzyRomanceActive","GLOBAL",2)
Global("C0MazzyRomanceActive","GLOBAL",1)~ THEN @727
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ END

I_C_T BMAZZY 86 C0MazzyBreakRomance
== BMAZZY IF ~OR(2)
Global("C0MazzyRomanceActive","GLOBAL",2)
Global("C0MazzyRomanceActive","GLOBAL",1)~ THEN @727
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ END

I_C_T TRCUT07 4 C0MazzyTrademeetStatue1
== BMAZZY IF ~IsValidForPartyDialog("Mazzy")~ THEN @728
END

/// VALYGAR

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomanceValygarInteraction","GLOBAL",2)~ THEN BVALYGA valygar
@729
END
  ++ @730 + valygar.1
  ++ @731 + valygar.1
  ++ @732 + valygar.1
  ++ @733 + valygar.0

CHAIN BVALYGA valygar.0
@734
EXIT

CHAIN BVALYGA valygar.1
@735
= @736
END
  + ~!Global("C0MazzyRomanceActive","GLOBAL",2)~ + @737 + valygar.2
  + ~Global("C0MazzyRomanceActive","GLOBAL",2)~ + @738 + valygar.2
  + ~Global("C0MazzyRomanceActive","GLOBAL",2)~ + @739 + valygar.2
  ++ @740 + valygar.3
  ++ @741 + valygar.0

CHAIN BVALYGA valygar.2
@742
EXTERN BVALYGA valygar.4

CHAIN BVALYGA valygar.3
@743
EXTERN BVALYGA valygar.4

CHAIN BVALYGA valygar.4
@744
= @745
= @746
END
  ++ @747 + valygar.5
  ++ @748 + valygar.5
  ++ @749 + valygar.0

CHAIN BVALYGA valygar.5
@750
= @751
EXIT

/// GORF

EXTEND_BOTTOM MAZZYJ 203
IF ~OR(2)
Global("C0MazzyRomanceActive","GLOBAL",2)
Global("C0MazzyRomanceActive","GLOBAL",1)~ EXTERN MAZZYJ C0MazzyGorfPostWin
END

CHAIN MAZZYJ C0MazzyGorfPostWin
@752
END
  ++ @753 + C0MazzyGorfPostWin.1
  ++ @754 + C0MazzyGorfPostWin.2
  ++ @755 + C0MazzyGorfPostWin.0

CHAIN MAZZYJ C0MazzyGorfPostWin.0
@756
COPY_TRANS MAZZYJ 203

CHAIN MAZZYJ C0MazzyGorfPostWin.1
@757
EXTERN MAZZYJ C0MazzyGorfPostWin.3

CHAIN MAZZYJ C0MazzyGorfPostWin.2
@758
EXTERN MAZZYJ C0MazzyGorfPostWin.3

CHAIN MAZZYJ C0MazzyGorfPostWin.3
@759
COPY_TRANS MAZZYJ 203

// MADAM

CHAIN IF WEIGHT #-1 ~!Global("MadamUpset","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
IsValidForPartyDialog("Mazzy")
OR(2)
Global("C0MazzyRomanceActive","GLOBAL",1)
Global("C0MazzyRomanceActive","GLOBAL",2)~ THEN MADAM madamnin
@760
== MAZZYJ @761
EXTERN MADAM 17

// PHAERE

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomancePhaereAngry","GLOBAL",1)
OR(2)
Global("C0MazzyRomanceActive","GLOBAL",1)
Global("C0MazzyRomanceActive","GLOBAL",2)
Global("PhaereInnuendo","GLOBAL",2)~ THEN MAZZYJ phaere.sleep
@762
DO ~SetGlobal("C0MazzyRomancePhaereAngry","GLOBAL",2)~
END
  ++ @763 + phaere.sleep.1
  ++ @764 + phaere.sleep.2
  ++ @765 + phaere.sleep.3

CHAIN MAZZYJ phaere.sleep.1
@766
= @767
= @768
= @769
EXIT

CHAIN MAZZYJ phaere.sleep.2
@770
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN MAZZYJ phaere.sleep.3
@771
= @772
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomancePhaereAngry","GLOBAL",1)
OR(2)
Global("C0MazzyRomanceActive","GLOBAL",1)
Global("C0MazzyRomanceActive","GLOBAL",2)
Global("PhaereInnuendo","GLOBAL",3)~ THEN BMAZZY phaere.nosleep
@773
DO ~SetGlobal("C0MazzyRomancePhaereAngry","GLOBAL",2)~
= @774
= @775
EXIT

// DORN

CHAIN IF WEIGHT #-1 ~Global("C0MazzyRomanceDornSexReaction","GLOBAL",1)~ THEN MAZZYJ mazzy-dornreaction
@776
DO ~SetGlobal("C0MazzyRomanceDornSexReaction","GLOBAL",2)
SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

// tree of life

EXTEND_BOTTOM PLAYER1 37
IF ~!Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN PLAYER1 C0MazzyToLOriginal
IF ~Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN PLAYER1 C0MazzyToL
END

CHAIN PLAYER1 C0MazzyToLOriginal
@777
COPY_TRANS PLAYER1 37

CHAIN PLAYER1 C0MazzyToL
@778
END
  ++ @779 EXTERN MAZZYJ C0MazzyToL.1

CHAIN MAZZYJ C0MazzyToL.1
@780
== MAZZYJ @781
== MAZZYJ @782
== MAZZYJ @783
== MAZZYJ @784
EXTERN PLAYER1 53

// PID

CHAIN IF ~IsGabber(Player1)
Global("C0MazzyRomanceActive","GLOBAL",1)~ THEN MAZZYJ mazzy-pid
@785
END
++ @786 + breakup1
+ ~RealGlobalTimerExpired("C0MazzyLoveTalkTimer","GLOBAL")~ + @787 + timerfix
++ @788 EXIT

CHAIN IF ~IsGabber(Player1)
Global("C0MazzyRomanceActive","GLOBAL",2)~ THEN MAZZYJ mazzy-pid2
@789
END
++ @790 + breakup2
+ ~RealGlobalTimerExpired("C0MazzyLoveTalkTimer","GLOBAL")~ + @787 + timerfix
++ @788 EXIT

CHAIN IF ~IsGabber(Player1)
Global("C0MazzyRomanceActive","GLOBAL",2)~ THEN MAZZY25J mazzy-pidtob
@789
END
++ @790 + breakup2
+ ~RealGlobalTimerExpired("C0MazzyLoveTalkTimer","GLOBAL")~ + @787 + timerfix
++ @788 EXIT

CHAIN MAZZYJ breakup1
@791
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN MAZZYJ breakup2
@792
= @793
= @794
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN MAZZY25J breakup2
@792
= @793
= @794
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN MAZZYJ timerfix
@795
DO ~RealSetGlobalTimer("C0MazzyLoveTalkTimer","GLOBAL",120)~ EXIT

CHAIN MAZZY25J timerfix
@795
DO ~RealSetGlobalTimer("C0MazzyLoveTalkTimer","GLOBAL",120)~ EXIT

// ToB

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",2)~ THEN BMAZZY25 toblt1
@796
= @797
END
  ++ @798 + toblt1.1
  ++ @799 + toblt1.2
  ++ @800 + toblt1.3
  ++ @801 + toblt1.0

CHAIN BMAZZY25 toblt1.0
@802
EXIT

CHAIN BMAZZY25 toblt1.1
@803
EXTERN BMAZZY25 toblt1.4

CHAIN BMAZZY25 toblt1.2
@804
EXTERN BMAZZY25 toblt1.4

CHAIN BMAZZY25 toblt1.3
@805
EXTERN BMAZZY25 toblt1.4

CHAIN BMAZZY25 toblt1.4
@806
= @807
= @808
END
  ++ @809 + toblt1.5
  ++ @810 + toblt1.6
  ++ @811 + toblt1.7

CHAIN BMAZZY25 toblt1.5
@812
EXTERN BMAZZY25 toblt1.7

CHAIN BMAZZY25 toblt1.6
@813
EXTERN BMAZZY25 toblt1.7

CHAIN BMAZZY25 toblt1.7
@814
= @815
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",4)~ THEN BMAZZY25 toblt2
@816
END
  ++ @817 + toblt2.1
  ++ @818 + toblt2.2
  ++ @819 + toblt2.2

CHAIN BMAZZY25 toblt2.1
@820
EXTERN BMAZZY25 toblt2.3

CHAIN BMAZZY25 toblt2.2
@821
EXTERN BMAZZY25 toblt2.3

CHAIN BMAZZY25 toblt2.3
@822
= @823
END
  ++ @824 + toblt2.4
  ++ @825 + toblt2.5
  ++ @826 + toblt2.4

CHAIN BMAZZY25 toblt2.4
@827
EXTERN BMAZZY25 toblt2.5

CHAIN BMAZZY25 toblt2.5
@828
= @829
= @830
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",6)~ THEN BMAZZY25 toblt3
@831
END
  ++ @832 + toblt3.1
  ++ @833 + toblt3.1
  ++ @834 + toblt3.1

CHAIN BMAZZY25 toblt3.1
@835
= @836
= @837
END
  ++ @838 + toblt3.2
  ++ @839 + toblt3.2
  ++ @840 + toblt3.3

CHAIN BMAZZY25 toblt3.2
@841
= @842
= @843
EXTERN BMAZZY25 toblt3.4

CHAIN BMAZZY25 toblt3.3
@844
EXTERN BMAZZY25 toblt3.4

CHAIN BMAZZY25 toblt3.4
@845
= @846
= @847
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",8)~ THEN BMAZZY25 toblt4
@848
END
  ++ @849 + toblt4.1
  ++ @850 + toblt4.1
  ++ @851 + toblt4.1
  ++ @852 + toblt4.1

CHAIN BMAZZY25 toblt4.1
@853
= @854
= @855
END
  ++ @856 + toblt4.2
  ++ @857 + toblt4.3
  ++ @858 + toblt4.4

CHAIN BMAZZY25 toblt4.2
@859
EXTERN BMAZZY25 toblt4.5

CHAIN BMAZZY25 toblt4.3
@860
EXTERN BMAZZY25 toblt4.5

CHAIN BMAZZY25 toblt4.4
@861
EXTERN BMAZZY25 toblt4.5

CHAIN BMAZZY25 toblt4.5
@862
= @863
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",10)~ THEN BMAZZY25 toblt5
@864
= @865
END
  ++ @866 + toblt5.1
  ++ @867 + toblt5.2
  ++ @868 + toblt5.3
  ++ @869 + toblt5.0

CHAIN BMAZZY25 toblt5.0
@870
DO ~RestParty()~ EXIT

CHAIN BMAZZY25 toblt5.1
@871
EXTERN BMAZZY25 toblt5.3

CHAIN BMAZZY25 toblt5.2
@872
EXTERN BMAZZY25 toblt5.3

CHAIN BMAZZY25 toblt5.3
@873
= @874
= @875
END
  ++ @876 + toblt5.4
  ++ @877 + toblt5.4
  ++ @878 + toblt5.4

CHAIN BMAZZY25 toblt5.4
@879
= @880
DO ~RestParty()~ EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",12)~ THEN BMAZZY25 toblt6
@881
END
  ++ @882 + toblt6.1
  ++ @883 + toblt6.2
  ++ @884 + toblt6.3
  ++ @885 + toblt6.0

CHAIN BMAZZY25 toblt6.0
@886
END
  ++ @887 + toblt6.01
  ++ @888 + toblt6.02

CHAIN BMAZZY25 toblt6.01
@889
EXTERN BMAZZY25 toblt6.4

CHAIN BMAZZY25 toblt6.02
@890
DO ~SetGlobal("C0MazzyRomanceActive","GLOBAL",3)~ EXIT

CHAIN BMAZZY25 toblt6.1
@891
EXTERN BMAZZY25 toblt6.4

CHAIN BMAZZY25 toblt6.2
@892
EXTERN BMAZZY25 toblt6.4

CHAIN BMAZZY25 toblt6.3
@893
EXTERN BMAZZY25 toblt6.4

CHAIN BMAZZY25 toblt6.4
@894
= @895
= @896
END
  + ~!Gender(Player1,MALE)~ + @897 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",1)~ + toblt6.5
  + ~Gender(Player1,MALE)
     !Race(Player1,DWARF)
     !Race(Player1,HALFLING)~ + @897 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",1)~ + toblt6.5
  + ~Gender(Player1,MALE)
     OR(2)
     Race(Player1,HALFLING)
     Race(Player1,DWARF)~ + @898 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",2)~ + toblt6.5
  + ~!Gender(Player1,MALE)~ + @899 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",2)~ + toblt6.5
  + ~Gender(Player1,MALE)
     !Race(Player1,DWARF)
     !Race(Player1,HALFLING)~ + @899 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",2)~ + toblt6.5
  + ~Gender(Player1,MALE)
     OR(2)
     Race(Player1,HALFLING)
     Race(Player1,DWARF)~ + @899 DO ~SetGlobal("C0MazzyRomanceEpFuture","GLOBAL",1)~ + toblt6.5
  ++ @900 + toblt6.5
  ++ @901 + toblt6.5

CHAIN BMAZZY25 toblt6.5
@902
= @903
= @904
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",14)~ THEN BMAZZY25 toblt7
@905
= @906
END
  ++ @907 + toblt7.1
  ++ @908 + toblt7.2
  ++ @909 + toblt7.3
  ++ @910 + toblt7.0

CHAIN BMAZZY25 toblt7.0
@911
EXTERN BMAZZY25 toblt7.5

CHAIN BMAZZY25 toblt7.1
@912
EXTERN BMAZZY25 toblt7.4

CHAIN BMAZZY25 toblt7.2
@913
EXTERN BMAZZY25 toblt7.4

CHAIN BMAZZY25 toblt7.3
@914
EXTERN BMAZZY25 toblt7.4

CHAIN BMAZZY25 toblt7.4
@915
== BMAZZY25 IF ~Gender(Player1,MALE)
      OR(2)
      Global("C0MazzyRomanceEpFuture","GLOBAL",1)
      Global("C0MazzyRomanceEpFuture","GLOBAL",2)~ THEN @916
== BMAZZY25 IF ~!Gender(Player1,MALE)
      OR(2)
      Global("C0MazzyRomanceEpFuture","GLOBAL",1)
      Global("C0MazzyRomanceEpFuture","GLOBAL",2)~ THEN @917
== BMAZZY25 IF ~!Global("C0MazzyRomanceEpFuture","GLOBAL",1)
      !Global("C0MazzyRomanceEpFuture","GLOBAL",2)~ THEN @918
== BMAZZY25 @919
== BMAZZY25 @920
EXTERN BMAZZY25 toblt7.5

CHAIN BMAZZY25 toblt7.5
@921
= @922
= @923
END
  ++ @924 + toblt7.6
  ++ @925 + toblt7.7
  ++ @926 + toblt7.8

CHAIN BMAZZY25 toblt7.6
@927
= @928
EXTERN BMAZZY25 toblt7.7

CHAIN BMAZZY25 toblt7.7
@929
EXIT

CHAIN BMAZZY25 toblt7.8
@930
EXIT

CHAIN IF WEIGHT #-1 ~Global("C0MazzyToBLoveTalk","GLOBAL",16)~ THEN BMAZZY25 toblt8
@931
END
  ++ @932 + toblt8.1
  ++ @933 + toblt8.2
  ++ @934 + toblt8.3

CHAIN BMAZZY25 toblt8.1
@935
EXTERN BMAZZY25 toblt8.3

CHAIN BMAZZY25 toblt8.2
@936
EXTERN BMAZZY25 toblt8.3

CHAIN BMAZZY25 toblt8.3
@937
= @938
END
  ++ @939 + toblt8.4
  ++ @940 + toblt8.5
  ++ @941 + toblt8.5

CHAIN BMAZZY25 toblt8.4
@942
EXTERN BMAZZY25 toblt8.5

CHAIN BMAZZY25 toblt8.5
@943
END
  ++ @944 + toblt8.6
  ++ @945 + toblt8.6
  ++ @946 + toblt8.7

CHAIN BMAZZY25 toblt8.6
@947
EXIT

CHAIN BMAZZY25 toblt8.7
@948
EXIT

ADD_STATE_TRIGGER BMAZZY25 0 ~!Global("C0MazzyRomanceActive","GLOBAL",2)~

EXTEND_BOTTOM SARVOLO 28
IF ~Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN SARVOLO C0MazzyToBVolo
END

CHAIN SARVOLO C0MazzyToBVolo
@949
COPY_TRANS SARVOLO 28

EXTEND_BOTTOM HGWRA01 18
IF ~Global("C0MazzyRomanceActive","GLOBAL",2) InParty("Mazzy")~ EXTERN HGWRA01 GORION-MAZZY
END

CHAIN HGWRA01 GORION-MAZZY
@950
== MAZZY25J @951
EXTERN HGWRA01 24

EXTEND_BOTTOM HGWRA01 24
IF ~Global("C0MazzyRomanceActive","GLOBAL",2)~ DO ~ClearAllActions() StartCutSceneMode() StartCutScene("C0MAZ25W")~ EXIT
END

CHAIN 
IF ~Global("C0MazzyToBRomWraith","GLOBAL",0)~ THEN C0MAZ25W tob-wraith1
@952
DO ~SetGlobal("C0MazzyToBRomWraith","GLOBAL",1)~
== MAZZY25J @953
== C0MAZ25W @954
== MAZZY25J @955
== C0MAZ25W @956
== MAZZY25J @957
== C0MAZ25W @958
== MAZZY25J @959
== C0MAZ25W @960
== MAZZY25J @961
== C0MAZ25W @962
== MAZZY25J @963
END
  ++ @964 EXTERN HGWRA01 25
  ++ @965 EXTERN HGWRA01 25
  ++ @966 EXTERN HGWRA01 25
  + ~CheckStatGT(Player1,16,WIS)~ + @967 EXTERN HGWRA01 25

EXTEND_BOTTOM MAZZY25J 0
IF ~IsValidForPartyDialog("Mazzy") !Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzyRomanceSolarOriginal
IF ~IsValidForPartyDialog("Mazzy") Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzyRomanceSolarPers
END

CHAIN MAZZY25J C0MazzyRomanceSolarOriginal
@968
EXTERN MAZZY25J 1

CHAIN MAZZY25J C0MazzyRomanceSolarPers
@969
= @315
= @970
END
++ @971 EXTERN MAZZY25J C0MazzyRomanceSolarPers.1
++ @972 EXTERN MAZZY25J C0MazzyRomanceSolarPers.2
++ @973 EXTERN MAZZY25J C0MazzyRomanceSolarPers.3
++ @824 EXTERN MAZZY25J C0MazzyRomanceSolarPers.4
++ @974 EXTERN MAZZY25J C0MazzyRomanceSolarPers.5

CHAIN MAZZY25J C0MazzyRomanceSolarPers.1
@975
EXTERN MAZZY25J C0MazzyRomanceSolarPers.6

CHAIN MAZZY25J C0MazzyRomanceSolarPers.2
@976
EXTERN MAZZY25J C0MazzyRomanceSolarPers.6

CHAIN MAZZY25J C0MazzyRomanceSolarPers.3
@977
EXTERN MAZZY25J C0MazzyRomanceSolarPers.6

CHAIN MAZZY25J C0MazzyRomanceSolarPers.4
@978
EXTERN MAZZY25J C0MazzyRomanceSolarPers.6

CHAIN MAZZY25J C0MazzyRomanceSolarPers.5
@979
EXTERN MAZZY25J C0MazzyRomanceSolarPers.6

CHAIN MAZZY25J C0MazzyRomanceSolarPers.6
@980
= @981
= @982
= @983
= @984
EXTERN FINSOL01 28

// romanced, PC chooses to leave

EXTEND_TOP FINSOL01 29 #1
IF ~IsValidForPartyDialog("Mazzy") Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzySolarLeave
END

EXTEND_TOP FINSOL01 30 #1
IF ~IsValidForPartyDialog("Mazzy") Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzySolarLeave
END

EXTEND_TOP FINSOL01 31 #1
IF ~IsValidForPartyDialog("Mazzy") Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzySolarLeave
END

CHAIN MAZZY25J C0MazzySolarLeave
@985
END
COPY_TRANS FINSOL01 29

EXTEND_TOP FINSOL01 32 #1
IF ~IsValidForPartyDialog("Mazzy") Global("C0MazzyRomanceActive","GLOBAL",2)~ EXTERN MAZZY25J C0MazzySolarLeave2
END

CHAIN MAZZY25J C0MazzySolarLeave2
@986
END
++ @987 EXTERN MAZZY25J C0MazzySolarLeave2.1
++ @988 EXTERN MAZZY25J C0MazzySolarLeave2.1
++ @989 EXTERN MAZZY25J C0MazzySolarLeave2.1

CHAIN MAZZY25J C0MazzySolarLeave2.1
@990
= @991
EXTERN FINSOL01 33
