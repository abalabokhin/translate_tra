// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFALDOR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFALDOR~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66417 /* ~Я оставлю тебя, если ты хочешь, но не забудь с осторожностью ходить в этом месте.~ */
  IF ~~ THEN REPLY #66418 /* ~Ладно. Оставайся здесь, пока я не вернусь.~ */ GOTO 2
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("faldorn")
~ THEN REPLY #66419 /* ~Жди меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #66420 /* ~Пойдём со мной, Фалдорн.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66421 /* ~Как хочешь.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #66422 /* ~Будет сделано.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 3 // from:
  SAY #66423 /* ~Ты нуждаешься во мне?~ */
  IF ~~ THEN REPLY #66424 /* ~Может быть. Пойдём со мной.~ */ GOTO 4
  IF ~~ THEN REPLY #66425 /* ~Странные вещи произошли. Присоединяйся ко мне.~ */ GOTO 4
  IF ~~ THEN REPLY #66426 /* ~Делай то, что делал, ничего больше.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #66427 /* ~Я сделаю это.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #66428 /* ~Тогда я буду ждать тебя здесь.~ */
  IF ~~ THEN EXIT
END
