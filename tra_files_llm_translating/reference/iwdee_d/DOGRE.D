// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DOGRE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOGRE~

IF ~  NumberOfTimesTalkedTo(0)
!Global("Ghereg_Head","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #1024 /* ~Head hurt! Why you make Ghereg's head hurt, skinny people?~ */
  IF ~~ THEN REPLY #1025 /* ~Your head? I'm not doing anything to make your head hurt.~ */ DO ~SetGlobal("Ghereg_Head","GLOBAL",1)
AddJournalEntry(5073,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #1026 /* ~What's wrong with your head?~ */ DO ~SetGlobal("Ghereg_Head","GLOBAL",1)
AddJournalEntry(5055,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #1027 /* ~We make your head hurt because you're a big dummy. Ha ha!~ */ DO ~SetGlobal("Ghereg_Head","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #1029 /* ~It looks like I've come at a bad time. Farewell.~ */ DO ~SetGlobal("Ghereg_Head","GLOBAL",1)
AddJournalEntry(5058,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1030 /* ~Why it hurt then? Why? Why?! Ooooh. Ghereg want to pound head through walls make pain go away.~ */
  IF ~~ THEN REPLY #1031 /* ~You know, Ghereg, I don't think that's a very good idea.~ */ GOTO 4
  IF ~~ THEN REPLY #1032 /* ~What's wrong with your head, Ghereg?~ */ GOTO 2
  IF ~~ THEN REPLY #1033 /* ~I think that's an excellent idea, Ghereg. Hitting your head against the wall *as hard as you can* will certainly make the pain go away. It's an old Reghedmen barbarian remedy. Try it, you'll see!~ */ GOTO 3
  IF ~~ THEN REPLY #1034 /* ~Don't be an idiot. You can't make your head feel better by pounding it against a wall.~ */ GOTO 3
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #1035 /* ~Ghereg, I suggest you leave this area as soon as possible. If you or your kin attempt to harm any of the residents of this pass, I will have to take action against you.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #1036 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~  !Class(LastTalkedToBy,DRUID)
!Class(LastTalkedToBy,FIGHTER_DRUID)
Global("Ghereg_Head","GLOBAL",2)
~ THEN REPLY #1037 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~~ THEN REPLY #1038 /* ~Well then... I think I'll just leave you to your malady. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #1039 /* ~No know. Walk here from my cave. Need to answer call. Now cannot, and the head! It hurts! Ghereg want to pound head against wall to make head okay.~ */
  IF ~~ THEN REPLY #1040 /* ~You know, Ghereg, I don't think that's a very good idea.~ */ GOTO 4
  IF ~~ THEN REPLY #1041 /* ~I think that's an excellent idea, Ghereg. Hitting your head against the wall *as hard as you can* will certainly make the pain go away. It's an old Reghedmen barbarian remedy. Try it, you'll see!~ */ GOTO 3
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #1042 /* ~Ghereg, I suggest you leave this area as soon as possible. If you or your kin attempt to harm any of the residents of this pass, I will have to take action against you.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #1043 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~  !Class(LastTalkedToBy,DRUID)
!Class(LastTalkedToBy,FIGHTER_DRUID)
Global("Ghereg_Head","GLOBAL",2)
~ THEN REPLY #1044 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~~ THEN REPLY #1045 /* ~You can't pound your head against the wall to make it feel better, you stupid oaf.~ */ GOTO 3
  IF ~~ THEN REPLY #1046 /* ~Hmmm. I think I'll leave you alone now, Ghereg. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 1.3 2.1 2.5 6.2
  SAY #1054 /* ~Ha ha. No funny. Ghereg head hurt. You insult me. Now Ghereg make your head hurt. *That* funny.~ */
  IF ~~ THEN REPLY #1055 /* ~Uh...~ */ DO ~AddJournalEntry(5057,QUEST_DONE)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #1059 /* ~Hmm. Maybe you right. No know what to do.~ */
  IF ~~ THEN REPLY #1060 /* ~Good luck, Ghereg... I guess.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.5 1.6 2.3 2.4 6.0 6.1
  SAY #1061 /* ~That fix head? I give thanks. I go make head better now.~ */
  IF ~~ THEN REPLY #1062 /* ~Good luck, Ghereg.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
!Global("Ghereg_Head","GLOBAL",3)
~ THEN BEGIN 6 // from:
  SAY #1063 /* ~Ow! You here again? Head still hurt!~ */
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #1064 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~  !Class(LastTalkedToBy,DRUID)
!Class(LastTalkedToBy,FIGHTER_DRUID)
Global("Ghereg_Head","GLOBAL",2)
~ THEN REPLY #1067 /* ~Ghereg, gather the red and purple frostberries that grow near hot springs. Mash them into a paste and eat them with boiled tundra grasses. That will make your head stop hurting. The remedy actually only works for ogres.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6258)
SetGlobal("Ghereg_Head","GLOBAL",3)
AddJournalEntry(5060,QUEST_DONE)
EraseJournalEntry(5055)
EraseJournalEntry(5073)
EraseJournalEntry(5058)
~ GOTO 5
  IF ~~ THEN REPLY #1068 /* ~Too bad, you whiny baby.~ */ GOTO 3
  IF ~~ THEN REPLY #1069 /* ~Hmmm. I think I'll leave you alone now, Ghereg. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.4 2.2
  SAY #1070 /* ~No can leave! Head hurt! Head hurt!~ */
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #1071 /* ~Ghereg, as a ranger, it is my responsibility to protect this pass from those who would harm its residents. I know that you and your kin don't belong here. From the damage you've done to this tower, I can tell you're in a violent state of mind. I'll try to find a way to fix your problem. Until then, stay here and do harm to no one. Farewell.~ */ EXIT
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #1072 /* ~It is my duty as a soldier of faith to fight darkness wherever I find it. You are a threat to this valley and its people. Your dark aura reveals your true nature as the summer sun reveals god's world. Farewell, evil-doer.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #1084 /* ~I'll be watching you. Farewell.~ */ EXIT
END
