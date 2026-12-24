// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOSFER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOSFER~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18702 /* ~...и вот лежит она, бескровна и бледна!
Путь эльфов — скорбен, скажу я,
И скорбен путь всех тех, кто заглянет сюда,
Возлюбленная Носферату умерла...
Да, умерла...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18706 /* ~...но вдруг среди гробов пустых и полных
возник крылатой мыши лик ужасный,
чья плоть, глаза и шерсть
были краснее крови,
и два клыка сверкали в ее пасти...~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18711 /* ~На этом заканчивается последнее и самое популярное произведение Галахинна «Носферату». Наслаждайтесь карнавалом, дамы и господа. Более прекрасного праздника я не видывал уже многие годы.~ */
  IF ~~ THEN EXIT
END
