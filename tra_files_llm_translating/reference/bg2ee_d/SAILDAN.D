// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAILDAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAILDAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19624 /* ~A likely story! An' if it be th' case, I'll have yer boots off o' yer corpse!~ */
  IF ~~ THEN REPLY #19625 /* ~I'll not be robbed by the likes of you.~ */ GOTO 1
  IF ~~ THEN REPLY #19626 /* ~Er... get out o' here, we don't like yer kind! Aye!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19627 /* ~Thanks for saving my mother, <SIRMAAM>! Papa will be so happy!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19628 /* ~I can go to the circus now, my momma says! Yay!~ */
  IF ~~ THEN EXIT
END
