// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMORRUK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMORRUK~

IF ~~ THEN BEGIN 0 // from:
  SAY #38214 /* ~Они выкрали нас у Когтей и сожгли то место. Мы хотим домой!~ */
  IF ~~ THEN EXTERN ~BDTOLIKS~ 0
END
