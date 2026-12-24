// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAILNEW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAILNEW~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19636 /* ~Эх, построю-ка я лодку,
Парусов к ней прикуплю,
Куплю сеть, поймаю рыбу 
И домой скорее к Лизе!~ */
  IF ~~ THEN EXIT
END
