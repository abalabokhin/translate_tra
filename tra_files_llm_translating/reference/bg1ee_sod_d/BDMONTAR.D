// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMONTAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMONTAR~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66482 /* ~Теперь я тебе не нужен, вот что ты мне говоришь?~ */
  IF ~~ THEN REPLY #66483 /* ~Подожди пока здесь. Если будет нужно, я найду тебя.~ */ GOTO 2
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("montaron")
~ THEN REPLY #66484 /* ~Было бы лучше, если бы ты пробрался ко входу в склеп и ждал меня там.~ */ GOTO 1
  IF ~~ THEN REPLY #66485 /* ~Я не сомневаюсь, что впереди бесчисленные опасности — нам понадобятся твои навыки. Оставайся со мной и будь начеку.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #66486 /* ~О, это то, что ты думаешь? Тогда я подожду тебя там, куда мы впервый раз пришли, да? Хорошо, я желаю тебе добра.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #66487 /* ~Я известен многими добродетелями. Но терпение не является одной из них. Тем не менее, я буду ждать тебя здесь, но не заставляй меня ждать долго.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #66488 /* ~Будь начеку, <PRO_HESHE> говорит. Я был начеку до того, как ты заговорил. А теперь заткни свой рот и займись нашим делом. Что ты скажешь?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66489 /* ~Что ты хочешь сейчас сказать?~ */
  IF ~~ THEN REPLY #66490 /* ~Твоя компания приятна. Присоединяйся ко мне.~ */ GOTO 5
  IF ~~ THEN REPLY #66491 /* ~Сейчас ничего. Если что-то изменится, я дам тебе знать.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66492 /* ~Я притворюсь, что верю, что ты находишь мою компанию приятной, <CHARNAME>. Так будет лучше для нас обоих. Ну, тогда веди. Я последую за тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66493 /* ~Я не знаю, как я буду ждать, но я буду ждать. Иди, закончи то, ради чего ты пришел, чтобы мы могли покинуть эту поганую дыру.~ */
  IF ~~ THEN EXIT
END
