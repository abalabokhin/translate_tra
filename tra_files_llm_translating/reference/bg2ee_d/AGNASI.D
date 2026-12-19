// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AGNASI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AGNASI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #15225 /* ~Ah, 'tis a fine enough day to travel. Many a battle has been fought on a day just such as this!~ [ANOMEN20] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("HelpGhorak","GLOBAL",1)
PartyHasItem("MISC81")
~ THEN BEGIN 1 // from:
  SAY #15226 /* ~Nanny~ */
  IF ~~ THEN DO ~SetGlobal("HelpAgnasia","GLOBAL",1)
TakePartyItem("MISC81")
AddexperienceParty(1000)
ReputationInc(1)
~ EXIT
END

IF WEIGHT #1 ~false()~ THEN BEGIN 2 // from:
  SAY #15227 /* ~Weeellll, I shpose that'sh true, it ish. *hic* Now then. It wouldsht be truer if ye bought ol' Garrol a drink, aye?~ */
  IF ~~ THEN EXIT
END
