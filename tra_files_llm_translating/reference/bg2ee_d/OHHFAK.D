// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHFAK.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHFAK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #80876 /* ~I would... speak with you. I need help... I need help getting... ~ [OH80876] */
  IF ~~ THEN EXTERN ~BERNARD~ 38
END

IF ~~ THEN BEGIN 1 // from:
  SAY #86412 /* ~Not Clara... Hexxat.~ [OH86412] */
  IF ~~ THEN REPLY #86413 /* ~I must be mistaken, though your face is strikingly familiar.~ */ EXTERN ~BERNARD~ 41
END

IF ~~ THEN BEGIN 2 // from:
  SAY #86414 /* ~My name is... Hexxat. Not Clara. I need to get to... Dragomir's Tomb.~ [OH86414] */
  IF ~~ THEN REPLY #86415 /* ~You wish to go to a tomb? Why?~ */ GOTO 4
  IF ~~ THEN REPLY #86416 /* ~I can help you with that.~ */ GOTO 8
  IF ~~ THEN REPLY #86417 /* ~If this were any other evening, I'd still say good luck with that. Good luck with that.~ */ DO ~AddJournalEntry(80942,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #80890 /* ~Fine. I need to get to... Dragomir's Tomb. In the... the district... with... the graves.~ [OH80890] */
  IF ~~ THEN REPLY #80891 /* ~You wish to go to a tomb? Why?~ */ GOTO 4
  IF ~~ THEN REPLY #80892 /* ~I can help you with that.~ */ GOTO 8
  IF ~~ THEN REPLY #80893 /* ~If this were any other evening, I'd still say good luck with that. Good luck with that.~ */ DO ~AddJournalEntry(80942,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0 10.1 12.1
  SAY #80894 /* ~Treasure. There's a... great treasure there. In Dragomir's Tomb. Graveyard... enter from the graveyard...~ [OH80894] */
  IF ~  !Global("ohh_offered_drink","GLOBAL",1)
~ THEN REPLY #80895 /* ~Can I get you something to drink?~ */ GOTO 7
  IF ~~ THEN REPLY #80896 /* ~Why don't you spend some time with me and my friends? I've got a blistering headache at the moment. Otherwise, I'd be very interested in promises of treasure from a strange, faintly distant lady I met in an inn and would be only too glad to join you in raiding this tomb of yours.~ */ GOTO 9
  IF ~~ THEN REPLY #80897 /* ~Treasure, you say? How much treasure?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.2 7.1
  SAY #80898 /* ~Great. Great treasure.~ [OH80898] */
  IF ~~ THEN REPLY #80899 /* ~I can tell you feel very strongly about visiting this place, and I'd be a sorry person indeed if I let you go alone.~ */ GOTO 8
  IF ~~ THEN REPLY #80900 /* ~I'll admit I'm intrigued by the prospect, but you look like you can barely stand, never mind rob a tomb. Why don't you join me and my friends? Build your energy up for a bit, then when you're feeling a bit more yourself, we can check out this tomb of yours.~ */ GOTO 9
  IF ~~ THEN REPLY #80901 /* ~An intriguing proposition. You know where this treasure can be found?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #80902 /* ~The tomb. Dragomir's Tomb. With the graves. The district of graves.~ [OH80902] */
  IF ~~ THEN REPLY #80903 /* ~I was hoping for something a tad more specific, but beggars can't be choosers. Let's go see this tomb of yours.~ */ GOTO 9
  IF ~~ THEN REPLY #80904 /* ~You are quite the saleswoman. Very well, let us go to this tomb. I'd see this treasure of yours.~ */ GOTO 8
  IF ~~ THEN REPLY #80905 /* ~Yes, you mentioned. I'd like to help you, but I'm thinking you're a bit beyond help from anything that's less than divine in nature. Good luck finding your way to Dragomir's Tomb.~ */ DO ~AddJournalEntry(80943,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #80906 /* ~No. I'm thirsty, but... no. I just want to go... to Dragomir's Tomb. It's where the graves are.~ [OH80906] */
  IF ~~ THEN REPLY #80907 /* ~I can take you there.~ */ GOTO 8
  IF ~~ THEN REPLY #80908 /* ~You say there's treasure there?~ */ GOTO 5
  IF ~~ THEN REPLY #80909 /* ~Well, good luck in getting there.~ */ DO ~AddJournalEntry(80943,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1 3.1 5.0 6.1 7.0 10.0 12.0
  SAY #80910 /* ~The... tomb of Dragomir? You can get me there?~ [OH80910] */
  IF ~~ THEN REPLY #80911 /* ~We can leave right now.~ */ DO ~AddJournalEntry(84943,QUEST)
AddJournalEntry(80944,INFO)
SetGlobal("OHH_PLOT","GLOBAL",1)
SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXTERN ~BERNARD~ 43
  IF ~~ THEN REPLY #80912 /* ~I can, but you don't really look like you're up for a tomb right now. Join me and my friends, build your energy up. Then we can visit this tomb of yours.~ */ GOTO 9
  IF ~~ THEN REPLY #80913 /* ~I could, but it'd be doing you no favors. Take my advice—wait a while. Eat something, and drink. Grow healthy. Then, when you reach the tomb, you'll be prepared. I wish you luck, milady. I can tell from listening to you that you'll need it.~ */ DO ~AddJournalEntry(80943,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.1 5.1 6.0 8.1
  SAY #80915 /* ~NOT MINE. Not my tomb. Dragomir's. Must get to Dragomir's Tomb. In Graveyard District.~ [OH80915] */
  IF ~~ THEN REPLY #80916 /* ~You really want to visit this place, don't you? Very well then.~ */ GOTO 11
  IF ~~ THEN REPLY #80917 /* ~Soon, my dear. Soon.~ */ DO ~AddJournalEntry(84943,QUEST)
AddJournalEntry(80944,INFO)
SetGlobal("OHH_PLOT","GLOBAL",1)
SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #80918 /* ~All in good time. A tomb's the last place you want to visit when you aren't feeling your best.~ */ DO ~AddJournalEntry(84943,QUEST)
AddJournalEntry(80944,INFO)
SetGlobal("OHH_PLOT","GLOBAL",1)
SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #80929 /* ~I am... Hexxat. That is who I am. Can you help me? I need... need to get to Dragomir's Tomb.~ [OH80929] */
  IF ~~ THEN REPLY #80930 /* ~Easy enough to accomplish.~ */ GOTO 8
  IF ~~ THEN REPLY #80931 /* ~A tomb? Why would you want to go to a tomb?~ */ GOTO 4
  IF ~~ THEN REPLY #80932 /* ~I could help you. But I shan't. Not tonight, at any rate. Fare thee well, milady.~ */ DO ~AddJournalEntry(80943,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #80933 /* ~You'll come with me to the tomb...?~ [OH80933] */
  IF ~~ THEN REPLY #80934 /* ~I will. You're clearly too weak to manage such an undertaking on your own, but I can tell there'll be no stopping you. Best to get it over with quickly so we can get on with our lives.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #80935 /* ~Of course! I haven't been to a good tomb in ages.~ */ DO ~AddJournalEntry(84943,QUEST)
AddJournalEntry(80944,INFO)
SetGlobal("OHH_PLOT","GLOBAL",1)
SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #80936 /* ~Soon. Not tonight. You need to take some time to recover first. When you're feeling better, that's when we'll pay Dragomir a visit.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #80938 /* ~Hexxat. My name was... is... Hexxat. I need to... go. To Dragomir's Tomb.~ [OH80938] */
  IF ~~ THEN REPLY #80939 /* ~I can take you there.~ */ GOTO 8
  IF ~~ THEN REPLY #80940 /* ~What possible reason could you have for going to a tomb? No wait, let me guess. There's treasure there.~ */ GOTO 4
  IF ~~ THEN REPLY #80941 /* ~A tomb? Pass.~ */ DO ~AddJournalEntry(80943,INFO)
~ EXIT
END

IF ~  Global("OHH_faxxat_leaves","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #80953 /* ~I'll be taking my leave of you now, <CHARNAME>.~ [OH80953] */
  IF ~~ THEN REPLY #80954 /* ~Are you sure you want to do that?~ */ GOTO 17
  IF ~~ THEN REPLY #80955 /* ~But why? We've been having such a good time together.~ */ GOTO 14
  IF ~~ THEN REPLY #80956 /* ~I'm sorry to hear that. I wish you good fortune on your future endeavors.~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #80988 /* ~Speak for yourself.~ [OH80988] */
  IF ~~ THEN REPLY #80990 /* ~You wound me, Hexxat.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #80992 /* ~You'll heal. In the meantime, I've matters to attend to elsewhere.~ [OH80992] */
  IF ~~ THEN REPLY #80997 /* ~Tell me more.~ */ GOTO 16
  IF ~~ THEN REPLY #80998 /* ~Such as?~ */ GOTO 16
  IF ~~ THEN REPLY #80999 /* ~I wish you nothing but success in whatever you choose to pursue.~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 17.0 18.0 18.1
  SAY #81000 /* ~I require an item from the tomb of Dragomir.~ [OH81000] */
  IF ~~ THEN REPLY #81001 /* ~What item?~ */ GOTO 19
  IF ~~ THEN REPLY #81002 /* ~Would you settle for an item from Trademeet instead? They're much easier to come by there.~ */ GOTO 20
  IF ~~ THEN REPLY #81003 /* ~Best of luck getting it.~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.0
  SAY #81004 /* ~I've some business to attend to. I thought you might assist me. I see now I was wrong.~ [OH81004] */
  IF ~~ THEN REPLY #81006 /* ~Don't be so quick to count me out. What is this business that requires your attention?~ */ GOTO 16
  IF ~~ THEN REPLY #81007 /* ~You wound me, Hexxat.~ */ GOTO 18
  IF ~~ THEN REPLY #81010 /* ~Mistakes are the best education. Farewell.~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #81012 /* ~You'll heal. Farewell, <CHARNAME>.~ [OH81012] */
  IF ~~ THEN REPLY #81014 /* ~Hexxat, wait. Tell me what you need to do.~ */ GOTO 16
  IF ~~ THEN REPLY #81019 /* ~I won't. This wound will fester and bubble and, left unattended, it will be my death. I must deal with it, by doing right by you. What is this business you need to attend to?~ */ GOTO 16
  IF ~~ THEN REPLY #81022 /* ~Good fortune be with you. ~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #81023 /* ~A valuable item.~ [OH81023] */
  IF ~~ THEN REPLY #81026 /* ~Then we must fetch it for you. Let's be away.~ */ DO ~SetGlobal("OHH_faxxat_leaves","GLOBAL",1)
SetGlobalTimer("OHH_faxxat_timer","GLOBAL",ONE_DAY)
~ EXIT
  IF ~~ THEN REPLY #81027 /* ~I'll need more than that. What color is it? Is it animal, vegetable, or mineral? Is it bigger than a breadbox?~ */ GOTO 20
  IF ~~ THEN REPLY #81030 /* ~Valuable indeed, to risk disturbing the sleep of the dead.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 16.1 19.1 19.2
  SAY #81033 /* ~Will you join me or not?~ [OH81033] */
  IF ~~ THEN REPLY #81039 /* ~I will.~ */ DO ~SetGlobal("OHH_faxxat_leaves","GLOBAL",1)
SetGlobalTimer("OHH_faxxat_timer","GLOBAL",ONE_DAY)
~ EXIT
  IF ~~ THEN REPLY #81041 /* ~You make it sound so exciting. How can I resist?~ */ DO ~SetGlobal("OHH_faxxat_leaves","GLOBAL",1)
SetGlobalTimer("OHH_faxxat_timer","GLOBAL",ONE_DAY)
~ EXIT
  IF ~~ THEN REPLY #81043 /* ~Shan't.~ */ DO ~SetGlobal("ohh_fakehexxat_joined","LOCALS",0)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~  Global("OHH_tombdrago_start","AR0800",1)
~ THEN BEGIN 21 // from:
  SAY #80961 /* ~This is the place. The tomb of Dragomir.~ [OH80961] */
  IF ~~ THEN REPLY #80962 /* ~Do you have a way in?~ */ DO ~SetGlobal("OHH_tombdrago_start","AR0800",2)
~ GOTO 22
  IF ~~ THEN REPLY #80963 /* ~I came. I saw. I had second thoughts. I left.~ */ DO ~SetGlobal("OHH_tombdrago_start","AR0800",4)
SetGlobalTimer("OHH_tombdrago_again","LOCALS",15)
~ EXIT
  IF ~~ THEN REPLY #80964 /* ~Open it. I would see this great treasure you promised.~ */ DO ~SetGlobal("OHH_tombdrago_start","AR0800",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #80965 /* ~Did it... before.~ [OH80965] */
  IF ~~ THEN REPLY #80966 /* ~Then let's do this.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
  IF ~~ THEN REPLY #80967 /* ~You did? When?~ */ GOTO 23
  IF ~~ THEN REPLY #80968 /* ~Then do it again. There's plundering to be done.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #80969 /* ~I... I don't remember.~ [OH80969] */
  IF ~~ THEN REPLY #80970 /* ~Perhaps something inside will jar your memory.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
  IF ~~ THEN REPLY #80971 /* ~That's... not as helpful as I'd hoped. But you can get it open?~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
  IF ~~ THEN REPLY #80972 /* ~I like this less and less with each passing second. Let's withdraw, take some time, and see if you can recall any more details of this place.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.2
  SAY #80973 /* ~I must enter...~ [OH80973] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhopen")
~ EXIT
END

IF ~  Global("OHH_tombdrago_start2","AR0811",1)
~ THEN BEGIN 25 // from:
  SAY #80973 /* ~I must enter...~ [OH80973] */
  IF ~  !IfValidForPartyDialogue("valygar")
~ THEN REPLY #80974 /* ~We'll go together.~ */ DO ~SetGlobal("OHH_tombdrago_start2","AR0811",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN REPLY #80974 /* ~We'll go together.~ */ DO ~SetGlobal("OHH_tombdrago_start2","AR0811",2)
~ EXTERN ~VALYGARJ~ 130
  IF ~~ THEN REPLY #80975 /* ~Are you sure that's a good idea, Hexxat? Because between the evil spirit assault out there and the blinding stygian darkness in here, I'm dead certain it isn't. And now that I think of it, I wish I'd used a different phrase to describe how certain I am.~ */ DO ~SetGlobal("OHH_tombdrago_start2","AR0811",2)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #80973 /* ~I must enter...~ [OH80973] */
  IF ~~ THEN REPLY #80977 /* ~As you wish.~ */ EXIT
  IF ~~ THEN REPLY #80978 /* ~Only a fool would enter this place after what we just dealt with.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #102555 /* ~The tomb of Dragomir. I must enter...~ */
  IF ~~ THEN REPLY #102556 /* ~All right. If you must, we'll do it together.~ */ EXIT
  IF ~~ THEN REPLY #102557 /* ~Maybe you must, but I certainly don't.~ */ EXIT
END

IF ~  Global("OHH_mazestart","OH7000",1)
~ THEN BEGIN 28 // from:
  SAY #80981 /* ~The treasure is still here...~ [OH80981] */
  IF ~~ THEN REPLY #80982 /* ~Good news. Let's retrieve it and be on our way.~ */ DO ~SetGlobal("OHH_mazestart","OH7000",2)
~ EXTERN ~OHHGHST1~ 0
  IF ~~ THEN REPLY #80983 /* ~Wait a second—this isn't going to be some metaphorical treasure, is it? The last thing I need is to learn an important truth about myself.~ */ DO ~SetGlobal("OHH_mazestart","OH7000",2)
~ EXTERN ~OHHGHST1~ 0
  IF ~~ THEN REPLY #80984 /* ~Where is it?~ */ DO ~SetGlobal("OHH_mazestart","OH7000",2)
~ EXTERN ~OHHGHST1~ 0
END

IF ~  Global("OHH_deadend","OH7000",1)
~ THEN BEGIN 29 // from:
  SAY #81008 /* ~No. No, this is wrong... The Sleeper is near, but not here...~ [OH81008] */
  IF ~~ THEN REPLY #81009 /* ~Who is this Sleeper?~ */ DO ~SetGlobal("OHH_deadend","OH7000",2)
~ GOTO 32
  IF ~~ THEN REPLY #81011 /* ~What does this Sleeper have to do with the treasure?~ */ DO ~SetGlobal("OHH_deadend","OH7000",2)
~ GOTO 30
  IF ~~ THEN REPLY #81013 /* ~"The Sleeper"? I came here seeking treasure, Hexxat.~ */ DO ~SetGlobal("OHH_deadend","OH7000",2)
~ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1 29.2
  SAY #81015 /* ~The Sleeper is the treasure.~ [OH81015] */
  IF ~~ THEN REPLY #81016 /* ~What is the Sleeper?~ */ GOTO 34
  IF ~~ THEN REPLY #81017 /* ~Could you put a rough estimate on an average Sleeper's street value? What're we looking at here, 1,000,000 gold pieces? Less?~ */ GOTO 31
  IF ~~ THEN REPLY #81020 /* ~I know not what this Sleeper is, but it matters little. Our versions of what qualifies as great treasure are clearly very different things. I shall leave you to pursue yours and thank you to do the same as I seek mine.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 30.1 32.0
  SAY #81024 /* ~The Sleeper is valuable beyond price.~ [OH81024] */
  IF ~  !IfValidForPartyDialogue("keldorn")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("keldorn")
~ THEN EXTERN ~KELDORJ~ 267
END

IF ~~ THEN BEGIN 32 // from: 29.0
  SAY #81028 /* ~The Sleeper must awake.~ [OH81028] */
  IF ~~ THEN REPLY #81031 /* ~Why?~ */ GOTO 31
  IF ~~ THEN REPLY #81032 /* ~I'd hate to disturb anyone's rest—especially anyone who makes a habit of resting in a tomb. I think I'll just be going now...~ */ GOTO 33
  IF ~~ THEN REPLY #81034 /* ~I dislike the sound of that. Farewell, Hexxat.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #81035 /* ~You mustn't leave. The Sleeper must wake.~ [OH81035] */
  IF ~  !IfValidForPartyDialogue("keldorn")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("keldorn")
~ THEN EXTERN ~KELDORJ~ 267
END

IF ~~ THEN BEGIN 34 // from: 30.0
  SAY #81036 /* ~Hexxat...~ [OH81036] */
  IF ~  !IfValidForPartyDialogue("keldorn")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("keldorn")
~ THEN EXTERN ~KELDORJ~ 267
END

IF ~~ THEN BEGIN 35 // from:
  SAY #81218 /* ~Never is a long time, Dragomir.~ [OH81218] */
  IF ~~ THEN DO ~ActionOverride("OHHDRAGO",Enemy())
~ EXIT
END

IF ~  Global("OHH_dragodead","OH7000",1)
~ THEN BEGIN 36 // from:
  SAY #81045 /* ~Dragomir is dead.~ [OH81045] */
  IF ~~ THEN REPLY #81046 /* ~He's been dead a long time now, but this time he will not rise again.~ */ GOTO 37
  IF ~~ THEN REPLY #81048 /* ~Your grasp of the obvious is beyond reproach.~ */ GOTO 37
  IF ~~ THEN REPLY #81049 /* ~Perhaps this time it will take.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0 36.1 36.2
  SAY #81050 /* ~We're very close to where we need to be now. We must move forward.~ [OH81050] */
  IF ~~ THEN REPLY #81051 /* ~With caution. Dragomir may be gone, but that doesn't mean we're out of danger.~ */ GOTO 39
  IF ~~ THEN REPLY #81052 /* ~Forward is where the treasure lies?~ */ GOTO 38
  IF ~~ THEN REPLY #81053 /* ~We've come this far—might as well finish the job.~ */ GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 37.1
  SAY #81054 /* ~The treasure, yes...~ [OH81054] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 37.0 37.2 38.0
  SAY #81055 /* ~We're very close now.~ [OH81055] */
  IF ~~ THEN DO ~SetGlobal("OHH_dragodead","OH7000",2)
~ EXIT
END

IF ~  Global("OHH_dragomirsr","OH7000",1)
~ THEN BEGIN 40 // from:
  SAY #81056 /* ~You must enter the tomb.~ [OH81056] */
  IF ~~ THEN REPLY #81057 /* ~What? Why?~ */ DO ~SetGlobal("OHH_dragomirsr","OH7000",2)
~ GOTO 41
  IF ~~ THEN REPLY #81058 /* ~A tomb within a tomb? A little redundant, don't you think?~ */ DO ~SetGlobal("OHH_dragomirsr","OH7000",2)
~ GOTO 41
  IF ~~ THEN REPLY #81059 /* ~I don't think I do.~ */ DO ~SetGlobal("OHH_dragomirsr","OH7000",2)
~ GOTO 41
  IF ~~ THEN REPLY #81060 /* ~Sorry. I've got a strict "one tomb break-in a day" policy.~ */ DO ~SetGlobal("OHH_dragomirsr","OH7000",2)
~ GOTO 41
  IF ~~ THEN REPLY #81061 /* ~You don't give the orders here, Hexxat. Where is the treasure?~ */ DO ~SetGlobal("OHH_dragomirsr","OH7000",2)
~ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 40.0 40.1 40.2 40.3
  SAY #81062 /* ~It's the only way to get... to... the treasure.~ [OH81062] */
  IF ~~ THEN REPLY #81063 /* ~The treasure's in there?~ */ GOTO 42
  IF ~~ THEN REPLY #81064 /* ~If you want the treasure so bad, then you get in.~ */ GOTO 43
  IF ~~ THEN REPLY #81065 /* ~No treasure is worth this.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
~ UNSOLVED_JOURNAL #84972 /* ~Hexxat's request

Hexxat wants me to get into the tomb. It is a foreboding place, but if I am to solve the mystery of what drives her, I must enter.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 40.4 41.0
  SAY #81066 /* ~The way to it lies within. Be careful.~ [OH81066] */
  IF ~~ THEN REPLY #81067 /* ~I don't understand why you can't come with me.~ */ GOTO 43
  IF ~~ THEN REPLY #81068 /* ~"Go into the dark and spooky tomb, but make sure to be careful." Kind of sending mixed messages there. I shall investigate this tomb.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
~ UNSOLVED_JOURNAL #84972 /* ~Hexxat's request

Hexxat wants me to get into the tomb. It is a foreboding place, but if I am to solve the mystery of what drives her, I must enter.~ */ EXIT
  IF ~~ THEN REPLY #81059 /* ~I don't think I do.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
~ UNSOLVED_JOURNAL #84972 /* ~Hexxat's request

Hexxat wants me to get into the tomb. It is a foreboding place, but if I am to solve the mystery of what drives her, I must enter.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.1 42.0
  SAY #81070 /* ~I cannot. You must go.~ [OH81070] */
  IF ~~ THEN REPLY #81071 /* ~Very well, if I must. I shall investigate this tomb.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
AddJournalEntry(84972,QUEST)
~ EXIT
  IF ~~ THEN REPLY #81072 /* ~Fine. But this treasure of yours better be worth it.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
AddJournalEntry(84972,QUEST)
~ EXIT
  IF ~~ THEN REPLY #81073 /* ~I've wasted enough time with this nonsense. Farewell, Hexxat.~ */ DO ~EraseJournalEntry(84942)
EraseJournalEntry(84943)
AddJournalEntry(84973,INFO)
AddJournalEntry(84972,QUEST)
SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  Global("OHH_rodtalk","LOCALS",1)
~ THEN BEGIN 44 // from:
  SAY #81259 /* ~The rod is a key. There is an opening near the tomb's entrance it should fit. Use it quickly.~ [OH81259] */
  IF ~~ THEN DO ~SetGlobal("OHH_rodtalk","LOCALS",2)
EraseJournalEntry(84948)
EraseJournalEntry(84950)
AddJournalEntry(84949,QUEST)
~ EXIT
END

IF ~  Global("OHH_hexxat","OH7000",1)
~ THEN BEGIN 45 // from:
  SAY #81267 /* ~The Sleeper... she wakes! Mistress, I have done as you command—please let me live!~ [OH81267] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxat","OH7000",2)
~ EXTERN ~HEXXAT~ 172
END

IF ~  !InParty(Myself)
Global("OHH_fakehexxat_joined","LOCALS",1)
~ THEN BEGIN 46 // from:
  SAY #87489 /* ~Please... don't make me leave. There is... great treasure. At Dragomir's Tomb.~ [OH87489] */
  IF ~~ THEN REPLY #87493 /* ~You can stay with me, but you must forget about visiting this tomb.~ */ GOTO 47
  IF ~~ THEN REPLY #87494 /* ~I'm sure there is, but I really can't go there now.~ */ GOTO 47
  IF ~~ THEN REPLY #87495 /* ~I have no interest in visiting a tomb, nor in your company. Begone.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 46.0 46.1
  SAY #87490 /* ~But... you must. Dragomir's Tomb holds great treasure.~ [OH87490] */
  IF ~~ THEN REPLY #87496 /* ~I'm sorry. I can't do it.~ */ DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
  IF ~~ THEN REPLY #87497 /* ~Well, when you put it that way, I'd have to be a fool to reject you.~ */ GOTO 48
  IF ~~ THEN REPLY #87498 /* ~I give the orders here, Hexxat. Not you.~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.1 47.2
  SAY #87491 /* ~We'll go to... the tomb... Dragomir's Tomb, now?~ [OH87491] */
  IF ~~ THEN REPLY #87499 /* ~Yes.~ */ GOTO 49
  IF ~~ THEN REPLY #87500 /* ~If it'll get you to shut up about it, yes, let's go to Dragomir's Tomb.~ */ GOTO 49
  IF ~~ THEN REPLY #87502 /* ~You can. I will not, and if you intend to pester me about it further, I want nothing more to do with you.~ */ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.1
  SAY #87492 /* ~There is great... great treasure there.~ [OH87492] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.2
  SAY #87492 /* ~There is great... great treasure there.~ [OH87492] */
  IF ~~ THEN DO ~SetGlobal("OHH_fakehexxat_joined","LOCALS",0)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~  !InParty(Myself)
AreaCheck("AR0406")
~ THEN BEGIN 51 // from:
  SAY #80945 /* ~Excuse me. I need... I need to go to Dragomir's Tomb.~ [OH80945] */
  IF ~~ THEN REPLY #80946 /* ~Very well. Can you lead me there?~ */ GOTO 53
  IF ~~ THEN REPLY #80947 /* ~What's in it for me, exactly?~ */ GOTO 52
  IF ~~ THEN REPLY #80948 /* ~I'm afraid I don't have time for that at the moment.~ */ EXIT
END

IF ~~ THEN BEGIN 52 // from: 51.1
  SAY #80949 /* ~There's... a great treasure... in Dragomir's Tomb. I need to go there.~ [OH80949] */
  IF ~~ THEN REPLY #80950 /* ~Yes, you've established that. Will I be getting anything out of this? Are you rescuing someone? Details, m'lady.~ */ GOTO 54
  IF ~~ THEN REPLY #80951 /* ~I see. Well, come along. We shall investigate this Dragomir's Tomb.~ */ GOTO 53
  IF ~~ THEN REPLY #80952 /* ~I haven't the time for this.~ */ EXIT
END

IF ~~ THEN BEGIN 53 // from: 51.0 52.1 54.0
  SAY #80957 /* ~Yes... to the Graveyard District. The tomb is there. We should leave now.~ [OH80957] */
  IF ~~ THEN DO ~AddJournalEntry(84943,QUEST)
SetGlobal("OHH_PLOT","GLOBAL",1)
SetGlobal("OHH_fakehexxat_joined","LOCALS",1)
EraseJournalEntry(80944)
AddJournalEntry(80944,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 52.0
  SAY #80958 /* ~All treasures. All yours. They are... not useful to me. I only seek what's inside.~ [OH80958] */
  IF ~~ THEN REPLY #80959 /* ~I'm sold. Let us venture to this tomb of Dragomir's.~ */ GOTO 53
  IF ~~ THEN REPLY #80960 /* ~Not interested. Goodbye.~ */ EXIT
END
