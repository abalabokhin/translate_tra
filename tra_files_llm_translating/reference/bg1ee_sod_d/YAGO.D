// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : YAGO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~YAGO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  !Allegiance(Myself,ENEMY)
OR(2)
NumberOfTimesTalkedTo(0)
Global("BrielbaraMove","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #1562 /* ~Что, во имя Девяти Кругов Ада, ты делаешь в моей комнате?~ */
  IF ~  Global("BrielbaraMove","GLOBAL",1)
~ THEN REPLY #1568 /* ~Я здесь, чтобы забрать твою книгу, которая позволит снять проклятие с дочери Бриельбары.~ */ GOTO 1
  IF ~~ THEN REPLY #1569 /* ~Я здесь, чтобы покончить с твоей жалкой жизни.~ */ GOTO 2
  IF ~~ THEN REPLY #1570 /* ~Я представляю Пламенный Кулак, и мне приказано конфисковать все книги заклинаний в городе. Не нужно волноваться, ты получишь свои вещи назад через несколько дней.~ */ GOTO 3
  IF ~~ THEN REPLY #11266 /* ~Извиняюсь за беспокойство, я уже ухожу.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1563 /* ~Так значит, эта сука осмелилась нанять пройдоху, вроде тебя, чтобы помочь снять проклятие с ее драгоценной доченьки. Ей следовало послать кого-нибудь, кто способен справиться с этим заданием, а не такое отребье.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1564 /* ~Убийца! Если кто-то и умрет, это буду не я.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1565 /* ~Твои хитрости со мной не пройдут, простофиля!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  HPLT(Myself,11)
Allegiance(Myself,ENEMY)
~ THEN BEGIN 4 // from:
  SAY #1566 /* ~Пожалуйста! Пощади! Я сдаюсь! Я отдам тебе всё, что захочешь, только не убивай меня.~ */
  IF ~~ THEN REPLY #1571 /* ~Я не беру пленных.~ */ DO ~SetGlobal("YagoFight","GLOBAL",1)
~ EXIT
  IF ~  Global("BrielbaraMove","GLOBAL",1)
~ THEN REPLY #1572 /* ~Отдай мне книгу заклинаний, и я уйду.~ */ GOTO 5
  IF ~~ THEN REPLY #11267 /* ~Убирайся отсюда, трус!~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #1567 /* ~Вот моя книга заклинаний. Благодарю за оставленную мне жизнь, спасибо.~ */
  IF ~~ THEN DO ~ActionOverride(Player1,SmallWait(1))
ActionOverride(Player2,SmallWait(1))
ActionOverride(Player3,SmallWait(1))
ActionOverride(Player4,SmallWait(1))
ActionOverride(Player5,SmallWait(1))
ActionOverride(Player6,SmallWait(1))
GiveItem("BOOK70",LastTalkedToBy)
ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~  True()
~ THEN BEGIN 6 // from:
  SAY #6441 /* ~Сколько можно меня беспокоить?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #6442 /* ~В последнее время жизнь стала совсем паршивая, а у тебя как дела, <GIRLBOY>? Моя жена, сука, переспала с каким-то ублюдком-эльфом и даже родила от него ребенка. Во имя Девяти Кругов Ада, откуда в ней было столько злобы ко мне. Но ничего, теперь она больше не посмеет смеяться надо мной, я проклял ребенка от этого нечестивого союза, чтобы он умер еще в младенчестве. Надеюсь, это отродье захлебнется в собственной блевотине.~ */
  IF ~~ THEN DO ~AddJournalEntry(26899,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9035 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
