// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDIRLA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDIRLA~

IF ~  Global("BD_SDD142_BEGIN","BD0040",0)
~ THEN BEGIN 0 // from:
  SAY #57568 /* ~Чего надо, урод?~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57590 /* ~Возьми себя в руки, Асери, ты трус.~ */
  IF ~~ THEN EXTERN ~BDASERY~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57596 /* ~Я думаю, ты не понимаешь, что сейчас делается, друг.~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 7
END
