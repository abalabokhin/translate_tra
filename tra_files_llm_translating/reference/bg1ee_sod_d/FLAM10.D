// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM10~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~  NumTimesTalkedTo(0)
Global("SarevokBehavior","GLOBAL",0)
CombatCounter(0)
!See([ENEMY])
~ THEN BEGIN 0 // from:
  SAY #7533 /* ~Пожалуйста, предъяви свое приглашение во дворец.~ */
  IF ~~ THEN REPLY #7541 /* ~У меня нет никакого приглашения.~ */ GOTO 1
  IF ~~ THEN REPLY #7542 /* ~Мне не нужно приглашение.~ */ GOTO 2
  IF ~  PartyHasItem("MISC78")
~ THEN REPLY #7543 /* ~Вот мое приглашение.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7534 /* ~В таком случае тебе нужно немедленно уйти, иначе придется выставить тебя силой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7535 /* ~Могу ли я спросить, почему тебе не нужно приглашение?~ */
  IF ~~ THEN REPLY #7544 /* ~Нет, ты не можешь это спросить.~ */ GOTO 3
  IF ~~ THEN REPLY #7545 /* ~Я высокопоставленное лицо из Тетира, так что я не нуждаюсь в таком пустяке, как приглашение.~ */ GOTO 4
  IF ~~ THEN REPLY #7546 /* ~Я владею могущественным колдовством и разнесу тебя на куски, прямо там, где ты стоишь, если не уберешься с моей дороги.~ */ GOTO 5
  IF ~~ THEN REPLY #7547 /* ~Великие Герцоги мои близкие друзья, так что я не нуждаюсь ни в каких приглашениях.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #7536 /* ~Тебе нужно немедленно уйти, иначе нам придется прибегнуть к физической силе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #7537 /* ~О, тогда ладно, думаю, тебя следует пропустить. Извини, что пришлось побеспокоить тебя из-за такого «пустяка», как приглашение. Парни, расправьтесь с тупицей!~ */
  IF ~~ THEN DO ~Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #7538 /* ~О, боги! Дрожу от страха. Сейчас я погибну от мощной магии. Парни, расправьтесь с тупицей.~ */
  IF ~~ THEN DO ~Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #7539 /* ~Ага. А знаешь, что? Если не уберешь отсюда свою лживую задницу в течение следующих пяти секунд, Великим Герцогам придется посетить чьи-то похороны.~ */
  IF ~~ THEN DO ~Wait(5)
Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #7540 /* ~Большое спасибо. Теперь можешь пройти.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("SarevokBehavior","GLOBAL",0)
StateCheck(Myself,STATE_CHARMED)
CombatCounter(0)
!See([ENEMY])
~ THEN BEGIN 8 // from:
  SAY #7548 /* ~Входи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9007 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
