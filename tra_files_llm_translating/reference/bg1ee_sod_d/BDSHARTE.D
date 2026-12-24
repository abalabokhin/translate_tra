// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSHARTE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSHARTE~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66512 /* ~Ты хочешь, чтобы я ушёл?~ */
  IF ~~ THEN REPLY #66513 /* ~Жди пока здесь. Если ты будешь нужен, я тебя найду.~ */ GOTO 1
  IF ~  OR(3)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("shar-teel")
NextTriggerObject("ff_camp")
!IsOverMe("sharteel")
~ THEN REPLY #66514 /* ~Возвращайся ко входу в склеп и жди моего возвращения туда.~ */ GOTO 2
  IF ~~ THEN REPLY #66515 /* ~Иди вперед со мной, да. Мы не знаем, что впереди. Будь бдительным.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66516 /* ~Если ты считаешь, что так будет лучше, я сделаю, как ты просишь. Если понадоблюсь, я буду здесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #66517 /* ~Полагаю, что в гробнице не так много крови. Я буду у входа, если понадоблюсь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #66518 /* ~Я всегда. И ты тоже.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66519 /* ~Ты нуждаешься во мне?~ */
  IF ~~ THEN REPLY #66520 /* ~Да, ты будешь путешествовать со мной снова?~ */ GOTO 5
  IF ~~ THEN REPLY #66521 /* ~Сейчас нет. Если что-то изменится, я дам тебе знать.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66522 /* ~Укажи, где мне быть, и я там буду.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66523 /* ~Ну хорошо. Возможно, в следующий раз. Если тебе понадобится моя помощь, я буду здесь.~ */
  IF ~~ THEN EXIT
END
