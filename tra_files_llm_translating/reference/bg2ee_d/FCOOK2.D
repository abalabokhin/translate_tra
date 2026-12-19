// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FCOOK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FCOOK2~

IF ~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #920 /* ~A simple gilt hand mirror.

STATISTICS:

Weight: 1~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #921 /* ~Once we know, we will deal with them in due course, but for the time being, it is more important we retrieve our friends and companions and leave this place.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6149 /* ~Bah! The excuse of the damned! Begone from my sight and enter not back into it until your heart be prepared to honor purity and the triumph of what is good.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8991 /* ~Give it a rest, Cernd. All is lost. I will not risk my neck for a brat you cannot even name.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN BEGIN 4 // from:
  SAY #10674 /* ~I have commanded you and you must obey!~ */
  IF ~~ THEN EXIT
END
