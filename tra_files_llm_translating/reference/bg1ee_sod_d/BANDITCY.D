// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BANDITCY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BANDITCY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10089 /* ~Проваливай отсюда, тупица! Мы что, выглядим так, будто хотим побазарить с тобой?~ */
  IF ~~ THEN EXIT
END
