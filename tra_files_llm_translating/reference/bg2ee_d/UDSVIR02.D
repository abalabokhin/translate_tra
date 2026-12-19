// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSVIR02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSVIR02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #50797 /* ~We watch over the granite of our home and stand against all that would bring the stone down around us.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50798 /* ~Respect the peace of this place, and you will be respected in turn.~ */
  IF ~~ THEN EXIT
END
