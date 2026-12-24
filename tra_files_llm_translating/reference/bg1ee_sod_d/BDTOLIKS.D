// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTOLIKS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTOLIKS~

IF ~~ THEN BEGIN 0 // from:
  SAY #38216 /* ~Освободи нас. Они пыт... муч... охотились на нас днями напролет! Мы не станем их защищать!~ */
  IF ~~ THEN EXTERN ~BDTHRUDD~ 1
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 104
END
