// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FOOD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FOOD~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #36584 /* ~Will you be dining in this eve, mistress? Should I prepare for two, mistress? Master Cohn does so enjoy when you allow him to join you, mistress.~ */
  IF ~~ THEN REPLY #36587 /* ~You are the cook, I presume. Shall I come to you for meals as well?~ */ GOTO 1
  IF ~~ THEN REPLY #36588 /* ~Are there many people to feed here? ~ */ GOTO 1
  IF ~~ THEN REPLY #36589 /* ~Are you well? You seem a touch out of sorts.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #36590 /* ~I will be ready when you will it, mistress. Master Cohn is always punctual, mistress. Will Laune see to herself as usual, mistress?~ */
  IF ~~ THEN EXIT
END
