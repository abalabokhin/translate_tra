// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JARED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JARED~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15349 /* ~Ох, слава богам, хоть кто-то пришел! На той стороне моста медведь, и он идет сюда! Пожалуйста, останови его, я отдам тебе всё, что угодно!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27184 /* ~Джаред и медведь
В глуши этих гор мне повстречался Джаред, одинокий и испуганный торговец. Он спасался от медведя, который, судя по всему, предъявлял права на другую сторону этого моста...~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15350 /* ~Я больше не могу бежать. *вздыхает*. В жизни нет никакого смысла... Мы просто бесконечно бегаем кругами, кругами, кругами... *вздыхает*~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("JaredPbear")
Global("HelpJared","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #15351 /* ~Хм, очень хорошо. Тогда, я, пожалуй, пойду... Хм... Продолжай в том же духе...~ */
  IF ~~ THEN DO ~AddexperienceParty(100)
SetGlobal("HelpJared","GLOBAL",1)
EraseJournalEntry(27184)
EscapeArea()
~ SOLVED_JOURNAL #27185 /* ~Джаред и медведь
Я сообщил Джареду, что убил медведя. Услышав эту новость, он тут же умчался.~ */ EXIT
END

IF ~  Dead("JaredPbear")
Global("HelpJared","GLOBAL",0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 3 // from:
  SAY #15352 /* ~Ладно, но всё свое добро я тебе не отдам. Вот 50 золотых. Этого будет... хм, достаточно?~ */
  IF ~~ THEN DO ~AddexperienceParty(100)
SetGlobal("HelpJared","GLOBAL",1)
GivePartyGold(50)
EraseJournalEntry(27184)
EscapeArea()
~ SOLVED_JOURNAL #27185 /* ~Джаред и медведь
Я сообщил Джареду, что убил медведя. Услышав эту новость, он тут же умчался.~ */ EXIT
END

IF ~  Dead("JaredPbear")
Global("HelpJared","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 4 // from:
  SAY #15353 /* ~Ну, спасибо тебе, недотепа. Этот старый неуклюжий олух точно добрался бы до меня, если бы не ты. Вот, если собираешься бродить по этим горам, тебе не помешает пара хороших сапог. Что же касается меня, ты не заставишь меня остаться здесь.~ */
  IF ~~ THEN DO ~AddexperienceParty(100)
SetGlobal("HelpJared","GLOBAL",1)
GiveItem("BOOT03",LastTalkedToBy)
EraseJournalEntry(27184)
EscapeArea()
~ SOLVED_JOURNAL #27185 /* ~Джаред и медведь
Я сообщил Джареду, что убил медведя. Услышав эту новость, он тут же умчался.~ */ EXIT
END

IF ~  Global("HelpJared","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #15356 /* ~Чего же ты ждешь? Ты искате<SONDAUGHTER> приключений, или кто?~ */
  IF ~~ THEN EXIT
END
