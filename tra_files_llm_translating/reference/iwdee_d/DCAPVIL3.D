// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCAPVIL3.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCAPVIL3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,1)
!Dead("TheHighBaptist")
~ THEN BEGIN 0 // from:
  SAY #1955 /* ~Must do the bidding of Sseth. Must destroy unbelievers and rid myself of the low flesh.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,2)
!Dead("TheHighBaptist")
~ THEN BEGIN 1 // from:
  SAY #1956 /* ~Look into the eyes of Sseth and be afraid.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,3)
!Dead("TheHighBaptist")
~ THEN BEGIN 2 // from:
  SAY #1957 /* ~Drink the black broth of Sch'theraqpasstt, face of Sseth. Become truth. Become power.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,4)
!Dead("TheHighBaptist")
~ THEN BEGIN 3 // from:
  SAY #1958 /* ~To save myself, I must destroy this shell and be reborn.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,5)
!Dead("TheHighBaptist")
~ THEN BEGIN 4 // from:
  SAY #1959 /* ~Mercy is the tiny weakness in my heart. When Sseth's black breath blows across my brow, my pale skin shall be stripped to the scales.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,1)
Dead("TheHighBaptist")
~ THEN BEGIN 5 // from:
  SAY #1960 /* ~What... what happened? What am I doing here?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,2)
Dead("TheHighBaptist")
~ THEN BEGIN 6 // from:
  SAY #1961 /* ~Oh my god... I remember... I remember killing my own child! What have I done?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,3)
Dead("TheHighBaptist")
~ THEN BEGIN 7 // from:
  SAY #1962 /* ~Whew! That was close. I almost got turned into one of those snake thingies.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,4)
Dead("TheHighBaptist")
~ THEN BEGIN 8 // from:
  SAY #1963 /* ~How in the Nine Hells do I get out of this place?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 12 11 even though they appear after this state */
~  RandomNum(5,5)
Dead("TheHighBaptist")
~ THEN BEGIN 9 // from:
  SAY #1964 /* ~Thank Ilmater I got through that all right.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 12 11 even though they appear after this state */
~  True()
~ THEN BEGIN 10 // from:
  SAY #1965 /* ~Snakes. Snakes. Snakes.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Dead("TheHighBaptist")
!Global("Baptist_Quest","GLOBAL",1)
Global("Hyp_Villager_Dead","GLOBAL",0)
~ THEN BEGIN 11 // from:
  SAY #6275 /* ~Thank you for delivering us from the spell of these evil creatures.~ */
  IF ~~ THEN REPLY #6280 /* ~You're welcome.~ */ DO ~AddXP2DA("Level_4_Hard")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #6278 /* ~It's all in a day's work.~ */ DO ~AddXP2DA("Level_4_Hard")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #6284 /* ~No problem... but keep your distance... just in case.~ */ DO ~AddXP2DA("Level_4_Hard")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  Dead("TheHighBaptist")
!Global("Baptist_Quest","GLOBAL",1)
GlobalGT("Hyp_Villager_Dead","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #6276 /* ~Thank you for delivering us from the spell of these evil creatures. I guess it was hard to not kill... some of us to get to him...~ */
  IF ~~ THEN REPLY #6287 /* ~Yeah, well, sorry about that.~ */ DO ~AddXP2DA("Level_4_Easy")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #6289 /* ~You win some, you lose some.~ */ DO ~AddXP2DA("Level_4_Easy")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #6290 /* ~I apologize for the casualties incurred. At least you're safe.~ */ DO ~AddXP2DA("Level_4_Easy")
SetGlobal("Baptist_Quest","GLOBAL",1)
~ EXIT
END
