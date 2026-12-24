// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERCH5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERCH5~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15766 /* ~Рад видеть тебя перед собой, если, конечно, в твоем кошельке есть золото. Что тебе нужно?~ */
  IF ~~ THEN REPLY #15767 /* ~Давай посмотрим, что ты предлагаешь.~ */ DO ~StartStore("sto4908",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15768 /* ~Сейчас мне ничего не нужно. Может быть, я вернусь позже.~ */ EXIT
END
