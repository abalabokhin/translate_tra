// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LEAGGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LEAGGU~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #22198 /* ~Если у тебя дело к Лиге Торговцев, обратись к Ульфу. А теперь иди, я на посту.~ */
  IF ~~ THEN EXIT
END
