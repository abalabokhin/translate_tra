// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP03~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15377 /* ~Можешь осмотреть представленные у меня товары, но только при условии, что у тебя есть золото на их покупку.~ */
  IF ~~ THEN REPLY #15378 /* ~Золота у меня достаточно, но есть ли у тебя что-нибудь стоящее на продажу?~ */ DO ~StartStore("sto1112",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15379 /* ~Сегодня меня не интересуют твои безделушки.~ */ EXIT
END
