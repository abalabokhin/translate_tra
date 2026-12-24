// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GRETEK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GRETEK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19561 /* ~Освободите дорогу для Гретека и Истязателей Подгорья!~ */
  IF ~~ THEN REPLY #19562 /* ~Будь вы настоящими Истязателями Подгорья, сами смогли бы освободить себе дорогу. Я не подметаю улицы перед обычными хвастунами.~ */ GOTO 1
  IF ~~ THEN REPLY #19563 /* ~Да, конечно. Я, э-э... уже ухожу...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19564 /* ~Никто не смеет вставать между Истязателями и их элем! Приготовьте оружие, парни. Тут нужно вынести кое-какой мусор!~ */
  IF ~~ THEN DO ~Shout(99)
ActionOverride("PARGUS",Enemy())
ActionOverride("WILF",Enemy())
ActionOverride("NADER",Enemy())
ActionOverride("ARLIN",Enemy())
ActionOverride("CATURAK",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19565 /* ~Ха, смотрите, как убегает! Так я и думал, Врата Балдура — всего лишь город хныкающих младенцев! Вперед, парни, пусть навсегда запомнится тот момент, когда Истязатели пришли в город!~ */
  IF ~~ THEN DO ~ActionOverride("PARGUS",Enemy())
ActionOverride("WILF",Enemy())
ActionOverride("NADER",Enemy())
ActionOverride("ARLIN",Enemy())
ActionOverride("CATURAK",Enemy())
Enemy()
~ EXIT
END
