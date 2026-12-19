// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RADEEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RADEEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #25360 /* ~I do so be missing my homeland... one day I am swearing to Calimshan I shall return. Yes, one day.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #25362 /* ~Eh? Please be excusing me... this common tongue of yours is being very difficult for me.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #25363 /* ~I am so finding this strange city and its customs very odd, yes? So very different from my Calimshan.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #25364 /* ~Do you not be finding the temperature is very cold? I am used to great, blazing deserts of Calim.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #25365 /* ~This be the market? But it be so small and dull. In Calimshan, the markets be big and colorful! Silken dresses and stalls at every corner! Ah, I do so miss the bazaars...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Minsc")
InParty("Minsc")
RandomNum(2,1)
Global("radeelminsc","AR0700",0)~ THEN BEGIN 5 // from:
  SAY #25369 /* ~Excusing me, please! You be looking like a good fellow. Can you be helping me?~ */
  IF ~~ THEN DO ~SetGlobal("radeelminsc","AR0700",1)~ EXTERN ~MINSCJ~ 43
END

IF ~~ THEN BEGIN 6 // from:
  SAY #25372 /* ~Oh, no, no, it is being nothing like that. I am great adventurer from Calimshan, great warrior. But I be lost here in this odd little city.~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 44
END

IF ~~ THEN BEGIN 7 // from:
  SAY #25377 /* ~Oh, that is being most excellent! I am trying to be finding directions out of this strange city. Maybe you ask this Boo point way to Calimshan, yes?~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 45
END

IF ~~ THEN BEGIN 8 // from:
  SAY #25379 /* ~Eh, to the best of my knowledge, I try. Maybe I hurt a rat once or twice, but they infest the farms of home.~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 46
END

IF ~~ THEN BEGIN 9 // from:
  SAY #25382 /* ~Most excellent news! That be one intelligent little Boo you having!~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 47
END

IF ~~ THEN BEGIN 10 // from:
  SAY #25384 /* ~I must be getting one for myself. Okay, thanking you and farewell!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
