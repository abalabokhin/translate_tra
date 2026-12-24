// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TRANZI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TRANZI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~  !HPLT(Myself,20)
~ THEN BEGIN 0 // from:
  SAY #8856 /* ~Почему ты беспокоишь меня? Разве не видишь, что я спешу убраться из этого проклятого города?~ */
  IF ~  !IsValidForPartyDialogue("BRANWEN")
~ THEN REPLY #8858 /* ~Может быть, расскажешь, ПОЧЕМУ ты так спешишь?~ */ GOTO 2
  IF ~  !IsValidForPartyDialogue("BRANWEN")
~ THEN REPLY #8859 /* ~Извиняюсь за беспокойство.~ */ GOTO 1
  IF ~  !IsValidForPartyDialogue("BRANWEN")
~ THEN REPLY #8860 /* ~Стой, где стоишь! Я знаю, что ты задумал. Сдавайся и выкладывай всё.~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 8
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.1 4.1 6.0
  SAY #8857 /* ~Лучше бы тебе извиниться и больше никогда не беспокоить меня снова! Погоди! Ты ведь <CHARNAME>! Ну, надо же, какой сюрприз? Время умирать!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8861 /* ~Я ничего тебе не скажу. Проваливай отсюда.~ */
  IF ~~ THEN REPLY #8862 /* ~Так просто ты от меня не избавишься. Я знаю, ты задумал что-то дурное. А теперь рассказывай всё, что знаешь.~ */ GOTO 4
  IF ~~ THEN REPLY #8863 /* ~Я больше не побеспокою тебя.~ */ GOTO 1
  IF ~~ THEN REPLY #8864 /* ~Не надо быть таким грубым, мне просто было любопытно.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #8865 /* ~Очень рад, но можешь любопытствовать в другом месте. А теперь, проваливай отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.0
  SAY #8866 /* ~Знаешь, что я задумал? Что ж, возможно, но тебе кое-что неизвестно о моих магических навыках. Можешь не верить, но если ты не исчезнешь отсюда в следующие пять секунд, я отправлю тебя на тот свет!~ */
  IF ~~ THEN REPLY #8867 /* ~Ты?! Владеешь магией?! Что-то мне с трудом в это верится. Сдавайся сейчас же, не то мне придется причинить тебе боль.~ */ GOTO 5
  IF ~~ THEN REPLY #8868 /* ~Маг! Я не хочу ссориться ни с какими магами. Можешь идти своей дорогой.~ */ GOTO 1
  IF ~~ THEN REPLY #8869 /* ~Я не боюсь никаких магов. Если хочешь драться, то давай.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.2 6.1
  SAY #8870 /* ~Я тебя предупредил! А теперь ты поплатишься!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8871 /* ~Что ты здесь делаешь?! Проваливай, или я разорву тебя на куски!~ */
  IF ~~ THEN REPLY #8872 /* ~Мои извинения. Просто позволь мне уйти.~ */ GOTO 1
  IF ~~ THEN REPLY #8873 /* ~Тебе не испугать меня. Давай, покажи, на что способен!~ */ GOTO 5
END

IF WEIGHT #2 /* Triggers after states #: 11 even though they appear after this state */
~  HPLT(Myself,20)
~ THEN BEGIN 7 // from:
  SAY #8874 /* ~Сдаюсь! Пожалуйста, пощади. Я расскажу всё, что ты хочешь знать.~ */
  IF ~  !IsValidForPartyDialogue("BRANWEN")
~ THEN REPLY #8875 /* ~Никакой пощады такому, как ты!~ */ DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ GOTO 10
  IF ~  !IsValidForPartyDialogue("BRANWEN")
~ THEN REPLY #8876 /* ~Тогда выкладывай всё, что знаешь! Если меня удовлетворит твой рассказ, я сохраню тебе жизнь.~ */ DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("BRANWEN")
~ THEN DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ EXTERN ~BRANWJ~ 11
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #8877 /* ~Хорошо, хорошо, я всё расскажу. Я посыльный полуогра по имени Тазок. Я только переправляю сообщения между ним и этим тупым жрецом по имени Мулахей. Я встречаюсь с Тазоком в Пелдвейле или Ларсвуде, к востоку от гостиницы «Дружеская рука». Тазок хорошо платит, поэтому я держу рот на замке. Теперь я могу идти?~ */
  IF ~~ THEN REPLY #8878 /* ~Где я могу найти этого Тазока?~ */ DO ~SetGlobal("RevealBandits","GLOBAL",1)
GiveItem("scrl2x",LastTalkedToBy)
RevealAreaOnMap("AR1900")
~ GOTO 9
  IF ~~ THEN REPLY #8879 /* ~Убирайся отсюда!~ */ DO ~ClearAllActions()
GiveItem("scrl2x",LastTalkedToBy)
ChangeEnemyAlly(Myself,NEUTRAL)
EraseJournalEntry(27489)
EraseJournalEntry(27405)
EraseJournalEntry(31447)
EraseJournalEntry(31448)
AddJournalEntry(31449,QUEST)
AddJournalEntry(27491,QUEST_DONE)
SetGlobal("bd_tranzig_let_go","global",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #8880 /* ~Придется тебя убить, иначе ты можешь предупредить этого Тазока.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8881 /* ~Тазока? Ты сможешь найти его в Лесу Острых Зубов. Он главарь двух отрядов бандитов. Они всё время меняют местоположение своего лагеря, поэтому я не знаю, повезет ли тебе вообще их найти. Теперь, я могу уйти отсюда?~ */
  IF ~~ THEN REPLY #8882 /* ~Да, убирайся прочь с моих глаз.~ */ DO ~ClearAllActions()
GiveItem("scrl2x",LastTalkedToBy)
ChangeEnemyAlly(Myself,NEUTRAL)
EraseJournalEntry(27489)
EraseJournalEntry(27405)
EraseJournalEntry(31447)
EraseJournalEntry(31448)
AddJournalEntry(31449,QUEST)
AddJournalEntry(27491,QUEST_DONE)
SetGlobal("bd_tranzig_let_go","global",1)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #8883 /* ~Придется тебя убить, иначе ты можешь предупредить этого Тазока.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 7.0 8.2 9.1
  SAY #8884 /* ~Я не сдамся без боя!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  !IsValidForPartyDialogue("BRANWEN")
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 11 // from:
  SAY #8885 /* ~Ладно, <GIRLBOY>, если ты ищешь Тазока, тебе придется обыскать весь Лес Острых Зубов. Он со своими бандитами постоянно меняет расположение своего лагеря, чтобы избежать столкновений с Пламенным Кулаком.~ */
  IF ~~ THEN DO ~SetGlobal("CDNoRepeat","LOCALS",1)
SetGlobal("bd_tranzig_let_go","global",1)
GiveItem("scrl2x",LastTalkedToBy)
EraseJournalEntry(27489)
EraseJournalEntry(27405)
EraseJournalEntry(27491)
EraseJournalEntry(31447)
AddJournalEntry(31449,QUEST)
AddJournalEntry(27490,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9042 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #32779 /* ~Что? Кем это ты себя возомнила, женщина?~ */
  IF ~~ THEN EXTERN ~BRANWJ~ 9
END

IF ~~ THEN BEGIN 14 // from:
  SAY #32781 /* ~ТЫ. Как ты...~ */
  IF ~~ THEN EXTERN ~BRANWJ~ 10
END
