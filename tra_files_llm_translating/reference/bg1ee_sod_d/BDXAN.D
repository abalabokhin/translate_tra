// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXAN~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66543 /* ~Вот где наши пути расходятся.~ */
  IF ~~ THEN REPLY #66544 /* ~Жди меня здесь. Если ты мне понадобишься, я вернусь.~ */ GOTO 1
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("xan")
~ THEN REPLY #66545 /* ~Возвращайся ко входу в склеп и жди меня там.~ */ GOTO 2
  IF ~~ THEN REPLY #66546 /* ~Нет, еще не совсем. Наши враги не любят нас. Будь начеку.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66547 /* ~А если ты не нуждаешься во мне? Нет, не говори мне — я уже знаю ответ. Очень хорошо. Если я снова понадоблюсь, ты найдешь меня здесь. ЕСЛИ я буду нужен.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #66548 /* ~Как пожелаешь. Я буду ждать у входа - если кто-то придёт и станет стучать, я дам им знать, что милорд не принимает посетителей.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #66549 /* ~Разумный совет. Я буду иметь это в виду. Вперёд!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66550 /* ~Мы снова встретились.~ */
  IF ~~ THEN REPLY #66551 /* ~Ты мне нужен, Ксан. Пойдём со мной.~ */ GOTO 5
  IF ~~ THEN REPLY #66552 /* ~Но ненадолго. Подожди здесь. Если мне понадобится твоя помощь, я найду тебя.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66553 /* ~Есть ли что-то большее, чем чувство необходимости? Наверное. Но хватит философии, веди дальше.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66554 /* ~Тебе это будет достаточно легко, так как я буду прямо здесь, где ты меня оставил. Удачи тебе, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
