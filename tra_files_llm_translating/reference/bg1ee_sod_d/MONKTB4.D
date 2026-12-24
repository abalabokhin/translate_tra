// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB4~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31127 /* ~Чтобы просмотреть снаряжение, нужно нажать на значок с изображением рюкзака в левой части игрового экрана.~ */
  IF ~~ THEN EXIT
END
