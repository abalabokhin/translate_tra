// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OGRMBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OGRMBA~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1527 /* ~That Corneil inside seemed to know nothing about such things.~ */
  IF ~~ THEN DO ~SetGlobal("Sewage","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1528 /* ~That Corneil inside seemed to know nothing about such things.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
