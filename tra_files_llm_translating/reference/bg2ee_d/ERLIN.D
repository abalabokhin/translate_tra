// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ERLIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ERLIN~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #14221 /* ~Thank you, child. Surely you have better things to be about, however, so begone.~ */
  IF ~~ THEN EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #14222 /* ~Fire Seed~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 2 // from:
  SAY #14232 /* ~The creature within this tube seems to be alive, albeit barely. The cells that power the tube are lifeless. You'll need to find newer power cells to revive the creature.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #14233 /* ~You look like a wizard. I'm going to get the cowled ones and set them on you, I will!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #14234 /* ~I am a paladin of the Most Noble Order of the Radiant Heart, child. Keep your heart pure and strong, and you may grow to be worthy of the same honor.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #14235 /* ~You're a gnome, aren't you? My momma says that gnomes are good for nothing other than decorating the grounds.~ */
  IF ~~ THEN DO ~~ EXIT
END
