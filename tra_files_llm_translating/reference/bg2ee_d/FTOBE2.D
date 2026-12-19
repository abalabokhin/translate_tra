// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOBE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOBE2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 7 5 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8035 /* ~His defenses are many, but he shall soon fall.~ */
  IF ~~ THEN REPLY #8040 /* ~It... it is done, Father. The murderer is dead, and I pray that Moira's spirit rests easy because of it.~ */ GOTO 1
  IF ~~ THEN REPLY #8041 /* ~Thank you, Father.~ [ANOMENB7] */ GOTO 2
  IF ~~ THEN REPLY #8042 /* ~I should like to, but my duties call me. I must return to the road.~ */ GOTO 3
  IF ~~ THEN REPLY #8043 /* ~Goodbye, Father. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8036 /* ~Have you done what you must do? Is Saerk dead?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8037 /* ~Oh, my son, my son! You have grown strong in your absence! Perhaps this knighthood you seek is the true path after all. I am proud. You have restored our honor and our fortune.~ [COR07] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8038 /* ~You did very well indeed, boy. Will you return to stay with me now?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8039 /* ~I must get going, son. My old employees must be found and reinstated. I shall send for you when things have been set aright, Anomen. Goodbye, son.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8044 /* ~Periapt of Proof Against Poison~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~True()
~ THEN BEGIN 6 // from:
  SAY #8045 /* ~I spoke with the Shadow Druid Faldorn. I think she made sense. I may side with her.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 7 // from:
  SAY #9066 /* ~Then you shall have to. Oh, did I mention my company? Come, my comrades, and see these creatures dispatched! I will prove my worth here!~ */
  IF ~~ THEN EXIT
END
