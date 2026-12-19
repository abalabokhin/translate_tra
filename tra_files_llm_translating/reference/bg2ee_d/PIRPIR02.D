// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR02~

IF ~!Dead("pirpir03")~ THEN BEGIN 0 // from:
  SAY #48079 /* ~Argh!~ */
  IF ~~ THEN EXTERN ~PIRPIR03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #48080 /* ~Argh!~ */
  IF ~~ THEN EXTERN ~PIRPIR03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #48082 /* ~Argh!~ */
  IF ~~ THEN DO ~ActionOverride("pirpir03",Attack("pirpir02"))
Attack("pirpir03")~ EXIT
END

IF ~Dead("pirpir03")~ THEN BEGIN 3 // from:
  SAY #48085 /* ~Fairly warned be thee, says I.~ */
  IF ~~ THEN EXIT
END
