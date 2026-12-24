// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP02~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15374 /* ~Разве может бродяга, типа тебя, по достоинству оценить великолепные товары, которые есть у меня на продажу? Думаю, нет.~ */
  IF ~~ THEN REPLY #15375 /* ~Это мне решать. Давай посмотрим, что у тебя есть.~ */ DO ~StartStore("tav0810",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15376 /* ~Великолепные или нет, но сегодня они мне не нужны.~ */ EXIT
END
