// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDROWDY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDROWDY~

IF ~  Global("bd_plot","global",60)
~ THEN BEGIN 0 // from:
  SAY #35556 /* ~Что ты делаешь? Ты восхищаешься? Восхищаешься родней Саревока?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44683 /* ~Так и есть! Они нашли журнал Саревока... он раскрывает правду, но Совет Четверых хочет сохранить это в секрете!~ */
  IF ~~ THEN EXTERN ~BDCROWDM~ 0
END
