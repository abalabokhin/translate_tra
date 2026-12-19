// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PHLYDI2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PHLYDI2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16842 /* ~Nobody knows. Those that shows up are all twisted and strange... completely mad. Then they die and their bodies disappear. Minister Lloyd can't figure it out...~ */
  IF ~~ THEN REPLY #16843 /* ~Who is this Umar?~ */ DO ~~ GOTO 1
  IF ~~ THEN REPLY #16844 /* ~Who is this Umar?~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #16845 /* ~Who is this Umar?~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16846 /* ~What sorts of strange beasts do these people say they've seen?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16847 /* ~What sorts of strange beasts do these people say they've seen?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16848 /* ~What sorts of strange beasts do these people say they've seen?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #16851 /* ~Is there no evidence of what's behind all this trouble?~ */
  IF ~~ THEN DO ~~ EXIT
END
