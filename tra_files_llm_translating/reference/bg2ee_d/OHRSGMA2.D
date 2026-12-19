// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSGMA2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSGMA2~

IF ~~ THEN BEGIN 0 // from:
  SAY #82915 /* ~Ompis beach? I've never heard of it—~ */
  IF ~~ THEN EXTERN ~OHRSGMA1~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82921 /* ~Hah! The <PRO_RACE> has the truth of it.~ */
  IF ~~ THEN EXTERN ~OHRSGMA1~ 5
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #82907 /* ~Praise be to Shar.~ */
  IF ~~ THEN EXTERN ~OHRSGMA1~ 1
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #82907 /* ~Praise be to Shar.~ */
  IF ~~ THEN EXIT
END
