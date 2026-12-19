// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RINNIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RINNIE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15138 /* ~Catis~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15139 /* ~Master Verthan~ */
  IF ~~ THEN JOURNAL #15747 /* ~Running the Five Flagons playhouse

Higgold was very disappointed with the fact that I wouldn't assume Zaren's role in the play. It meant that the opening night couldn't go as planned and also angered the councilor... which was embarrassing enough that the play couldn't be done at all anymore. The actors have all accepted positions with another caravan that is leaving town, and Higgold gave me some coin from Samuel Thunderburp... the halfling plans to turn the playhouse back into a cellar. Everyone left, dejected.

I suppose, overall, it is just as well.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 4 3 even though they appear after this state */
~Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15140 /* ~Master Verthan~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~PartyHasItem("BOOK55")
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15141 /* ~Well, if it don't be me gnome friend, Jan. How be th' family, if ye don't mind me askin'?~ */
  IF ~~ THEN DO ~TakePartyItem("BOOK55")
GiveItem("SCRL08",LastTalkedToBy)
SetGlobal("HelpRinnie","GLOBAL",1)
AddexperienceParty(900)
~ EXIT
END

IF WEIGHT #3 ~false()~ THEN BEGIN 4 // from:
  SAY #15142 /* ~They are all fine, friend. Unless, of course, you count my cousin Friedrich, in which case I might be tempted to say "mostly fine," instead. My aunt Minnie finally had her baby, cutest little thing. About time, too. We were about to offer it a scholarship; it had been in there so long. And Uncle Witherjar is still pretty much crazy, naturally.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~True()
~ THEN BEGIN 5 // from:
  SAY #15143 /* ~Deril~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~PartyHasItem("BOOK55")
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #15144 /* ~Deril~ */
  IF ~~ THEN DO ~TakePartyItem("BOOK55")
SetGlobal("HelpRinnie","GLOBAL",1)
AddexperienceParty(400)
GiveGoldForce(80)
~ EXIT
END
