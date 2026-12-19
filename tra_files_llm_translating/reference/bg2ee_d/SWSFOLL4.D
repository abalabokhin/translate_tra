// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL4~

IF ~~ THEN BEGIN 0 // from:
  SAY #27289 /* ~Grrraaahhgh! Dieeessss!~ */
  IF ~~ THEN DO ~Shout(89)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27305 /* ~YETHGGH!~ */
  IF ~~ THEN REPLY #27307 /* ~Because I will pay well for what I have come for. It is an enchanted staff.~ */ EXTERN ~SWSHAMAN~ 5
  IF ~~ THEN REPLY #27308 /* ~You have no choice! I will come and go as I please, and you can do nothing!~ */ EXTERN ~SWSHAMAN~ 2
END
