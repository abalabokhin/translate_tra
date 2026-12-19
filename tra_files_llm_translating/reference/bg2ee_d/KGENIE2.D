// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KGENIE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KGENIE2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15432 /* ~Congratulations, <CHARNAME>, Kalah is most amused by your progress. You may yet live as long as you continue to provide such entertainment. Are you ready to proceed?~ */
  IF ~~ THEN REPLY #15435 /* ~What is going on here? Who is Kalah?~ */ GOTO 1
  IF ~~ THEN REPLY #15436 /* ~I am ready to proceed.~ */ GOTO 2
  IF ~~ THEN REPLY #15445 /* ~Proceed to where?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 6.1
  SAY #15438 /* ~Fool! Your process of discovery is part of the fun! As to Kalah, he is the lord of this domain. 'Ere long he shall be your lord. Are you ready to proceed?~ */
  IF ~~ THEN REPLY #15440 /* ~Proceed to where?~ */ GOTO 4
  IF ~~ THEN REPLY #15441 /* ~I am ready.~ */ GOTO 2
  IF ~~ THEN REPLY #15444 /* ~Do not toy with me, djinni! I will kill you!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 4.0 6.0
  SAY #15447 /* ~You do show some courage. Go then!~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15448 /* ~Take what time you need. It shall be worth the wait to see the look on your face when Kalah is done toying with you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.0
  SAY #15449 /* ~I shall take you to the next part of our little game. Are you ready to go?~ */
  IF ~~ THEN REPLY #15450 /* ~I am ready.~ */ GOTO 2
  IF ~~ THEN REPLY #15453 /* ~If you refuse to give me a straight answer, then you must answer to Kelemvor!~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.2 4.1
  SAY #15455 /* ~I have offered you a chance to rest and prepare. None shall wonder why this chance has now been removed from you. The game will continue now...~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #15457 /* ~Are you prepared to continue to Kalah's domain?~ */
  IF ~~ THEN REPLY #15459 /* ~I am.~ */ GOTO 2
  IF ~~ THEN REPLY #15462 /* ~What is going on here? Who is Kalah?~ */ GOTO 1
END
