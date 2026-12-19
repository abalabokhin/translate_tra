// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KEVIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KEVIN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11260 /* ~I will merely kill you to free my friend.~ */
  IF ~~ THEN REPLY #11263 /* ~Keep him if you wish. I care not.~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #11264 /* ~We cannot leave our trees!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #11265 /* ~If we are separated from our trees, we will die.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
