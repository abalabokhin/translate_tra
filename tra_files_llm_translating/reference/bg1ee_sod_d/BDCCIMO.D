// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCIMO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCIMO~

IF ~  AreaCheck("BD0072")
~ THEN BEGIN 0 // from:
  SAY #67213 /* ~Книги для костей, слова для крови. Кендлкип. Наш дом. Это не твоя вина, что нам пришлось уйти.~ [BD67213] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67214 /* ~Только... это произошло. Не так ли?~ [BD67214] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67215 /* ~Ты был всем, что у меня осталось в мире. И ты бросил меня. У меня ничего не осталось. Ничего.~ [BD67215] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd2b",TRUE)
~ EXIT
END

IF ~  AreaCheck("BD0103")
~ THEN BEGIN 3 // from:
  SAY #67216 /* ~Я устала, <CHARNAME>. Я так устала. Пожалуйста.~ [BD67216] */
  IF ~~ THEN REPLY #67217 /* ~Я не понимаю.~ */ GOTO 4
  IF ~~ THEN REPLY #67218 /* ~Ты не можешь просить меня об этом, Имоен. Я не могу убить тебя - я не могу!~ */ GOTO 4
  IF ~~ THEN REPLY #67219 /* ~Думаешь, ты устала? Ты ничего не знаешь об усталости.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #67220 /* ~Мне нужно, чтобы ты это сделал. Для меня.~ [BD67220] */
  IF ~~ THEN EXTERN ~BDCCIRE~ 11
END
