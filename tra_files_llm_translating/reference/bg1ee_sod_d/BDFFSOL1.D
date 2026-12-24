// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFSOL1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFSOL1~

IF ~~ THEN BEGIN 0 // from:
  SAY #38479 /* ~Сэр? Что насчет?..~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 63
END
