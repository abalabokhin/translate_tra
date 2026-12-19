// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW2.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93312 /* ~...Well, as I said earlier, I heard you telling one of the other mercenaries you were upset about your wages being cut.~ */
  IF ~~ THEN EXTERN ~OHNFMER1~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93314 /* ~I could look into it for you. For YOU, I mean. No one else. You wouldn't even have to do anything for me. Not much, anyway. Nothing you wouldn't enjoy, I assure you.~ */
  IF ~~ THEN EXTERN ~OHNFMER1~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #93316 /* ~Yes, you do. Don't pretend you don't.~ */
  IF ~~ THEN DO ~Face(NW)
~ EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #93317 /* ~I'm in the middle of something here, mercenary. Begone.~ */
  IF ~~ THEN EXIT
END
