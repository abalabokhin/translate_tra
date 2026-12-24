// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DILAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DILAK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19289 /* ~Что? А, еще кто-то пришел спасти нас. Давай, попробуй избавить шахты от зла, и погибнешь, как предыдущая парочка.~ */
  IF ~~ THEN REPLY #19290 /* ~Что за предыдущая парочка?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19291 /* ~Искатели приключений, тупица. Думаешь, до тебя никто не пытался спасти нас? Как бы не так, я даже готов поспорить, что на тебе это не закончится.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
