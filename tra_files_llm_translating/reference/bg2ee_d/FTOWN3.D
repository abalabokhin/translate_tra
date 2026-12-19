// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWN3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 7 3 2 even though they appear after this state */
~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #14427 /* ~I saws the fight, I did! A bleedin' wizard fightin' all these men in black! To think a woman could be in bleedin' danger just walkin' down the street.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 7 3 2 even though they appear after this state */
~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #14429 /* ~Crime's just terrible. Even a poor woman can't hold on to 'er coin these days. It's them Shadow Thieves, I tells ye.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~RandomNum(6,1)
!Dead("KalahIllusion")~ THEN BEGIN 2 // from:
  SAY #14431 /* ~Me kiddies are still cryin' to go to the circus, even after what's happened.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~RandomNum(6,2)
!Dead("KalahIllusion")~ THEN BEGIN 3 // from:
  SAY #14437 /* ~Something's happened at the circus, I hears. It's sorcery, I bet. They should burn the bleedin' place down.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 even though they appear after this state */
~RandomNum(5,3)~ THEN BEGIN 4 // from:
  SAY #14440 /* ~Me son just became a squire at the Order o' the Radiant Heart! I'm so proud o' him!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 even though they appear after this state */
~RandomNum(5,4)~ THEN BEGIN 5 // from:
  SAY #14443 /* ~That Lehtinan is a bad sort, aye? He be harboring wizards in his tavern, methinks.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 even though they appear after this state */
~RandomNum(5,5)~ THEN BEGIN 6 // from:
  SAY #14449 /* ~Me shoes are all covered wi' mud again. They should clean the bleedin' streets, that's wot.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(6,3)
Dead("KalahIllusion")~ THEN BEGIN 7 // from:
  SAY #19632 /* ~I owes you me thanks, me <LADYLORD>! Now me kiddies can go to the circus if they be wantin' to!~ */
  IF ~~ THEN EXIT
END
