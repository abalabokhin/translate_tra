// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KAGAIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KAGAIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 0 // from:
  SAY #15798 /* ~Эх, похоже, теперь моя репутация подорвана. Еще увидимся, тупица.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 1 // from:
  SAY #15799 /* ~У тебя крепкая шкура, <PRO_GIRLBOY>. Если тебе когда-нибудь понадобятся крепкие мускулы дворфа, можешь на меня рассчитывать.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15802 /* ~Наконец-то ты здесь! Тупица, как тебе вообще хватило наглости, заставить меня стоять тут так долго. Удивительно, что я вообще терплю твое общество.~ */
  IF ~~ THEN REPLY #15804 /* ~Тебе не придется долго «терпеть», если ты не изменишь своего отношения. Шевелись, Кагайн, у нас много дел.~ */ GOTO 3
  IF ~~ THEN REPLY #15807 /* ~В таком случае, тебе и не придется этого делать. Пока что я в тебе не нуждаюсь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15806 /* ~Сразу к делу, это я уважаю. Пошли.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15808 /* ~Так и быть. Хотя мне и нравится твой стиль. Я буду здесь поблизости, если тебе понадобятся лишние мускулы.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16786 /* ~У меня нет друзей, и поэтому твое появление в моей жизни для меня загадка. Что ж, <GIRLBOY>, будь мне, что сказать тебе, я бы это сделал, но мне нечего.~ */
  IF ~~ THEN EXIT
END
