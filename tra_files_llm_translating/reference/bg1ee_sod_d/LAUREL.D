// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LAUREL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LAUREL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 9 7 6 5 even though they appear after this state */
~  ReputationLT(Player1,8)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14843 /* ~А, я вижу тебя насквозь, мерзав<MALEFEMALE>. Как представительница Благороднейшего Ордена Сияющего Сердца, я обязана избавлять эти дикие места от таких, как ты. Обнажи оружие, и мы сразимся!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 7 6 5 even though they appear after this state */
~  ReputationLT(Player1,15)
ReputationGT(Player1,7)
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #14844 /* ~Эй, путешественн<MANWOMAN>, эта местность слишком обширна, чтобы я смогла в одиночку очистить ее от всех монстров. Толпы гибберлингов снуют здесь днями и ночами. Не задержишься, чтобы помочь мне одолеть их?~ */
  IF ~~ THEN REPLY #14883 /* ~Да, я с удовольствием присоединюсь к тебе на некоторое время.~ */ GOTO 3
  IF ~~ THEN REPLY #14884 /* ~Нет, спасибо. Вряд ли стая гибберлингов доставит слишком много проблем такому опытному паладину, как ты.~ */ GOTO 4
END

IF WEIGHT #6 /* Triggers after states #: 9 7 6 5 even though they appear after this state */
~  ReputationGT(Player1,14)
NumTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #14845 /* ~А, искате<SONDAUGHTER> приключений, я вижу, ты несешь миру добро. Не хочешь ли помочь мне разобраться с толпой гибберлингов?~ */
  IF ~~ THEN REPLY #14886 /* ~Да, я с удовольствием присоединюсь к тебе на некоторое время.~ */ GOTO 8
  IF ~~ THEN REPLY #14885 /* ~Нет, спасибо. Вряд ли стая гибберлингов доставит слишком много проблем такому опытному паладину, как ты.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #14846 /* ~Замечательно. Гибберлинги скоро появятся. Приготовься.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("gibberlaurel","AR4600",1)
Wait(3)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
SetNumTimesTalkedTo(10)
DialogueInterrupt(TRUE)
~ UNSOLVED_JOURNAL #27237 /* ~Орды гибберлингов
По приглашению паладина по имени Лаурель я согласился оказать помощь в непрекращающейся в этом регионе борьбе против орд гибберлингов.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1
  SAY #14847 /* ~Да, это так. Вот уже две недели я каждую ночь сдерживаю их. Счастливого пути тебе, <GIRLBOY>.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 5 // from:
  SAY #14848 /* ~Я всю жизнь сражаюсь с полчищами гибберлингов и искореняю зло. Ты мне не ровня, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #14849 /* ~Вряд ли я расскажу тебе то, чего ты не знаешь. Какое-то зло поселилось в этих землях, и оно набирает силу.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  GlobalGT("Gibberdead","AR4600",11)
~ THEN BEGIN 7 // from:
  SAY #14850 /* ~Гибберлинги — это чума, от которой необходимо избавить Побережье Меча. Возможно, мы еще встретимся.~ */
  IF ~~ THEN DO ~AddexperienceParty(250)
SetGlobal("HelpLaurel","GLOBAL",1)
EraseJournalEntry(27237)
EraseJournalEntry(27238)
ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()
~ SOLVED_JOURNAL #27239 /* ~Орды гибберлингов
Лаурель познакомила меня с самым увлекательным видом спорта — охотой на гибберлингов. Теперь мне нужно отдохнуть и обновить снаряжение, но осмелюсь сказать, что обязательно навещу ее снова.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #14887 /* ~Замечательно. Приготовься. Против гибберлингов хорош магический огонь, так что, если у тебя есть такие заклинания, воспользуйся ими.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("gibberlaurel","AR4600",1)
Wait(3)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[-350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
CreateCreatureObjectOffset("gibblaur",Myself,[350.-350])
SetNumTimesTalkedTo(10)
DialogueInterrupt(TRUE)
~ UNSOLVED_JOURNAL #27238 /* ~Орды гибберлингов
По приглашению паладина по имени Лаурель я согласился оказать помощь в непрекращающейся в этом регионе борьбе против орд гибберлингов. По ее совету мне нужно подготовить как можно больше огненной магии, так как говорят, что эти твари больше всего боятся пламени.~ */ EXIT
END

IF WEIGHT #3 ~  NumTimesTalkedTo(11)
~ THEN BEGIN 9 // from:
  SAY #20611 /* ~У меня есть и другие дела, которым я должна уделить внимание. До свидания.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()
~ EXIT
END
