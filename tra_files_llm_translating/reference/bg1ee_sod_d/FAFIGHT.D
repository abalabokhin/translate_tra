// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FAFIGHT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FAFIGHT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10873 /* ~В пределах гостиницы «Дружеская рука» нельзя драться или промышлять воровством! Нарушители будут наказаны по всей строгости местных законов!~ */
  IF ~~ THEN EXIT
END
