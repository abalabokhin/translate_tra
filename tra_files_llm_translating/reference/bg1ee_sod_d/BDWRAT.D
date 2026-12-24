// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWRAT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWRAT~

IF ~  Global("bd_sdd302_rat_hunt","global",3)
~ THEN BEGIN 0 // from:
  SAY #48312 /* ~Кыш! Оставь их в покое! Они будут моей стаей!~ */
  IF ~~ THEN REPLY #48313 /* ~Я не хочу вмешиваться в твою стаю. Мне просто нужна информация.~ */ GOTO 1
  IF ~~ THEN REPLY #48314 /* ~Откуда ТЫ взялась?~ */ GOTO 1
  IF ~~ THEN REPLY #48315 /* ~Крысолюд! Убейте его.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #48316 /* ~Это была моя территория, прежде чем ты пришёл! Пссс! Не трогай мою стаю и уходи!~ */
  IF ~~ THEN REPLY #48317 /* ~Я хочу поговорить только с одной крысой. Тогда я продолжу свой путь.~ */ GOTO 2
  IF ~~ THEN REPLY #48318 /* ~Ну, теперь это наша территория. И как бы нелепо это ни звучало, мне нужно поговорить с крысой.~ */ GOTO 2
  IF ~~ THEN REPLY #48319 /* ~Пересекать мне дорогу - это ошибка, которую ты не хочешь делать, вонючие животное. В своё время я убивал и гораздо хуже, чем ты.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1 1.2
  SAY #48320 /* ~Моё гнездо! Моя стая! Умри!~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_death_count","global",-1)
Enemy()
Attack(LastSeenBy(Myself))
~ EXIT
END
