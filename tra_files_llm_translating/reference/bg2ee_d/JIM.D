// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JIM~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #14184 /* ~One o' me babes just doesn't stop her cryin', an' I can't afford th' medicine. *sigh*~ */
  IF ~~ THEN REPLY #14185 /* ~As you will, though a walk in the garden is never quite so missed as when winter comes. ~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #14186 /* ~That Adventure Mart place seems to be doin' brisk business these days. Now what kind of name is that for a store, aye?~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #14189 /* ~I hears that someone was killed in that circus tent, and that's why nobody goes in.~ */ DO ~~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #14187 /* ~Perhaps, though they are best reflecting sky or trees. Both would be ideal, but choices must be made on occasion. Ah, no regrets in the Great Mother's home.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #14188 /* ~I saw a circus once when I were a child. Liked it sure enough then. I wonders what the new one that's come is like?~ */
  IF ~~ THEN DO ~~ EXIT
END
