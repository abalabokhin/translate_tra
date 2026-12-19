// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPROEN04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPROEN04~

IF ~Global("KeepPlot","GLOBAL",8)~ THEN BEGIN 0 // from:
  SAY #40668 /* ~Prepare to die!~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #40669 /* ~I serve Lord Roenall and his family... You will bow before his presence and remove yourself from his land unless invited.~ */
  IF ~~ THEN EXIT
END
