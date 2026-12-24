// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDYINGM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDYINGM~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #40970 /* ~(Грибовидное существо вздрагивает. Ее тело испускает длительную отрыжку из отверстия, которого ты не видишь.)~ */
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #40971 /* ~Я не понимаю тебя. Ты в порядке? Что за ужасная вонь?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #40971 /* ~Я не понимаю тебя. Ты в порядке? Что за ужасная вонь?~ */ EXTERN ~BDMINSCJ~ 63
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #40972 /* ~О, боги! Здесь пахнет хуже, чем в уборной после Винтропа.~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #40972 /* ~О, боги! Здесь пахнет хуже, чем в уборной после Винтропа.~ */ EXTERN ~BDVOGHIJ~ 14
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #40973 /* ~Что за отвратительный миазм? Это от тебя?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("MINSC")
Gender(Player1,FEMALE)
~ THEN REPLY #40973 /* ~Что за отвратительный миазм? Это от тебя?~ */ EXTERN ~BDMINSCJ~ 64
  IF ~  IsValidForPartyDialogue("MINSC")
Gender(Player1,MALE)
~ THEN REPLY #40973 /* ~Что за отвратительный миазм? Это от тебя?~ */ EXTERN ~BDMINSCJ~ 65
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.4
  SAY #40974 /* ~(С хрипами выбрасывает в воздух облако спор.)~ */
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40975 /* ~Извиняюсь... но я ничем не могу помочь тебе. Желаю тебе обрести покой в обозримом будущем.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40975 /* ~Извиняюсь... но я ничем не могу помочь тебе. Желаю тебе обрести покой в обозримом будущем.~ */ EXTERN ~BDGLINTJ~ 69
  IF ~~ THEN REPLY #40976 /* ~Да уж, по-моему самое время уйти...~ */ GOTO 3
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40977 /* ~Это пустая трата времени, а воздух становится всё отвратительнее. Пора уходить.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40977 /* ~Это пустая трата времени, а воздух становится всё отвратительнее. Пора уходить.~ */ EXTERN ~BDDORNJ~ 25
  IF ~  Global("SDD308_JAHEIRA","LOCALS",0)
IsValidForPartyDialogue("JAHEIRA")
NotStateCheck("jaheira",STATE_CONFUSED)
~ THEN REPLY #40978 /* ~У тебя есть какие-то предположения о том, что хотело сказать существо, Джахейра?~ */ DO ~SetGlobal("SDD308_JAHEIRA","LOCALS",1)
~ EXTERN ~BDJAHEIJ~ 33
  IF ~  Global("SDD308_MKHIIN","LOCALS",0)
IsValidForPartyDialogue("MKHIIN")
NotStateCheck("mkhiin",STATE_CONFUSED)
~ THEN REPLY #40979 /* ~Ты видишь в этом хоть какой-то смысл, М'Кхиин?~ */ DO ~SetGlobal("SDD308_MKHIIN","LOCALS",1)
~ EXTERN ~BDMKHIIJ~ 74
  IF ~  Global("SDD308_PC","LOCALS",0)
!Class(Player1,SHAMAN)
Class(Player1,DRUID_ALL)
NotStateCheck(Player1,STATE_CONFUSED)
~ THEN REPLY #40980 /* ~Постой... Кажется я начинаю понимать это существо.~ */ DO ~SetGlobal("SDD308_PC","LOCALS",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.7
  SAY #41005 /* ~(Миконид слабо вертится.)~ */
  IF ~~ THEN REPLY #41006 /* ~Я не понимаю... или всё же понимаю? Твои слова начинают обретать смысл.~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ GOTO 5
  IF ~~ THEN REPLY #41007 /* ~Подожди, я начинаю понимать тебя. Или же схожу с ума, одно из двух. ~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ GOTO 5
  IF ~~ THEN REPLY #41008 /* ~Что ты говоришь, существо?~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.2 1.3
  SAY #41013 /* ~(Движения миконида слабеют.)~ */
  IF ~  CheckStatGT(Player1,10,CON)
~ THEN REPLY #41014 /* ~У меня кружится голова. Нужно... сконцентрироваться... ~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,10,CON)
~ THEN REPLY #41014 /* ~У меня кружится голова. Нужно... сконцентрироваться... ~ */ GOTO 4
  IF ~  CheckStatGT(Player1,10,CON)
~ THEN REPLY #41015 /* ~Эти споры вызывают у меня головокружение. И голод. Нет, не время для еды. Нужно сконцентрироваться. ~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,10,CON)
~ THEN REPLY #41015 /* ~Эти споры вызывают у меня головокружение. И голод. Нет, не время для еды. Нужно сконцентрироваться. ~ */ GOTO 4
  IF ~  CheckStatGT(Player1,10,CON)
~ THEN REPLY #41016 /* ~Что ты делаешь со мной? Это какая-то ловушка. Нужно очистить сознание! ~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,10,CON)
~ THEN REPLY #41016 /* ~Что ты делаешь со мной? Это какая-то ловушка. Нужно очистить сознание! ~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3 3.5
  SAY #41017 /* ~(Миконид периодически подергивается.)~ */
  IF ~~ THEN REPLY #41018 /* ~Моя голова... А-а-а-а-а!~ */ DO ~ForceSpellRES("BDMYCSP1",Player1)
~ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.1 2.2
  SAY #41017 /* ~(Миконид периодически подергивается.)~ */
  IF ~~ THEN REPLY #41019 /* ~Теперь я понимаю. На севере у мертвеца... Ты хочешь получить то, что там. ~ */ GOTO 6
  IF ~~ THEN REPLY #41020 /* ~Ты хочешь, чтобы я забрал<PRO_HIMHER> то, что рядом с телом? Знаешь, ты мог бы просто указать пальцем.~ */ GOTO 6
  IF ~~ THEN REPLY #41021 /* ~Понятно. Твое сокровище лежит у трупа к северу отсюда. Я заберу его в качестве компенсации за беспокойство, которое ты мне доставил.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 3.2 3.4 5.0 5.1 5.2
  SAY #41022 /* ~(Вздрогнув последний раз, миконид погибает.)~ */
  IF ~~ THEN DO ~ContainerEnable("fallenbranch",TRUE)
Kill(Myself)
~ EXIT
  IF ~  Global("bd_get_sdd308_journal","myarea",1)
~ THEN DO ~AddJournalEntry(49357,QUEST)
ContainerEnable("fallenbranch",TRUE)
Kill(Myself)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #41022 /* ~(Вздрогнув последний раз, миконид погибает.)~ */
  IF ~~ THEN DO ~Kill(Myself)
~ EXIT
END
