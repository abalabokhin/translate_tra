// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMWAR01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMWAR01~

IF ~Global("SaemonPlot","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #67315 /* ~Hold it right there... what's the password?~ */
  IF ~~ THEN REPLY #67316 /* ~Bhaal's taint must be purged.~ */ GOTO 1
  IF ~~ THEN REPLY #67317 /* ~I forget the password.~ */ GOTO 2
  IF ~~ THEN REPLY #67318 /* ~All hail Balthazar!~ */ GOTO 2
  IF ~~ THEN REPLY #67319 /* ~Back off or I'll slit your throat!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67320 /* ~Sorry to have bothered you. We can't be too careful with that Bhaalspawn <CHARNAME> wandering about.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2 0.3
  SAY #67321 /* ~Wrong answer—intruders! To arms!~ */
  IF ~~ THEN EXIT
END

IF ~Global("SaemonPlot","GLOBAL",3)~ THEN BEGIN 3 // from:
  SAY #67322 /* ~Intruders! To arms!~ */
  IF ~~ THEN EXIT
END
