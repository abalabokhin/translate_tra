// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CROLUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CROLUS~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #40842 /* ~You, you are <CHARNAME>, are you not? I am Crolus, and I am to direct you to the meeting with Baron Metrich. If you would follow me, you are expected.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40843 /* ~Keep close by my side. The baron would prefer it if you did not speak to any of the squatters before the meeting. He fears your view of him would be... tainted. ~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([3789.2887])~ EXIT
END

IF ~True()~ THEN BEGIN 2 // from:
  SAY #40844 /* ~The baron expects you. Turn your ears away from the jabbering of the squatters and seek his audience with all haste.~ */
  IF ~~ THEN EXIT
END
