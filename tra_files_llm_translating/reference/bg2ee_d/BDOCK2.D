// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDOCK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDOCK2~

IF ~~ THEN BEGIN 0 // from:
  SAY #26319 /* ~You no nice! We ogres no work!~ [BDOCX201] */
  IF ~~ THEN EXTERN ~BDOCK1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26323 /* ~No! We no work!~ */
  IF ~~ THEN EXTERN ~BDOCK1~ 2
END

IF ~Dead("bmerch1")
~ THEN BEGIN 2 // from:
  SAY #37827 /* ~Urrr... you... you <PRO_RACE> no attack?~ */
  IF ~~ THEN EXTERN ~BDOCK1~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #57531 /* ~We... we go now. We no work for fat human. Gurgh be sick... me go get him better now.~ */
  IF ~~ THEN DO ~ActionOverride("bdock1",EscapeArea())
EscapeArea()~ EXIT
END
