// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHTHSTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHTHSTOR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #31967 /* ~Hello and well met. It is good to see new souls sympathetic to the Shadow Thieves. I'm Rattell, and I'll be fencing anything you need exchanged.~ */
  IF ~~ THEN REPLY #32038 /* ~I'll keep that in mind. ~ */ GOTO 1
  IF ~~ THEN REPLY #32039 /* ~Thanks, Rattell, let's see what you have currently.~ */ DO ~StartStore("shthstor",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1
  SAY #32037 /* ~You do that. I'll be here when e'er you need.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~True()
~ THEN BEGIN 2 // from:
  SAY #32040 /* ~Anything you need? Anything at all, you just ask. ~ */
  IF ~~ THEN REPLY #32041 /* ~Let me see what you have in stock.~ */ DO ~StartStore("shthstor",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #32042 /* ~I'll check back later.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #32043 /* ~Sure enough. I'll be here.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("PGFailed","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #32044 /* ~Sorry, but I can't afford to buy anything, and all my stock is being shipped to the main guild office. Can't fund a fence if the guild branch has collapsed. ~ */
  IF ~~ THEN DO ~EraseJournalEntry(55542)
~ EXIT
END
