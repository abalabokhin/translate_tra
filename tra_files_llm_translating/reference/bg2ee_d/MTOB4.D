// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOB4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOB4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8323 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #8324 /* ~Protected from Energy~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9178 /* ~Ah, here at long last is... my estate. The servants have tended to it well this past while.~ [KELDOR88] */
  IF ~~ THEN EXIT
END
