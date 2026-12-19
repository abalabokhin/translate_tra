// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDGOPH02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDGOPH02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 0 // from:
  SAY #61153 /* ~Oh, hullo. Higgold says I'm not to get under yer feet, an' I'm just to do me errands. If ye're lookin' for yer money from the tickets, it's in this chest... if there is any, that is. I ain't touched none of it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 1 // from:
  SAY #61154 /* ~Ye're not the <PRO_LADYLORD> patron... ye're one o' <PRO_HISHER> friends, aye? Well, I only runs errands fer Higgold, so don't be gettin' no ideas or nuthin'.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("BardPlot1","GLOBAL",20)~ THEN BEGIN 2 // from:
  SAY #61155 /* ~Hmph. That Higgold has lots o' ideas. An' all I does all day long is run around fer him. Liked it better when you folk runned this place, I did. Feets are darn sore...~ */
  IF ~~ THEN EXIT
END
