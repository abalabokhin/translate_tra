// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAGAIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAGAIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~False()~ THEN BEGIN 0 // from:
  SAY #15798 /* ~Why, good business once again! Mira always remembers a face. What can I do for you today, my <LADYLORD>?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #1 ~False()~ THEN BEGIN 1 // from:
  SAY #15799 /* ~Perhaps you might tell me where I could find an inn, a place where information can easily be obtained?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~True()
~ THEN BEGIN 2 // from:
  SAY #15802 /* ~I would like to see your wares, if I could.~ */
  IF ~~ THEN REPLY #15804 /* ~Do you know anything of the Cowled Wizards?~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #15807 /* ~I'm looking for special equipment, perhaps something potent and magical. Do you have something like that?~ */ DO ~~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15806 /* ~Can you perhaps tell me something of the Shadow Thieves here in Athkatla?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15808 /* ~Nothing, actually. I'll be on my way.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16786 /* ~This is an unsanctioned use of magical energy! All involved will be held! ~ */
  IF ~~ THEN DO ~~ EXIT
END
