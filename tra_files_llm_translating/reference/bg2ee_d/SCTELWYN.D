// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SCTELWYN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SCTELWYN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #7 /* Triggers after states #: 73 70 69 58 56 55 43 even though they appear after this state */
~  InPartySlot(LastTalkedToBy,0)
Global("BeholderPlot","GLOBAL",2)
Global("SculptorPlot","GLOBAL",0)
Global("SculptorDone","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #29222 /* ~Helm looks to you with favor for what you have done. I have a task that needs completion if you seek his further gratitude.~ */
  IF ~~ THEN REPLY #29296 /* ~I will listen. What is it that you need?~ */ GOTO 2
  IF ~~ THEN REPLY #29297 /* ~I do not have time for this right now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 39.1
  SAY #29298 /* ~I see. Return when you do. I would have your full attention on this matter.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #29299 /* ~I knew you would not disappoint; you have already proven reliable. Here is the duty I require. Bear with me, for the telling is a little complicated.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 40.0
  SAY #29300 /* ~It is my responsibility to furnish this temple with the artifacts that speak of Helm's glory. Objects that please the eye draw the mind into the glory of Helm.~ */
  IF ~~ THEN REPLY #29301 /* ~And what would you have me do?~ */ GOTO 4
  IF ~~ THEN REPLY #29302 /* ~This place reflects the pride you take in your position.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #29303 /* ~Athkatla is lucky to have an exceptional artist visiting, second only perhaps to that poor Prism of Nashkel. What a loss his death was to us.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #29304 /* ~I speak of Sir Sarles, who is making a brief stop before leaving for Calimshan. We wish to use this great opportunity to commission a work from him.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29305 /* ~But nothing is ever easy. Aside from his enormous commission fee, he claims he will work in nothing short of pure illithium—a metal more valued than gold! ~ */
  IF ~~ THEN REPLY #29306 /* ~That is problematic. What can I do?~ */ GOTO 7
  IF ~~ THEN REPLY #29307 /* ~Can nothing be done to sway his mind?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #29308 /* ~This is where you come in. I would ask that you convince Sarles to honor Helm. Other churches court him as well, though they have no more illithium than we.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 8 // from: 15.0
  SAY #29309 /* ~Do as you must. Be stern in your negotiations. None should exceed Helm in this. Try to avoid hurting anyone, but answer threats in kind. Sarles is worth it.~ */
  IF ~~ THEN REPLY #29310 /* ~Will I be reimbursed if I must spend my own gold on him?~ */ GOTO 9
  IF ~~ THEN REPLY #29311 /* ~What if another temple has secured him first?~ */ GOTO 12
  IF ~~ THEN REPLY #29312 /* ~This is a mere errand quest. It is beneath me.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #29313 /* ~You will be paid as best as the coffers of Helm will allow. If you do not come out ahead, count it towards your service to Helm—a donation in another form.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 12.0
  SAY #29314 /* ~Delay will allow other temples to outstep us. Go to Sarles at the Jysstev estate in the southeast section of the Government District.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #29315 /* ~Conduct yourself with discipline; you are the eyes of Helm in this enterprise.~ */
  IF ~~ THEN DO ~SetGlobal("SculptorPlot","GLOBAL",2)
~ UNSOLVED_JOURNAL #2073 /* ~Gain the services of Sir Sarles for the temple

Guardian Telwyn of the temple of Helm asked me to commission the master sculptor Sir Sarles to make a piece of artistry while he is in Athkatla. I will need to procure illithium for the artist and convince him to lower his outlandish fee. The other temples in the city will also be vying for his favor. Sir Sarles is staying in the Jysstev estate in the southeast corner of the Government District.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.1 13.0 13.1
  SAY #29316 /* ~I am certain he will choose Helm no matter what deal he has already struck. None are more worthy. Pay what you must to encourage him, and you will be compensated.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 8.2
  SAY #29317 /* ~Beneath you? How is the bidding of Helm beneath you? You are free to refuse if you wish, though the slight will not be forgotten.~ */
  IF ~~ THEN REPLY #29318 /* ~I promise nothing, but I will try.~ */ GOTO 12
  IF ~~ THEN REPLY #29319 /* ~My apologies. I will serve as best I can.~ */ GOTO 12
END

IF WEIGHT #14 /* Triggers after states #: 35 34 41 39 37 24 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("SculptorPlot","GLOBAL",2)
Global("SculptorDone","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
!Global("SarlesPissed","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #29320 /* ~It is your responsibility to commission a work of art from the sculptor Sir Sarles. See that he serves the glory of Helm.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 7.0
  SAY #29321 /* ~You will have to secure enough illithium to keep him happy and convince him to accept an affordable commission. Discuss this with Sarles, he may be reasonable.~ */
  IF ~~ THEN GOTO 8
END

IF WEIGHT #15 /* Triggers after states #: 35 34 41 39 37 24 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("SculptorPlot","GLOBAL",5)
InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #29322 /* ~The Unsleeping Eyes of Helm have much to keep them busy now! We have received word that Sarles will work for us! I cannot thank you enough. ~ */
  IF ~~ THEN DO ~EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(61262)
EraseJournalEntry(2088)
GiveGoldForce(1000)
SetGlobal("SculptorDone","GLOBAL",1)
AddexperienceParty(20000)
~ SOLVED_JOURNAL #47721 /* ~Gain the services of Sir Sarles for the temple

I managed to secure the services of the artist, Sir Sarles, for the church... although it was certainly not easy. He had demanded to use pure illithium, which I had to obtain from a murderous gnome named Neb. Still, the task is done.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 29.0 29.1
  SAY #29323 /* ~Now, to what you are owed. You have served Helm with due care and have earned a portion of the artist's commission to cover any cost you paid.~ */
  IF ~  Global("JoinHelm","GLOBAL",1)
~ THEN GOTO 18
  IF ~  Global("JoinHelm","GLOBAL",0)
~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #29324 /* ~But mere gold is not worthy of your service. You are of the chosen of Helm. You deserve greater tools with which to spread the word of Helm.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #29325 /* ~You have earned more than mere gold as well. Helm is practical and would have his payment be so as well. You shall have the Helm of Glory, to further yourself.~ */
  IF ~~ THEN DO ~GiveItemCreate("HELM03",LastTalkedToBy,0,0,0)
~ GOTO 30
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #29326 /* ~Helm grants you the boon of choice. Which will you choose to further your fight? We have the Ring of Holiness, the Armor of Faith, and a Staff-Spear.~ */
  IF ~~ THEN REPLY #29327 /* ~The Ring of Holiness.~ */ GOTO 21
  IF ~~ THEN REPLY #29328 /* ~The Armor of Faith.~ */ GOTO 22
  IF ~~ THEN REPLY #29329 /* ~The Staff-Spear.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #29330 /* ~Your choice is made, though each choice here was wise. The ring is for those who judge. Do not disgrace the source. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",1)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 30
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #29331 /* ~Your choice is made, though each choice here was wise. The armor is a practical gift, one Helm would approve of. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",2)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 30
END

IF ~~ THEN BEGIN 23 // from: 20.2
  SAY #29332 /* ~Your choice is made, though each choice here was wise. The weapon will smite your enemies in the name of Helm. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",3)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 30
END

IF WEIGHT #8 /* Triggers after states #: 73 70 69 58 56 55 43 even though they appear after this state */
~  PartyHasItem("MISC6S")
Global("SarlesPissed","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",0)
!Dead("Oisig")
InMyArea("Oisig")
~ THEN BEGIN 24 // from:
  SAY #29333 /* ~<CHARNAME>, what is wrong? Has Sir Sarles proven difficult to deal with?~ */
  IF ~~ THEN REPLY #29334 /* ~I could not please him. This illithium alloy was not enough. He has gone.~ */ DO ~TakePartyItem("MISC6S")
SetGlobal("SculptorDone","GLOBAL",1)
EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(2088)
EraseJournalEntry(61261)
EraseJournalEntry(61262)
~ GOTO 26
  IF ~~ THEN REPLY #29335 /* ~He has refused to work for anyone, despite all that I did for him.~ */ DO ~TakePartyItem("MISC6S")
SetGlobal("SculptorDone","GLOBAL",1)
EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(2088)
EraseJournalEntry(61261)
EraseJournalEntry(61262)
~ GOTO 26
  IF ~~ THEN REPLY #29336 /* ~He has proven unreasonable. I did everything he asked!~ */ DO ~TakePartyItem("MISC6S")
SetGlobal("SculptorDone","GLOBAL",1)
EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(2088)
EraseJournalEntry(61261)
EraseJournalEntry(61262)
~ GOTO 26
END

IF WEIGHT #17 /* Triggers after states #: 31 35 34 41 39 37 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("NoProtagTalk","LOCALS",0)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 25 // from:
  SAY #29337 /* ~This matter requires those closest to Helm. I would speak to <CHARNAME> and <CHARNAME> alone.~ */
  IF ~~ THEN DO ~SetGlobal("NoProtagTalk","LOCALS",1)
SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.1 24.2
  SAY #29338 /* ~Then there is nothing left to it. What's done is done. We will commission work from a local artist as soon as we can, using this alloy. A pity, but it...~ */
  IF ~~ THEN SOLVED_JOURNAL #47723 /* ~Gain the services of Sir Sarles for the temple

The illithium alloy that Jerlia created did not fool Sir Sarles. Luckily, however, the head of the temple mistook the amorphous lump of metal as an actual piece of sculpture and was impressed by it, and the cleric who asked me to perform the service was too embarrassed to tell his superior otherwise. Everything turned out well.~ */ EXTERN ~BHOISIG~ 44
END

IF ~~ THEN BEGIN 27 // from:
  SAY #29340 /* ~It was to be, High Watcher, but no longer.~ */
  IF ~~ THEN EXTERN ~BHOISIG~ 45
END

IF ~~ THEN BEGIN 28 // from:
  SAY #29342 /* ~As you would have it, High Watcher Oisig.~ */
  IF ~~ THEN DO ~AddexperienceParty(10000)
~ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #29345 /* ~Helm guided us through the mire of pretentious artists and nobles and granted us a humble tribute that is still worthy. You have gained his blessing.~ */
  IF ~~ THEN REPLY #29346 /* ~I have enjoyed being in his service.~ */ GOTO 17
  IF ~~ THEN REPLY #29347 /* ~I am just glad this is over now.~ */ GOTO 17
END

IF ~~ THEN BEGIN 30 // from: 19.0 21.0 22.0 23.0
  SAY #29445 /* ~Report back to me when you are able. We have allies that will require your service.~ */
  IF ~  Global("SarlesPissed","GLOBAL",1)
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Yoshimo")
~ THEN UNSOLVED_JOURNAL #2074 /* ~Another mission for the temple

Now that this business with the artist is finished, Guardian Telwyn has asked that I return to the temple as soon as I am able to continue to work on the temple's behalf.~ */ EXIT
  IF ~  Global("SarlesPissed","GLOBAL",1)
IfValidForPartyDialogue("Keldorn")
~ THEN SOLVED_JOURNAL #2074 /* ~Another mission for the temple

Now that this business with the artist is finished, Guardian Telwyn has asked that I return to the temple as soon as I am able to continue to work on the temple's behalf.~ */ EXTERN ~KELDORJ~ 168
  IF ~  Global("SarlesPissed","GLOBAL",1)
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN SOLVED_JOURNAL #2074 /* ~Another mission for the temple

Now that this business with the artist is finished, Guardian Telwyn has asked that I return to the temple as soon as I am able to continue to work on the temple's behalf.~ */ EXTERN ~AERIEJ~ 106
  IF ~  Global("SarlesPissed","GLOBAL",1)
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Yoshimo")
~ THEN SOLVED_JOURNAL #2074 /* ~Another mission for the temple

Now that this business with the artist is finished, Guardian Telwyn has asked that I return to the temple as soon as I am able to continue to work on the temple's behalf.~ */ EXTERN ~YOSHJ~ 82
  IF ~  Global("SarlesPissed","GLOBAL",0)
~ THEN SOLVED_JOURNAL #2074 /* ~Another mission for the temple

Now that this business with the artist is finished, Guardian Telwyn has asked that I return to the temple as soon as I am able to continue to work on the temple's behalf.~ */ EXIT
END

IF WEIGHT #16 /* Triggers after states #: 35 34 41 39 37 73 70 69 58 56 55 43 even though they appear after this state */
~  GlobalLT("StealingPlot","GLOBAL",5)
Global("SculptorDone","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 31 // from:
  SAY #29446 /* ~I have a duty for you to perform. It has been requested of us that we assist the temple of Lathander in their dispute with the worshippers of Talos. ~ [TELWYN07] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #29447 /* ~We have remained neutral in this matter, but the balance of the situation has shifted, and should one side gain dominance over another there will be chaos.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #29448 /* ~Go. Speak with Dawnbringer Sain, my counterpart in the hall of Lathander. Helm be your guide through the halls of friends, and the trials of enemies.~ */
  IF ~~ THEN DO ~SetGlobal("TelwynSent","GLOBAL",1)
~ UNSOLVED_JOURNAL #2075 /* ~Another mission for the temple

Guardian Telwyn asked that I go to the temple of Lathander and speak to a cleric named Dawnbringer Sain. While usually neutral, the temple of Helm has decided that I should aid Lathander in a particular matter, such that the conflict with Talos does not turn into chaos.~ */ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 41 39 37 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("StealingPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",1)
Global("TelwynSent","GLOBAL",1)
~ THEN BEGIN 34 // from:
  SAY #29449 /* ~Seek the instruction of the Dawnbringer in the temple of Lathander. His will is your next assignment.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 /* Triggers after states #: 41 39 37 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("StealingPlot","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
Global("JoinedLathander","GLOBAL",0)
Global("Stole","LOCALS",0)
~ THEN BEGIN 35 // from:
  SAY #29466 /* ~The High Mornmaster of Lathander has sent word you are to be congratulated. You have done well by helping the balance of power here.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #29468 /* ~Helm takes pride in your service to him. Know that you are well thought of here.~ */
  IF ~~ THEN DO ~SetGlobal("Stole","LOCALS",1)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 73 70 69 58 56 55 43 even though they appear after this state */
~  OR(2)
Global("BeholderPlot","GLOBAL",0)
Global("StealingPlot","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 37 // from:
  SAY #29547 /* ~Helm requires nothing further for the moment. You will be summoned if you are needed.~ [TELWYN06] */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 /* Triggers after states #: 41 39 73 70 69 58 56 55 43 even though they appear after this state */
~  Global("NoProtagTalk","LOCALS",1)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 38 // from:
  SAY #30935 /* ~This matter requires those closest to Helm. I would speak to <CHARNAME> and <CHARNAME> alone.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 73 70 69 58 56 55 43 even though they appear after this state */
~  InPartySlot(LastTalkedToBy,0)
!Global("BeholderPlot","GLOBAL",2)
GlobalGT("BeholderPlot","GLOBAL",0)
Global("SculptorPlot","GLOBAL",0)
Global("SculptorDone","GLOBAL",0)
~ THEN BEGIN 39 // from:
  SAY #33176 /* ~Hail! Are you one that would serve alongside the guardians of Helm? I can tell that you are of a like mind with many that follow the Vigilant One.~ [TELWYN02] */
  IF ~~ THEN REPLY #33177 /* ~Tell me what it is that you require.~ */ GOTO 40
  IF ~~ THEN REPLY #33178 /* ~I do not have time for a new task just yet. Perhaps later.~ */ GOTO 1
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #33179 /* ~It is a complicated matter, so I trust you will bear with me in the telling.~ */
  IF ~~ THEN GOTO 3
END

IF WEIGHT #11 /* Triggers after states #: 73 70 69 58 56 55 43 even though they appear after this state */
~  GlobalGT("Stripped","GLOBAL",0)
~ THEN BEGIN 41 // from:
  SAY #37870 /* ~Your service is no longer required here. Such as you are not worthy of serving in the name of Helm. All church tasks you have been involved in are considered finished. ~ [TELWYN08] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #37871 /* ~Leave, and make no claim to be in our graces. You are not of us anymore.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("OHD_PLOT","GLOBAL",2)
Global("OHD_Telwyn_Spawn","AR0901",3)
GlobalLT("OHD_Telwyn_Slapped","LOCALS",7)
~ THEN BEGIN 43 // from:
  SAY #74936 /* ~Who goes there? Identify yourself!~ */
  IF ~~ THEN REPLY #74937 /* ~My name is unimportant. For the moment, the only thing that matters is what you tell us in the next three minutes—which may be the last three minutes of your life.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #74938 /* ~Are you threatening me?~ */
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #74939 /* ~Tell us what we want to know and you've naught to fear from us.~ */ GOTO 51
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #74939 /* ~Tell us what we want to know and you've naught to fear from us.~ */ GOTO 45
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #74940 /* ~Why yes, I am. If you've got a problem with that, I'm afraid you're going to have to live with it. How long you have to live with it is entirely your choice.~ */ GOTO 51
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #74940 /* ~Why yes, I am. If you've got a problem with that, I'm afraid you're going to have to live with it. How long you have to live with it is entirely your choice.~ */ GOTO 45
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #74941 /* ~I don't make threats. I don't need to make threats, not when I've got friends like Dorn here. Isn't that right, Dorn?~ */ EXTERN ~DORNJ~ 354
END

IF ~~ THEN BEGIN 45 // from: 44.1 44.3
  SAY #74943 /* ~What is this? Who are you?~ */
  IF ~~ THEN REPLY #74944 /* ~Friends of a friend. Guardian Terpfen. We need to find him. I understand you're the man to talk to about that.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0 59.0
  SAY #74945 /* ~Terpfen? What do you want with him?~ */
  IF ~~ THEN REPLY #74946 /* ~We're going to give him a hundred gold pieces and the deed for a small barony in eastern Tethyr. What do you think we're going to do to him, idiot?~ */ GOTO 47
  IF ~~ THEN REPLY #74947 /* ~You don't want to know. And I really don't want to show you. And you really, really don't want me to show you. So why don't you just tell us where he is, and we'll be on our way?~ */ GOTO 53
  IF ~  OR(2)
!CheckStatGT(Player1,13,CHR)
!CheckStatGT(Player1,13,STR)
~ THEN REPLY #74948 /* ~Don't worry. We'll kill him quickly. You, on the other hand, will die after an horrifically extended period of prolonged agony if you don't tell us what we want to know. NOW.~ */ GOTO 50
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #74948 /* ~Don't worry. We'll kill him quickly. You, on the other hand, will die after an horrifically extended period of prolonged agony if you don't tell us what we want to know. NOW.~ */ GOTO 51
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #74949 /* ~There's no need to be rude.~ */
  IF ~~ THEN REPLY #74950 /* ~No, but it is fun.~ */ GOTO 48
  IF ~~ THEN REPLY #74951 /* ~I'm sorry. Piousness just... brings that out in me. It's a weakness.~ */ GOTO 51
  IF ~~ THEN REPLY #74952 /* ~No, there's a need to be concise and to the point. You bring the concise. Dorn's blade can handle the point. Where is Terpfen?~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #74953 /* ~We'll see how you enjoy dancing on the end of my blade!~ */
  IF ~~ THEN DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",5)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.2 51.1
  SAY #74954 /* ~All right, your point is made. I'll tell you what you want to know.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 46.2 49.0 55.0 56.0 57.0
  SAY #74955 /* ~Terpfen was assigned to escort a priest of Tyr to Trademeet a week ago. The priest received an omen and halted their progress, insisting on setting up a camp a day or two south of the city.~ */
  IF ~~ THEN REPLY #74956 /* ~Thank you for your assistance, Telwyn. You've been very helpful. Dorn, let's go.~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91248,QUEST)
~ EXTERN ~DORNJ~ 355
  IF ~~ THEN REPLY #74957 /* ~You'll find I'm a <PRO_MANWOMAN> of my word. Once you swear on your honor as a paladin of Helm this conversation will remain a private matter, I'll leave you in peace.~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91248,QUEST)
~ GOTO 52
  IF ~~ THEN REPLY #74958 /* ~Your assistance has been invaluable, Telwyn. My associate here will ensure that remains the case.~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91248,QUEST)
~ EXTERN ~DORNJ~ 357
  IF ~~ THEN REPLY #77528 /* ~Your assistance has been invaluable, Telwyn. For that, I'll make your death as quick and painless as possible. ~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91248,QUEST)
SetGlobal("OHD_Telwyn_Spawn","AR0901",99)
SetGlobal("TempleShout0901","GLOBAL",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 44.0 44.2 46.3 47.1 53.2 54.0
  SAY #74965 /* ~I'm not telling you anything.~ */
  IF ~  OR(2)
!CheckStatGT(Player1,13,STR)
!CheckStatGT(Player1,13,CHR)
~ THEN REPLY #74966 /* ~Oh, don't be that way, please. I despise bloodshed.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #74966 /* ~Oh, don't be that way, please. I despise bloodshed.~ */ GOTO 49
  IF ~  OR(2)
!CheckStatGT(Player1,13,DEX)
!CheckStatGT(Player1,12,CHR)
~ THEN REPLY #74967 /* ~Your devotion to silence won't be nearly so noble after I cut your tongue from your mouth. Tell me what I wish to know!~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",5)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #74967 /* ~Your devotion to silence won't be nearly so noble after I cut your tongue from your mouth. Tell me what I wish to know!~ */ GOTO 55
  IF ~~ THEN REPLY #74968 /* ~I don't want you to tell me. I want you to tell him. Dorn...?~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",6)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 50.1
  SAY #74969 /* ~On my honor as Helm's loyal servant, I swear I'll tell no one!~ */
  IF ~~ THEN REPLY #74970 /* ~Excellent. Fare you well, Guardian Telwyn.~ */ EXTERN ~DORNJ~ 355
END

IF ~~ THEN BEGIN 53 // from: 46.1
  SAY #74971 /* ~Are you threatening me?~ */
  IF ~~ THEN REPLY #74972 /* ~Maybe a little. Is it working?~ */ GOTO 54
  IF ~~ THEN REPLY #74973 /* ~Do you feel threatened?~ */ EXTERN ~DORNJ~ 358
  IF ~~ THEN REPLY #74974 /* ~Merely stating a series of facts it would do you well to be aware of. Now, where can we find Guardian Terpfen?~ */ GOTO 51
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #74977 /* ~I am a paladin of Helm. I have no fear of the likes of you.~ */
  IF ~~ THEN REPLY #74978 /* ~Any day you learn something new is a good day. You, my friend, are about to learn the error of your ways. Unless you tell us what we want to know, of course.~ */ GOTO 51
  IF ~~ THEN REPLY #74979 /* ~All right then. I guess we do this the hard way.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",5)
Enemy()
~ EXIT
END

IF WEIGHT #1 ~  Global("OHD_Telwyn_Spawn","AR0901",8)
~ THEN BEGIN 55 // from: 51.3
  SAY #74980 /* ~Mercy! I'll tell you what you wish to know.~ */
  IF ~~ THEN REPLY #74981 /* ~See? Who said Everwatch Knights were unreasonable? I seek Guardian Terpfen. Where is he?~ */ GOTO 50
END

IF WEIGHT #2 ~  Global("OHD_Telwyn_Spawn","AR0901",9)
~ THEN BEGIN 56 // from:
  SAY #74982 /* ~Mercy, I beg of you! I'll tell you anything you want, just spare my life.~ */
  IF ~~ THEN REPLY #74983 /* ~I said I despised bloodshed, and you still went and made us shed blood. I'd kill you for that if I didn't need to know where to find Terpfen.~ */ DO ~SetGlobal("OHD_Telwyn_Spawn","AR0901",6)
~ GOTO 50
  IF ~~ THEN REPLY #74984 /* ~You did hear me say I despise bloodshed, right? And yet you go and make us shed blood. It's just rude.~ */ DO ~SetGlobal("OHD_Telwyn_Spawn","AR0901",6)
~ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.1
  SAY #74985 /* ~Forgive me, please. I just sought to protect my fellow knight.~ */
  IF ~~ THEN REPLY #74986 /* ~An admirable position. All right, I'll forgive this lapse of etiquette if you tell me where we can find Terpfen.~ */ GOTO 50
  IF ~~ THEN REPLY #74987 /* ~I understand your position. But if there's one thing I cannot abide, it's rudeness.~ */ EXTERN ~DORNJ~ 359
END

IF WEIGHT #3 ~  Global("OHD_PLOT","GLOBAL",2)
Global("OHD_Telwyn_Spawn","AR0901",4)
GlobalLT("OHD_Telwyn_Slapped","LOCALS",7)
~ THEN BEGIN 58 // from:
  SAY #75002 /* ~Who goes there? Identify yourself!~ */
  IF ~~ THEN REPLY #75003 /* ~My name is <CHARNAME>. And you are Guardian Telwyn, are you not?~ */ GOTO 60
  IF ~~ THEN REPLY #75004 /* ~My name is <CHARNAME>. Are you Guardian Telwyn?~ */ GOTO 61
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75005 /* ~Oh, forget this.~ */ GOTO 59
  IF ~  !CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75005 /* ~Oh, forget this.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 58.2
  SAY #75006 /* ~Ah! What is the meaning of this?~ */
  IF ~~ THEN REPLY #75007 /* ~You know something I want to know, Guardian Telwyn. Tell me, where can I find the Everwatch Knight Terpfen?~ */ GOTO 46
END

IF ~~ THEN BEGIN 60 // from: 58.0
  SAY #75008 /* ~I am. What can I do for you, <CHARNAME>?~ */
  IF ~~ THEN REPLY #75009 /* ~I seek another Everwatch Knight, a man named Terpfen. You know him?~ */ GOTO 62
END

IF ~~ THEN BEGIN 61 // from: 58.1
  SAY #99879 /* ~I am. What can I do for you, <CHARNAME>?~ */
  IF ~~ THEN REPLY #75009 /* ~I seek another Everwatch Knight, a man named Terpfen. You know him?~ */ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 60.0 61.0
  SAY #75010 /* ~I do. Unfortunately, Terpfen isn't here at the moment.~ */
  IF ~~ THEN REPLY #75011 /* ~That is unfortunate. My business with him is rather urgent. Do you know where I can find him?~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #75013 /* ~I'd be happy to deliver a message to him myself, once he returns.~ */
  IF ~~ THEN REPLY #75014 /* ~I'm afraid this sort of thing is best handled face-to-face. Where is he now?~ */ GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #75015 /* ~What is the nature of your business with Terpfen?~ */
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75016 /* ~It's a family matter. I really can speak of it only to him. You understand.~ */ GOTO 67
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75016 /* ~It's a family matter. I really can speak of it only to him. You understand.~ */ GOTO 65
  IF ~~ THEN REPLY #75017 /* ~It's a sensitive business matter. I can really only speak of it to him. You understand.~ */ GOTO 66
  IF ~~ THEN REPLY #75018 /* ~We're going to kill him.~ */ GOTO 68
END

IF ~~ THEN BEGIN 65 // from: 64.1 67.0 67.1 69.0 70.0 73.0
  SAY #75019 /* ~Terpfen was assigned to escort a priest of Tyr to Trademeet a week ago. The priest received an omen and halted their progress, insisting on setting up a camp a day or two south of the city.~ */
  IF ~~ THEN REPLY #75020 /* ~Thank you for your assistance, Telwyn. You've been very helpful. Dorn, let's go.~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91214,QUEST_DONE)
AddJournalEntry(91248,QUEST)
~ EXTERN ~DORNJ~ 355
  IF ~~ THEN REPLY #75021 /* ~Your assistance has been invaluable, Telwyn. My associate here will ensure that remains the case.~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91214,QUEST_DONE)
AddJournalEntry(91248,QUEST)
~ EXTERN ~DORNJ~ 357
  IF ~~ THEN REPLY #77528 /* ~Your assistance has been invaluable, Telwyn. For that, I'll make your death as quick and painless as possible. ~ */ DO ~RevealAreaOnMap("OH5300")
SetGlobal("OHD_PLOT","GLOBAL",3)
EraseJournalEntry(91214)
AddJournalEntry(91214,QUEST_DONE)
AddJournalEntry(91248,QUEST)
SetGlobal("OHD_Telwyn_Spawn","AR0901",99)
SetGlobal("TempleShout0901","GLOBAL",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 64.2
  SAY #75022 /* ~A business matter, you say? How much is finding Terpfen worth to you?~ */
  IF ~~ THEN REPLY #75023 /* ~How much is telling us worth to you?~ */ GOTO 67
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75024 /* ~More than your miserable life.~ */ DO ~SetGlobal("OHD_Telwyn_Slapped","LOCALS",1)
~ EXIT
  IF ~  !CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75024 /* ~More than your miserable life.~ */ DO ~SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
SetGlobal("OHD_Telwyn_Slapped","LOCALS",99)
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 64.0 66.0
  SAY #75025 /* ~I'd think something like that could easily be worth... 10 gold pieces.~ */
  IF ~  PartyGoldGT(9)
~ THEN REPLY #75026 /* ~Easily.~ */ DO ~TakePartyGold(10)
~ GOTO 65
  IF ~  PartyGoldGT(9)
~ THEN REPLY #75027 /* ~I thought you were a paladin of Helm, not Waukeen. Very well, 10 gold pieces. Now where is he?~ */ DO ~TakePartyGold(10)
~ GOTO 65
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75028 /* ~10 gold pieces is not unreasonable. But let me make you a counteroffer...~ */ DO ~SetGlobal("OHD_Telwyn_Slapped","LOCALS",1)
~ EXIT
  IF ~  !CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75028 /* ~10 gold pieces is not unreasonable. But let me make you a counteroffer...~ */ DO ~SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
SetGlobal("OHD_Telwyn_Slapped","LOCALS",99)
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 64.3
  SAY #75029 /* ~Is this some sort of ill-considered jest? Because I'm not amused.~ */
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75030 /* ~Haha, yes, of course I'm joking.~ */ DO ~SetGlobal("OHD_Telwyn_Slapped","LOCALS",2)
~ EXIT
  IF ~  !CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75030 /* ~Haha, yes, of course I'm joking.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75031 /* ~You Everwatch Knights, you never can see the lighter side of things. Here, let me help you put things in perspective.~ */ DO ~SetGlobal("OHD_Telwyn_Slapped","LOCALS",3)
~ GOTO 70
  IF ~  !CheckStatGT(Player1,14,DEX)
~ THEN REPLY #75031 /* ~You Everwatch Knights, you never can see the lighter side of things. Here, let me help you put things in perspective.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #75032 /* ~Dorn, am I joking?~ */ EXTERN ~DORNJ~ 364
END

IF WEIGHT #4 ~  Global("OHD_Telwyn_Slapped","LOCALS",8)
~ THEN BEGIN 69 // from:
  SAY #75033 /* ~Ah!~ */
  IF ~~ THEN REPLY #75034 /* ~See how funny my joke is? If you don't want to be the punchline, start talking. Where is Terpfen?~ */ GOTO 65
END

IF WEIGHT #5 ~  Global("OHD_Telwyn_Slapped","LOCALS",9)
~ THEN BEGIN 70 // from: 68.2
  SAY #75033 /* ~Ah!~ */
  IF ~~ THEN REPLY #75035 /* ~Didn't things look brighter when only Terpfen's life was in peril? There's a lesson there, Telwyn. Appreciate what you've got, because it can be taken away at any moment. Now tell me, where can I find your colleague?~ */ GOTO 65
END

IF ~~ THEN BEGIN 71 // from:
  SAY #75038 /* ~I'll not betray a fellow knight to the likes of you.~ */
  IF ~~ THEN REPLY #75039 /* ~I'm sorry to hear that.~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #75040 /* ~I respect that. I truly do. Unfortunately, I really need to find Terpfen, so...~ */ DO ~SetGlobal("TempleShout0901","GLOBAL",2)
SetGlobal("OHD_Telwyn_Spawn","AR0901",7)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #75041 /* ~I bet you will. My life against yours, what do you say?~ */ GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.2
  SAY #75042 /* ~A losing wager, villain!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #6 ~  OR(2)
Global("OHD_Telwyn_Spawn","AR0901",10)
Global("OHD_Telwyn_Slapped","LOCALS",7)
~ THEN BEGIN 73 // from: 74.0
  SAY #75043 /* ~Mercy! Please! I'll do anything, just—please, spare my life!~ */
  IF ~~ THEN REPLY #75044 /* ~Guardian Terpfen. Where can I find him?~ */ GOTO 65
END

IF ~~ THEN BEGIN 74 // from:
  SAY #75045 /* ~<losing battle>~ */
  IF ~~ THEN REPLY #75046 /* ~You shouldn't have taken that bet, Telwyn. Now you have what I call a serious gambling problem. Life-threatening, even.~ */ GOTO 73
END
