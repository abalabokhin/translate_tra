// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NILA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NILA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 10 9 6 even though they appear after this state */
~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8246 /* ~Yes, I have, Viconia. Welcome.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 9 6 even though they appear after this state */
~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8247 /* ~A judicious decision, wayfarers. Together we shall conquer your enemies without hesitation or mercy!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8248 /* ~Your decision reeks of ill-considered bias. When your reckoning returns, I suggest you do as well.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #8249 /* ~Stanet~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8250 /* ~The false god is dead, and his foul prophets will fall with him!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8251 /* ~~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 6 // from:
  SAY #8252 /* ~Tyrian~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 10 9 even though they appear after this state */
~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 7 // from:
  SAY #8253 /* ~Tyrian~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 10 9 even though they appear after this state */
~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 8 // from:
  SAY #8254 /* ~Azuredge~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #9148 /* ~Thank you, m'<LADYLORD>. You may find me at my quarters in the Radiant Heart guild house when I am done.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 10 // from:
  SAY #9149 /* ~Mayhaps ye should, only "Pleasures of the Dwarven Bedchamber" is a more pleasing and accurate subject. ~ */
  IF ~~ THEN EXIT
END
