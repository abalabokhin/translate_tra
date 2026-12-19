// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRFILLI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRFILLI~

IF ~  Global("OHR_Fillis_Talk","OH4210",1)
GlobalLT("OHR_TOB_PLOT","GLOBAL",9)
~ THEN BEGIN 0 // from:
  SAY #82720 /* ~Ah! Who are you? How did you get in here?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #82721 /* ~My name's <CHARNAME>. I'm here to free you.~ */ DO ~SetGlobal("OHR_Fillis_Talk","OH4210",2)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 1
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #82721 /* ~My name's <CHARNAME>. I'm here to free you.~ */ DO ~SetGlobal("OHR_Fillis_Talk","OH4210",2)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 4
  IF ~  See("OHRCUDDY")
~ THEN REPLY #82722 /* ~You mean you didn't know about the secret passage? I thought everyone knew about the secret passage.~ */ DO ~SetGlobal("OHR_Fillis_Talk","OH4210",2)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXTERN ~OHRCUDDY~ 12
  IF ~~ THEN REPLY #82723 /* ~What matters is what I intend to do now that I've arrived. Stand aside; I've Sharrans to slay.~ */ DO ~SetGlobal("OHR_Fillis_Talk","OH4210",2)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #82724 /* ~Our freedom means nothing while the Sharrans hold Deepstone.~ */
  IF ~  See("OHRCUDDY")
~ THEN EXTERN ~OHRCUDDY~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82726 /* ~Deepdug? I thought you dead.~ */
  IF ~~ THEN REPLY #82727 /* ~The Sharrans think your spirit dead. Let's show them otherwise.~ */ EXTERN ~OHRKILLI~ 1
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82728 /* ~Give it a little time. Very little. I'm thinking an hour, at the outside.~ */ EXTERN ~RASAA25J~ 231
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82728 /* ~Give it a little time. Very little. I'm thinking an hour, at the outside.~ */ EXTERN ~OHRKILLI~ 0
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82729 /* ~He may be soon, but he'll not die alone.~ */ EXTERN ~RASAA25J~ 232
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82729 /* ~He may be soon, but he'll not die alone.~ */ EXTERN ~OHRKILLI~ 0
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #82739 /* ~You're going to get us killed, you damn fool!~ */
  IF ~~ THEN EXTERN ~OHRKILLI~ 2
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #82740 /* ~Free us? You're going to get us killed, you damn fool!~ */
  IF ~~ THEN EXTERN ~OHRKILLI~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82758 /* ~Not exactly a subtle strategy, is it?~ */
  IF ~~ THEN REPLY #82759 /* ~You have a better one?~ */ EXTERN ~OHRKILLI~ 10
  IF ~~ THEN REPLY #82760 /* ~I've had my fill of subtlety.~ */ GOTO 6
  IF ~~ THEN REPLY #82761 /* ~Subtlety's for Alorgoth and his ilk.~ */ EXTERN ~OHRCUDDY~ 10
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #82762 /* ~Get ready to make room for dessert, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXTERN ~OHRKILLI~ 11
  IF ~  IfValidForPartyDialogue("IMOEN2")
~ THEN EXTERN ~IMOEN25J~ 36
END

IF ~  Global("OHR_Fillis_Talk","OH4210",2)
GlobalLT("OHR_TOB_PLOT","GLOBAL",9)
~ THEN BEGIN 7 // from:
  SAY #94879 /* ~Keep yer voice down, you'll be heard!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHR_TOB_PLOT","GLOBAL",8)
~ THEN BEGIN 8 // from:
  SAY #94880 /* ~Ye're back! I knew ye had it in ye!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #82772 /* ~Brightaxe be with you.~ */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(93960,INFO)
StartCutSceneMode()
StartCutScene("OHRCUT51")
~ EXIT
END
