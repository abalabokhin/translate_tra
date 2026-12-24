// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART5~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #8202 /* ~Веди себя крайне сдержанно, пожалуйста. К незнакомым сейчас не очень-то доверчиво относятся. Итак, что тебе нужно?~ */
  IF ~~ THEN REPLY #15063 /* ~Что ты можешь предложить?~ */ DO ~StartStore("Inn3351",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15065 /* ~Ничего.~ */ EXIT
END
