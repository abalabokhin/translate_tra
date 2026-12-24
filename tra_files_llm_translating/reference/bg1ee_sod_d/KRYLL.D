// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KRYLL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KRYLL~

IF ~~ THEN BEGIN 0 // from:
  SAY #28562 /* ~Кого-то же должны были схватить, чтобы отвести подозрение от остальных, и Симмеон выбрал тебя. Кроме того, тебе удалось сбежать. Нет нужды мстить. Ты выше этого, Дорн. Не будь таким мелочным.~ [DN52] */
  IF ~~ THEN EXTERN ~DORNJ~ 11
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28563 /* ~Опять ты не понимаешь, что происходит вокруг тебя, Дорн. Восстаньте, дети мои. Восстаньте и отведайте живой плоти!~ [DN54] */
  IF ~~ THEN DO ~SetGlobal("kryll_combat","AR5500",1)
StartCutSceneMode()
StartCutScene("CUTDN2B")
~ EXIT
END
