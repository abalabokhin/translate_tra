// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBRANWE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBRANWE~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66378 /* ~Ты хочешь, чтобы я ушел?~ */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("branwen")
~ THEN REPLY #66379 /* ~Да. Я хочу, чтобы ты подождал меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #66380 /* ~Побудь здесь некоторое время, Бранвен. Если ты мне понадобишься, я вернусь.~ */ GOTO 2
  IF ~~ THEN REPLY #66381 /* ~Нет. Подручные Саревока опасны. Мне нужна твоя помощь здесь.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66382 /* ~Темпус приведёт нас к победе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #66383 /* ~Я сделаю, как ты просишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 3 // from:
  SAY #66384 /* ~Что скажешь, <CHARNAME>? Ты хочешь, чтобы я снова присоединилась к твоей компании?~ */
  IF ~~ THEN REPLY #66385 /* ~Я так считаю.~ */ GOTO 4
  IF ~~ THEN REPLY #66386 /* ~Ты там, где ты нужна мне сейчас.~ */ GOTO 5
  IF ~~ THEN REPLY #66387 /* ~Не сейчас и, возможно, боги никогда не пожелают.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66388 /* ~Это мудро. С моей помощью, твои враги будут падать как дуб, пораженный ударом молнии.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2
  SAY #66389 /* ~Пусть Темпус откроет твои глаза, чтобы ты смог увидеть свою ошибку, пока не стало слишком поздно. До тех пор я буду ждать тебя здесь.~ */
  IF ~~ THEN EXIT
END
