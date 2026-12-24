// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SILENC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SILENC~

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 0 // from:
  SAY #6384 /* ~Можешь оставаться в Пристанище столько, сколько пожелаешь, <BROTHERSISTER>. Ведь если ты влипнешь в какие-нибудь неприятности на улице, наша дружба может прекратиться, а мне бы очень этого не хотелось.~ */
  IF ~~ THEN DO ~SetGlobal("SeenSanctuary","GLOBAL",1)
StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
!Global("Chapter","GLOBAL",7)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #3056 /* ~А ты, стало быть, дитя ночи, сбившееся с пути? Что ж, тебе здесь рады, но только пока ты не нарушаешь рамок приличия. Обычно я со всех беру плату за постой, но сегодня у меня нет желания этого делать. Пожалуйста, отдыхай и ни о чём не беспокойся.~ */
  IF ~~ THEN DO ~SetGlobal("SeenSanctuary","GLOBAL",1)
StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
!Global("Chapter","GLOBAL",7)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 2 // from:
  SAY #3057 /* ~Входи медленно и держи руки на виду. Это не гостиница, поэтому не жди особо теплого приема. За постой я со всех взимаю поденную плату! Слишком много риска ютить у себя всякий сброд. Так что 5 золотых вперед, пожалуйста.~ */
  IF ~~ THEN REPLY #6380 /* ~Извини, но я не могу заплатить.~ */ GOTO 10
  IF ~  PartyGoldGT(4)
~ THEN REPLY #6381 /* ~Вот твои 5 золотых.~ */ DO ~SetGlobal("SeenSanctuary","GLOBAL",1)
TakePartyGold(5)
StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
!Global("Chapter","GLOBAL",7)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #3058 /* ~Это тебе первое и последнее предупреждение! Выходи медленно и держи руки, так чтобы я их видела! Только дернись и от тебя, кроме лужи крови, даже дерьма не останется! В Пристанище нет места всякому сброду и мерзкому ворью!~ */
  IF ~~ THEN DO ~SetGlobal("NoPayment","GLOBAL",1)
~ EXIT
END

IF ~  Global("Chapter","GLOBAL",7)
Global("SeenSanctuary","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #3062 /* ~Я не помню тебя, но в эти тяжелые дни я никого из детей ночи не прогоню со своего порога. Похоже, Пламенный Кулак за что-то мстит, ведь их солдаты обложили все улицы. В ближайшее время за пребывание в Пристанище можно не платить. Заходи и отдохни как следует.~ */
  IF ~~ THEN DO ~SetGlobal("SeenSanctuary","GLOBAL",1)
StartStore("stosilen",LastTalkedToBy(Myself))
~ JOURNAL #27434 /* ~Облава Пламенного Кулака
Сайленс сообщила мне, что недавно Пламенный Кулак устроил облаву на Гильдию Воров.~ */ EXIT
END

IF ~  Global("Chapter","GLOBAL",7)
Global("SeenSanctuary","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #3063 /* ~Я тебя помню. Трудно забыть чье-то лицо, когда я вижу не слишком-то много гостей в последнее время. Множество жуликов попало в лапы стражи, видать, те решили напрочь вычистить от них улицы. Пока что в Пристанище вход свободный. Приятного отдыха.~ */
  IF ~~ THEN DO ~StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("NoPayment","GLOBAL",1)
!Global("Chapter","GLOBAL",7)
~ THEN BEGIN 6 // from:
  SAY #3061 /* ~И не говори, что я тебя не предупреждала. Пожалуйста, уйди, или Монго тебе в этом поможет.~ */
  IF ~~ THEN DO ~SetGlobal("NoPayment","GLOBAL",2)
~ EXIT
END

IF ~  Global("NoPayment","GLOBAL",0)
!Global("Chapter","GLOBAL",7)
NumTimesTalkedToGT(4)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 7 // from:
  SAY #3059 /* ~Время платить! 5 золотых, или убирайся на улицу! Готовь деньги.~ */
  IF ~~ THEN REPLY #6382 /* ~У меня нет денег, чтобы заплатить тебе.~ */ GOTO 10
  IF ~  PartyGoldGT(4)
~ THEN REPLY #6383 /* ~Вот твои деньги.~ */ DO ~TakePartyGold(5)
SetNumTimesTalkedTo(1)
StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("NoPayment","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #9092 /* ~После такого поступка тебе нет оправдания! Убирайся! Я порублю тебя на куски, если ты сейчас же не исчезнешь!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Wait(3)
CreateCreature("mongo",[661.372],NW)
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 9 // from:
  SAY #3064 /* ~Я исколесила Королевства вдоль и поперек не один раз, и точно уверена, что множества конфликтов можно было бы избежать, если бы их участники заблаговременно хорошо выспались. Пристанище служит не столько для укрытия, сколько для того, чтобы дать отдых уставшему телу.~ */
  IF ~~ THEN DO ~StartStore("stosilen",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.0 7.0
  SAY #3060 /* ~У тебя нет денег? У меня тут не богадельня. Так что давай, выметайся и не испытывай мое терпение. Будет хуже, если я сама вышвырну тебя на улицу.~ */
  IF ~~ THEN DO ~SetGlobal("NoPayment","GLOBAL",1)
~ EXIT
END
