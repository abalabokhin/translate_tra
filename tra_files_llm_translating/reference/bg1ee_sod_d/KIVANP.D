// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KIVANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KIVANP~

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 0 // from:
  SAY #15812 /* ~Я рад от тебя избавиться, твое общество было слишком обременительным.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 1 // from:
  SAY #15813 /* ~Самое время нам пойти разными путями. Может, еще встретимся.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15844 /* ~Хорошо, что ты снова здесь, нам еще столько важных дел предстоит сделать.~ */
  IF ~~ THEN REPLY #15845 /* ~Боюсь, делам придется подождать. У меня пока нет желания принимать тебя обратно.~ */ GOTO 3
  IF ~~ THEN REPLY #15846 /* ~Похоже, так и есть. Думаю, нам стоит вновь объединиться и продолжить наш путь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15847 /* ~Выбор за тобой, но я не буду ждать вечно.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15848 /* ~Мудрое решение. Веди.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16634 /* ~Скажу тебе только одно, <GIRLBOY>, мне нужна твоя помощь, чтобы отомстить. Злой полуогр Тазок убил мою возлюбленную, Дехериану. Он ответит за это злодеяние, и я позабочусь об этом!~ */
  IF ~~ THEN EXIT
END
