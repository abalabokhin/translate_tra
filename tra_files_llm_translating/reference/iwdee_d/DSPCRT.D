// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSPCRT.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSPCRT~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #17094 /* ~Go away. You're not one of us, and I have nothing to say to you!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #16907 /* ~I don't know who you are, but stay away from me!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #16911 /* ~Leave me be. I have nothing to say.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #16911 /* ~Leave me be. I have nothing to say.~ */
  IF ~~ THEN EXIT
END
