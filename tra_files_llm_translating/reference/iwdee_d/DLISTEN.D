// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLISTEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLISTEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16943 /* ~What you want?~ */
  IF ~~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",1)
AddJournalEntry(16940,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 9 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #16949 /* ~You again. What you want this time?~ */
  IF ~~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",1)
AddJournalEntry(16940,QUEST)
~ GOTO 2
  IF ~  Global("Hear_Noise","GLOBAL",1)
~ THEN REPLY #16950 /* ~You mentioned hearing something down the hall earlier.~ */ GOTO 8
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #16952 /* ~Sometimes I hear noise down hall. I go look but nothing there. I not know what going on. I worried.~ */
  IF ~~ THEN REPLY #16953 /* ~This is an old building. It could be settling and that is what you hear.~ */ GOTO 3
  IF ~~ THEN REPLY #16954 /* ~Would you like me to take a look? Maybe I will find something.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",3)
AddJournalEntry(34217,QUEST)
~ GOTO 4
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16956 /* ~Oh. There is a woman hiding down there. It is she that you hear moving around.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16941)
AddJournalEntry(34211,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 5
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16957 /* ~I have been down there. I found nothing that should concern you. You worry for nothing.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16942)
AddJournalEntry(34207,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 7
  IF ~~ THEN REPLY #16958 /* ~I see. Well, farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 8.3
  SAY #16959 /* ~Yes... Could be but I not know...~ */
  IF ~~ THEN REPLY #16954 /* ~Would you like me to take a look? Maybe I will find something.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",3)
AddJournalEntry(34217,QUEST)
~ GOTO 4
  IF ~~ THEN REPLY #16960 /* ~I would not worry about it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0 8.2
  SAY #16962 /* ~Yes. You look. You come back tell me what you find. I wait here.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 6.0 8.0
  SAY #16964 /* ~Woman hiding? Escaped slave! I kill!~ */
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",1)
~ THEN REPLY #17755 /* ~She is already dead. You have nothing to worry about now.~ */ GOTO 10
  IF ~  !Global("SPRITE_IS_DEADVera","GLOBAL",1)
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~SetGlobal("Betray_Vera","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  Global("Hear_Noise","GLOBAL",3)
~ THEN BEGIN 6 // from:
  SAY #16965 /* ~You back. You find what make noise?~ */
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16956 /* ~Oh. There is a woman hiding down there. It is she that you hear moving around.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16941)
AddJournalEntry(34211,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 5
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16957 /* ~I have been down there. I found nothing that should concern you. You worry for nothing.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16942)
AddJournalEntry(34207,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 7
  IF ~~ THEN REPLY #16984 /* ~I'm still looking. I'll come back when I've searched the area.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.3 6.1 8.1
  SAY #16968 /* ~Fine... I ignore. I not let it bother me. I thank you.~ */
  IF ~~ THEN REPLY #16971 /* ~You are welcome. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.1
  SAY #16972 /* ~Yes... I hear sound. I go look but nothing there. I not know what going on. I worried.~ */
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16956 /* ~Oh. There is a woman hiding down there. It is she that you hear moving around.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16941)
AddJournalEntry(34211,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 5
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #16957 /* ~I have been down there. I found nothing that should concern you. You worry for nothing.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,16942)
AddJournalEntry(34207,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ GOTO 7
  IF ~~ THEN REPLY #16954 /* ~Would you like me to take a look? Maybe I will find something.~ */ DO ~SetGlobal("Hear_Noise","GLOBAL",3)
~ GOTO 4
  IF ~~ THEN REPLY #16953 /* ~This is an old building. It could be settling and that is what you hear.~ */ GOTO 3
  IF ~~ THEN REPLY #16960 /* ~I would not worry about it. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Hear_Noise","GLOBAL",4)
~ THEN BEGIN 9 // from:
  SAY #16983 /* ~No need talk you now. Go away.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.0
  SAY #17756 /* ~Good... I worry no more. You go away.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END
