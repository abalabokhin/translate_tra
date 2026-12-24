// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WATCHM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WATCHM~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2939 /* ~Уже слишком поздно для прогулок. Тебе что, не спиться?~ */
  IF ~~ THEN REPLY #2940 /* ~Эй, парни! Шухер! Смываемся!~ */ GOTO 3
  IF ~~ THEN REPLY #2941 /* ~Ничего подобного, сэр. Я как раз возвращаюсь домой.~ */ GOTO 2
  IF ~~ THEN REPLY #2942 /* ~Кража, сэр! Злоумышленники орудуют прямо вот в этом здании!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #2943 /* ~Хорошо! Спасибо за информацию, но лучше тебе отправляться домой. Я разберусь с этим.~ */
  IF ~~ THEN REPLY #2948 /* ~Эй, парни! Шухер! Смываемся!~ */ GOTO 3
  IF ~~ THEN REPLY #2950 /* ~Ладно, я уже ухожу.~ */ DO ~SetGlobal("Spoke_to_WATCHM","GLOBAL",1)
ActionOverride("Narlen",DestroySelf())
ActionOverride("Rededge",DestroySelf())
SetGlobal("RededgeKilled","GLOBAL",1)
MoveToPoint([303.2296])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #2944 /* ~Лучше бы так и было. А это еще что? Де'Меллонблейды вроде бы уехали по делам. Странно, что они оставили дверь незапертой. Пожалуй, стоит заглянуть внутрь, проверить, всё ли там в порядке.~ */
  IF ~~ THEN REPLY #2949 /* ~Эй, парни! Шухер! Смываемся!~ */ GOTO 3
  IF ~~ THEN REPLY #2951 /* ~Ладно, я уже ухожу.~ */ DO ~SetGlobal("Spoke_to_WATCHM","GLOBAL",1)
ActionOverride("Narlen",DestroySelf())
ActionOverride("Rededge",DestroySelf())
SetGlobal("RededgeKilled","GLOBAL",1)
MoveToPoint([303.2296])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0 2.0
  SAY #2945 /* ~Что?! А ну стой на месте, ворюга! К оружию! К оружию!~ */
  IF ~~ THEN DO ~SetGlobal("Spoke_to_WATCHM","GLOBAL",1)
ActionOverride("Narlen",DestroySelf())
ActionOverride("Rededge",DestroySelf())
SetGlobal("HostileWatch","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2946 /* ~Стой! Я всё равно догоню тебя, остановись сейчас же!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2947 /* ~К оружию! У «Игривого осетра» воры!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #6416 /* ~Я всего лишь патрульный, я мало что знаю о политике, которой придерживаются правители этого города.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9068 /* ~Сволочь! Я тебе шею сверну!~ */
  IF ~~ THEN EXIT
END
