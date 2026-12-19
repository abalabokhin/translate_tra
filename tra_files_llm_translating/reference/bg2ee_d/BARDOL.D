// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BARDOL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BARDOL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19486 /* ~Margh, there be time fer this battle another day!~ [KORGAN02] */
  IF ~~ THEN REPLY #19487 /* ~Aye! This be a grand enough lot... mayhap I won't be needin' to kill ye all anytime soon! Ha ha ha!~ [KORGAN03] */ GOTO 1
  IF ~~ THEN REPLY #19488 /* ~I've had better times drownin' face-first in gutter water, bleedin' from every orifice, don'tcha know...~ [KORGAN04] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19490 /* ~Ye're all piles o' stinking pigs' bladders! I'll have no more o' this insipid lot!~ [KORGAN06] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19491 /* ~Book of King Strohm III~ */
  IF ~~ THEN REPLY #19492 /* ~Kalah's blessing upon thee, <LADYLORD>.~ */ GOTO 3
  IF ~~ THEN REPLY #19493 /* ~Aye, now this be more like it! The first t' disobey me orders gets an axe in their skull!~ [KORGAN07] */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #19494 /* ~When the day be done, the day be done! I wish rest, no argument!~ [KORGAN08] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #19495 /* ~If I wished t' sit about all day, I'd do it in a proper pub with an ale in me hand!~ [KORGAN09] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10269 /* ~Allies recruited for the struggle against Bodhi

I asked the temple of Lathander to help fight Bodhi, but they said they couldn't. They suggested that I approach the Most Noble Order of the Radiant Heart if I haven't already.~ */ EXIT
END
