// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EXAPP1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EXAPP1~

IF ~~ THEN BEGIN 0 // from:
  SAY #23667 /* ~No, Sanasha! Remember what happened the last time? Our master is testing us!~ */
  IF ~~ THEN EXTERN ~EXAPP2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #23669 /* ~Yes! You know that his cruelty knows no bounds! Why, just the other day, he pulled three of my toenails for miscasting a cantrip!~ */
  IF ~~ THEN EXTERN ~EXAPP2~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #23671 /* ~No! The master would skin us and do his strange little dance on our hides if we fail his test! Come on, let us attack!~ */
  IF ~~ THEN EXTERN ~EXAPP2~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #23673 /* ~Yes! We shall stop you!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 4 // from:
  SAY #23674 /* ~AAAAAHHHHH!~ */
  IF ~~ THEN EXIT
END
