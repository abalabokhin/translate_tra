// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CROWEN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CROWEN01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #45354 /* ~If you need an ale or whatnot, you'll have to get it from Groncaner at the bar. Our patrons serve themselves.~ */
  IF ~~ THEN REPLY #45355 /* ~I don't require anyone to wait upon me. I'll serve myself like the rest when I buy.~ */ GOTO 1
  IF ~~ THEN REPLY #45356 /* ~Is this their choice, or is the service here just that bad?~ */ GOTO 2
  IF ~~ THEN REPLY #45357 /* ~A bar full of commoners. No one knows who should serve whom.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45358 /* ~You'll fit right in then. We treat everyone equally in here, mostly because they are. The nobles stay in the city.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #45359 /* ~There is no service at all, if you must know. Everyone is equal in here. The nobles and landowners stay in the city.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #45360 /* ~If you must pretend to have a grand stature, go do it where they appreciate it.~ */
  IF ~~ THEN EXIT
END
