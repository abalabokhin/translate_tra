// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELTOW02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELTOW02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #28955 /* ~My goodness... so many men in uniforms here, I hardly know where to start!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #28956 /* ~Have you seen those delightful mercenaries from Riatavin on the second floor? Oooh, I almost swoon at the thought!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #28957 /* ~This area simply isn't safe for a woman to walk around in anymore. The priests say that Faerûn is coming to an end, and I believe them!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #28959 /* ~One of the off-duty guards has been staring at me the entire evening. What I wouldn't do to just touch his Amnian crest...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #28961 /* ~Sometimes I wonder why I come here. This whole area stinks of fish and sailors. Mind you, the sailors can be a plus...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~RandomNum(6,6)~ THEN BEGIN 5 // from:
  SAY #28966 /* ~Hmph. I've been pickpocketed twice in the last week. Even when I stored some coins in my corset! There are thieves everywhere!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~IsValidForPartyDialog("Edwin")
Global("InteractEdwin","LOCALS",0)
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #28971 /* ~Mmmm... you there... you're a Thayan, aren't you? I've heard some very good things about the men from Thay...~ */
  IF ~~ THEN DO ~SetGlobal("InteractEdwin","LOCALS",1)~ EXTERN ~EDWINJ~ 30
END

IF WEIGHT #1 ~IsValidForPartyDialog("Korgan")
Global("InteractKorgan","LOCALS",0)
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #28978 /* ~Eeek! Wh... who pinched me? How rude!~ */
  IF ~~ THEN DO ~SetGlobal("InteractKorgan","LOCALS",1)~ EXTERN ~KORGANJ~ 22
END

IF WEIGHT #2 ~IsValidForPartyDialog("HaerDalis")
Global("InteractHaerDalis","LOCALS",0)
RandomNum(2,1)~ THEN BEGIN 8 // from:
  SAY #48780 /* ~I think I've seen you somewhere before, handsome... you are one of the actors, aren't you? From the Five Flagons?~ */
  IF ~~ THEN DO ~SetGlobal("InteractHaerDalis","LOCALS",1)~ EXTERN ~HAERDAJ~ 72
END

IF WEIGHT #3 ~IsValidForPartyDialog("Minsc")
Global("InteractMinsc","LOCALS",0)
RandomNum(2,1)~ THEN BEGIN 9 // from:
  SAY #48781 /* ~Mmmm, now who is this big fellow? Such big muscles, and those scars... my, my. You must have seen many—ah! What is that?! A RAT?!~ */
  IF ~~ THEN DO ~SetGlobal("InteractMinsc","LOCALS",1)~ EXTERN ~MINSCJ~ 106
END
