// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE10A.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE10A~

IF ~  Global("BD_URE10","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #69921 /* ~Стоять! Чтобы пройти здесь вам придётся заплатить. Либо золотом, либо жизнью!~ */
  IF ~~ THEN EXTERN ~BDURE10B~ 0
END
