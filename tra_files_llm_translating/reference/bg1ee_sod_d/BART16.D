// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART16.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART16~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15368 /* ~Скажи на милость, что привело тебя сегодня в мое чудное заведение? Я всегда рад видеть новых клиентов.~ */
  IF ~~ THEN REPLY #15369 /* ~У меня есть пара монет, которые прожигают мне карман. Давай посмотрим, что у тебя есть.~ */ DO ~StartStore("tav1215",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15370 /* ~Прошу прощения, но сейчас меня не интересуют твои услуги. Может быть, в другой раз.~ */ EXIT
END
