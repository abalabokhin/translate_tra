// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART14.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART14~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15362 /* ~Если тебе есть, чем платить, я смогу обеспечить тебя всем, чем угодно. У меня есть всё, что может понадобиться искателям приключений. Что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #15363 /* ~Это зависит от того, что у тебя есть.~ */ DO ~StartStore("ulgoth",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15364 /* ~Сегодня мне не нужны твои услуги.~ */ EXIT
END
