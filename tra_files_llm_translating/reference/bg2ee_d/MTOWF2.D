// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWF2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWF2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7969 /* ~I will help. Join with me and point the way.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7977 /* ~Nay, Father. It is time for this foolishness to end. ~ [ANOMENB5] */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7978 /* ~Only that killing Saerk in vengeance would be murder as surely as my sister's death was.~ */ GOTO 2
  IF ~ReactionLT(LastTalkedToBy(),FRIENDLY_LOWER)
~ THEN REPLY #7979 /* ~Not in the manner that you suggest. We must take these charges to the magistrate. This is the only way to end this circle of violence that you have trapped us within.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy(),NEUTRAL_UPPER)
~ THEN REPLY #7980 /* ~Bylanna Ianulin is a good and noble woman. You said this yourself before you slipped into the foul clutch of the drink.~ */ GOTO 4
  IF ~~ THEN REPLY #7981 /* ~I will not allow him to go free! He shall be taken before the courts if he is indeed the one who murdered my sister.~ */ GOTO 5
  IF ~~ THEN REPLY #7982 /* ~Do you have proof, Father?~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7970 /* ~No, I will not.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7971 /* ~Then nothing has changed. Leave me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7972 /* ~Your investigations have been fruitful? Let us examine them for possible solutions to this regrettable situation. Speak what you have learned of the local druids. How are they tainted?~ [CERND64] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7973 /* ~I do not have anything to tell you yet.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7974 /* ~I do not have anything to tell you. You should join me so we can look together.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7975 /* ~Boots of Etherealness~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 9 8 even though they appear after this state */
~True()
~ THEN BEGIN 7 // from:
  SAY #7976 /* ~Boots of Lightning Speed~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7983 /* ~Boots of Elvenkind~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 9 // from:
  SAY #9168 /* ~Never speak of my wife, gnome. Your lack of respect is appalling. ~ */
  IF ~~ THEN EXIT
END
