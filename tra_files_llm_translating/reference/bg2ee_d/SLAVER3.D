// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLAVER3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLAVER3~

IF ~~ THEN BEGIN 0 // from:
  SAY #19761 /* ~Much obliged, soldier.~ */
  IF ~~ THEN EXTERN ~SLSLAVE~ 1
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 1 // from:
  SAY #19782 /* ~Stand aside, fool, or you'll regret it.~ */
  IF ~~ THEN EXIT
END
