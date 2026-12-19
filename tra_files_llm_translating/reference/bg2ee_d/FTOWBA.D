// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWBA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 5 3 2 1 even though they appear after this state */
~RandomNum(9,1)
~ THEN BEGIN 0 // from:
  SAY #1630 /* ~Heard anything about Harpers in the area? Where they might be?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("Chapter","GLOBAL",7)
~ THEN BEGIN 1 // from:
  SAY #1631 /* ~Nope, can't help you. Perhaps some lovely fish cakes or a mead?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 2 // from:
  SAY #1632 /* ~No, thanks. I'll be going.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 3 // from:
  SAY #1633 /* ~No, thanks. I'll be going.~ */
  IF ~~ THEN JOURNAL #7250 /* ~~ */ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 16 15 14 13 12 9 6 5 even though they appear after this state */
~RandomNum(9,9)
~ THEN BEGIN 4 // from:
  SAY #1634 /* ~~ */
  IF ~~ THEN JOURNAL #7251 /* ~~ */ EXIT
END

IF WEIGHT #3 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6418 /* ~We aren't going to do it. Mae'Var is a likeable rogue who's never betrayed us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~RandomNum(9,2)
~ THEN BEGIN 6 // from:
  SAY #17693 /* ~*gasp* My... my thanks to you, kind <PRO_SIRMAAM>, for saving our lives. That monster surely would have killed us!~ */
  IF ~~ THEN REPLY #17696 /* ~Why did the slavers have so many children here?~ */ GOTO 7
  IF ~~ THEN REPLY #17697 /* ~Here, child. Here is 100 gold pieces... see if that can't get you and some of these other children back to where you came from.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #17698 /* ~The tunnel slopes upward into the welcome glare of daylight. Such is your relief that you barely notice the debris at your feet, the remnants of a battle fought only moments before. Surveying the carnage, you hear a scream of rage, and a massive explosion collapses the passage behind you. The sounds of combat greet you as you struggle to your feet. The fight, it seems, is still going strong.~ [NARR01] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #17699 /* ~Never mind that, child, just run!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~RandomNum(9,3)
~ THEN BEGIN 9 // from:
  SAY #17732 /* ~A body lies upon the table. It appears that he has been experimented upon. It is hard to tell how long he has been dead.~ */
  IF ~~ THEN REPLY #17737 /* ~For... yes, for the sake of the group. We have friends to avenge and should get to it. Other... other things will wait. Yes, I will come with you.~ */ GOTO 10
  IF ~~ THEN REPLY #17738 /* ~We'd be wise to pay a visit to the Copper Coronet, as I've a strong suspicion that the motley crew ain't even out of town just yet. They'll be living the good life 'bout now.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #17739 /* ~Yes... yes, it is best to move on. I will be here or near here if you should change your mind, but I think we will always be separate in some measure now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #17740 /* ~But he has taken the acorns. He knows of our plans. It amuses him.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~RandomNum(9,4)
~ THEN BEGIN 12 // from:
  SAY #17957 /* ~Why should I trust a murderer? You killed two of the Cowled Wizards, didn't you?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~RandomNum(9,5)
~ THEN BEGIN 13 // from:
  SAY #17958 /* ~What you suggest sounds interesting. But will the Cowled Wizards not oppose us?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 ~RandomNum(9,6)
~ THEN BEGIN 14 // from:
  SAY #17959 /* ~And what is to stop me from using your body to enter the sphere myself?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~RandomNum(9,7)
~ THEN BEGIN 15 // from:
  SAY #17960 /* ~I refuse. I prefer the goodwill of the Cowled Wizards and the reward for you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~RandomNum(9,8)
~ THEN BEGIN 16 // from:
  SAY #17962 /* ~I refuse, but neither shall I turn you in. I leave you to your own devices, then.~ */
  IF ~~ THEN EXIT
END
