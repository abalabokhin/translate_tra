// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ALGERN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ALGERN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #15114 /* ~I've heard that people have seen strange things around here... people being led about in chains. What can you tell me about that?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #15115 /* ~I'd like to go inside, if you don't mind.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #15116 /* ~Peony~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15117 /* ~I suppose I'll be going, then.~ */
  IF ~~ THEN DO ~~ EXIT
END
