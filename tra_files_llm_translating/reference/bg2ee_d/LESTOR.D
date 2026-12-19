// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LESTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LESTOR~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18718 /* ~I know of you through your descendant Valygar. He said you would try to take over his body to extend your life and that you had done as much to others before.~ */
  IF ~~ THEN REPLY #18721 /* ~...ah... if I could go back and convince the man I once was that the sphere was a mission of pride doomed to failure.~ */ GOTO 1
  IF ~~ THEN REPLY #18722 /* ~If you meet Valygar again, tell him that I am sorry for all the grief and sorrow that I have brought to him, for what little good it might do.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18723 /* ~I... I can feel my last breaths coming upon me, but I have some time yet. Time enough for one last bargain. You... you there, <PRO_RACE>... might I bargain with you?~ */
  IF ~~ THEN REPLY #18724 /* ~Tell me what you wish, and I shall consider it.~ */ GOTO 2
  IF ~~ THEN REPLY #18725 /* ~I would rather maintain my distance and wait for your death to come. I trust no necromancer... especially not one that I have just fought and lost friends battling.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18726 /* ~This... is all I ask, no tricks or subterfuge. I... beg it of you, stranger.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18727 /* ~Tombelthen's Journal (first half)~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #18730 /* ~As you wish, Lavok. I shall do as you request.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
