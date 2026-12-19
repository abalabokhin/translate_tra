// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CONNOL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CONNOL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19489 /* ~Ye'd best change yer tune, fer me axe is itching fer a swing or two an' I be nae likely t' stop it!~ [KORGAN05] */
  IF ~~ THEN REPLY #19522 /* ~*mumble* Bloody forests. *mumble* Bloody tree-huggers an' daisy-eaters. Burn 'em all...~ [KORGAN16] */ GOTO 1
  IF ~~ THEN REPLY #19533 /* ~Be quick with it!~ [KORGAN21] */ GOTO 2
  IF ~~ THEN REPLY #19619 /* ~As ye wish!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19523 /* ~Thank you for the information. Farewell.~ */
  IF ~~ THEN REPLY #19832 /* ~If we're in such danger, how did you get free?~ */ GOTO 2
  IF ~~ THEN REPLY #19833 /* ~How did you get free in the first place?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #19534 /* ~What do ye want, groundling?~ [KORGAN22] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #19622 /* ~Th' smartest thing ye've done all yer life!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
