// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDILI2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDILI2~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #45103 /* ~Tonight I'm someone free? What face should I wear for this?~ [PPDILI09] */
  IF ~~ THEN EXTERN ~PPTIAX2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45116 /* ~Irenicus? Oh... I took his face once. His punishment was...~ [PPDILI10] */
  IF ~~ THEN EXTERN ~PPNALJ2~ 1
END
