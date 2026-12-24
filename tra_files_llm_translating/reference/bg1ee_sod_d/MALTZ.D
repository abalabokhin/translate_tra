// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MALTZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MALTZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10085 /* ~Привет! Я — Мальц. Знаю, мое заведение не очень похоже на магазин, но для моих целей оно вполне подходит. Что тебе угодно?~ */
  IF ~~ THEN DO ~StartStore("tav0810",LastTalkedToBy(Myself))
~ EXIT
END
