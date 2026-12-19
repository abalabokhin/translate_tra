// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRETHF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRETHF02~

IF ~~ THEN BEGIN 0 // from:
  SAY #52371 /* ~Calm yourself. 'Tis but a construct, a golem. Irenicus is powerful. There is no doubt of that.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #52375 /* ~The wizard cannot hide forever. Here, perhaps we can learn something of Irenicus from the golem.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #52376 /* ~There is something here... just let me— Hold! It moves!~ */
  IF ~~ THEN DO ~ClearAllActions()
SmallWait(7)
~ EXIT
END
