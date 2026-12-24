// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKHERR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKHERR~

IF ~~ THEN BEGIN 0 // from:
  SAY #50226 /* ~Возможно, и они будут осуществлены. Осаждающие снаружи станут ВСЕ моими слугами нежитью!~ [BD50226] */
  IF ~~ THEN EXTERN ~BDDM03~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50228 /* ~Ты будешь подчиняться мне или я скормлю тебя призраку дракона, ты понимаешь?~ [BD50228] */
  IF ~~ THEN EXTERN ~BDDM03~ 2
END
