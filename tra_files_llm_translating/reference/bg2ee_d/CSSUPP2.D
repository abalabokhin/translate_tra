// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSSUPP2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSSUPP2~

IF ~~ THEN BEGIN 0 // from:
  SAY #20834 /* ~What shall we do then? Who shall we turn to if there's no gods?~ [CSSUP201] */
  IF ~~ THEN EXTERN ~CSGAAL~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20840 /* ~Don't you hear what he's saying? There are no gods to be offended! I say we see what this Unseeing Eye has to offer!~ [CSSUP202] */
  IF ~~ THEN EXTERN ~CSSUPP3~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #20849 /* ~Quit yer mouth, wench!~ [CSSUP203] */
  IF ~~ THEN EXTERN ~CSSUPP3~ 2
END
