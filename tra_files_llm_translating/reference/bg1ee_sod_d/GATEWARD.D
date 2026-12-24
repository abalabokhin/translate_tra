// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GATEWARD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GATEWARD~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10773 /* ~Скоро в путь, да? Эй, Горион попросил меня немного поучить тебя искусству командного боя, прежде чем ты уйдешь. Тебя это интересует, <CHARNAME>?~ */
  IF ~~ THEN REPLY #10774 /* ~Да, Смотритель Врат. Это было бы очень кстати.~ */ GOTO 3
  IF ~~ THEN REPLY #10776 /* ~Горион очень спешит, Смотритель Врат, и боюсь, у меня тоже нет времени. Извини...~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #10777 /* ~Ты точно так считаешь, дитя? Лучше потратить немного времени на обучение сейчас, чем проклинать свою безграмотность потом. Сам Горион поручил мне сделать это, но я не буду предлагать дважды.~ */
  IF ~~ THEN REPLY #10778 /* ~Тогда, ладно. Научи меня, чему сможешь, мне еще многое предстоит узнать.~ */ GOTO 3
  IF ~~ THEN REPLY #10779 /* ~Спасибо, но как бы ни были малы мои знания, думаю, их будет достаточно. Кроме того, Горион защитит меня, если мы наткнемся на неприятности.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #10780 /* ~Да, ты с годами не меняешься. Хуже только пытаться вразумить самого Улраунта. Ладно, мне пора возвращаться к своим обязанностям, всяко лучше, чем терпеть такое избалованное дитя, как ты.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0
  SAY #10781 /* ~Вот и отлично, дитя. Владеть собой в пылу боя — это одно, но командовать отрядом — совсем другое. Я попросил иллюзиониста Оуба подготовить для тебя несколько различных имитаций в подвале склада. Просто иди за мной, я отопру для тебя дверь...~ */
  IF ~~ THEN DO ~SetGlobal("OBE","GLOBAL",1)
TriggerActivation("Door2643",TRUE)
MoveToPoint([2988.3025])
Face(10)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~  True()
~ THEN BEGIN 4 // from:
  SAY #10782 /* ~А, вот и ты, <CHARNAME>. Если всё еще хочешь потренироваться с Оубом, дверь открыта, тебе остается лишь войти. Если твое обучение уже закончено, тогда ступай к Гориону. Твой отец очень хочет видеть тебя.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  NumInPartyGT(1)
~ THEN BEGIN 5 // from:
  SAY #10788 /* ~Привет! Полагаю, мне нужно передать тебе кое-что: <CHARNAME> со всеми своими друзьями должны немедленно увидеть Гориона. Вам нужно поговорить с Горионом, и как можно скорее.~ */
  IF ~~ THEN EXIT
END
