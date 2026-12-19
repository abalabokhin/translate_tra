// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDIRTYLL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDIRTYLL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 22 even though they appear after this state */
~  Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #7932 /* ~Welcome to Dirty Llew's, sir. We have a fine selection available for you today, straight from the stinking bowels of Faerûn! Heh heh heh.~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 9
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 18
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 3
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("cdrem")
Global("CDRem","MYAREA",0)
~ THEN REPLY #40601 /* ~Can you do anything with these remorhaz shells?~ */ GOTO 25
  IF ~  Global("CDRem","MYAREA",1)
GlobalTimerExpired("CDRemTimer","MYAREA")
~ THEN REPLY #40607 /* ~Is my helmet ready yet, Dirty Llew?~ */ DO ~SetGlobal("CDRem","MYAREA",2)
GiveItemCreate("cdrelm",LastTalkedToBy,0,0,0)
~ GOTO 32
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 4
END

IF WEIGHT #2 /* Triggers after states #: 22 even though they appear after this state */
~  Gender(LastTalkedToBy,FEMALE)
CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN BEGIN 1 // from:
  SAY #9953 /* ~Aye, lass. Welcome to Dirty Llew's. We have a fine selection for a lady with your... discriminating tastes. Heh heh heh.~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 10
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 19
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 5
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("cdrem")
Global("CDRem","MYAREA",0)
~ THEN REPLY #40601 /* ~Can you do anything with these remorhaz shells?~ */ GOTO 26
  IF ~  Global("CDRem","MYAREA",1)
GlobalTimerExpired("CDRemTimer","MYAREA")
~ THEN REPLY #40607 /* ~Is my helmet ready yet, Dirty Llew?~ */ DO ~SetGlobal("CDRem","MYAREA",2)
GiveItemCreate("cdrelm",LastTalkedToBy,0,0,0)
~ GOTO 32
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 6
END

IF WEIGHT #3 /* Triggers after states #: 22 even though they appear after this state */
~  Gender(LastTalkedToBy,FEMALE)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN BEGIN 2 // from:
  SAY #9961 /* ~Oh... my. Dirty Llew's is honored by the presence of such a... lovely... voluptuous... radiant... oh... mmm... lady. Would the alluring lady like to peruse our... wares?~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 11
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 20
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 7
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("cdrem")
Global("CDRem","MYAREA",0)
~ THEN REPLY #40601 /* ~Can you do anything with these remorhaz shells?~ */ GOTO 27
  IF ~  Global("CDRem","MYAREA",1)
GlobalTimerExpired("CDRemTimer","MYAREA")
~ THEN REPLY #40607 /* ~Is my helmet ready yet, Dirty Llew?~ */ DO ~SetGlobal("CDRem","MYAREA",2)
GiveItemCreate("cdrelm",LastTalkedToBy,0,0,0)
~ GOTO 32
  IF ~~ THEN REPLY #9945 /* ~Uh, I have to go now, Dirty Llew.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2 9.2 12.0 29.2
  SAY #9989 /* ~Heh heh heh. It's because of my fondness for the ladies. I have quite a reputation when it comes to my fondness for the ladies, you see. *Quite* a reputation. Heh heh heh.~ */
  IF ~~ THEN REPLY #10028 /* ~Can I see your wares?~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.6 3.1 9.4 12.2 29.4
  SAY #10059 /* ~Thanks for nothin', you lousy no buyin' worthless bastard. Slow-witted son of an aboleth, I hope you fall into an open pit and get eaten by hook horrors. I'll come relieve myself on your grave when you're buried, you cheap, copper-pinching miser scum.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2 10.2 13.0 30.2
  SAY #10060 /* ~Aw, it's just a nickname, you know. I'm a hard worker, so the boys are always calling me "Dirty Llew." Heh heh heh.~ */
  IF ~~ THEN REPLY #10028 /* ~Can I see your wares?~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.6 5.1 10.4 13.2 30.4
  SAY #10088 /* ~Ah, okay. Come back anytime though, missy. Heh heh heh.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2 11.2 14.0 31.2
  SAY #10089 /* ~Oh... oooh... mmm. Did I say... "Dirty Llew"? I meant "Dainty Llew." Ladies are always... uh... telling me how well-groomed and respectable I am. That's me... *Dainty* Llew. Mmm... mmm...~ */
  IF ~~ THEN REPLY #10028 /* ~Can I see your wares?~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10094 /* ~Uh... I have to go now... Dainty Llew.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.6 7.1 11.4 14.2 31.4
  SAY #10096 /* ~Please... come back whenever you... mmm... need anything. Oh... oooh.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0 29.0
  SAY #10097 /* ~Yeah. I know some craftsmen who could turn that shell into a huge shield. Tough, too. It'd cost you 10,000 gold, though. It'd take three days, too. Heh heh.~ */
  IF ~  PartyGoldGT(9999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(10000)
TakePartyItem("HideBee")
SetGlobalTimer("Llew_Timer","GLOBAL",THREE_DAYS)
SetGlobal("Llew_Shield","GLOBAL",1)
~ GOTO 12
  IF ~  PartyGoldLT(10000)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ GOTO 15
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 3
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10111 /* ~I have to go now, Dirty Llew.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 1.0 30.0
  SAY #10112 /* ~Yes, lass. I know some craftsmen who could turn that shell into a huge shield. Tough, too... like me. It'd cost you nine thousand gold, though. It'd take three days, too. Heh heh.~ */
  IF ~  PartyGoldGT(8999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(9000)
TakePartyItem("HideBee")
SetGlobalTimer("Llew_Timer","GLOBAL",THREE_DAYS)
SetGlobal("Llew_Shield","GLOBAL",1)
~ GOTO 13
  IF ~  PartyGoldLT(9000)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ GOTO 16
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 5
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10111 /* ~I have to go now, Dirty Llew.~ */ GOTO 6
END

IF ~~ THEN BEGIN 11 // from: 2.0 31.0
  SAY #10139 /* ~Oh... mmm... yes. I know some craftsmen who could turn that shell into a huge, thick sh... shield. Cost you sev... five thousand gold and take three days, though. Mmm. Ooooh.~ */
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(5000)
TakePartyItem("HideBee")
SetGlobalTimer("Llew_Timer","GLOBAL",THREE_DAYS)
SetGlobal("Llew_Shield","GLOBAL",1)
~ GOTO 14
  IF ~  PartyGoldLT(5000)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ GOTO 17
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 7
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10166 /* ~Uh... I have to go now, Dirty Llew.~ */ GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #10167 /* ~Terrific. Your shield will be ready in three days. Come pick it up then.~ */
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 3
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10166 /* ~Uh... I have to go now, Dirty Llew.~ */ GOTO 4
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #10251 /* ~Terrific. Your shield will be ready in three days. Come pick it up then, lass. I'll be waiting here... in the dark... alone. Heh heh.~ */
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 5
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10166 /* ~Uh... I have to go now, Dirty Llew.~ */ GOTO 6
END

IF ~~ THEN BEGIN 14 // from: 11.0
  SAY #10261 /* ~Oooh... yes... a most excellent choice, my dear. Come back in three days and I will be waiting with your shield. Oooh... Mmm...~ */
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 7
  IF ~~ THEN REPLY #10110 /* ~Let me see your wares.~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #9945 /* ~Uh, I have to go now, Dirty Llew.~ */ GOTO 8
END

IF ~~ THEN BEGIN 15 // from: 9.1
  SAY #10276 /* ~Eh? You don't have enough gold you stinky bastard! Get lost until you have some coin.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.1
  SAY #10277 /* ~Poor dear, you don't seem to have enough money. Don't worry, lass. I'll keep it here for you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 11.1
  SAY #10278 /* ~Ooooh, my darling... you don't appear to have enough gold coin here. Perhaps we could... uh, I mean... perhaps you could come back later when you have the money. Don't worry... mmm... oooh. I'll still be here. Waiting.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.1 29.1
  SAY #10279 /* ~Yeah, here it is, you impatient son of an aboleth.~ */
  IF ~~ THEN REPLY #10280 /* ~Thanks. Can I see your wares?~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10281 /* ~Farewell, Dirty Llew.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 1.1 30.1
  SAY #10282 /* ~Yes, dear. It's right here. Heh heh.~ */
  IF ~~ THEN REPLY #10280 /* ~Thanks. Can I see your wares?~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10281 /* ~Farewell, Dirty Llew.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 2.1 31.1
  SAY #10327 /* ~Ooooh. Mmmm. Yes. Here, my... lovely... darling.~ */
  IF ~~ THEN REPLY #10382 /* ~Uh... okay. Can I see your wares?~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10281 /* ~Farewell, Dirty Llew.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #18332 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  GlobalLT("Umber_Hulk_Armor","GLOBAL",15)
PartyHasItem("HideUmb")
!NumberOfTimesTalkedTo(0)
~ THEN BEGIN 22 // from:
  SAY #18333 /* ~Heh heh... hey there. I see you have a fine, sturdy umber hulk hide with you. Makes excellent armor, umber hulk hide. I happen to have a suit, if you're interested. I'd trade you this suit for the hides you have on you. It's only available for a limited time. Interested?~ */
  IF ~~ THEN REPLY #18334 /* ~Sure. Here you go.~ */ DO ~TakePartyItemAll("HideUmb")
SetGlobal("Umber_Hulk_Armor","GLOBAL",15)
GiveItemCreate("UmHulk",LastTalkedToBy,1,1,1)
~ GOTO 23
  IF ~~ THEN REPLY #18335 /* ~No thanks.~ */ DO ~IncrementGlobal("Umber_Hulk_Armor","GLOBAL",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #18336 /* ~Excellent. Here you are. A fine suit of armor for you.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #18338 /* ~Thanks. What do you have for sale?~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN REPLY #18338 /* ~Thanks. What do you have for sale?~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #18338 /* ~Thanks. What do you have for sale?~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10281 /* ~Farewell, Dirty Llew.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #18337 /* ~Ah. It's a crying shame, you know. Good umber hulk hides going to waste like that.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #18345 /* ~What do you have for sale?~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN REPLY #18345 /* ~What do you have for sale?~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #18345 /* ~What do you have for sale?~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10281 /* ~Farewell, Dirty Llew.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 0.4
  SAY #40602 /* ~Sure. I know some craftsmen who can make helmets out of them. It'll cost 8000 gold.~ */
  IF ~  PartyGoldGT(7999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(8000)
TakePartyItem("cdrem")
DestroyItem("cdrem")
SetGlobal("CDRem","MYAREA",1)
SetGlobalTimer("CDRemTimer","MYAREA",THREE_DAYS)
~ GOTO 28
  IF ~~ THEN REPLY #40603 /* ~I need some time to gather that much gold.~ */ GOTO 29
  IF ~~ THEN REPLY #40604 /* ~Thanks for the information.~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 1.4
  SAY #40609 /* ~Sure. I know some craftsmen who can make helmets out of them. It'll cost 7000 gold.~ */
  IF ~  PartyGoldGT(6999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(7000)
TakePartyItem("cdrem")
DestroyItem("cdrem")
SetGlobal("CDRem","MYAREA",1)
SetGlobalTimer("CDRemTimer","MYAREA",THREE_DAYS)
~ GOTO 28
  IF ~~ THEN REPLY #40603 /* ~I need some time to gather that much gold.~ */ GOTO 30
  IF ~~ THEN REPLY #40604 /* ~Thanks for the information.~ */ GOTO 30
END

IF ~~ THEN BEGIN 27 // from: 2.4
  SAY #40610 /* ~For you, my lovely, I know some craftsmen who can make helmets out of them. It'll cost 5000 gold.~ */
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #10098 /* ~Okay. Sounds good.~ */ DO ~TakePartyGold(5000)
TakePartyItem("cdrem")
DestroyItem("cdrem")
SetGlobal("CDRem","MYAREA",1)
SetGlobalTimer("CDRemTimer","MYAREA",THREE_DAYS)
~ GOTO 28
  IF ~~ THEN REPLY #40603 /* ~I need some time to gather that much gold.~ */ GOTO 31
  IF ~~ THEN REPLY #40604 /* ~Thanks for the information.~ */ GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 25.0 26.0 27.0
  SAY #40605 /* ~Come back in three days and I'll have your helmet ready.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN GOTO 29
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN GOTO 30
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 25.1 25.2 28.0 32.0
  SAY #40606 /* ~Anything else I can do for you?~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 9
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 18
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 3
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 4
END

IF ~~ THEN BEGIN 30 // from: 26.1 26.2 28.1 32.1
  SAY #40606 /* ~Anything else I can do for you?~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 10
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 19
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 5
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ GOTO 6
END

IF ~~ THEN BEGIN 31 // from: 27.1 27.2 28.2 32.2
  SAY #40606 /* ~Anything else I can do for you?~ */
  IF ~  GlobalLT("Llew_Shield","GLOBAL",1)
PartyHasItem("HideBee")
~ THEN REPLY #9939 /* ~Dirty Llew, do you know anyone who could do anything with these beetle shells?~ */ GOTO 11
  IF ~  !GlobalTimerNotExpired("Llew_Timer","GLOBAL")
Global("Llew_Shield","GLOBAL",1)
~ THEN REPLY #9940 /* ~Is my shield ready yet, Dirty Llew?~ */ DO ~SetGlobal("Llew_Shield","GLOBAL",2)
GiveItemCreate("BeetShld",LastTalkedToBy,1,1,1)
~ GOTO 20
  IF ~~ THEN REPLY #9941 /* ~Why do they call you "Dirty Llew"?~ */ GOTO 7
  IF ~~ THEN REPLY #9943 /* ~Great, let me see your wares.~ */ DO ~StartStore("LDD_DL3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #9945 /* ~Uh, I have to go now, Dirty Llew.~ */ GOTO 8
END

IF ~~ THEN BEGIN 32 // from: 0.5 1.5 2.5
  SAY #40608 /* ~Here you are.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN GOTO 29
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN GOTO 30
  IF ~  Gender(LastTalkedToBy,FEMALE)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN GOTO 31
END
