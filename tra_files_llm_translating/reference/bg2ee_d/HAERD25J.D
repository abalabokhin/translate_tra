// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAERD25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAERD25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #67905 /* ~Ahhh, my friends... notice the dramatic pause in the good lady's conversation before she delivers this chilling news. What stylish flair! She has graced the stage in her past, I'll warrant.~ */
  IF ~!IsValidForPartyDialog("Aerie")~ THEN EXTERN ~SARMEL01~ 46
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIE25J~ 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67907 /* ~A life on the planes as a new power? 'Tis not a life for everyone, my raven. No matter how powerful you assume yourself to be, there is always another stronger... and in the planes, this is doubly so.~ [HAER2517] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67908 /* ~But either way, your adventure continues, does it not? I envy your position, truly. Naturally, I'd like it best to join you in your future travels, but if it's not meant to be, I'll bid you fond farewell, certainly.~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #70379 /* ~Truly, captivity has not tamed this shrew! Perhaps there is an idea for a play in this...~ */
  IF ~~ THEN EXTERN ~YAGCON~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70390 /* ~Recognized by strangers in the street—the ravens must already sing poems of your exploits, my friend. Soon, you will be the most famous <PRO_RACE> in the realms... if you survive, of course.~ */
  IF ~~ THEN EXTERN ~AMMONK02~ 4
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 23
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70420 /* ~Would that all my audiences were as patient as you! There is little worse than hearing the shuffling of feet as the uncouth louts head for the exits while the performance is but a few hours old! ~ */
  IF ~~ THEN EXTERN ~GORIMP01~ 8
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 23
END

IF ~~ THEN BEGIN 6 // from:
  SAY #70484 /* ~So... the brother joins us unfettered? A clever gamble, my raven. Perhaps it will pay off; one can never foretell, hm?~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #70506 /* ~Aha! We add deception upon deception now. So the plot thickens, my raven... I cannot wait to see what occurs next.~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 31
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 8
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIE25J~ 26
END

IF ~~ THEN BEGIN 8 // from:
  SAY #70510 /* ~Men die, as they always will, my dear. Whether they die now at our word or elsewhere, without my own eyes to witness, it makes little difference. Think of it what you will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #70527 /* ~Hm? The greater powers do not do anything themselves without great need. Whatever is trapped here, it must be a fearsome foe indeed.~ */
  IF ~~ THEN EXTERN ~GORODR1~ 20
END

IF ~~ THEN BEGIN 10 // from:
  SAY #70542 /* ~Not all of us be primes, my fair cambion. Some of us be only visitors to this wondrous place.~ */
  IF ~~ THEN EXTERN ~GORCAMB~ 66
END

IF ~~ THEN BEGIN 11 // from:
  SAY #70544 /* ~And you remind me of a remarkably pleasant fellow named Aesgareth, so unlike the usual child of a fiend. But my fellows would not know of you, of course. Perhaps an introduction is in order?~ */
  IF ~~ THEN EXTERN ~GORCAMB~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #70549 /* ~Ah, yes. Aesgareth is well known amongst certain circles as being most fascinated by his gambling pursuits. Above even interest in his own health, my raven... 'tis a most unhealthy thing.~ */
  IF ~~ THEN EXTERN ~GORCAMB~ 18
END

IF ~~ THEN BEGIN 13 // from:
  SAY #70559 /* ~Well, there's a bit of irony for you, my raven. We return her lost heart, and with it she rediscovers love for her traitorous son. I'd weep at the sentiment... if, ah, we weren't about to cross swords...~ */
  IF ~~ THEN EXTERN ~HGNYA01~ 30
END

IF ~~ THEN BEGIN 14 // from:
  SAY #71313 /* ~Ah, what tragedies war brings! This fair white dove must sully herself to survive these bitter times.~ */
  IF ~~ THEN EXTERN ~SARPRO01~ 2
END

IF ~~ THEN BEGIN 15 // from:
  SAY #71626 /* ~You are too kind, dear poet. Would that I had the time, it would suit my fancy to join you in your quest to record <CHARNAME>'s tale. Ahhh, what wonders it has already encompassed! Perhaps I will yet have the chance to relate them to you one day, yes?~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 16 // from:
  SAY #83163 /* ~Is my flock to be lost in this heart of darkness?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",18)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 17 // from:
  SAY #83252 /* ~These owls had their wings clipped, but they may yet fly again.~ */
  IF ~~ THEN EXTERN ~OHRDWS01~ 11
  IF ~  StateCheck("OHRDWS01",STATE_REALLY_DEAD)
~ THEN EXTERN ~OHRDWS02~ 6
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 18 // from:
  SAY #92224 /* ~This raven has flown into the aether, touched heaven, and returned.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 14
  IF ~  IfValidForPartyDialogue("cernd")
~ THEN EXTERN ~CERND25J~ 9
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN EXTERN ~AERIE25J~ 37
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN25J~ 37
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 244
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 13
END

IF ~~ THEN BEGIN 19 // from:
  SAY #92113 /* ~A fallen raven's no use to his flock.~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 50
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 19
END

IF ~~ THEN BEGIN 20 // from:
  SAY #89799 /* ~Ouzel! Throstle! I must write these down.~ */
  IF ~~ THEN EXTERN ~OHNSCOLL~ 2
END
