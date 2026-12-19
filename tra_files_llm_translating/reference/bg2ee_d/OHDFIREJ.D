// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDFIREJ.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDFIREJ~

IF ~  NumTimesTalkedToGT(0)
Global("OHD_ATTACK_COLIN","OH5000",0)
~ THEN BEGIN 0 // from:
  SAY #74765 /* ~I think this would perhaps be a good time to mention my honorarium is nonrefundable.~ [OH74765] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #74766 /* ~These two can't get married! I'm carrying Colin's child!~ */ EXTERN ~OHDCOLIN~ 0
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #74766 /* ~These two can't get married! I'm carrying Colin's child!~ */ EXTERN ~OHDBRIDE~ 5
  IF ~~ THEN REPLY #74767 /* ~Bollard Firejaw! I've seen better priests begging for change on street corners! Let's see if you're a better fighter!~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #74768 /* ~Dorn? This is your party. How do you suggest we proceed?~ */ EXTERN ~DORNJ~ 3
  IF ~~ THEN REPLY #74769 /* ~Wait, this isn't the Longfellow-Harle wedding. Sorry, ignore us, made a mistake.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #74786 /* ~You'll pay for this blasphemy!~ [OH74786] */
  IF ~~ THEN DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 0.4
  SAY #74787 /* ~Who are you? Whose vile presence befouls this house of Torm?~ [OH74787] */
  IF ~~ THEN REPLY #74788 /* ~My name is <CHARNAME>, and my presence is the least of the things I'll befoul Torm's house with this day.~ */ GOTO 3
  IF ~~ THEN REPLY #74789 /* ~My name will be of little use where you're going.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #74790 /* ~How dare you turn a temple of the Radiant Heart into a scene of chaos and carnage?~ [OH74790] */
  IF ~~ THEN REPLY #74791 /* ~How do I dare? Reluctantly. But effectively, you must admit.~ */ GOTO 8
  IF ~~ THEN REPLY #74792 /* ~Oh, please. Like no blood's been shed in Torm's name before.~ */ GOTO 4
  IF ~~ THEN REPLY #74793 /* ~Enthusiastically! Let me show you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #74794 /* ~Let your blood be added to it, foul one!~ [OH74794] */
  IF ~~ THEN DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
~ EXIT
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 303
END

IF ~~ THEN BEGIN 5 // from:
  SAY #74796 /* ~Foul despoiler! You think I fear the likes of you?~ [OH74796] */
  IF ~~ THEN EXTERN ~DORNJ~ 304
END

IF ~~ THEN BEGIN 6 // from:
  SAY #74798 /* ~Everyone stand aside. Give me room to teach this blackguard the folly of crossing the Radiant Heart.~ [OH74798] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohdcut01")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #74799 /* ~Treacherous half-orc! Your perfidy is boundless!~ [OH74799] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohdcut01")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #74800 /* ~Your blasphemy cannot go unanswered. For Torm!~ [OH74800] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohdcut01")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.2
  SAY #74801 /* ~Show me what you've got. Those who stand for Torm need fear no evil.~ [OH74801] */
  IF ~~ THEN DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
~ EXIT
END

IF ~  Global("OHD_ATTACK_COLIN","OH5000",2)
~ THEN BEGIN 10 // from:
  SAY #91119 /* ~Stop! Cease this madness!~ [OH91119] */
  IF ~~ THEN REPLY #91128 /* ~Very well.~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",3)
~ EXTERN ~DORNJ~ 305
  IF ~  IfValidForPartyDialogue("IMOEN2")
~ THEN REPLY #91130 /* ~Yes! This is lunacy! Poor, poor Colin—you were too beautiful for this oh so cruel world.~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",3)
~ EXTERN ~IMOEN2J~ 57
  IF ~  IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("IMOEN2")
~ THEN REPLY #91130 /* ~Yes! This is lunacy! Poor, poor Colin—you were too beautiful for this oh so cruel world.~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",3)
~ EXTERN ~DORNJ~ 305
  IF ~~ THEN REPLY #91132 /* ~We're just getting started, priest.~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",3)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.3
  SAY #91124 /* ~Defiler! Kill them!~ [OH91124] */
  IF ~~ THEN DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #91127 /* ~Everyone stand aside. I shall deal with this malefactor.~ [OH91127] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohdcut01")
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 13 // from:
  SAY #74750 /* ~Dearly beloved...~ [OH74750] */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~OHDBFATH~ 1
END

IF ~~ THEN BEGIN 14 // from:
  SAY #74752 /* ~...and Colin, we are gathered here today in the eyes of Torm to join this man...~ [OH74752] */
  IF ~~ THEN EXTERN ~OHDBFATH~ 2
END

IF ~~ THEN BEGIN 15 // from:
  SAY #74754 /* ~...and this woman in holy matrimony.~ [OH74754] */
  IF ~~ THEN EXTERN ~OHDBRIDE~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #74796 /* ~Foul despoiler! You think I fear the likes of you?~ [OH74796] */
  IF ~~ THEN EXTERN ~DORNJ~ 4
END

IF ~~ THEN BEGIN 17 // from:
  SAY #74798 /* ~Everyone stand aside. Give me room to teach this blackguard the folly of crossing the Radiant Heart.~ [OH74798] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohdcut01")
~ EXIT
END
