// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GANTOL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GANTOL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2952 /* ~Хр-р-р... хр-р-р... хр-р-р...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2953 /* ~Хр-р-р... *кашляет* Что?.. Кто?.. Кто здесь?~ */
  IF ~~ THEN REPLY #2954 /* ~Твоя смерть, если не заткнешься, и не будешь вести себя тихо! Я заберу, что мне нужно, а ты живи пока!~ */ GOTO 2
  IF ~~ THEN REPLY #2955 /* ~Мяу-у-у.~ */ GOTO 4
  IF ~~ THEN REPLY #2956 /* ~Шухер! Надо сваливать!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 5.0 7.0
  SAY #2957 /* ~Наглое отродье! Я в своем нижнем белье сталкивался с кое-кем и похуже тебя, и будь я проклят, если позволю тебе прикоснуться хотя бы к одной застежке на нем! Стража! Грабители собираются сдохнуть! Несите швабры!~ */
  IF ~~ THEN DO ~CreateCreature("GANTOL2",[246.433],S)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2 5.1 7.1
  SAY #2958 /* ~Какого дьявола?! Ко мне вторглись трусы!~ */
  IF ~~ THEN DO ~CreateCreature("GANTOL2",[246.433],S)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #2959 /* ~*ворчит* Долбаная кошка. Хм... *шмыгает носом* Хр-р-р...~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 5 // from:
  SAY #2960 /* ~Хр-р-р... Что... Минутку. У меня же нет кошки. Кто здесь?~ */
  IF ~~ THEN REPLY #2963 /* ~Твоя смерть, если не заткнешься, и не будешь вести себя тихо! Я заберу, что мне нужно, а ты живи пока!~ */ GOTO 2
  IF ~~ THEN REPLY #2964 /* ~Шухер! Надо сваливать!~ */ GOTO 3
  IF ~~ THEN REPLY #2965 /* ~Я бродячая кошка, спи дальше. Ш-ш-ш.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #2961 /* ~*зевает*... Да, конечно... Брысь киса... Хр-р-р...~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 7 // from:
  SAY #2962 /* ~Хр-р-р... *ворчит* Говорящая кошка, да какая шумная... Что?.. Что я сейчас сказал? Говорящая ко... Стража! Стража!~ */
  IF ~~ THEN REPLY #2966 /* ~Твоя смерть, если не заткнешься, и не будешь вести себя тихо! Я заберу, что мне нужно, а ты живи пока!~ */ GOTO 2
  IF ~~ THEN REPLY #2967 /* ~Шухер! Надо сваливать!~ */ GOTO 3
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #6415 /* ~Я валюсь с ног от усталости, <GIRLBOY>. И я действительно не знаю ничего, что могло бы тебе помочь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9072 /* ~Я научу тебя уважению! Ты отсюда так просто не уйдешь!~ */
  IF ~~ THEN EXIT
END
