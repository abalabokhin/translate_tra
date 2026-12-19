// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOBE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOBE3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 8 7 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8077 /* ~She will likely take your challenge, though it will be dangerous. You will not have the benefit of your fellow party members. Do you wish me to accompany you?~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8084 /* ~Yes, join my group and we will leave right now.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8085 /* ~No, we will do this on our own.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8086 /* ~Very well. I await here in the dark for the dawn to rise. Go quickly.~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8087 /* ~Excellent. We are all the stronger having joined. Let's go quickly, before she rallies any more wayward druids to her cause.~ */ GOTO 4
  IF ~~ THEN REPLY #8088 /* ~Ring of Danger Sense~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8078 /* ~No, I will do this myself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8079 /* ~Yes, join my group and we shall go right now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8080 /* ~It is indeed. I must restore balance before the local settlers grow to hate nature. Should we present as a group, or should I go alone?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8081 /* ~I would be honored to come with you. Join my group and we shall leave immediately.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #8082 /* ~I do not have room for you in my group. I will make the challenge myself in your stead.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 8 7 even though they appear after this state */
~True()
~ THEN BEGIN 6 // from:
  SAY #8083 /* ~Yes, I think she would be honored, as any druid should be. Go to Faldorn to challenge. All will become clear after that. Do you wish me to come as well?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8089 /* ~I do not have room for you in my group. Jaheira can make the challenge in your stead though.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 8 // from:
  SAY #9065 /* ~Perhaps it grew tiresome, just as your company has, and whispering "Cernd," she sipped hemlock-laced wine... or perhaps I pushed her down the stairs. Take your pick.~ */
  IF ~~ THEN EXIT
END
