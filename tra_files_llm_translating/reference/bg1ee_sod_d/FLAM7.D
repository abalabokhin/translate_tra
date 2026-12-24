// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM7~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7515 /* ~Ты кто?! Тебе нельзя здесь находиться! Уходи немедленно!~ */
  IF ~~ THEN REPLY #7520 /* ~Меня послали провести инспекцию и осмотреть дворец. Говорят, что здесь есть шпионы.~ */ GOTO 1
  IF ~~ THEN REPLY #7521 /* ~Я из родни Великих Герцогов, так что дай мне пройти!~ */ GOTO 2
  IF ~~ THEN REPLY #7522 /* ~Я никуда не пойду, кроме как через тебя!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7516 /* ~Извини, но нам приказано не пускать даже инспекторов.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7517 /* ~Ты лжешь! Ты, скорее всего, ворюга или еще кто похуже!~ */
  IF ~~ THEN DO ~SendTrigger("FlamingFist7",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7518 /* ~Это мы еще посмотрим.~ */
  IF ~~ THEN DO ~SendTrigger("FlamingFist7",1)
~ EXIT
END

IF ~  RandomNum(2,1)
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #7519 /* ~Проклятье! Не знаю, почему мы вели себя так глупо. Конечно же, ты можешь пройти.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7523 /* ~Извини, я не имею права впускать тебя в сокровищницу, даже не смотря на то, что мы хорошие друзья.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9008 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
