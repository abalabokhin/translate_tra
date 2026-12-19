// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPSAILOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPSAILOR~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #45961 /* ~Prepare to abandon ship! She takes on water!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45962 /* ~Sahuagin board us! This ship is doomed! Ready yourselves for the water...~ */
  IF ~~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",200)~ EXTERN ~PPSAEM3~ 59
  IF ~  Global("AsylumPlot","GLOBAL",200)
~ THEN EXIT
END
