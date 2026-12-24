// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OGRECO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OGRECO~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15754 /* ~Ты не волноваться сейчас, моя ест. Моя драться, когда моя сытый и довольный.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #15753 /* ~Тогда моя сейчас драться! Съесть тебя на десерт! Сделать из тебя пудинг! М-м-м, пудинг.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
