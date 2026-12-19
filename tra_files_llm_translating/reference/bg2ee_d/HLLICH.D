// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HLLICH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HLLICH~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #55973 /* ~You are foolish to follow the whims of Kangaxx. He will not be grateful for your service.~ */
  IF ~~ THEN REPLY #55974 /* ~What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #55975 /* ~I will not listen to your lies.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #55976 /* ~Regardless, your quest ends here. I have not sacrificed all to have idiot adventurers awaken our Doom! Die, fools!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
