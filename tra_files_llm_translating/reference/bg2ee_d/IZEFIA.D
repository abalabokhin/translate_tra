// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IZEFIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IZEFIA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~InParty("Jaheira")
~ THEN BEGIN 0 // from:
  SAY #10763 /* ~Yes, master.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~InParty("Faldorn")
~ THEN BEGIN 1 // from:
  SAY #10772 /* ~I am not one to abandon friends in their time of need. Come, and journey with us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~True()
~ THEN BEGIN 2 // from:
  SAY #10775 /* ~Augh! I cannot bear the shame of it all, spurned by love and friend alike. A curse on all your heads as surely as one has been placed on mine!~ */
  IF ~~ THEN REPLY #10783 /* ~Prisoners... you must not escape... the master does not will it.~ [ZOMBI03] */ GOTO 4
  IF ~~ THEN REPLY #10784 /* ~...Maybe.~ */ GOTO 5
  IF ~~ THEN REPLY #10785 /* ~I want to forget this day. I want to wipe it from my mind forever. Help me do that.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #10786 /* ~Who is this master that you speak of?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #10787 /* ~What your master wills matters not to me, golem. Where are we, and why have we been brought here?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #10789 /* ~I am not permitted to speak with prisoners. Return to your cells. It is the master's wish.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
