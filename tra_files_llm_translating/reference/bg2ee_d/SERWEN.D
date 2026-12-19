// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SERWEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SERWEN~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8325 /* ~Magnetized~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8326 /* ~Able to Poison Weapons~ */
  IF ~~ THEN EXIT
END

IF ~Global("SpokeToAreana","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #8328 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8329 /* ~Setting Trap~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9086 /* ~You... might think it's silly, but at least in the daytime you can see what's coming!~ [AERIE19] */
  IF ~~ THEN EXIT
END
