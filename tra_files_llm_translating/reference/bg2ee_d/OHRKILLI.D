// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRKILLI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRKILLI~

IF ~~ THEN BEGIN 0 // from: 1.0 7.3 9.0
  SAY #82733 /* ~So what's the plan?~ */
  IF ~  See("OHRCUDDY")
~ THEN REPLY #82734 /* ~You and Cuddy know the clanhold better than I. What do you suggest?~ */ GOTO 11
  IF ~~ THEN REPLY #82735 /* ~The Sharrans don't know we're here yet. We'll take as many of them out quietly before they realize we're here.~ */ GOTO 11
  IF ~~ THEN REPLY #82736 /* ~Find a Sharran. Kill a Sharran. Find another. Repeat until they all lie dead or flee.~ */ EXTERN ~OHRFILLI~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82738 /* ~We're with you.~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82741 /* ~Pull yourself together, Fillis! This is the chance we've been waiting for.~ */
  IF ~~ THEN REPLY #82742 /* ~Fight with me to liberate your home.~ */ GOTO 5
  IF ~~ THEN REPLY #82743 /* ~Yes! This is your chance! Uh, to do what, precisely?~ */ GOTO 4
  IF ~~ THEN REPLY #82744 /* ~The halls of Deepstone will run red with the blood of the Dark Moon this <DAYNIGHTALL>.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #82745 /* ~What're you saying?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #82746 /* ~We've a way out of the mountain the Sharrans don't know about. What do you think we're going to do?~ */
  IF ~~ THEN GOTO 5
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 230
  IF ~  !IfValidForPartyDialogue("RASAAD")
See("OHRCUDDY")
~ THEN REPLY #82728 /* ~Give it a little time. Very little. I'm thinking an hour, at the outside.~ */ EXTERN ~OHRCUDDY~ 6
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #82747 /* ~Fight the Sharrans when you've shown us a way out? You're mad, <PRO_SIRMAAM>.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 230
  IF ~  !IfValidForPartyDialogue("RASAAD")
See("OHRCUDDY")
~ THEN REPLY #82728 /* ~Give it a little time. Very little. I'm thinking an hour, at the outside.~ */ EXTERN ~OHRCUDDY~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #82749 /* ~There are too many of them. We must flee.~ */
  IF ~  See("OHRCUDDY")
~ THEN EXTERN ~OHRCUDDY~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #82751 /* ~Cuddy? I thought you were dead.~ */
  IF ~~ THEN REPLY #82752 /* ~The Dark Moon thinks Clan Deepstone dead, or as good as. Today, they learn how wrong they are.~ */ GOTO 9
  IF ~  See("OHRCUDDY")
~ THEN REPLY #82753 /* ~Give it an hour or two.~ */ EXTERN ~OHRCUDDY~ 7
  IF ~  IfValidForPartyDialogue("RASAAD")
See("OHRCUDDY")
~ THEN REPLY #82754 /* ~The Sharrans will soon wish he were.~ */ EXTERN ~RASAA25J~ 232
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82728 /* ~Give it a little time. Very little. I'm thinking an hour, at the outside.~ */ GOTO 0
END

IF ~~ THEN BEGIN 8 // from:
  SAY #82756 /* ~All right, Cuddy. You've made your point. We're with you.~ */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(93961,INFO)
StartCutSceneMode()
StartCutScene("OHRCUT06")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #82757 /* ~All right. We're with you.~ */
  IF ~~ THEN GOTO 0
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 232
END

IF ~~ THEN BEGIN 10 // from:
  SAY #82763 /* ~I might.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 0.0 0.1 10.0
  SAY #82765 /* ~The Sharrans hold *dozens* of our kinsmen in the mines. We can use the dumbwaiter to get you down there.~ */
  IF ~  See("OHRCUDDY")
~ THEN DO ~SetGlobal("OHR_DUMBWAITER","GLOBAL",1)
~ EXTERN ~OHRCUDDY~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #82773 /* ~You'll find an abundance of those throughout the clanhold.~ */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(93961,INFO)
StartCutSceneMode()
StartCutScene("OHRCUT06")
~ EXIT
END

IF ~  Global("OHR_Fillis_Talk","OH4210",2)
GlobalLT("OHR_TOB_PLOT","GLOBAL",9)
~ THEN BEGIN 13 // from:
  SAY #94881 /* ~I'll be caving in skulls alongside you when you make the call!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHR_TOB_PLOT","GLOBAL",8)
~ THEN BEGIN 14 // from:
  SAY #94882 /* ~Come back for some special stew some time. It'll, ah, take a while.~ */
  IF ~~ THEN EXIT
END
