// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP05~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15383 /* ~Добро пожаловать в мой магазин. Можешь осмотреть всё, что угодно, но постарайся ничего не сломать.~ */
  IF ~~ THEN REPLY #15384 /* ~Я буду вести себя как можно осторожнее. Что ты можешь мне предложить?~ */ DO ~StartStore("sto1116",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15385 /* ~Можешь не волноваться за свой товар, я уже ухожу.~ */ EXIT
END
