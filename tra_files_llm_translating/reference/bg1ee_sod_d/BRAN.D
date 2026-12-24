// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BRAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BRAN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1679 /* ~Нам нужно прикрывать двери. А то они так сильно хлопают, что аж стулья падают. И всё же, прекрасный пол.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #1681 /* ~Да, <SIRMAAM>, прекрасный пол.~ */
  IF ~~ THEN EXIT
END
