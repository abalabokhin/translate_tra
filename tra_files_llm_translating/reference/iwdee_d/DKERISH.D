// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKERISH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKERISH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4000 /* ~I greet you. I am Kerish, leader of the salamanders... Who are you?~ */
  IF ~~ THEN REPLY #9053 /* ~I am a simple traveler.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 2
  IF ~~ THEN REPLY #9055 /* ~An adventurer.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 3
  IF ~~ THEN REPLY #9056 /* ~Me? I am an explorer who chanced upon this place.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 4
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #9054 /* ~You have returned. What can I do for you?~ */
  IF ~~ THEN REPLY #148 /* ~I have some questions for you.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 6
  IF ~  Global("Get_Key","GLOBAL",3)
Global("Got_KeyDug","GLOBAL",0)
~ THEN REPLY #9058 /* ~I want that key that unlocks the exit to the surface.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 19
  IF ~  Global("Kill_Vera","GLOBAL",1)
~ THEN REPLY #9059 /* ~I said I would think about your request to kill the slave leader. I have decided to do it.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",3)
SetGlobal("Kerish_Talk","GLOBAL",0)
AddJournalEntry(4680,QUEST)
~ GOTO 21
  IF ~  Global("Kill_Vera","GLOBAL",2)
~ THEN REPLY #9060 /* ~I have changed my mind about killing the slave leader for you—I'll do it.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",3)
SetGlobal("Kerish_Talk","GLOBAL",0)
AddJournalEntry(4680,QUEST)
~ GOTO 21
  IF ~  Global("Kill_Vera","GLOBAL",3)
~ THEN REPLY #9061 /* ~You asked me to kill the slave leader for you.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 22
  IF ~  Global("Return_Slaves","GLOBAL",1)
~ THEN REPLY #9062 /* ~Earlier you asked me to return the slaves to you or slay them. I have decided to do it.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",3)
SetGlobal("Kerish_Talk","GLOBAL",0)
AddJournalEntry(4649,QUEST)
~ GOTO 21
  IF ~  Global("Return_Slaves","GLOBAL",2)
~ THEN REPLY #9063 /* ~I have changed my mind about returning the slaves to you or slaying them—I'll do it.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",3)
SetGlobal("Kerish_Talk","GLOBAL",0)
AddJournalEntry(4649,QUEST)
~ GOTO 21
  IF ~  Global("Return_Slaves","GLOBAL",3)
~ THEN REPLY #9064 /* ~You asked me to either return the slaves to you or slay them.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ GOTO 27
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ DO ~SetGlobal("Kerish_Talk","GLOBAL",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #9069 /* ~A traveler...? Forgive me, but I doubt you are a traveler. No simple vagabond could journey here unscathed... No, you are more than you seem. A spy, perhaps? Come to check on me? Yes... he has been known to hire those of your race. Why has he sent you?~ */
  IF ~~ THEN REPLY #9070 /* ~I *am* a traveler. However, if you choose to believe otherwise...~ */ GOTO 5
  IF ~~ THEN REPLY #9071 /* ~Who is it that you think I work for, Kerish?~ */ GOTO 25
  IF ~~ THEN REPLY #9072 /* ~I simply want to be allowed to look around.~ */ GOTO 18
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #9073 /* ~An adventurer...? Forgive me, but I doubt you are an adventurer. No seeker of fortune could journey here unscathed... No, you are more than you seem. A spy, perhaps? Come to check on me? Yes... he has been known to hire those of your race. Why has he sent you?~ */
  IF ~~ THEN REPLY #9074 /* ~I *am* an adventurer. However, if you choose to believe otherwise...~ */ GOTO 5
  IF ~~ THEN REPLY #9071 /* ~Who is it that you think I work for, Kerish?~ */ GOTO 25
  IF ~~ THEN REPLY #9072 /* ~I simply want to be allowed to look around.~ */ GOTO 18
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #9077 /* ~An explorer...? Forgive me, but I doubt you are an explorer. No seeker of the unknown could journey here unscathed... No, you are more than you seem. A spy, perhaps? Come to check on me? Yes... he has been known to hire those of your race. Why has he sent you?~ */
  IF ~~ THEN REPLY #9078 /* ~I *am* an explorer. However, if you choose to believe otherwise...~ */ GOTO 5
  IF ~~ THEN REPLY #9071 /* ~Who is it that you think I work for, Kerish?~ */ DO ~AddJournalEntry(9081,INFO)
~ GOTO 25
  IF ~~ THEN REPLY #9072 /* ~I simply want to be allowed to look around.~ */ GOTO 18
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0 25.0
  SAY #9082 /* ~Very well... Play your game of deception, but know you this: I know your master. In time, I will have an answer. If not from you, then him. So tell me, why are you here?~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ GOTO 6
  IF ~~ THEN REPLY #9072 /* ~I simply want to be allowed to look around.~ */ GOTO 18
END

IF ~~ THEN BEGIN 6 // from: 1.0 5.0 7.0 8.1 9.0 11.1 16.0 17.0 26.1
  SAY #9084 /* ~Then ask.~ */
  IF ~~ THEN REPLY #9085 /* ~Who are you again?~ */ GOTO 7
  IF ~~ THEN REPLY #1500 /* ~What are you doing here?~ */ GOTO 8
  IF ~~ THEN REPLY #9087 /* ~I have come seeking the one in charge.~ */ DO ~SetGlobal("Joril_Kill_Dad","GLOBAL",1)
AddJournalEntry(34265,INFO)
~ GOTO 10
  IF ~  Global("Kill_Vera","GLOBAL",0)
~ THEN REPLY #9088 /* ~Why are there dead bodies strewn about here?~ */ DO ~AddJournalEntry(2071,INFO)
~ GOTO 12
  IF ~  Global("Get_Key","GLOBAL",3)
Global("Got_KeyDug","GLOBAL",0)
~ THEN REPLY #9089 /* ~I want that key that unlocks the exit to the surface.~ */ GOTO 19
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 18
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #9093 /* ~I am Kerish, leader of the salamanders... as you well know.~ */
  IF ~~ THEN REPLY #9094 /* ~I have some other questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #9096 /* ~What do you mean? I am awaiting orders as instructed and nothing else... Why do you ask? Has someone reported otherwise? Am I suspected of something?~ */
  IF ~~ THEN REPLY #9097 /* ~You seem nervous. Why?~ */ GOTO 9
  IF ~~ THEN REPLY #9098 /* ~No, I have some more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #9100 /* ~Of course I am nervous. I know who you serve and therefore have good reason to be. Can we get on with your questioning?~ */
  IF ~~ THEN REPLY #9101 /* ~Yes, I do have more questions.~ */ GOTO 6
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 10 // from: 6.2
  SAY #9109 /* ~Ah... I see... Well, Kreg Frostbeard is dead. His son, Joril, now rules... I did nothing to aid the son in killing his father, I assure you...~ */
  IF ~~ THEN REPLY #9110 /* ~Why should I care if you aided Joril in the killing?~ */ DO ~SetGlobal("Fool_Joril","GLOBAL",1)
AddJournalEntry(16526,INFO)
~ GOTO 26
  IF ~~ THEN REPLY #9111 /* ~Very well. Where can I find Joril?~ */ GOTO 11
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 11 // from: 10.1 26.0
  SAY #9113 /* ~In the ice caverns to the southwest, of course. The fool sits upon his father's throne with impudence. Seek him there.~ */
  IF ~~ THEN REPLY #9114 /* ~You deny aiding Joril in the killing of his father. Why should I care if you did?~ */ DO ~SetGlobal("Fool_Joril","GLOBAL",1)
AddJournalEntry(16526,INFO)
~ GOTO 26
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 6.3
  SAY #9117 /* ~The slaves... they revolted. We had to slay most of them, but a few managed to escape to the level below.~ */
  IF ~~ THEN REPLY #9118 /* ~How did they manage to escape you?~ */ DO ~AddJournalEntry(19364,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #9120 /* ~The room below suddenly became too hot to bear. We had to flee back here or perish. In the confusion that followed, the slaves bolted for the stairs. A few made it... but their "freedom" will not last long. They are trapped down there.~ */
  IF ~~ THEN REPLY #9121 /* ~Trapped? How so?~ */ DO ~AddJournalEntry(20867,QUEST)
~ GOTO 14
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #9123 /* ~The exit to the surface is locked, so they have nowhere to run to. Also, they have no supplies nor do they have the means to gather any since I have trolls patrolling the glacier... Eventually they will starve or return to us. All we have to do is wait... Hmm. It occurs to me that I could use your aid in this matter.~ */
  IF ~~ THEN REPLY #9124 /* ~What is it that you think I can do for you?~ */ GOTO 15
  IF ~~ THEN REPLY #16044 /* ~Those trolls you mentioned attacked me on the way here.~ */ GOTO 30
  IF ~~ THEN REPLY #9095 /* ~I must be going. Farewell for now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 14.0 30.0
  SAY #9126 /* ~The slaves are of no consequence to me—they will return to us, or they will die. However... the leader of this revolt has made me look bad in the eyes of my people. For this, he must pay. Go to these slaves and gain their confidence. Once you gain that confidence, find their leader and slay him.~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #9127 /* ~Very well, I will do it. It sounds like fun.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",3)
AddJournalEntry(20179,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #9128 /* ~No, I will not do your dirty work.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",2)
AddJournalEntry(11854,INFO)
~ GOTO 17
  IF ~~ THEN REPLY #9129 /* ~I will consider it.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",1)
AddJournalEntry(19284,INFO)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #9130 /* ~Then I will be in your debt. Go now. Perform this deed and then return to me.~ */
  IF ~~ THEN REPLY #9131 /* ~Very well, but I have more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #9132 /* ~Then I will say farewell.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 15.1 15.2
  SAY #9133 /* ~Very well, take some time to think about this. Come to me if you change your mind.~ */
  IF ~~ THEN REPLY #9131 /* ~Very well, but I have more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #9132 /* ~Then I will say farewell.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 2.2 3.2 4.2 5.1 6.5 7.1 8.2 9.1 10.2 11.2 12.1 13.1 14.2 16.1 17.1 20.0 30.1
  SAY #9137 /* ~Very well, you are my guest. Feel free to look around. You will find nothing out of place here.~ */
  IF ~~ THEN REPLY #9140 /* ~Then I will say farewell for now.~ */ DO ~SetGlobal("Kerish_Look","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 1.1 6.4
  SAY #9142 /* ~I have the key you speak of, but I am reluctant to give it up. There are circumstances that...~ */
  IF ~~ THEN REPLY #9143 /* ~Yes, I am aware of the slaves. I will take precautions to prevent their escape.~ */ DO ~GiveItem("KeyDug",LastTalkedToBy)
AddJournalEntry(15762,INFO)
~ GOTO 20
  IF ~~ THEN REPLY #9146 /* ~I am aware of the slave issue. Trust me to handle the situation properly.~ */ DO ~GiveItem("KeyDug",LastTalkedToBy)
AddJournalEntry(15762,INFO)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1
  SAY #9147 /* ~Very well. See that you do. If those slaves escape, I will hold you personally responsible. Here is the key.~ */
  IF ~~ THEN REPLY #9148 /* ~Thank you. I must be going now. Farewell.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,9051)
SetGlobal("Got_KeyDug","GLOBAL",1)
~ GOTO 18
END

IF ~~ THEN BEGIN 21 // from: 1.2 1.3 1.5 1.6
  SAY #9149 /* ~Then I will be in your debt. Go now. Perform this deed and then return to me.~ */
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 1.4
  SAY #9151 /* ~Yes. Have you performed this task?~ */
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",1)
~ THEN REPLY #9152 /* ~Yes. It was a woman named Vera. She is dead.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",4)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,9050)
AddJournalEntry(23552,QUEST_DONE)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
EraseJournalEntry(18699)
~ GOTO 23
  IF ~  Global("SPRITE_IS_DEADHeard_Vera","GLOBAL",1)
~ THEN REPLY #9154 /* ~I have spoken with the slaves as you asked. They say that their leader died in the escape attempt.~ */ DO ~SetGlobal("Kill_Vera","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,9050)
AddJournalEntry(20469,QUEST_DONE)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
EraseJournalEntry(18699)
~ GOTO 24
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",0)
~ THEN REPLY #9156 /* ~Not yet. I just wanted to let you know that I am still working on it. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #9157 /* ~You have done well. By acting under my command you have restored my honor in the eyes of my people. You have my gratitude.~ */
  IF ~~ THEN REPLY #9160 /* ~It was a pleasure. Is there another matter I can help you with?~ */ GOTO 28
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #9161 /* ~Hmm. Very well... The slaves have enjoyed their freedom long enough. Bring them here before me or slay them. I care not which.~ */
  IF ~~ THEN REPLY #9162 /* ~I will go to the slaves and tell them you want them to return. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",3)
AddJournalEntry(16319,QUEST)
~ EXIT
  IF ~~ THEN REPLY #9163 /* ~I will do nothing of the sort. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",2)
AddJournalEntry(15707,INFO)
~ EXIT
  IF ~~ THEN REPLY #9164 /* ~I will think about it. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",1)
AddJournalEntry(15739,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 2.1 3.1 4.1
  SAY #9165 /* ~Marketh would be my guess. Would you care to confirm that belief?~ */
  IF ~~ THEN REPLY #9166 /* ~No, not really. Believe what you will...~ */ GOTO 5
END

IF ~~ THEN BEGIN 26 // from: 10.0 11.0
  SAY #9167 /* ~Hmph. It is well known that the *master* chooses his lieutenants himself. Joril's actions could be deemed... treason. I want it understood by you and your master that I had no part in the matter...~ */
  IF ~~ THEN REPLY #9168 /* ~Point taken. Where can I find Joril?~ */ GOTO 11
  IF ~~ THEN REPLY #9169 /* ~Very well, let me ask you something else.~ */ GOTO 6
END

IF ~~ THEN BEGIN 27 // from: 1.7
  SAY #9170 /* ~Yes... I see no slaves with you. Have you slain them instead?~ */
  IF ~  Global("SPRITE_IS_DEADGareth","GLOBAL",1)
~ THEN REPLY #9171 /* ~Yes. They preferred death to returning here.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",4)
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,9052)
AddJournalEntry(34315,QUEST_DONE)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
EraseJournalEntry(18699)
~ GOTO 29
  IF ~  Global("SPRITE_IS_DEADGareth","GLOBAL",0)
~ THEN REPLY #9172 /* ~Not yet. I just wanted to let you know that I am still working on it. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 23.0
  SAY #9173 /* ~Hmm. Yes... The slaves have enjoyed their freedom long enough. Bring them here before me or slay them. I care not which.~ */
  IF ~~ THEN REPLY #9162 /* ~I will go to the slaves and tell them you want them to return. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",3)
AddJournalEntry(16319,QUEST)
~ EXIT
  IF ~~ THEN REPLY #9163 /* ~I will do nothing of the sort. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",2)
AddJournalEntry(15707,INFO)
~ EXIT
  IF ~~ THEN REPLY #9164 /* ~I will think about it. Farewell.~ */ DO ~SetGlobal("Return_Slaves","GLOBAL",1)
AddJournalEntry(15739,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0
  SAY #9176 /* ~You have done well. You have my gratitude.~ */
  IF ~~ THEN REPLY #9177 /* ~It was a pleasure. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 14.1
  SAY #16045 /* ~My apologies. They are not the most intelligent or observant of creatures. It is possible that they mistook you for an escaped slave.~ */
  IF ~~ THEN REPLY #16046 /* ~I see... You mentioned needing my help. What is it that you think I can do for you?~ */ GOTO 15
  IF ~~ THEN REPLY #16047 /* ~I will be going now. Farewell.~ */ GOTO 18
END
