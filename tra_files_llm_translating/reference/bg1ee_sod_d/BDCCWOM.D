// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCWOM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCWOM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #67287 /* ~Мой сын был наемником, нанятым Железным Троном. Ты никогда не знал его имени, но все равно убил его.~ */
  IF ~~ THEN EXTERN ~BDCCPEA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67290 /* ~Теперь мы все ушли.~ */
  IF ~~ THEN EXTERN ~BDCCIRE~ 4
END
