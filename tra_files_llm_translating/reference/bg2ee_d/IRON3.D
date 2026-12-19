// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #912 /* ~Your... unique heritage has proven a magnet to adventure, for better or worse, and your foster father was right in directing us to watch over you. ~ */
  IF ~~ THEN REPLY #913 /* ~No Save~ */ GOTO 1
  IF ~~ THEN REPLY #914 /* ~Pitre~ */ GOTO 3
  IF ~~ THEN REPLY #3798 /* ~Kruin~ */ GOTO 1
  IF ~~ THEN REPLY #3799 /* ~Set Snare succeeded.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #3800 /* ~Waukeen Temple~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #3801 /* ~Martial Staff +3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #3802 /* ~~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #6265 /* ~Rayic Gethras is his name. His house is a gray three-story behind a fence along the westward wall of the Docks District. If he is home, his door will be open.~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9218 /* ~I meant no disparagement, Jan... but I think I'll leave the bombing to you for now.~ */
  IF ~~ THEN EXIT
END
