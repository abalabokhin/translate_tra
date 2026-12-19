// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPFARM04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPFARM04~

IF ~~ THEN BEGIN 0 // from:
  SAY #40584 /* ~I've... I've lost everything. Many of us have. We... we know that you are not our Lord de'Arnise. But you are our <PRO_LADYLORD>... We have paid you our taxes, and now we need your help...~ */
  IF ~~ THEN EXTERN ~KPFARM01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40596 /* ~And what about the dikes? Are you going to rebuild those?~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 109
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40605 /* ~Let us go, then, and start our rebuilding... with <PRO_LADYLORD> <CHARNAME> ruling over us now, we will surely prosper...~ */
  IF ~~ THEN DO ~ActionOverride("kpfarm01",MoveToPoint([1499.1196]))
ActionOverride("kpfarm02",MoveToPoint([1549.1192]))
ActionOverride("kpfarm03",MoveToPoint([1480.1235]))
ActionOverride("kpfarm01",EscapeArea())
ActionOverride("kpfarm02",EscapeArea())
ActionOverride("kpfarm03",EscapeArea())
MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40608 /* ~Let us go, then, and do what we can. We appreciate what assistance you've given us, my <PRO_LADYLORD>.~ */
  IF ~~ THEN DO ~ActionOverride("kpfarm01",MoveToPoint([1499.1196]))
ActionOverride("kpfarm02",MoveToPoint([1549.1192]))
ActionOverride("kpfarm03",MoveToPoint([1480.1235]))
ActionOverride("kpfarm01",EscapeArea())
ActionOverride("kpfarm02",EscapeArea())
ActionOverride("kpfarm03",EscapeArea())
MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40611 /* ~Let us leave <PRO_HIMHER> be, then, and get back to rebuilding what we can...~ */
  IF ~~ THEN DO ~ActionOverride("kpfarm01",MoveToPoint([1499.1196]))
ActionOverride("kpfarm02",MoveToPoint([1549.1192]))
ActionOverride("kpfarm03",MoveToPoint([1480.1235]))
ActionOverride("kpfarm01",EscapeArea())
ActionOverride("kpfarm02",EscapeArea())
ActionOverride("kpfarm03",EscapeArea())
MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40614 /* ~Mistress Nalia was a fool! Let us go and tell the rest of us that <CHARNAME>'s time of rulership is at an end!~ */
  IF ~~ THEN DO ~ActionOverride("kpfarm01",MoveToPoint([1499.1196]))
ActionOverride("kpfarm02",MoveToPoint([1549.1192]))
ActionOverride("kpfarm03",MoveToPoint([1480.1235]))
ActionOverride("kpfarm01",EscapeArea())
ActionOverride("kpfarm02",EscapeArea())
ActionOverride("kpfarm03",EscapeArea())
MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END
