// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAFANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAFANP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15870 /* ~Arnolinus will nae being taking insult from you, <PRO_RACE>! Begone, and being you, nae coming again!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15871 /* ~I'm always interested in good quality armor. Let me see what you have.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15872 /* ~Well, not only are you oddly named, but you're a poor merchant as well. Let's see what you have in stock anyway.~ */
  IF ~~ THEN REPLY #15875 /* ~And I don't need to be purchasing it.~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #15876 /* ~~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15877 /* ~It be ye! Arnolinus nae being selling any of his armors to the likes of you, <RACE>! Begone!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15878 /* ~Garoll~ */
  IF ~~ THEN DO ~~ EXIT
END
