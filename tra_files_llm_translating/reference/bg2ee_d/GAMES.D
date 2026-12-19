// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMES~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #3722 /* ~Player 5 is the winner. Now you die.~ */
  IF ~~ THEN EXIT
END
