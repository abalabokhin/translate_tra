// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DILOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DILOK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18590 /* ~Что? А, еще кого-то без мозгов занесло сюда, чтобы спасти нас. Давай, попробуй избавить шахты от зла, и погибнешь, как предыдущая парочка.~ */
  IF ~~ THEN REPLY #18591 /* ~Что за предыдущая парочка?~ */ GOTO 1
  IF ~~ THEN REPLY #18592 /* ~Что произошло в шахтах за последнее время?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18593 /* ~Искатели приключений, тупица. Думаешь, до тебя никто не пытался спасти нас? Как бы не так, я даже готов поспорить, что на тебе это не закончится.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26978 /* ~Исследование шахт Нашкеля
Похоже, другие искатели приключений уже пытались очистить шахты, но безуспешно.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18594 /* ~А я почем знаю? Мне лишь известно, что шахтеры продолжают исчезать, и никому, похоже, до этого нет дела.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26921 /* ~Исследование шахт Нашкеля
Что-то убивает шахтеров в шахтах Нашкеля.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END
