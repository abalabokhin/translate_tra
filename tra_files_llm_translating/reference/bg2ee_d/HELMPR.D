// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HELMPR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HELMPR~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #32296 /* ~Be ever watchful, <LADYLORD>. Do you require the services of Helm?~ */
  IF ~~ THEN REPLY #32297 /* ~I do.~ */ DO ~StartStore("temhelm",LastTalkedToBy())
~ EXIT
  IF ~~ THEN REPLY #32298 /* ~Not at present.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #32299 /* ~May Helm watch over you.~ */
  IF ~~ THEN EXIT
END
