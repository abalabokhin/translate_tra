// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRVAL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRVAL~

IF ~~ THEN BEGIN 0 // from:
  SAY #38762 /* ~Мы как раз должны вернуться назад, Дарнас!~ */
  IF ~~ THEN EXTERN ~BDILLARU~ 1
END
