// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DEAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DEAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20719 /* ~Смотри, куда наступаешь, я еще не закончил эту часть. Работать-работать-работать, рисовать-рисовать-рисовать.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20720 /* ~Мне всегда больше нравились наброски, хоть большинство и предпочитает законченные холсты.~ */
  IF ~~ THEN EXIT
END
