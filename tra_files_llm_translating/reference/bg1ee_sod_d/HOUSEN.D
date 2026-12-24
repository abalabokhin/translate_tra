// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7404 /* ~Ворюга! Тебе не сойдет с рук это преступление.~ */
  IF ~  PartyGoldGT(99)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #7406 /* ~Эй, да ладно. Дай мне шанс загладить свою вину. Вот, возьми эти 100 золотых.~ */ GOTO 1
  IF ~  PartyGoldGT(199)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #7407 /* ~Хорошо, хорошо, похоже, я в заднице. Не убедят ли тебя вот эти 200 золотых забыть о моей оплошности?~ */ GOTO 2
  IF ~~ THEN REPLY #7408 /* ~Ты бесполезный мешок коровьего дерьма! УМРИ!~ */ DO ~Shout(99)
ActionOverride("HOUSEN2",Enemy())
ActionOverride("HOUSEN3",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7405 /* ~Конечно. Давай деньги и можешь идти, куда хочешь.~ */
  IF ~~ THEN DO ~TakePartyGold(100)
ActionOverride("HOUSEN2",EscapeArea())
ActionOverride("HOUSEN3",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7405 /* ~Конечно. Давай деньги и можешь идти, куда хочешь.~ */
  IF ~~ THEN DO ~TakePartyGold(200)
ActionOverride("HOUSEN2",EscapeArea())
ActionOverride("HOUSEN3",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7409 /* ~Я всего лишь наемник. Извини, <GIRLBOY>, не думаю, что могу тебе что-нибудь рассказать.~ */
  IF ~~ THEN EXIT
END
