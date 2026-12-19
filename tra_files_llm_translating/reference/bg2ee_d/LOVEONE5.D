// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOVEONE5.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOVEONE5~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #66022 /* ~~ */
  IF ~~ THEN EXTERN ~VALYG25J~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66024 /* ~~ */
  IF ~~ THEN EXTERN ~VALYG25J~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66026 /* ~~ */
  IF ~~ THEN EXTERN ~VALYG25J~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66028 /* ~~ */
  IF ~~ THEN EXTERN ~VALYG25J~ 4
END
