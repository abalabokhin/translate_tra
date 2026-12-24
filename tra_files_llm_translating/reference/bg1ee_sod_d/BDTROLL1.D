// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTROLL1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTROLL1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #42643 /* ~Выпусти нас! Освободи нас, <PRO_RACE>!~ */
  IF ~~ THEN EXIT
  IF ~  GlobalLT("bd_plot","global",250)
!Dead("bdtroll2")
See("bdtroll2")
~ THEN EXTERN ~BDTROLL2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42652 /* ~И нас. Выпусти нас тоже!~ */
  IF ~~ THEN EXTERN ~BDDORN~ 29
END
