// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DVERA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DVERA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4004 /* ~By every god and his mother... you're the last thing I expected to see step around the corner. Who are you?~ */
  IF ~~ THEN REPLY #9616 /* ~I am a friend.~ */ GOTO 2
  IF ~~ THEN REPLY #9619 /* ~I might ask you the same thing.~ */ GOTO 20
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #9621 /* ~I see you've returned. Why?~ */
  IF ~  Global("Know_Vera","GLOBAL",0)
~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 6
  IF ~  Global("Know_Vera","GLOBAL",1)
Global("Help_Vera","GLOBAL",0)
~ THEN REPLY #18649 /* ~I wanted to ask you some questions again.~ */ GOTO 7
  IF ~  Global("Tell_Tale","GLOBAL",4)
Global("Help_Vera","GLOBAL",0)
~ THEN REPLY #18650 /* ~I spoke with a man named Gareth. He wove quite a tale about a woman named Vera. Would that be you?~ */ GOTO 9
  IF ~  Global("Help_Vera","GLOBAL",1)
~ THEN REPLY #18652 /* ~When we last spoke, you asked me to help the slaves escape.~ */ GOTO 21
  IF ~~ THEN REPLY #18703 /* ~No reason. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 20.0
  SAY #9624 /* ~Really? Mind telling me how you got past the salamanders?~ */
  IF ~~ THEN REPLY #9625 /* ~Their leader thinks that I am a spy sent to check on him. I did nothing to convince him otherwise.~ */ GOTO 3
  IF ~  Global("SPRITE_IS_DEADKerish","GLOBAL",1)
~ THEN REPLY #9626 /* ~I have slain their leader and most, if not all, of the salamanders as well.~ */ GOTO 4
  IF ~  GlobalGT("Kill_Vera","GLOBAL",0)
~ THEN REPLY #9629 /* ~They believe me to be working for them.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #9630 /* ~I see... Well, if I were you, I would continue with that deception. It could save your life here.~ */
  IF ~~ THEN REPLY #9631 /* ~Perhaps. May I ask you some questions?~ */ GOTO 6
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #9632 /* ~I see... That is a feat to be proud of. I salute you.~ */
  IF ~~ THEN REPLY #18654 /* ~Thank you. May I ask you some questions?~ */ GOTO 6
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #9633 /* ~I see... Well, I hope that is just a ruse. I would hate to think that you actually do serve such creatures.~ */
  IF ~~ THEN REPLY #18656 /* ~Yes it is. May I ask you some questions?~ */ GOTO 6
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0 3.0 4.0 5.0
  SAY #9634 /* ~I don't know... I would like to trust you, but I'm not sure that I can...~ */
  IF ~~ THEN REPLY #9636 /* ~You need to place your trust in someone. Why not try me?~ */ DO ~SetGlobal("Know_Vera","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #9140 /* ~Then I will say farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.1 6.0 8.1 15.1 16.0 17.0 18.1 19.1
  SAY #9635 /* ~Very well... Ask what you will.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 8
  IF ~~ THEN REPLY #1500 /* ~What are you doing here?~ */ GOTO 15
  IF ~~ THEN REPLY #9640 /* ~Can you tell me anything about this place?~ */ GOTO 17
  IF ~~ THEN REPLY #18666 /* ~I noticed there are dead bodies strewn about. Can you tell me what happened?~ */ DO ~AddJournalEntry(18695,INFO)
~ GOTO 18
  IF ~  GlobalGT("Hear_Noise","GLOBAL",0)
~ THEN REPLY #18667 /* ~A salamander down the hall says he hears noises from here on occasion. I think he may be hearing you.~ */ DO ~AddJournalEntry(18696,QUEST)
~ GOTO 19
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #18670 /* ~My name is Vera Elles.~ */
  IF ~  Global("Tell_Tale","GLOBAL",4)
~ THEN REPLY #18650 /* ~I spoke with a man named Gareth. He wove quite a tale about a woman named Vera. Would that be you?~ */ DO ~AddJournalEntry(16352,INFO)
~ GOTO 9
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 1.2 8.0
  SAY #9643 /* ~Yes, I know Gareth. You say you have spoken with him? So he and the others escaped?~ */
  IF ~  GlobalGT("Kill_Vera","GLOBAL",0)
~ THEN REPLY #9657 /* ~Then you are the leader of the slave revolt?~ */ GOTO 10
  IF ~  Global("Slaves_Free_1","GLOBAL",1)
~ THEN REPLY #18673 /* ~Yes. They have escaped back to the surface.~ */ GOTO 12
  IF ~  Global("Get_Key","GLOBAL",1)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
  IF ~  Global("Get_Key","GLOBAL",2)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
  IF ~  Global("Get_Key","GLOBAL",3)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #9650 /* ~Yes, that's me. I had to do something to help those poor people.~ */
  IF ~  Global("Kill_Vera","GLOBAL",3)
~ THEN REPLY #18680 /* ~Then you are the one I seek. Kerish has sent me to kill you. Prepare to die!~ */ DO ~Enemy()
AddJournalEntry(15706,QUEST_DONE)
EraseJournalEntry(16940)
EraseJournalEntry(34217)
EraseJournalEntry(34300)
EraseJournalEntry(16002)
EraseJournalEntry(18696)
~ EXIT
  IF ~~ THEN REPLY #9696 /* ~You should know that the salamanders want you dead, Vera.~ */ DO ~AddJournalEntry(16002,QUEST)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #9659 /* ~Hmm. Well, thank you for the warning. I'll be more careful. Tell me though. Did the others escape?~ */
  IF ~  Global("Slaves_Free_1","GLOBAL",1)
~ THEN REPLY #18673 /* ~Yes. They have escaped back to the surface.~ */ GOTO 12
  IF ~  Global("Get_Key","GLOBAL",1)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
  IF ~  Global("Get_Key","GLOBAL",2)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
  IF ~  Global("Get_Key","GLOBAL",3)
~ THEN REPLY #18674 /* ~They are safe for now, but cannot get back to the surface. They have asked for my help.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 9.1 11.0 21.1
  SAY #9668 /* ~Then my work here is done. I can leave this hell in good conscience... Thank you and farewell.~ */
  IF ~~ THEN REPLY #18681 /* ~Wait. How do you intend to leave?~ */ GOTO 13
  IF ~  Global("Vera_Leave","GLOBAL",0)
~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ DO ~AddXP2DA("Level_10_average")
DisplayStringNoNameDlg(Myself,18704)
SetGlobal("Vera_Leave","GLOBAL",1)
AddJournalEntry(18698,QUEST_DONE)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
EraseJournalEntry(18699)
~ EXIT
  IF ~  Global("Vera_Leave","GLOBAL",1)
~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #9672 /* ~Well... I'm a thief and a good one. I can sneak out of here when the time is right... I just couldn't do it until I knew those poor people were safe.~ */
  IF ~  Global("Vera_Leave","GLOBAL",0)
~ THEN REPLY #18682 /* ~I see. Farewell, Vera.~ */ DO ~AddXP2DA("Level_10_average")
DisplayStringNoNameDlg(Myself,18704)
SetGlobal("Vera_Leave","GLOBAL",1)
AddJournalEntry(18698,QUEST_DONE)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
EraseJournalEntry(18699)
~ EXIT
  IF ~  Global("Vera_Leave","GLOBAL",1)
~ THEN REPLY #18682 /* ~I see. Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.2 9.3 9.4 11.1 11.2 11.3
  SAY #9676 /* ~Then by all means please help them. I cannot rest until I know they are safe... Please go now.~ */
  IF ~~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ DO ~SetGlobal("Help_Vera","GLOBAL",1)
AddJournalEntry(18699,QUEST)
EraseJournalEntry(20867)
EraseJournalEntry(4649)
EraseJournalEntry(4680)
EraseJournalEntry(16319)
EraseJournalEntry(20179)
EraseJournalEntry(34399)
EraseJournalEntry(34407)
EraseJournalEntry(34417)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 7.1
  SAY #9680 /* ~Well... I guess it's rather obvious that I'm hiding from the salamanders. I'll thank you to not mention having seen me.~ */
  IF ~~ THEN REPLY #18684 /* ~Why? What did you do?~ */ DO ~AddJournalEntry(34300,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 7
  IF ~~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0 18.0 19.0
  SAY #9688 /* ~That's nothing that should concern you and it's not a matter that I'll discuss with strangers. I have nothing more to say on the subject.~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 7
  IF ~~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 7.2
  SAY #9692 /* ~All I can tell you is what you can see for yourself. It's some sort of aquatic museum. It makes no sense to me...~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 7
  IF ~~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 7.3
  SAY #9693 /* ~The salamanders keep slaves. The slaves revolted, and I guess some of them were killed...~ */
  IF ~~ THEN REPLY #18688 /* ~Were you a part of the revolt, Vera?~ */ GOTO 16
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 7
  IF ~~ THEN REPLY #9664 /* ~Farewell, Vera.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 7.4
  SAY #9697 /* ~Yes... He's looked around the corner a few times. I've managed to hide from him so far. I'll try to be quieter. Thank you for the warning.~ */
  IF ~~ THEN REPLY #18691 /* ~You must be good at hiding. Are you a thief?~ */ GOTO 16
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 7
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 0.1
  SAY #9700 /* ~Ask what you like. I'm not saying anything until I know who you are...~ */
  IF ~~ THEN REPLY #9616 /* ~I am a friend.~ */ GOTO 2
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.3
  SAY #18705 /* ~Yes. Have you been able to free them?~ */
  IF ~  Global("Slaves_Free_1","GLOBAL",0)
~ THEN REPLY #18706 /* ~No, not at this time. Farewell for now.~ */ EXIT
  IF ~  Global("Slaves_Free_1","GLOBAL",1)
~ THEN REPLY #18673 /* ~Yes. They have escaped back to the surface.~ */ GOTO 12
END
