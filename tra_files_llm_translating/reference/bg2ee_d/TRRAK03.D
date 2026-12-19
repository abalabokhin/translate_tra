// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRRAK03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRRAK03~

IF ~Global("attacked","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #43555 /* ~You dare to attack us?! You dare! You are not even one of the filthy djinn who hunt us!~ */
  IF ~~ THEN EXTERN ~TRRAK01~ 4
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #43556 /* ~Our... grandmother... is the one who makes potions. The locals often come by here to buy them from her... you must speak to her if you wish one.~ */
  IF ~~ THEN EXIT
END
