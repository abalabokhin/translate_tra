// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RUFFIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RUFFIE~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18584 /* ~Что... что тебе нужно?~ */
  IF ~~ THEN REPLY #18585 /* ~Расскажи мне о шахтах. Из-за чего исчезают шахтеры?~ */ GOTO 1
  IF ~~ THEN REPLY #18587 /* ~Как выглядят демоны, о которых все говорят?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18588 /* ~Демоны! Мелкие дьяволы повсюду, говорю тебе! Они прячутся в стенах! Они убьют нас всех.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26922 /* ~Исследование шахт Нашкеля
Шахтеры поговаривают о каких-то злых существах на нижних уровнях шахт.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18589 /* ~Как они выглядят?! Они выглядят как демоны, идиотина!~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26922 /* ~Исследование шахт Нашкеля
Шахтеры поговаривают о каких-то злых существах на нижних уровнях шахт.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END
