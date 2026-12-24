// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDELDOTJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDELDOTJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57710 /* ~Ты идёшь с дамами, Монтарон.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Faldorn")
~ THEN EXTERN ~BDFALDOJ~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57753 /* ~Мудр тот, кто знает, когда пора прекратить испытывать удачу, <CHARNAME>...~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 18
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57763 /* ~По моему опыту, сейчас самое лучшее время нанести удар.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 9
END
