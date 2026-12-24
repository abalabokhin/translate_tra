// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MCOOK3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MCOOK3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7473 /* ~Очень странно. Энтар не говорил, что ждет кого-то к столу. Я сервировал только на троих. Думаю, мне нужно внести изменения. Не волнуйся, тебя ожидает застолье, которое ты нескоро забудешь!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #7474 /* ~Здравствуй еще раз. Прошу меня извинить, но я очень занят.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  OR(3)
StateCheck(Myself,STATE_CHARMED)
IfValidForPartyDialogue("SKIE")
IsGabber("SKIE")
~ THEN BEGIN 2 // from:
  SAY #7475 /* ~Хочешь, я быстренько приготовлю для тебя что-нибудь из еды прямо сейчас? Давай же, <GIRLBOY>, оставайся и попробуй мои фрикадельки по-сембийски!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 3 // from:
  SAY #9185 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
