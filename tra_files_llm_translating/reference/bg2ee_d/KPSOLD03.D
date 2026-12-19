// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPSOLD03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPSOLD03~

IF ~Global("KeepPlot","GLOBAL",8)~ THEN BEGIN 0 // from:
  SAY #40672 /* ~I... I am trying as best I can! There are too many of them!~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #40673 /* ~Greetings to you, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
