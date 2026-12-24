// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAMES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAMES~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #3722 /* ~ПОДХОДИТЕ, ПОДХОДИТЕ! Испытайте удачу на колесе фортуны! Бросайте кости и получите ОГРОМНЫЙ выигрыш! Тимора смотрит с небес на всех, но только кого-то одного она ниспошлет свою божественную удачу.~ */
  IF ~~ THEN EXIT
END
