// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAJANTI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAJANTI~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66355 /* ~Ты хочешь, чтобы я ушёл?~ */
  IF ~~ THEN REPLY #66356 /* ~Я - тот, кто уйдёт. Оставайся здесь, пока я не вернусь.~ */ GOTO 2
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("ajantis")
~ THEN REPLY #66357 /* ~Направляйся ко входу в склеп. Если ты мне понадобишься, я буду искать тебя там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #66358 /* ~Не сейчас. Оставайся со мной.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #66359 /* ~Хорошо.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #66360 /* ~Я не уверен, что это самый мудрый шаг, <CHARNAME>, но, тем не менее, я исполню твоё пожелание.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 3 // from:
  SAY #66361 /* ~Привет и такая приятная встреча, друг. Как идёт борьба с приспешниками Саревока?~ */
  IF ~~ THEN REPLY #66362 /* ~Я одержу победу, но это случится раньше, если ты будешь на моей стороне.~ */ GOTO 5
  IF ~~ THEN REPLY #66363 /* ~Довольно неплохо, Аджантис. Я найду тебя, если что-то изменится, а до тех пор, оставайся здесь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #66364 /* ~Как ты пожелаешь, так и будет. Всего хорошего, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #66365 /* ~Мой меч - твой. Давай пойдём дальше и сокрушим зло в этом грязном месте.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
