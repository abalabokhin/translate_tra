// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMWAR02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMWAR02~

IF ~Global("SaemonPlot","GLOBAL",3)
RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #67336 /* ~Balthazar sure pays well... wouldn't you agree?~ */
  IF ~~ THEN EXIT
END

IF ~Global("SaemonPlot","GLOBAL",3)
RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #67337 /* ~I think Balthazar has gone overboard. Do you really think we need this many guards to stop one <PRO_RACE> Bhaalspawn?~ */
  IF ~~ THEN EXIT
END

IF ~Global("SaemonPlot","GLOBAL",3)
RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #67338 /* ~Keep your eyes peeled—I hear there's a nice bonus for whoever kills that <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~Global("SaemonPlot","GLOBAL",3)~ THEN BEGIN 3 // from:
  SAY #67339 /* ~The Bhaalspawn is here! Attack!~ */
  IF ~~ THEN EXIT
END
