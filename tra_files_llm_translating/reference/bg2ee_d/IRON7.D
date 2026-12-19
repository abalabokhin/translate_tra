// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON7~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #4262 /* ~Glitterdust~ */
  IF ~~ THEN REPLY #4292 /* ~<CHARNAME>, it is good to see you again. ~ */ GOTO 1
  IF ~~ THEN REPLY #4294 /* ~What happened to you, Yoshimo? You look injured. Did you kill the nymph to escape?~ */ GOTO 1
  IF ~~ THEN REPLY #4297 /* ~How did you escape the nymph? It was my impression that you didn't wish leave her side...~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #4299 /* ~I do not wish to speak with you, Yoshimo. ~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7035 /* ~I AM Edwin, you lumbering fool! Can you not comprehend this?!~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9213 /* ~If you could, Peony. And the girls, too.~ */
  IF ~~ THEN EXIT
END
