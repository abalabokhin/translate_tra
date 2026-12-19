// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR03~

IF ~~ THEN BEGIN 0 // from:
  SAY #48081 /* ~Argh!~ */
  IF ~~ THEN EXTERN ~PIRPIR02~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #48083 /* ~Argh!~ */
  IF ~~ THEN EXTERN ~PIRPIR02~ 2
END

IF ~Dead("pirpir02")~ THEN BEGIN 2 // from:
  SAY #48084 /* ~Fairly warned be thee, says I.~ */
  IF ~~ THEN EXIT
END
