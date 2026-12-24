// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KRUMM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KRUMM~

IF ~~ THEN BEGIN 0 // from:
  SAY #712 /* ~Э-э... Ага!~ */
  IF ~~ THEN REPLY #5053 /* ~Боюсь, я никуда не уйду. И пока что вежливо прошу вас отойти от дерева и покинуть эту территорию.~ */ EXTERN ~CALDO~ 4
  IF ~~ THEN REPLY #5054 /* ~Простите, что мешаю вам. Я уже ухожу.~ */ EXTERN ~CALDO~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #713 /* ~Чего?~ */
  IF ~~ THEN DO ~ActionOverride("Caldo",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #714 /* ~Э-э-эм-м-м...~ */
  IF ~~ THEN EXTERN ~DRYAD~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #715 /* ~Э-э?~ */
  IF ~~ THEN DO ~ActionOverride("Caldo",Enemy())
Enemy()
~ EXIT
END
