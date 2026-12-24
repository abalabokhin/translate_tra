// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPHILO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPHILO~

IF ~~ THEN BEGIN 0 // from:
  SAY #60324 /* ~Я Файло. Я раньше работал в Вотердипе. Я могу помочь.~ */
  IF ~~ THEN DO ~StartStore("bdphilo",Player1)
~ EXIT
END
