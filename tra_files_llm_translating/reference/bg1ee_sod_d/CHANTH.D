// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CHANTH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CHANTH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #8523 /* ~Добро пожаловать! Удача сочла нужным, что надобно ниспасть тебе к коленям Леди, и она непременно о тебе позаботится. Те, кто смел, всегда предстают перед ней в лучшем свете, и мы просим всего лишь скромное денежное пожертвование, чтобы предоставить всё, что тебе потребуется.~ */
  IF ~~ THEN REPLY #16637 /* ~Я не нуждаюсь в услугах этого храма.~ */ EXIT
  IF ~~ THEN REPLY #16638 /* ~Не мог бы ты показать, что здесь предлагают?~ */ DO ~StartStore("tem0132",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("HelpJalantha","GLOBAL",1)
Global("TalkedToUlbright","GLOBAL",0)
~ THEN REPLY #16639 /* ~Мне очень нужна книга, известная как Книга Мудрости. Пожалуйста, я сделаю всё, что угодно, чтобы заполучить ее.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8524 /* ~Поспеши и не теряй веру в Леди, когда невзгоды настигнут тебя. Она поддержит тебя... а возможно, и нет. Трудно сказать, что может случиться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #16642 /* ~Книга Мудрости — священная книга. Почему я должен отдать ее тебе?~ */
  IF ~  PartyGoldGT(499)
~ THEN REPLY #16643 /* ~Я дам 500 золотых за эту книгу!~ */ GOTO 5
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #16645 /* ~Ты должен мне поверить. Я погибну, если не получу эту книгу. Ты ведь не хочешь, чтобы моя смерть была на твоей совести... правда ведь?~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #16646 /* ~Ты должен мне поверить. Я погибну, если не получу эту книгу. Ты ведь не хочешь, чтобы моя смерть была на твоей совести... правда ведь?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #16647 /* ~Твоя просьба звучит искренне. Если от этой книги зависит твоя жизнь, тогда вот, можешь взять ее.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToUlbright","GLOBAL",1)
GiveItem("BOOK08",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #16648 /* ~Я просто не могу верить всем, кто приходит ко мне с такими историями. Прошу прощения, но я не могу дать тебе эту книгу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #16649 /* ~Если ты собираешься заплатить такую огромную сумму денег, видимо, она тебе крайне необходима. Вот, возьми книгу.~ */
  IF ~~ THEN DO ~TakePartyGold(500)
SetGlobal("TalkedToUlbright","GLOBAL",1)
GiveItem("BOOK08",LastTalkedToBy)
~ EXIT
END
