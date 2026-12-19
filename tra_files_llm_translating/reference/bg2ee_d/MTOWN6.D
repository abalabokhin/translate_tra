// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWN6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWN6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #23676 /* ~You wouldn't know it, but the slums here be far safer than the docks. The thieves run the docks completely, they do.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #23677 /* ~The council keeps on raisin' taxes, not worryin' at all about us poor folk. Pretty soon I won't be able to afford a single ale.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #23678 /* ~I don't see why they don't just collect all the wizards, includin' them cowled ones, and dump 'em in a hole somewhere.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #23679 /* ~They say this be the City of Coin... and it be the last place ye want to be if ye have none.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #23680 /* ~You have t' be careful of them bloody dogs around here. Runnin' loose and chasing anyone down they please.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 8 7 6 even though they appear after this state */
~RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #23681 /* ~I don't know why they have one o' the guards here in the slums... he gets paid so much money he might as well be blind, aye?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~!Dead("KalahIllusion")
RandomNum(4,1)~ THEN BEGIN 6 // from:
  SAY #23682 /* ~I've heard more than a few stories about that there circus over on the promenade... but I don't believe a none o' it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Dead("KalahIllusion")
RandomNum(4,2)~ THEN BEGIN 7 // from:
  SAY #23683 /* ~Oh, aye, ye're the one who saved that circus in the promenade. I heard o' ye. Buy me an ale?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~!Dead("Lehtinan")
RandomNum(4,3)~ THEN BEGIN 8 // from:
  SAY #23684 /* ~Just a word o' caution... ye don't want to be dealin' too much with Lehtinan there. He's the evil sort, an' I don't use that term lightly.~ */
  IF ~~ THEN EXIT
END
