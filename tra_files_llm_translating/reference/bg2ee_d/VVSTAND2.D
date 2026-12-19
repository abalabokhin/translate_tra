// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVSTAND2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVSTAND2~

IF ~~ THEN BEGIN 0 // from:
  SAY #43100 /* ~And you can't tell who they are by looking at them. This one here was in my tavern just last night.~ */
  IF ~~ THEN EXTERN ~VVSTAND3~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43103 /* ~They don't scare me. Look at this bunch. Dead as they can get, and their black little hoods didn't help them one bit. ~ */
  IF ~~ THEN EXTERN ~VVSTAND3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43106 /* ~Yeah, yeah, you said that already. Maybe... maybe I should close up shop for a few tendays. I could use a break.~ */
  IF ~~ THEN EXTERN ~VVSTAND3~ 2
END
