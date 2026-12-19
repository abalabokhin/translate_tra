// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MERCHG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MERCHG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 0 // from:
  SAY #7703 /* ~Admirable, though I still sense that you do not find my company to your liking. I'll be leaving soon enough.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #7704 /* ~You have not the charisma to make such a statement. You reek of arrogance. You may not be behind our current troubles, but I will watch you nonetheless.~ */
  IF ~~ THEN REPLY #7708 /* ~Then I shall pose no problem. In fact, I shall do what I can to help. What troubles you?~ */ GOTO 3
  IF ~~ THEN REPLY #7709 /* ~I will not stand for threats. If this be the courtesy you show strangers, then it is best that I leave.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #7705 /* ~That is your right. Perhaps I could look into your troubles to demonstrate my trustworthiness?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #7706 /* ~Then watch as I leave. I will not suffer your judgment, or that of any other. I leave you to your problems.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~True()
~ THEN BEGIN 4 // from:
  SAY #7707 /* ~Take offense or not, you will obey the laws of decency while here. We are spread thin from the siege, but my guards can still handle such as you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7710 /* ~Wail of the Banshee~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 6 // from:
  SAY #9163 /* ~Another human with his shorts in a knot. But I digress. Anyway, Keldy, my mother wrote a book on virtue.~ */
  IF ~~ THEN EXIT
END
