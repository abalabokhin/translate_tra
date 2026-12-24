// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP04~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15380 /* ~Пожалуйста, смотри, не торопись. Не имею привычки подгонять потенциально новых покупателей.~ */
  IF ~~ THEN REPLY #15381 /* ~Тогда давай посмотрим, что у тебя есть.~ */ DO ~StartStore("sto1115",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15382 /* ~Здесь нет ничего, что мне нужно. Всего хорошего.~ */ EXIT
END
