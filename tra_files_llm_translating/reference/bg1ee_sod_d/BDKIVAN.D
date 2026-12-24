// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKIVAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKIVAN~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66468 /* ~Ты хочешь, чтобы я вернулся на поверхность? Это не подходящий дом ни для мертвых, ни для живых. Я хочу подышать свежим воздухом и еще раз услышать шорох ветра в листьях.~ */
  IF ~~ THEN REPLY #66469 /* ~Еще нет. Жди меня здесь.~ */ GOTO 3
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("kivan")
~ THEN REPLY #66470 /* ~Найди вход в склеп и жди меня там. Если ты мне понадобишься, я найду тебя.~ */ GOTO 4
  IF ~  GlobalLT("bd_plot","global",25)
~ THEN REPLY #66471 /* ~Ты сможешь вернуться в лес, когда последний из приспешников Саревока будет мертвым. Пошли.~ */ GOTO 1
  IF ~~ THEN REPLY #66472 /* ~Оставайся со мной. У нас есть обязательство перед городом, все это довести до конца.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66473 /* ~Давайте найдем эту Корлаз и разберемся с ней. Я бы покинул это место как можно скорее.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #66474 /* ~Это ты герой Врат Балдура, а не я. Я ничего не должен этому городу — любой долг, который у меня есть, принадлежит только тебе, и я руководствуюсь этим.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #66475 /* ~Я бы хотел покинуть это место, но сделаю, как ты просишь. Если я тебе понадоблюсь, то буду здесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #66476 /* ~Пусть так и будет. Если я понадоблюсь, ты найдешь меня там, где мы впервые вошли в это мерзкое место.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 5 // from:
  SAY #66477 /* ~Ты нуждаешься во мне?~ */
  IF ~~ THEN REPLY #66478 /* ~Да, Киван - пойдем со мной.~ */ GOTO 6
  IF ~~ THEN REPLY #66479 /* ~Сейчас ничего. Оставайся здесь, пока я не вернусь.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #66480 /* ~Я твоя тень. Веди меня.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #66481 /* ~Если это изменится, ты знаешь, где меня можно найти.~ */
  IF ~~ THEN EXIT
END
