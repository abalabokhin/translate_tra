// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXANJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXANJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #59583 /* ~Да, вопрос неживого существа, которого мы только что подняли с его ложа. Это должно обязательно хорошо закончиться.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 29
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57796 /* ~Ситуация, которую Великие Герцоги, несомненно, исправят рано или поздно.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 22
END
