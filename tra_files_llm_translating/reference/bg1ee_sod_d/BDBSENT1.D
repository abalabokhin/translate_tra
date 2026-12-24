// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBSENT1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBSENT1~

IF ~  Global("bd_guard_stash","bd2000",2)
GlobalLT("bd_stash_sentry","locals",2)
~ THEN BEGIN 0 // from:
  SAY #40058 /* ~Да благословен будет свет. Двигайтесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_stash_sentry","locals",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("bd_stash_sentry","locals",2)
~ EXTERN ~BDNEERAJ~ 6
END

IF ~  Global("bd_guard_stash","bd2000",2)
Global("bd_stash_sentry","locals",2)
~ THEN BEGIN 1 // from:
  SAY #40059 /* ~Я же сказал тебе двигаться дальше, <PRO_GIRLBOY>.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40060 /* ~Что ты тут охраняешь?~ */ GOTO 7
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40060 /* ~Что ты тут охраняешь?~ */ GOTO 6
  IF ~  Global("bd_pc_knows_kharm","global",1)
~ THEN REPLY #40061 /* ~Кхарм прислал меня, чтобы взять свиток из той повозки.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40062 /* ~Отойди в сторону. Иначе я отрежу тебе ноги, и тогда ты отползешь в сторону.~ */ EXTERN ~BDDORNJ~ 27
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40062 /* ~Отойди в сторону. Иначе я отрежу тебе ноги, и тогда ты отползешь в сторону.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.4 5.4
  SAY #40064 /* ~Ты только что совершил<PRO_HIMHER> роковую ошибку, <PRO_BROTHERSISTER>. Взять <PRO_HISHER>!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #40066 /* ~Я так не думаю.~ */
  IF ~~ THEN GOTO 4
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 18
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #40068 /* ~Эта часть лагеря закрыта для всех, кроме Баргеста и Мастера Вичанда.~ */
  IF ~~ THEN GOTO 5
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDEDWINJ~ 67
END

IF ~~ THEN BEGIN 5 // from: 4.0 6.0 7.0
  SAY #40070 /* ~Отвали.~ */
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #40071 /* ~Как пожелаешь.~ */ EXTERN ~BDEDWINJ~ 68
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #40071 /* ~Как пожелаешь.~ */ GOTO 8
  IF ~~ THEN REPLY #40072 /* ~Я пытался быть дружелюбным, а ты мне говоришь — отвали. Посмотри на меня. Ты действительно думаешь, что для тебя это закончится хорошо?~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #58480 /* ~Я так и поступлю. Когда буду готов.~ */ EXTERN ~BDEDWINJ~ 68
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #58480 /* ~Я так и поступлю. Когда буду готов.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #40073 /* ~Если ты не знаешь, то тебе и не положено.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #40074 /* ~Это мастерская Мастера Вичанда. И ему не нравится, когда вокруг нее ошиваются. Как и мне, если на то пошло.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #40076 /* ~Да благословен будет свет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #40077 /* ~Не для тебя. Взять <PRO_HISHER>!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~  RandomNum(7,1)
~ THEN BEGIN 10 // from:
  SAY #42756 /* ~Да здравствует свет.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,2)
~ THEN BEGIN 11 // from:
  SAY #42757 /* ~Против тьмы, мы стойко стоим.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,3)
~ THEN BEGIN 12 // from:
  SAY #42758 /* ~Да хранит тебя свет Каэлар.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,4)
~ THEN BEGIN 13 // from:
  SAY #42759 /* ~Мы — сила и свет.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,5)
~ THEN BEGIN 14 // from:
  SAY #42760 /* ~За самой темной ночью последует самый яркий день.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,6)
~ THEN BEGIN 15 // from:
  SAY #42761 /* ~Все тени растворятся.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,7)
~ THEN BEGIN 16 // from:
  SAY #42762 /* ~Всё утраченное вернется сполна.~ */
  IF ~~ THEN EXIT
END
