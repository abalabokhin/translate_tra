// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMHUSB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMHUSB~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15756 /* ~Что ты делаешь в моем доме?! Если моя жена хоть как-то пострадала из-за тебя, я тебе голову оторву! А вообще-то, думаю, я прерву твою мерзкую жизнь прямо сейчас! Защищайся!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
