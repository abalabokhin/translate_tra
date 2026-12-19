// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRTHF03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRTHF03~

IF ~!Dead("cefald01")
OR(2)
!See("Cernd")
!InParty("Cernd")~ THEN BEGIN 0 // from:
  SAY #44278 /* ~By faith an' begorrah, ye'll nae be stayin' here long, methinks. Have ye no ken o' what th' attacks be all about? Have ye nae seen the animals as they mass an' launch themselves on us?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44279 /* ~I be one that stays in the shadows, by sure, but that be nae o' any use when the bloody rats themselves come huntin' for ye with their eyes aglow.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44280 /* ~The people here are frightened... an' if ye be a stranger, they'll be all th' more frightened o' you. Best ye be on yer way.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 3 // from:
  SAY #44281 /* ~Clangeddin's axe! If that don't be the druid arrested in the street not two weeks ago, I'll be an addled dwarf, I will! Ye be fools t' parade him about! Begone with him!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,1)~ THEN BEGIN 4 // from:
  SAY #44282 /* ~Well, it be fine an' well that ye've taken care o' the assault o' nature on this town... but I will nae be joinin' in the celebration. With them genies hoardin' the gold, me trade is a mite constricted, aye?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,2)~ THEN BEGIN 5 // from:
  SAY #44283 /* ~Aye, ye've taken care o' the druids, just as everyone does be sayin'. There be little for me to be doin', however, an' no one to practice on so long as them genies keeps all the merchants poor.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,1)~ THEN BEGIN 6 // from:
  SAY #44284 /* ~A fine day it be, an' ye certainly do be deservin' o' the heroic title! Good job, <MANWOMAN>! Ye've saved th' ailing career of a dwarven cutpurse, ye have!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,2)~ THEN BEGIN 7 // from:
  SAY #44285 /* ~Aye, I'll buy ye a drink in the tavern, if ye has the time! Ye've done a fine thing here, restorin' this town to its glory. A fine, fine thing!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,3)~ THEN BEGIN 8 // from:
  SAY #44287 /* ~Hmm. I'll have t' be a mite more careful now, aye? With the militia no longer distracted by yon forest beasts, they'll be on the lookout for such as me, ye can be sure of that!~ */
  IF ~~ THEN EXIT
END
