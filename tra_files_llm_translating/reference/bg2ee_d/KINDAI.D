// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KINDAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KINDAI~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #2313 /* ~Bah, you are no more than common thugs, beneath my notice. I will observe from afar.~ */
  IF ~~ THEN EXTERN ~THRAXI~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2315 /* ~Marilith~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #2316 /* ~Marilith~ */
  IF ~~ THEN EXIT
END
