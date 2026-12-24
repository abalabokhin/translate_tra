// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CUTSILK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CUTSILK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #13900 /* ~А вот и они, головорезы Фельдепоста. Нападай, когда я скажу.~ */
  IF ~~ THEN EXTERN ~MERSIL~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #13930 /* ~Не пытайтесь угрожать мне! Я не стану для вас легкой добычей в драке. Я не одна!~ */
  IF ~~ THEN EXTERN ~MERSIL~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #13931 /* ~Молчать! На этот раз вам не удастся отвертеться! ВПЕРЕД! Убить их всех!~ */
  IF ~~ THEN REPLY #13932 /* ~Они уже покойники!~ */ DO ~ActionOverride("Merchant1",Enemy())
ActionOverride("Merchant2",Enemy())
ActionOverride("Merchant3",Enemy())
~ GOTO 3
  IF ~~ THEN REPLY #13933 /* ~Прекрати это безумие. Я не буду убивать тех, кто явно ни в чём не виноват.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #13934 /* ~Ни один из них не должен остаться в живых!~ */
  IF ~~ THEN EXTERN ~GARRIC~ 5
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #13935 /* ~Наша сделка расторгнута! В любом случае, тебе явно мешает трусость, чтобы хорошо сражаться. Я сама с ними разберусь, после того, как разделаюсь с тобой!~ */
  IF ~~ THEN DO ~SetGlobal("AttackedSilke","GLOBAL",1)
Enemy()
SetDialogue("Silke")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #13936 /* ~Меня всегда тошнило от твоего сопливого альтруизма, Гаррик. Заткнись и не мешайся у меня под ногами.~ */
  IF ~~ THEN DO ~SetDialogue("Silke")
~ EXIT
END
