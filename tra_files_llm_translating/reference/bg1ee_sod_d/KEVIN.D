// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KEVIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KEVIN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11260 /* ~Не входи сюда! Василиск вырвался на свободу! Убирайся, пока еще можешь!~ */
  IF ~~ THEN REPLY #11263 /* ~Ладно, я ухожу отсюда.~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #11264 /* ~Как василиск оказался на складе в самом центре города?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #11265 /* ~Горпел Хинд и его отряд искателей приключений под названием Веселые Придурки, поймали этого зверя несколько недель назад. Его должны были перевезти в Вотердип для показа на карнавале, но эта тварь очнулась от магического сна раньше времени! Но хватит болтать... Бежим!..~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
