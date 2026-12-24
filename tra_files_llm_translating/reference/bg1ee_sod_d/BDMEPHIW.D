// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMEPHIW.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMEPHIW~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #50381 /* ~Самозванцы! Умрите!~ */
  IF ~~ THEN DO ~TriggerActivation("water_supplies",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN DO ~TriggerActivation("water_supplies",FALSE)
~ EXTERN ~BDCORWIJ~ 162
END
