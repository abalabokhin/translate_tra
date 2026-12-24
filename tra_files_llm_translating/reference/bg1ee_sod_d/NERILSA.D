// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NERILSA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NERILSA~

IF ~  Global("BURY_RILSA","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #28255 /* ~Здесь лежит тело женщины, одетой в кожаный доспех следопыта. По ее ранам видно, что она была убита гоблинами. На ее пальце ты замечаешь кольцо с надписью: «С вечной преданностью. Магреб». Ты забираешь это кольцо. Дальнейшие действия?~ [NEN1] */
  IF ~~ THEN REPLY #28256 /* ~Захоронить тело.~ */ DO ~GiveItemCreate("NERING01",Player1,0,0,0)
SetGlobal("BURY_RILSA","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #28257 /* ~Оставить тело как есть.~ */ DO ~GiveItemCreate("NERING01",Player1,0,0,0)
SetGlobal("BURY_RILSA","GLOBAL",1)
~ EXIT
END

IF ~  Global("BURY_RILSA","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #28258 /* ~Тело следопыта Рилсы лежит там же, где и было найдено. Помимо ран, нанесенных гоблинами, заметно, что труп был погрызан мелкими лесными животными. Дальнейшие действия?~ [NEO1] */
  IF ~~ THEN REPLY #28256 /* ~Захоронить тело.~ */ DO ~SetGlobal("BURY_RILSA","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #28257 /* ~Оставить тело как есть.~ */ EXIT
END
