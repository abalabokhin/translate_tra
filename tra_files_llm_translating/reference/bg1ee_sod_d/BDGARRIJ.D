// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARRIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARRIJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57754 /* ~Возможно, благозвучно спетая баллада лучше успокоит тебя. Я знаю несколько, на самых разных языках.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 16
  IF ~  OR(2)
IsValidForPartyDialogue("Shar-teel")
IsValidForPartyDialogue("Sharteel")
~ THEN EXTERN ~BDSHARTJ~ 0
END
