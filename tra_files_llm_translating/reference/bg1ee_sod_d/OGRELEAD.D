// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OGRELEAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OGRELEAD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11828 /* ~Недоразвитая малявка, ты умрешь. Сын Убийства предлагает 10 000 золотых за твою голову, <CHARNAME>, и мы ее получим.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
