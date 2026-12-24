// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHARTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHARTP~

IF ~  Gender(Player1,MALE)
!HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15856 /* ~Проклятье, проигрываешь один неплохой поединок какой-то тупоголовой деревенщине, а потом так тяжело расставаться. Не хочу этого говорить, но тебе удалось заслужить мое уважение.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15857 /* ~Ах, наконец-то я свободна от этого адского обязательства! Клянусь всеми богами в миллионе пантеонов, больше НИКОГДА в жизни не проиграю поединок ни одному мужеподобному отморозку.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15858 /* ~Ты снова здесь. Это прекрасно, поскольку мне кажется, что мой долг тебе еще не полностью выплачен.~ */
  IF ~~ THEN REPLY #15859 /* ~Да, ты всё еще должна мне, но сейчас не время платить по счетам. Может быть, позже.~ */ GOTO 4
  IF ~~ THEN REPLY #15860 /* ~Я нуждаюсь в тебе, но не из-за твоего долга. Для меня бесценны твои навыки.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15861 /* ~Не соверши ошибки, я следую за тобой лишь из-за доблести, которую ты проявляешь в бою. Когда ты колеблешься, колеблется и моя преданность.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15862 /* ~Не испытывай мое терпение! Я подожду здесь какое-то время, но я не слишком хорошо отношусь к неблагодарным.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  Gender(Player1,FEMALE)
!HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #32188 /* ~А ты умеешь держать мужиков в узде, сражаясь вместе с тобой плечом к плечу, можно было вытерпеть присутствие любого хамоватого идиота. До новых встреч, <CHARNAME>. Никогда ни в чём не уступай ни одному мужчине.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END
