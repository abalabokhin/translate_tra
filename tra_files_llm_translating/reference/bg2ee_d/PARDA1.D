// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PARDA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PARDA1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #9708 /* ~True for the most part, but I look upon you and I see great drive and determination. This is something the elven folk do not possess.~ */
  IF ~~ THEN REPLY #9709 /* ~Our long lives are static; we feel no urgency. Despite appearance, we become complacent. If the drow had your drive... it would be a Second Age of conquest!~ */ GOTO 1
  IF ~~ THEN REPLY #9710 /* ~Well said, <PRO_SIRMAAM>! Some of us are reluctant to accept affections. A little encouragement is all that is needed. Now please return to see my other wares, will you?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9711 /* ~Thank you then. I will be back.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9712 /* ~No, I don't think that's likely.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~NumInPartyGT(1)
~ THEN BEGIN 3 // from:
  SAY #20641 /* ~Hannah~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
