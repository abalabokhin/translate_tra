// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP07~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15389 /* ~Мои двери всегда открыты для тех, у кого в карманах звенят монеты. Если у меня нет того, что тебе нужно, значит, тебе это не нужно.~ */
  IF ~~ THEN REPLY #15390 /* ~Покажи, что у тебя есть, и я решу.~ */ DO ~StartStore("sto1117",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15391 /* ~Очень завлекательный девиз, но пока у меня всего хватает. До свидания.~ */ EXIT
END
