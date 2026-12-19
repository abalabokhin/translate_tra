// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSOTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSOTH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3995 /* ~My name is Soth. Is there something I can help you with?~ */
  IF ~~ THEN REPLY #9250 /* ~May I ask you some questions?~ */ GOTO 2
  IF ~~ THEN REPLY #9251 /* ~Not at this time. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #9252 /* ~Greetings. It's good to see you again. What can I help you with?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~  Global("Slaves_Free_1","GLOBAL",0)
Global("Bridge_Broken","GLOBAL",1)
Global("Got_BookEng","GLOBAL",0)
~ THEN REPLY #9318 /* ~There is a rope bridge near here in danger of collapsing. Could I learn to repair it using some of the books here?~ */ DO ~AddXP2DA("Level_11_Easy")
AddJournalEntry(34311,QUEST)
DisplayStringNoNameDlg(Myself,9240)
GiveItem("BookEng",LastTalkedToBy)
SetGlobal("Got_BookEng","GLOBAL",1)
~ GOTO 16
  IF ~  Global("Slaves_Free_1","GLOBAL",1)
Global("Bridge_Broken","GLOBAL",1)
Global("Got_BookEng","GLOBAL",0)
~ THEN REPLY #9318 /* ~There is a rope bridge near here in danger of collapsing. Could I learn to repair it using some of the books here?~ */ DO ~AddXP2DA("Level_11_Easy")
AddJournalEntry(34311,QUEST)
DisplayStringNoNameDlg(Myself,9240)
SetGlobal("Got_BookEng","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #8958 /* ~Nothing at this time, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 3.1 4.1 5.0 9.1 10.1 12.0 13.1 14.0 15.2 16.0 17.0
  SAY #9257 /* ~Certainly, what do you want to know?~ */
  IF ~~ THEN REPLY #9085 /* ~Who are you again?~ */ GOTO 3
  IF ~~ THEN REPLY #8587 /* ~What are you doing here?~ */ GOTO 6
  IF ~~ THEN REPLY #9264 /* ~How did you come to be here, Soth?~ */ GOTO 13
  IF ~~ THEN REPLY #9265 /* ~Have you examined most of the books here?~ */ DO ~AddJournalEntry(34301,INFO)
~ GOTO 15
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #9267 /* ~My name is Soth. No last name, just Soth.~ */
  IF ~~ THEN REPLY #9268 /* ~Why is that?~ */ GOTO 4
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #9271 /* ~It's a custom of my people. A man earns his last name rather than having it given to him. I haven't earned my name yet.~ */
  IF ~~ THEN REPLY #9272 /* ~Interesting custom. Where are you from?~ */ GOTO 5
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #9275 /* ~I hail from a small village outside of Auckney... Auckney's located at the other end of the Spine of the World mountains. Anyway, my village is a small place. I don't think it's made it on the maps yet...~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #9278 /* ~Well... I fancy myself to be a bit of a scholar, so I'm trying to go through some of these books and learn a bit about this place.~ */
  IF ~~ THEN REPLY #9279 /* ~Have you had any luck?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #9280 /* ~Yes. It's hard reading, but I've pieced a few things together.~ */
  IF ~~ THEN REPLY #9281 /* ~What have you learned?~ */ GOTO 8
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #9299 /* ~It seems that this entire complex is a temple dedicated to Dugmaren Brightmantle...~ */
  IF ~~ THEN REPLY #9300 /* ~I am not familiar with that name. Who is he?~ */ DO ~AddJournalEntry(34307,INFO)
~ GOTO 9
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #9301 /* ~Dugmaren... He is the dwarven god of scholars, inventors, and explorers.~ */ DO ~AddJournalEntry(34307,INFO)
~ GOTO 10
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
!Race(LastTalkedToBy,DWARF)
~ THEN REPLY #9302 /* ~If memory serves me right, he is the dwarven god of scholars, inventors, and explorers.~ */ DO ~AddJournalEntry(34307,INFO)
~ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #9303 /* ~From what I can gather he is the dwarven god of scholars, inventors, and explorers. He's not well known and frowned upon by some of the other gods. They consider him to be a bit... whimsical, I guess you'd say. Anyway, Dugmaren felt that the dwarves should get out and explore the world more.~ */
  IF ~~ THEN REPLY #9304 /* ~I see. What else can you tell me about this place?~ */ GOTO 11
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from: 8.1 8.2
  SAY #9306 /* ~Yes, quite right. He's not well known and frowned upon by some of the other gods. They consider him to be a bit... whimsical, I guess you'd say. Anyway, Dugmaren felt that the dwarves should get out and explore the world more.~ */
  IF ~~ THEN REPLY #9304 /* ~I see. What else can you tell me about this place?~ */ GOTO 11
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.0
  SAY #9308 /* ~A brilliant architect known as Alkonos the Visionary built this complex. He was a devout follower of Dugmaren and took offense that his deity had no formal temple. So, he petitioned the king and was granted permission to construct one. During the construction he became known as Alkonos the Mad.~ */
  IF ~~ THEN REPLY #9309 /* ~Why did they call him that?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #9310 /* ~Well, apparently most of the dwarves wanted to just bore a tunnel through this glacier and build a small temple in the mountain on the other side. Alkonos would hear nothing of it. Instead he began construction on a grandiose scale... and here is the result.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9311 /* ~If the dwarves thought him mad, why did they not stop him?~ */ GOTO 17
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 2.2
  SAY #9313 /* ~I was on my way from Auckney to Easthaven. Raiders waylaid the caravan I was with, and I was knocked unconscious. When I awoke, I was here.~ */
  IF ~~ THEN REPLY #9314 /* ~I have never heard of Auckney.~ */ GOTO 14
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #9317 /* ~Auckney's located at the other end of the Spine of the World mountains. It's a small place. I don't think it has made it on the maps yet...~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 2.3
  SAY #9321 /* ~Yes, I have. It didn't take as long as you would think because most of them are so damaged as to be unreadable. It's a shame too, because the few that are readable are excellent works on dwarven engineering.~ */
  IF ~  Global("Slaves_Free_1","GLOBAL",0)
Global("Bridge_Broken","GLOBAL",1)
Global("Got_BookEng","GLOBAL",0)
~ THEN REPLY #9318 /* ~There is a rope bridge near here in danger of collapsing. Could I learn to repair it using some of the books here?~ */ DO ~AddXP2DA("Level_11_Easy")
AddJournalEntry(34311,QUEST)
DisplayStringNoNameDlg(Myself,9240)
GiveItem("BookEng",LastTalkedToBy)
SetGlobal("Got_BookEng","GLOBAL",1)
~ GOTO 16
  IF ~  Global("Slaves_Free_1","GLOBAL",1)
Global("Bridge_Broken","GLOBAL",1)
Global("Got_BookEng","GLOBAL",0)
~ THEN REPLY #9318 /* ~There is a rope bridge near here in danger of collapsing. Could I learn to repair it using some of the books here?~ */ DO ~AddXP2DA("Level_11_Easy")
AddJournalEntry(34311,QUEST)
DisplayStringNoNameDlg(Myself,9240)
SetGlobal("Got_BookEng","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 1.1 15.0
  SAY #9324 /* ~I don't rightly know... I suppose it's worth a try though. Let me see... bridges... Yes, here you go. This one covers the basics of suspension and such... Good luck.~ */
  IF ~~ THEN REPLY #9325 /* ~Thank you, Soth. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.1
  SAY #9327 /* ~Oh, they tried... Now, I may not have the lineage exactly right, but it appears that Alkonos was related to the king at the time. He was either a nephew or a cousin. I don't know which. In any case, the king couldn't admit that one of his relatives was a brick shy upstairs. It would be a bad reflection on him.~ */
  IF ~~ THEN REPLY #9328 /* ~Interesting. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 1.2 15.1
  SAY #19324 /* ~I don't rightly know... I suppose it's worth a try though. Let me think... bridges... Yes, I had a book on bridges now that I think about it. I left it in the corner over there by the spiral stairs. I have no need for it.~ */
  IF ~~ THEN REPLY #9266 /* ~Farewell for now, Soth.~ */ EXIT
END
