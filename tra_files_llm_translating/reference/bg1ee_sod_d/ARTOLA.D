// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARTOLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARTOLA~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #19916 /* ~Хелм даровал мне своевременную помощь! Давай же будем сражаться на одной стороне и очистим канализацию от этой чумы!~ */
  IF ~~ THEN EXIT
END
