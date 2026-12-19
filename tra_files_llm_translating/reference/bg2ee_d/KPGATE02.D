// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPGATE02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPGATE02~

IF ~Global("KeepPlot","GLOBAL",8)~ THEN BEGIN 0 // from:
  SAY #40684 /* ~Lord Roenall arrived in this land before you did... and he aided the folk here, who were desperate for some relief from that flood.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40685 /* ~They've all decided that you're not worthy of ruling the keep, which has been turned over to Lord Roenall. You are no longer welcome within.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("KeepPlot","GLOBAL",8)~ THEN BEGIN 2 // from:
  SAY #40686 /* ~The Roenalls have conquered this keep... and this has been ratified by the council. You are no longer welcome within.~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 3 // from:
  SAY #40687 /* ~This keep is the property of the Roenall family... begone!~ */
  IF ~~ THEN EXIT
END
