// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP01~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15371 /* ~Покажи мне золото и можешь брать в этом магазине всё, что угодно.~ */
  IF ~~ THEN REPLY #15372 /* ~Деньги-то у меня есть, а вот найдется ли у тебя то, что мне нужно?~ */ DO ~StartStore("tav0809",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15373 /* ~Прошу прощения, но сегодня я оставлю свои монеты при себе.~ */ EXIT
END
