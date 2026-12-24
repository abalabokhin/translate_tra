// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LESLEY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LESLEY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18622 /* ~Стены, везде одни стены. Нечем дышать. Вообще нечем дышать. Они говорили, что хорошо платят. Но ничего не сказали про отверстия, да? Нет, слишком мало места. Слишком мало места.~ */
  IF ~~ THEN REPLY #18623 /* ~Э-э, с тобой всё в порядке?~ */ GOTO 1
  IF ~~ THEN REPLY #18624 /* ~Оставлю тебя в покое.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18625 /* ~Что? Разве ты не видишь стен?! Везде одни стены. Нечем дышать. Вообще нечем дышать. Они говорили, что хорошо платят. Но ничего не сказали про отверстия, да? Нет, слишком мало места. Слишком мало места.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18626 /* ~Тогда пока.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
