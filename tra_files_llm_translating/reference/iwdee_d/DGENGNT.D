// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGENGNT.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGENGNT~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #17094 /* ~Go away. You're not one of us, and I have nothing to say to you!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #17095 /* ~You look like you belong in the slave pens.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #17096 /* ~Hmm. I'm busy here. Go bother someone else, *little* one.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #17097 /* ~What do you want? Wait... I don't care what you want. Go away.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNumLT(5,6)
~ THEN BEGIN 4 // from:
  SAY #17098 /* ~Beat it, you little worm, or you'll be lining the edge of my club.~ */
  IF ~~ THEN EXIT
END
