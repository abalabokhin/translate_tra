// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELNOB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELNOB01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #28996 /* ~I would never come to this soddish place, but our goods have been stolen! We are waiting for our servant to come with the carriage.~ */
  IF ~~ THEN EXIT
END

IF ~CheckStatLT(LastTalkedToBy,15,42)~ THEN BEGIN 1 // from:
  SAY #28997 /* ~Ew... a commoner peasant! Out, out at once!~ */
  IF ~~ THEN EXIT
END

IF ~CheckStatGT(LastTalkedToBy,14,42)~ THEN BEGIN 2 // from:
  SAY #28999 /* ~Excuse me, my <LADYLORD>... but this IS our room you are intruding into? I would request that you leave.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #29001 /* ~Hmm... you wouldn't be the room service, would you?~ */
  IF ~~ THEN EXIT
END
