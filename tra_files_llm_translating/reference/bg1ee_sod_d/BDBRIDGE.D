// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBRIDGE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBRIDGE~

IF ~  Global("bd_bridge_plot","bd2000",0)
~ THEN BEGIN 0 // from:
  SAY #36402 /* ~Стой! Прохода нет!~ [BD36402] */
  IF ~~ THEN REPLY #36403 /* ~Я хочу пересечь мост.~ */ GOTO 1
  IF ~~ THEN REPLY #36404 /* ~Что, я не могу пройти даже чуть чуть? Да ладно тебе. От того, что я пройду ЧУТЬ-ЧУТЬ дальше никто не умрет.~ */ GOTO 1
  IF ~~ THEN REPLY #36405 /* ~ТЫ смеешь обращаться ко мне в подобной манере? Я обсужу это с твоим командованием!~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 7.0
  SAY #36406 /* ~Каэлар распорядилась никого не пускать.~ [BD36406] */
  IF ~~ THEN REPLY #36407 /* ~Я не собираюсь обсуждать приказы Сияющей Леди. Прощай.~ */ GOTO 6
  IF ~~ THEN REPLY #36408 /* ~Выглядит слегка экстремально.~ */ GOTO 2
  IF ~~ THEN REPLY #36409 /* ~У меня есть мешочек с золотом, который думает по-другому.~ */ GOTO 5
  IF ~~ THEN REPLY #36410 /* ~Каэлар не всегда получает то, что хочет.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #36411 /* ~Исчезни!~ [BD36411] */
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #36412 /* ~Как пожелаешь.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #36412 /* ~Как пожелаешь.~ */ EXTERN ~BDDORNJ~ 24
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #36413 /* ~Да ухожу я, ухожу. Расслабься.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #36413 /* ~Да ухожу я, ухожу. Расслабься.~ */ EXTERN ~BDDORNJ~ 24
  IF ~~ THEN REPLY #36414 /* ~Я еще вернусь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2
  SAY #36415 /* ~Пусть свет Каэлар благословит тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 7.1
  SAY #36417 /* ~Я сделаю как прикажет Каэлар. Тот, кто мудр, поступит также.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #36418 /* ~Я возьму твои деньги, но моя безучастность мало чем тебе поможет. Жещина-маг Олонейрос стоит заколдовала мост. Никто не пройдет по нему, пока она жива.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",1)
AddJournalEntry(59748,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",1)
AddJournalEntry(59748,INFO)
~ EXTERN ~BDDORNJ~ 24
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.4
  SAY #36419 /* ~Иди к свету, <PRO_BROTHERSISTER>.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 24
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #36420 /* ~Ты поговоришь либо со мной, либо ни с кем. Второй вариант предпочтительней.~ */
  IF ~~ THEN REPLY #36421 /* ~Я хочу пересечь мост.~ */ GOTO 1
  IF ~~ THEN REPLY #36422 /* ~Я еще вернусь. И когда этот момент настанет, лучше бы тебе быть подальше от этого места.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 1.3
  SAY #36423 /* ~Вообще-то получает. Женщина-маг Олонейрос со своими чарами заколдовала мост. Никто не пройдет по нему, пока она жива.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",1)
AddJournalEntry(59748,INFO)
~ GOTO 9
END

IF ~  Global("bd_bridge_plot","bd2000",1)
~ THEN BEGIN 9 // from: 8.0
  SAY #36427 /* ~Возвращайся к своим обязанностям, наёмник. Ты пересечешь Мост Боарескира лишь тогда, когда падет Бриджфорт. Не раньше.~ [BD36427] */
  IF ~~ THEN EXIT
END
