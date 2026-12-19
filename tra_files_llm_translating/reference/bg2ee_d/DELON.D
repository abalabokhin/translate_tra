// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
OR(3)
!InParty("Minsc")
!Detect("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
!Global("OgronAttack","GLOBAL",1)
!Global("UmarPlot","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #16765 /* ~Oh, uh. H-h-hello, <SIRMAAM>.~ */
  IF ~~ THEN REPLY #16766 /* ~And hello to you, young man. What might your name be?~ */ DO ~SetGlobal("TalkedToDelon","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #16767 /* ~This is a strange place for a young boy to be in, isn't it?~ */ DO ~SetGlobal("TalkedToDelon","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #16768 /* ~I'll not speak to brats. Begone.~ */ DO ~SetGlobal("TalkedToDelon","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #16769 /* ~Excuse me, I must be going.~ */ DO ~SetGlobal("TalkedToDelon","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 3.2 4.2 6.1 7.1 8.5 10.6 11.5 12.5 13.5 17.1 18.1
  SAY #16770 /* ~Oh, um, of c-course. Bye.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #16771 /* ~Oh! *sniffle* O-o-okay. *sob*~ */
  IF ~~ THEN REPLY #16779 /* ~Oh, for the love of—! What is the problem, boy?~ */ GOTO 4
  IF ~~ THEN REPLY #16781 /* ~Perhaps I was a little harsh. What is your name, boy?~ */ GOTO 3
  IF ~~ THEN REPLY #16780 /* ~Bah! You even find sniveling brats in taverns these days! Out of my sight, boy!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.1
  SAY #16774 /* ~My name's D-d-delon. I was sent to f-find someone, but things have been gone all wrong! *sniffle* I've had all my money stolen, and I'm lost, and everyone's so mean. *sniff*~ */
  IF ~~ THEN REPLY #16784 /* ~Who were you sent to find? Perhaps I can help.~ */ GOTO 6
  IF ~  PartyGoldGT(4)
~ THEN REPLY #16785 /* ~That's terrible! Here, take 5 gold pieces. That should help you out a little.~ */ DO ~TakePartyGold(5)
~ GOTO 7
  IF ~~ THEN REPLY #16787 /* ~That's very sad, but I'm afraid I can't help you out. Excuse me.~ */ GOTO 1
  IF ~~ THEN REPLY #16788 /* ~I've no interest in whiny brats or their petty problems.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.1 2.0
  SAY #16778 /* ~*sniffle* I'm lost, <SIRMAAM>. I was sent to f-f-find somebody who could help my village, but I've had all my things stolen and n-n-nobody can help me!~ */
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16801 /* ~Calm down, boy. Tell me why your village needs help.~ */ GOTO 19
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16804 /* ~That's terrible! Here, take 5 gold pieces. That should help you out a little.~ */ GOTO 7
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16806 /* ~That's very sad, but I'm afraid I can't help you out. Excuse me.~ */ GOTO 1
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16807 /* ~I've no interest in whiny brats or their petty problems.~ */ GOTO 5
  IF ~  InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
~ THEN EXTERN ~MINSCJ~ 214
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.3 4.3 6.2 7.2 14.2 18.2
  SAY #16782 /* ~*sniff* I'm sorry, <SIRMAAM>. I d-didn't mean to bother you.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Nalia")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 41
  IF ~  !IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 144
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #16790 /* ~I'm not looking for any one p-p-person, <SIRMAAM>. I was sent to find someone who could h-help my village. Terrible things are happening there, and nobody knows what to do!~ */
  IF ~~ THEN REPLY #16811 /* ~What are you talking about? Why does your village need help?~ */ GOTO 19
  IF ~~ THEN REPLY #16812 /* ~I'm afraid I can't help you with that. Excuse me.~ */ GOTO 1
  IF ~~ THEN REPLY #16814 /* ~Another sad sack case? I haven't time for it. Go away.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 3.1 4.1
  SAY #16793 /* ~Y-yes, <SIRMAAM>. You're very kind. But it'll p-p-probably just get stolen again, and I haven't found anyone who can help my village.~ */
  IF ~~ THEN REPLY #16815 /* ~Oh? Why does your village need help?~ */ GOTO 19
  IF ~~ THEN REPLY #16816 /* ~Well, I'm afraid that's all the help I can offer for now. Excuse me.~ */ GOTO 1
  IF ~~ THEN REPLY #16817 /* ~That's not much gratitude. Begone, brat!~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 19.0
  SAY #16808 /* ~And... and, even worse, everyone says they seen strange b-beasts out in the hills. Everyone's so frightened! There's even t-t-talk that Umar herself has returned!~ */
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16818 /* ~Who is this Umar?~ */ GOTO 20
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16823 /* ~What sorts of strange beasts do these people say they've seen?~ */ GOTO 12
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16824 /* ~Is there no evidence of what's behind all this trouble?~ */ GOTO 13
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16825 /* ~Where is this Imnesvale? Perhaps I will check out the situation myself.~ */ GOTO 10
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16826 /* ~I might go to this village if I have the time, but I can't do anything at the moment.~ */ GOTO 9
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16827 /* ~I don't think I can help you, boy. Best be on your way.~ */ GOTO 1
  IF ~  InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
~ THEN EXTERN ~MINSCJ~ 217
END

IF ~~ THEN BEGIN 9 // from: 8.4 10.5 11.4 12.4 13.4
  SAY #16829 /* ~Oh, um. All right. I guess I'll keep on looking for somebody to help out.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.3 11.2 12.2 13.2
  SAY #16836 /* ~I can show you where it is on your map. I'm sure Minister Lloyd would be ever so grateful if you could aid the village. Everyone is terribly frightened!~ */
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16845 /* ~Who is this Umar?~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 20
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16848 /* ~What sorts of strange beasts do these people say they've seen?~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 12
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16851 /* ~Is there no evidence of what's behind all this trouble?~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 13
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16859 /* ~If I decided to go to your village, boy, what would be the reward for ridding it of this menace?~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 14
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16874 /* ~Very well. I will go to your village and see what I can do to help.~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 15
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16860 /* ~Well, I might go to this village if I have the time, but I can't do anything for you at the moment.~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 9
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN REPLY #16864 /* ~I don't think I can help you, boy. Best be on your way.~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 1
  IF ~  InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
~ THEN EXTERN ~MINSCJ~ 218
END

IF ~~ THEN BEGIN 11 // from: 20.0
  SAY #16840 /* ~Lots of people say she's come back to bring her vengeance upon us. Mother says it's just stories, but I don't know.~ */
  IF ~~ THEN REPLY #16847 /* ~What sorts of strange beasts do these people say they've seen?~ */ GOTO 12
  IF ~~ THEN REPLY #16850 /* ~Is there no evidence of what's behind all this trouble?~ */ GOTO 13
  IF ~~ THEN REPLY #16854 /* ~Where is this Imnesvale? Perhaps I will check out the situation myself.~ */ GOTO 10
  IF ~~ THEN REPLY #16858 /* ~If I decided to go to your village, boy, what would be the reward for ridding it of this menace?~ */ GOTO 14
  IF ~~ THEN REPLY #16861 /* ~Well, I might go to this village if I have the time, but I can't do anything for you at the moment.~ */ GOTO 9
  IF ~~ THEN REPLY #16865 /* ~I don't think I can help you, boy. Best be on your way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 12 // from: 8.1 10.1 11.0 13.1
  SAY #16841 /* ~People have been saying lots of things. Some say it's creatures made by magic... others say it's just a big wolf pack huntin' in the hills.~ */
  IF ~~ THEN REPLY #16844 /* ~Who is this Umar?~ */ GOTO 20
  IF ~~ THEN REPLY #16849 /* ~Is there no evidence of what's behind all this trouble?~ */ GOTO 13
  IF ~~ THEN REPLY #16853 /* ~Where is this Imnesvale? Perhaps I will check out the situation myself.~ */ GOTO 10
  IF ~~ THEN REPLY #16857 /* ~If I decided to go to your village, boy, what would be the reward for ridding it of this menace?~ */ GOTO 14
  IF ~~ THEN REPLY #16862 /* ~Well, I might go to this village if I have the time, but I can't do anything for you at the moment.~ */ GOTO 9
  IF ~~ THEN REPLY #16866 /* ~I don't think I can help you, boy. Best be on your way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 13 // from: 8.2 10.2 11.1 12.1
  SAY #16842 /* ~Nobody knows. Those that shows up are all twisted and strange... completely mad. Then they die and their bodies disappear. Minister Lloyd can't figure it out...~ */
  IF ~~ THEN REPLY #16843 /* ~Who is this Umar?~ */ GOTO 20
  IF ~~ THEN REPLY #16846 /* ~What sorts of strange beasts do these people say they've seen?~ */ GOTO 12
  IF ~~ THEN REPLY #16852 /* ~Where is this Imnesvale? Perhaps I will check out the situation myself.~ */ GOTO 10
  IF ~~ THEN REPLY #16856 /* ~If I decided to go to your village, boy, what would be the reward for ridding it of this menace?~ */ GOTO 14
  IF ~~ THEN REPLY #16863 /* ~Well, I might go to this village if I have the time, but I can't do anything for you at the moment.~ */ GOTO 9
  IF ~~ THEN REPLY #16867 /* ~I don't think I can help you, boy. Best be on your way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 14 // from: 10.3 11.3 12.3 13.3
  SAY #16868 /* ~I—I d-don't know. You'd have to talk to Minister Lloyd. He's the mayor.~ */
  IF ~~ THEN REPLY #16869 /* ~Very well, I'll do that. I'll go to your village and see if I can't fix things.~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 15
  IF ~~ THEN REPLY #16870 /* ~Well, the reward had better be worth it. I'll go to your village and see what I can do.~ */ DO ~RevealAreaOnMap("AR1100")
~ GOTO 16
  IF ~~ THEN REPLY #16871 /* ~I'll go nowhere without knowing the reward involved. Count me out.~ */ GOTO 5
END

IF ~~ THEN BEGIN 15 // from: 10.4 14.0
  SAY #16872 /* ~You would?! Oh, wonderful! Thank you so much! When you get to Imnesvale, talk to Minister Lloyd! He can tell you everything else! Thank you, <SIRMAAM>!~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("Acceptance","GLOBAL",1)
RevealAreaOnMap("AR1100")
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN DO ~SetGlobal("Acceptance","GLOBAL",1)
RevealAreaOnMap("AR1100")
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~KORGANJ~ 43
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("Acceptance","GLOBAL",1)
RevealAreaOnMap("AR1100")
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~JAHEIRAJ~ 320
  IF ~  !IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Minsc")
~ THEN DO ~SetGlobal("Acceptance","GLOBAL",1)
RevealAreaOnMap("AR1100")
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~MINSCJ~ 74
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #16873 /* ~I'm sure it will be! Oh, thank you ever so much!~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Jaheira")
~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("Acceptance","GLOBAL",1)
SetGlobal("Acceptance","GLOBAL",1)
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("Acceptance","GLOBAL",1)
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~KORGANJ~ 43
  IF ~  !IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Minsc")
~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("Acceptance","GLOBAL",1)
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~MINSCJ~ 74
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Jaheira")
~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("Acceptance","GLOBAL",1)
~ UNSOLVED_JOURNAL #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */ EXTERN ~JAHEIRAJ~ 320
END

IF WEIGHT #2 /* Triggers after states #: 42 even though they appear after this state */
~  Global("Acceptance","GLOBAL",0)
!Global("ogronattack","GLOBAL",1)
!Global("umarplot","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #16876 /* ~Oh, hello again, <SIRMAAM>.~ */
  IF ~~ THEN REPLY #16877 /* ~Tell me where you're from, boy, and what the problem seems to be.~ */ GOTO 19
  IF ~~ THEN REPLY #16875 /* ~Excuse me, I've got to be going.~ */ GOTO 1
END

IF WEIGHT #3 /* Triggers after states #: 42 even though they appear after this state */
~  Global("Acceptance","GLOBAL",1)
!Global("ogronattack","GLOBAL",1)
!Global("umarplot","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #16878 /* ~Thank you for helping out my village! Um, er, shouldn't you be going there?~ */
  IF ~~ THEN REPLY #16986 /* ~I intend to. What exactly was the problem again?~ */ GOTO 19
  IF ~~ THEN REPLY #16987 /* ~I'll go as soon as I'm able to. Excuse me.~ */ GOTO 1
  IF ~~ THEN REPLY #16988 /* ~Don't bother me, boy.~ */ GOTO 5
END

IF ~~ THEN BEGIN 19 // from: 4.0 6.0 7.0 17.0 18.0
  SAY #24516 /* ~I'm from Imnesvale in the Umar Hills. People h-have been disappearing. Some of them have t-t-turned up, but they're all turned inside out and mad. ~ */
  IF ~  OR(3)
!InParty("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
~ THEN GOTO 8
  IF ~  InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
~ THEN EXTERN ~MINSCJ~ 215
END

IF ~~ THEN BEGIN 20 // from: 8.0 10.0 12.0 13.0
  SAY #30840 /* ~Umar was a witch who terrorized Amn a long time ago. My mother says the hills were named after her, but she disappeared so long ago nobody remembers what happened. ~ */
  IF ~~ THEN GOTO 11
END

IF WEIGHT #4 /* Triggers after states #: 42 even though they appear after this state */
~  Global("ogronattack","GLOBAL",1)
~ THEN BEGIN 21 // from:
  SAY #38332 /* ~Oh! There you are, my <PRO_LADYLORD> ranger! I... I've been looking all over the place for you! You... you've got to come to Imnesvale!~ */
  IF ~~ THEN REPLY #38333 /* ~Why? What is occurring there?~ */ DO ~SetGlobal("OgronAttack","GLOBAL",1)
SetGlobal("OgronAttackTalk","LOCALS",1)
SetGlobalTimer("OgronAssault","GLOBAL",THREE_DAYS)
~ GOTO 22
  IF ~~ THEN REPLY #38334 /* ~I have no time for any side trips.~ */ DO ~SetGlobal("OgronAttack","GLOBAL",1)
SetGlobal("OgronAttackTalk","LOCALS",1)
SetGlobalTimer("OgronAssault","GLOBAL",THREE_DAYS)
~ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #38335 /* ~There's orcs... big ones! Nelleck says he saw them coming down from the hills. Soon they'll attack! The minister sent me to find you, my <PRO_LADYLORD>!~ */
  IF ~~ THEN REPLY #38336 /* ~I'll be there as soon as I can, then.~ */ GOTO 26
  IF ~~ THEN REPLY #38337 /* ~I have no time to go to Imnesvale, I'm afraid.~ */ GOTO 23
  IF ~~ THEN REPLY #38338 /* ~Tell them to find someone else to deal with it... it's not my problem.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 21.1 22.1 22.2
  SAY #38339 /* ~But... but you're a ranger! You're the protector that replaced Merella, aren't you? You've got to come! We've got nobody else to turn to!~ */
  IF ~  Global("ogrealliance","GLOBAL",0)
!Dead("Madulf")
~ THEN GOTO 24
  IF ~  Global("ogrealliance","GLOBAL",1)
!Dead("Madulf")
~ THEN GOTO 25
  IF ~  Dead("Madulf")
~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.2
  SAY #38340 /* ~Oh, please, my <PRO_LADYLORD>! Please! Everyone's so scared that they're going to have to flee the village! I... I thought rangers were supposed to help people...~ */
  IF ~~ THEN REPLY #38344 /* ~I do help people. I simply have something more important to do right now.~ */ GOTO 28
  IF ~~ THEN REPLY #38345 /* ~You heard wrong, boy. Now get lost.~ */ GOTO 31
  IF ~~ THEN REPLY #38346 /* ~Perhaps you are right. What is going on in the village, exactly?~ */ GOTO 32
  IF ~~ THEN REPLY #38347 /* ~Very well. I'll be at Imnesvale as soon as I can, then.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #38341 /* ~Madulf... he said he would do what he can, but Nelleck says there's too many! Oh please, my <PRO_LADYLORD>! Please! I... I thought rangers were supposed to help people...~ */
  IF ~~ THEN REPLY #38348 /* ~I do help people. I simply have something more important to do right now.~ */ GOTO 28
  IF ~~ THEN REPLY #38349 /* ~You heard wrong, boy. Now get lost.~ */ GOTO 31
  IF ~~ THEN REPLY #38350 /* ~Perhaps you are right. What is going on in the village, exactly?~ */ GOTO 32
  IF ~~ THEN REPLY #38351 /* ~Very well. I'll be at Imnesvale as soon as I can, then.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 22.0 24.3 25.3
  SAY #38342 /* ~Nelleck says that they'll be at the village soon... no later than three or four days from now. You've got to hurry!~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0 33.0 34.0
  SAY #38343 /* ~I'll run back and tell Minister Lloyd that you're coming! Everyone will be so relieved!~ */
  IF ~~ THEN DO ~SetGlobalTimer("OgronAssault","GLOBAL",THREE_DAYS)
EscapeArea()
~ UNSOLVED_JOURNAL #2971 /* ~Ranger-Protector of the Umar Hills

Delon of Imnesvale came and told me that the village was under assault by orcs coming down from the hills. I told him I would go and help out as soon as possible. I should go within three days at most or it will be too late.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.0 25.0
  SAY #38352 /* ~What... what could be more important than this?! Oooh... Nelleck says that the orcs will be on us within four days at the most... maybe less...~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 31.0
  SAY #38353 /* ~...I... I'll go an' tell Minister Lloyd that you may not be coming. I do so hope you change your mind, my <PRO_LADYLORD>! I was sure you would help us...~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #38354 /* ~If you... if you change your mind... please hurry...~ */
  IF ~~ THEN DO ~SetGlobalTimer("OgronAssault","GLOBAL",THREE_DAYS)
EscapeArea()
~ UNSOLVED_JOURNAL #2972 /* ~Ranger-Protector of the Umar Hills

Delon of Imnesvale came and told me of a group of orcs that seems to have come down from the hills and attacked the village. I have other things to do, so the boy left. If I change my mind, I should go to the village within three days or it will be too late.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 24.1 25.1
  SAY #38355 /* ~I... I thought rangers were good people... that they protected people. I... I can't believe you won't help us anymore...~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 32 // from: 24.2 25.2
  SAY #38356 /* ~Orcs... big ones... are comin' down from the hills. Nelleck saw 'em, and the minister sent me to find you. They'll be at the village in four days... maybe less!~ */
  IF ~  Global("ogrealliance","GLOBAL",1)
!Dead("Madulf")
~ THEN GOTO 33
  IF ~  Global("ogrealliance","GLOBAL",0)
!Dead("Madulf")
~ THEN GOTO 34
  IF ~  Dead("Madulf")
~ THEN GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #38357 /* ~Madulf says he'll help, but Nelleck says there's too many... even for him and those other creatures of his. The minister says you should come quickly, my <PRO_LADYLORD>.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 34 // from: 32.1 32.2
  SAY #38358 /* ~We haven't got anyone t' turn to, except you. And... and you replaced Merella, right? You'll come, then, right?~ */
  IF ~~ THEN GOTO 27
END

IF WEIGHT #5 /* Triggers after states #: 42 even though they appear after this state */
~  Global("umarplot","GLOBAL",1)
~ THEN BEGIN 35 // from:
  SAY #38359 /* ~I... I've found you again, my <PRO_LADYLORD>! It's... it's so hard to find you sometimes! The... the village is in danger again! The minister has asked for you!~ */
  IF ~~ THEN REPLY #38360 /* ~What's going on there now?~ */ GOTO 36
  IF ~~ THEN REPLY #38361 /* ~Go and tell the minister I will be there right away.~ */ GOTO 37
  IF ~~ THEN REPLY #38362 /* ~Sorry, I don't have time to help.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #38363 /* ~It's Umar! The witch! She's come back, and she's threatened to kill everyone if they don't go an' leave right now! The... the minister says he will tell you everything!~ */
  IF ~~ THEN REPLY #38364 /* ~Umar? Very well, go and tell the minister I will be there as soon as I can.~ */ GOTO 37
  IF ~~ THEN REPLY #38365 /* ~I don't have time for this. Tell him to find someone else.~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 35.1 36.0 38.2
  SAY #38366 /* ~Okay! I'll go right now! Hurry, my <PRO_LADYLORD>, there isn't much time!~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #3013 /* ~Ranger-Protector of the Umar Hills

Apparently, the witch Umar has returned to the Imnesvale area and has threatened the village. Delon came and told me of the danger, and I have agreed to go and speak to the mayor immediately.~ */ EXIT
END

IF ~~ THEN BEGIN 38 // from: 35.2 36.1
  SAY #38367 /* ~Don't have time? But... but you helped us fight those orcs... and you saved us all before that. Why... why would you abandon us now? I thought you were a ranger...~ */
  IF ~~ THEN REPLY #38368 /* ~I am a ranger. Now go.~ */ GOTO 39
  IF ~~ THEN REPLY #38369 /* ~Perhaps you are right... what is happening in the village?~ */ GOTO 40
  IF ~~ THEN REPLY #38370 /* ~Very well. Go and tell the minister I will be there as soon as I can.~ */ GOTO 37
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #38371 /* ~I... I can't believe you won't help us. If you... if you change your mind, please come and help! I don't think we can fight this...~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #3017 /* ~Ranger-Protector of the Umar Hills

Delon has come to find me again and has told me some tale about the witch Umar returning and Imnesvale being threatened by her. I told him I haven't time to go and deal with their situation.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.1
  SAY #38372 /* ~It's Umar! The witch! She's come back, and she's threatened to kill everyone if they don't go an' leave right now! The... the minister says he will tell you everything!~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #38373 /* ~I'll go and tell him that you're going to come, my <PRO_LADYLORD>! You must hurry!~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #3013 /* ~Ranger-Protector of the Umar Hills

Apparently, the witch Umar has returned to the Imnesvale area and has threatened the village. Delon came and told me of the danger, and I have agreed to go and speak to the mayor immediately.~ */ EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
InParty("Minsc")
Detect("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
!Global("OgronAttack","GLOBAL",1)
!Global("UmarPlot","GLOBAL",1)
~ THEN BEGIN 42 // from:
  SAY #59064 /* ~Umm... excuse me, sir. Y-y-you... you look like a warrior. Are... are you a warrior? C-c-could you help me?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToDelon","GLOBAL",1)
~ EXTERN ~MINSCJ~ 212
END

IF ~~ THEN BEGIN 43 // from:
  SAY #59070 /* ~I... I don't have any foes, sir...~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 213
END

IF ~~ THEN BEGIN 44 // from:
  SAY #59074 /* ~N-no... not mad as in angry, sir. Mad as in c-c-crazy...~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 216
END
