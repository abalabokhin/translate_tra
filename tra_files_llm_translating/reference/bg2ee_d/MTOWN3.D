// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWN3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #8 /* Triggers after states #: 11 10 9 6 3 1 7 2 even though they appear after this state */
~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #14142 /* ~Those Shadow Thieves seem t' be everywhere, don't they?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 2 even though they appear after this state */
~RandomNum(6,1)
!Dead("KalahIllusion")
~ THEN BEGIN 1 // from:
  SAY #14160 /* ~My bratty kids keep on haranguing me to take 'em to the circus that's gone and come to town. I says no way! I heard that if ye goes in there, ye don't come back out!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown3mazzy","AR0700",0)~ THEN BEGIN 2 // from:
  SAY #14161 /* ~One of me brats starts crying, see, and says he wants to go to the circus. I belt him good in th' head and calls him crazy for sure.~ */
  IF ~~ THEN DO ~SetGlobal("mtown3mazzy","AR0700",1)~ EXTERN ~MAZZYJ~ 66
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~RandomNum(6,3)
!Dead("KalahIllusion")
~ THEN BEGIN 3 // from:
  SAY #14162 /* ~You should see all the fuss outside of that circus. Somethin' strange goin' on there, aye? Too bad, I hears it's mithral and everything.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 11 10 9 6 7 even though they appear after this state */
~RandomNum(4,2)~ THEN BEGIN 4 // from:
  SAY #14167 /* ~My wife says that Lehtinan runs himself a house of grinders, but what does she know?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 11 10 9 6 7 even though they appear after this state */
~RandomNum(4,3)~ THEN BEGIN 5 // from:
  SAY #14186 /* ~That Adventure Mart place seems to be doin' brisk business these days. Now what kind of name is that for a store, aye?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 7 even though they appear after this state */
~RandomNum(6,6)
!Dead("KalahIllusion")
~ THEN BEGIN 6 // from:
  SAY #14189 /* ~I hears that someone was killed in that circus tent, and that's why nobody goes in.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~See("Yoshimo")
InParty("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown3yoshimo","AR0700",0)
~ THEN BEGIN 7 // from:
  SAY #14190 /* ~Foolish thing if there really is a guild competin' with the Shadow Thieves. Don't they know the Shadow Thieves almost run the city?~ */
  IF ~~ THEN DO ~SetGlobal("mtown3yoshimo","AR0700",1)~ EXTERN ~YOSHJ~ 1
END

IF WEIGHT #11 /* Triggers after states #: 11 10 9 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 8 // from:
  SAY #14192 /* ~I wonder when the Shadow Thieves are gonna nip those fools who are runnin' against 'em. It'll happen, you watch.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~RandomNum(6,2)
!Dead("KalahIllusion")
~ THEN BEGIN 9 // from:
  SAY #14485 /* ~There's been some murder or somethin' at that circus. The boy should learn when somethin's not safe, he should.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~RandomNum(6,5)
Dead("KalahIllusion")
~ THEN BEGIN 10 // from:
  SAY #19634 /* ~Ach, so ye're the one who's gone and saved th' bloody circus, eh? Now me boy's yellin' twice as hard to go!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~RandomNum(6,3)
Dead("KalahIllusion")
~ THEN BEGIN 11 // from:
  SAY #19635 /* ~Huh, so ye're the one who's gone an' saved the circus, aye? I coulda done it, I thinks.~ */
  IF ~~ THEN EXIT
END
