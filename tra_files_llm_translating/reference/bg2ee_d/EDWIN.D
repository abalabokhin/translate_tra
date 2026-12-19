// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 70 69 67 even though they appear after this state */
~NumTimesTalkedTo(0)
!Dead("MaeVar")~ THEN BEGIN 0 // from:
  SAY #6259 /* ~Greetings. I am Edwin Odesseiron. You simians may refer to me merely as "sir" if you prefer a less... syllable-intensive workout. ~ [EDWIN01] */
  IF ~!IsValidForPartyDialog("Minsc")~ THEN REPLY #6260 /* ~Edwin! Don't you recognize me? It's <CHARNAME>.~ */ GOTO 1
  IF ~!IsValidForPartyDialog("Minsc")~ THEN REPLY #6261 /* ~A Thayvian Red Wizard? I'd rather work amongst filth and slop than the Red Scourge.~ */ GOTO 2
  IF ~!IsValidForPartyDialog("Minsc")~ THEN REPLY #49515 /* ~I remember you, Edwin. As I recall, you should be dead.~ */ GOTO 57
  IF ~!IsValidForPartyDialog("Minsc")~ THEN REPLY #6262 /* ~Mae'Var told us that you would have need of our services to complete a mission on your behalf.~ */ GOTO 35
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 117
  IF ~Global("OHN_nint_edwin","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OHN_nint_edwin","GLOBAL",1)~ EXTERN ~NEERAJ~ 482
END

IF ~~ THEN BEGIN 1 // from: 0.0 55.0 57.0 77.0
  SAY #6263 /* ~The past hardly matters. The company you currently keep now limits your use. No matter, I shall make this transaction as quick and bloodless as possible.~ */
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN GOTO 35
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 395
END

IF ~~ THEN BEGIN 2 // from: 0.1 55.1 77.1
  SAY #6264 /* ~You've no choice in the matter. Mae'Var is my benefactor, I his trusted emissary. His left hand may never know what his right hand does, but I do, for I am it.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 3 // from: 34.0
  SAY #6265 /* ~Rayic Gethras is his name. His house is a gray three-story behind a fence along the westward wall of the Docks District. If he is home, his door will be open.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #6267 /* ~When you find Rayic Gethras, kill him. Question him beforehand if you like. Any insight into the Cowled Wizards is useful. A little torture would soften him.~ */
  IF ~~ THEN REPLY #6268 /* ~Murder? Torture? We have no desire to commit such acts.~ */ GOTO 5
  IF ~~ THEN REPLY #6269 /* ~Consider it done.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #6270 /* ~Odd. Given your lineage, I would have thought you capable of anything. (Damned, I wish they would just do as I say.)~ */
  IF ~~ THEN REPLY #6271 /* ~No matter. I still refuse.~ */ GOTO 6
  IF ~~ THEN REPLY #6272 /* ~Lineage? What do you know of my heritage, Edwin? What are you privy to?~ */ GOTO 7
  IF ~~ THEN REPLY #6273 /* ~Don't worry, I'll still do it. I just wanted to register my disapproval.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #6274 /* ~A refusal may jeopardize your relationship with Mae'Var. Perhaps that is your intent? I begin to wonder if you are so dedicated to this place. (Yes, wonder.)~ */
  IF ~~ THEN REPLY #6275 /* ~Sorry, I still refuse.~ */ GOTO 9
  IF ~~ THEN REPLY #6276 /* ~Fine then. I'll look into the job. Though I will perform no senseless murder.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #6278 /* ~(By the shabby look of <PRO_HIMHER>, it was a pairing of barnyard proportions.) I meant nothing, I assure you. I merely ask that you reconsider.~ */
  IF ~~ THEN REPLY #6280 /* ~No dice. Not a chance.~ */ GOTO 9
  IF ~~ THEN REPLY #6281 /* ~We've little else on the go, so yes, we will undertake your mission.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 4.1 5.2 6.1 7.1 9.0
  SAY #6284 /* ~Good. Don't linger about then, get going! (Ugh, motivating these sloths is like pulling teeth.)~ */
  IF ~!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",1)
~ UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXIT
  IF ~IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~VALYGARJ~ 57
  IF ~!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~AERIEJ~ 84
  IF ~!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~KELDORJ~ 144
  IF ~!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~YOSHJ~ 70
  IF ~Global("OHN_nint_edwin2","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OHN_nint_edwin2","GLOBAL",1)
SetGlobal("EdwinJob","GLOBAL",1)
~ EXTERN ~NEERAJ~ 488
END

IF ~~ THEN BEGIN 9 // from: 6.0 7.0
  SAY #6287 /* ~Now you are just being foolish. You will have even less value to the guild if you refuse this simple request. (Hmm, I pictured this with much more obedience.)~ */
  IF ~~ THEN REPLY #6289 /* ~We'll do it, but I will attempt a less horrific solution than your suggestion of torture.~ */ GOTO 8
  IF ~~ THEN REPLY #6290 /* ~Get someone else to do your dirty work, coward.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1 14.0 15.0
  SAY #6291 /* ~Two can keep a secret if one is dead! Prepare for the final judgment!~ */
  IF ~~ THEN DO ~SetGlobal("EdwinTold","GLOBAL",1)
Enemy()~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 44 70 69 67 even though they appear after this state */
~Global("EdwinJob","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #6292 /* ~(My lackeys return, and none too soon.) Has the Cowled fool been disposed of?~ [EDWIN74] */
  IF ~Dead("Rayic")
~ THEN REPLY #6293 /* ~Yes. He's pushing up daisies as we speak, Edwin.~ */ DO ~EraseJournalEntry(34211)
AddexperienceParty(20000)
~ GOTO 36
  IF ~~ THEN REPLY #6294 /* ~No, I haven't killed the damned wizard yet.~ */ GOTO 46
  IF ~~ THEN REPLY #6295 /* ~I've changed my mind about killing Rayic Gethras. ~ */ GOTO 47
END

IF ~~ THEN BEGIN 12 // from: 36.0
  SAY #6302 /* ~This task is the simple retrieval of some crucial documents, and you must be as discreet as possible. (As if these club-footed fools will manage.)~ */
  IF ~~ THEN REPLY #6303 /* ~What are these documents? Why so secretive?~ */ GOTO 13
  IF ~~ THEN REPLY #6304 /* ~Certainly we'll get your documents. How tough could it be?~ */ GOTO 16
  IF ~~ THEN REPLY #6305 /* ~No thanks. I don't like the sound of this.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #6306 /* ~The contents of the document are not your concern. Ask no questions you do not need to know answers to. ~ */
  IF ~~ THEN REPLY #6307 /* ~Not going to happen, Edwin. Find another stooge. ~ */ GOTO 15
  IF ~~ THEN REPLY #6308 /* ~Fair enough. I'll be on my way then.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #6310 /* ~Your stubbornness is tiring. Know that to refuse is to show yourself as an outsider. You are being evaluated even as I speak.~ */
  IF ~~ THEN REPLY #6312 /* ~Whatever, Edwin. Forget it. Get another step-and-fetch-it.~ */ GOTO 10
  IF ~~ THEN REPLY #6319 /* ~Since you put it like that, I'm on my way. It's only a simple theft, after all.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #6320 /* ~Don't throw your life away over minor political documents from the Night Knives. Mae'Var is entitled to them; the Knives are apparently his secretive allies.~ */
  IF ~~ THEN REPLY #6321 /* ~Get someone else to clean up your mess, Edwin. The answer is still no.~ */ GOTO 10
  IF ~~ THEN REPLY #6322 /* ~Now my curiosity is piqued. I'm at your service. Show me the way.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 12.1 13.1 14.1 15.1
  SAY #6324 /* ~You will find the documents on a merchant named Marcus. He may be found at the Sea's Bounty.~ */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",3)
~ GOTO 49
END

IF WEIGHT #6 /* Triggers after states #: 44 70 69 67 even though they appear after this state */
~Global("EdwinJob","GLOBAL",3)
~ THEN BEGIN 17 // from:
  SAY #6340 /* ~Do you have the documents I asked for? This matter is more important than your average simple correspondence. ~ [EDWIN75] */
  IF ~PartyHasItem("MISC4W")
~ THEN REPLY #6357 /* ~Yes, the documents have been secured.~ */ DO ~TakePartyItem("MISC4W")
DestroyItem("MISC4W")~ GOTO 19
  IF ~~ THEN REPLY #6358 /* ~No, I haven't left to retrieve them yet. ~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #6359 /* ~What is the delay? This must be dealt with quickly! Go, and do not return without them.~ */
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Minsc")~ THEN EXIT
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 89
  IF ~!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 120
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #6360 /* ~Marvelous work, marvelous work. You've obviously exceeded your lowborn heritage and surged to the vanguard of goonery!~ */
  IF ~~ THEN REPLY #56696 /* ~...uh, what?~ */ DO ~EraseJournalEntry(34217)
AddexperienceParty(10000)~ GOTO 37
END

IF WEIGHT #8 /* Triggers after states #: 63 44 70 69 67 even though they appear after this state */
~Global("MaeVarWork","GLOBAL",6)
Global("EdwinJob","GLOBAL",4)
~ THEN BEGIN 20 // from:
  SAY #6366 /* ~Well, you have surpassed the exceedingly low expectations I had of you. You now have the trust of Mae'Var securely in hand and have proven your competence to me once more (though just barely).~ [EDWIN78] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 21 // from: 39.0
  SAY #6367 /* ~I know why you are here, mashing your lips on Mae'Var's boots, and it's nothing to do with stipends or wages or other guild business.~ */
  IF ~~ THEN REPLY #6370 /* ~What? I have no idea what you're talking about, Edwin, and I don't care to.~ */ GOTO 22
  IF ~~ THEN REPLY #6372 /* ~I admit I have come to spy on Mae'Var. What exactly do you want of me? ~ */ GOTO 24
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #6383 /* ~Don't insult my intelligence! (As if they could comprehend it!) If you wish to maintain this lie, then I will be forced to confront Mae'Var with my suspicions.~ */
  IF ~~ THEN REPLY #6386 /* ~Yes, we've come to spy on Mae'Var. What do you want, Edwin?~ */ GOTO 24
  IF ~~ THEN REPLY #6387 /* ~I'm taken aback by these crass insinuations. I'll not admit anything to the likes of you.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #6392 /* ~A pity. I have little choice but to present your head to Mae'Var in the hopes it will advance my own situation. Farewell, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("EdwinTold","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1 22.0
  SAY #6393 /* ~As it happens, I know where we can find damning evidence of Mae'Var's betrayal of Renal Bloodscalp. That is your purpose here, isn't it? (Yes, I thought so.)~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 25 // from: 41.0
  SAY #6394 /* ~Mae'Var is fully aware of the penalty if the Shadow Thieves learn of his plan. It would be disastrous, both for his ambitions and his continued breathing.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #6395 /* ~You'll find the proof you require in Mae'Var's quarters. I conveniently have a key that opens his strongbox. I plan to be on the winning side in this affair.~ */
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Nalia")~ THEN GOTO 27
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 115
  IF ~!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 71
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 251
  IF ~Global("OHN_nint_edwin3","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OHN_nint_edwin3","GLOBAL",1)~ EXTERN ~NEERAJ~ 489
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #6417 /* ~Would you require my peerless skill and finesse to break into Mae'Var's suite? As you know well, my magical skills are supreme.~ */
  IF ~~ THEN REPLY #6418 /* ~We aren't going to do it. Mae'Var is a likeable rogue who's never betrayed us.~ */ GOTO 28
  IF ~~ THEN REPLY #6420 /* ~I'll retrieve the documents, but I don't need you. ~ */ GOTO 64
  IF ~~ THEN REPLY #6421 /* ~Certainly. We could use your help gaining entrance to his room.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #6423 /* ~Don't be foolish. I have seen the maneuvering you have done. Mae'Var is out of favor. If you ally yourselves with his lost cause, you'll suffer the same fate!~ */
  IF ~~ THEN REPLY #6424 /* ~Oh well. Say what you will, but we remain loyal to Mae'Var.~ */ GOTO 29
  IF ~~ THEN REPLY #6425 /* ~Fair enough. I'll go along with your plan. You stay here though.~ */ GOTO 64
  IF ~~ THEN REPLY #6428 /* ~I'll go along with your scheme, and I'd like you to join the group as well. ~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #6429 /* ~I have heard the Shadow Thieves have a dastardly torture they use on traitors. They scoop the eye socket, making certain to do no damage to the nerves inside.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 30 // from: 27.2 28.2
  SAY #6431 /* ~A wise decision, lout. We should go to Mae'Var's room promptly. It's on the floor below this one. I have the key that will let us into his strongbox.~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",5)
SetGlobalTimer("EdwinMae","GLOBAL",ONE_DAY)
JoinParty()
~ UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",5)
SetGlobalTimer("EdwinMae","GLOBAL",ONE_DAY)
JoinParty()~ UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~MINSCJ~ 121
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",5)
SetGlobalTimer("EdwinMae","GLOBAL",ONE_DAY)
JoinParty()~ UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~KELDORJ~ 145
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",5)
SetGlobalTimer("EdwinMae","GLOBAL",ONE_DAY)
JoinParty()~ UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~VALYGARJ~ 58
  IF ~Global("OHN_nint_edwin4","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OHN_nint_edwin4","GLOBAL",1)
SetGlobal("EdwinJob","GLOBAL",5)
SetGlobalTimer("EdwinMae","GLOBAL",ONE_DAY)
JoinParty()
~ EXTERN ~NEERAJ~ 490
END

IF ~~ THEN BEGIN 31 // from: 33.1 68.3 72.3
  SAY #6480 /* ~I must commend you on your good sense. You've made a significant move into the realm of good fortune.~ */
  IF ~Global("toldEdwinImoen","LOCALS",0)
GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42148 /* ~I should tell you first, Edwin, that my ultimate goal is to rescue Imoen... which may be quite a dangerous task.~ */ GOTO 50
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58665 /* ~Just so you know, I intend to track down a powerful mage by the name of Irenicus... a dangerous task if you're not prepared for one.~ */ GOTO 60
  IF ~~ THEN REPLY #42149 /* ~All right, then, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #6494 /* ~These are the correct papers. Take them to Bloodscalp and his guardsman will start on Mae'Var's extremities within the hour.~ */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",7)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 45.0
  SAY #6495 /* ~It is our Great Work, the Red Way. And that Way would serve this party in good stead.~ */
  IF ~~ THEN REPLY #6497 /* ~That sounds great, Edwin, but we don't have a need for your services.~ */ GOTO 59
  IF ~~ THEN REPLY #6498 /* ~Join us, Edwin, and let others fear our name.~ */ GOTO 31
END

IF ~~ THEN BEGIN 34 // from: 35.0
  SAY #18359 /* ~They have dispatched an agent to investigate my activities, something I don't appreciate. This insult must be punished by killing the Cowled agent.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 35 // from: 0.3 1.0 2.0 55.3 62.0 77.3
  SAY #18361 /* ~Hear me. It seems my prowess as a mage has captured the eye of the Cowled Wizards. I'm certain they are envious, though their actions are not fitting tribute.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 36 // from: 11.0
  SAY #18366 /* ~Well done. An inconvenience that needed to be dealt with. I've another mission for you then, one that does not necessarily involve any bloodshed at all.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 37 // from: 19.0
  SAY #18371 /* ~Never mind. Now, I've conferred with Mae'Var, and there is a final task for you, a last test of loyalty. Go and he will give you your final assignment.~ */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",4)
~ UNSOLVED_JOURNAL #34218 /* ~Find proof of Mae'Var's treachery

I have returned Marcus's documents to Edwin, who tells me there is one further job to be performed before Mae'Var will trust me. I am to speak to the guildmaster forthwith.~ */ EXIT
END

IF ~~ THEN BEGIN 38 // from: 20.0
  SAY #18373 /* ~Now that I'm assured of your loyalty to the cause of the moment, it seems an appropriate juncture to dispense with false pretenses.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #18375 /* ~Your pretense of naivete and wilderness manners is clever, but a Red Wizard sees more than mere appearance. You have a secret, <CHARNAME>.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 40 // from: 24.0
  SAY #18386 /* ~Mae'Var has been courting the Night Knives in order to bolster his own strategic position and betray Renal. Masterfully planned, but I have seen through it.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #18389 /* ~The Knives are a cutthroat guild of footpads, brigands, and highwaymen based in the congested cesspool of Westgate. Obviously they wish to expand.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 42 // from: 29.0
  SAY #18394 /* ~The eye dangles along the cheek, watching the rest of the body being eviscerated. You can't look away, and you can't blink. ~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 43 // from:
  SAY #18398 /* ~Look at what you steal next time. This is merely a list of taphouse receipts, strong-arm kickbacks, and festhall purchases. This will not do at all. Go back!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 70 69 67 even though they appear after this state */
~Dead("MaeVar")
~ THEN BEGIN 44 // from:
  SAY #18405 /* ~A heartfelt round of congratulations to all! Justice has been dispensed this day. To other matters, however.~ [EDWIN73] */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",8)
~ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #18407 /* ~The Red Wizards of Thay, of which I am one, are an ancient order, responsible for degenerating the power of the pagan, symbol-driven cults across Faerûn.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 46 // from: 11.1
  SAY #22700 /* ~(Hmm... perhaps I have been too lenient, or perhaps they are just stupid.) Time is of the essence! Make haste!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 11.2
  SAY #22701 /* ~I wasn't aware that I had asked you to "consider" any of this. You agreed to the task—now see that it is done!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #22702 /* ~Delightful. So sense does have a home in your twigs after all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from: 16.0
  SAY #29716 /* ~Retrieve the document in any manner that you wish. I would suggest using guile. (But such subtle means are beyond these monkeys, I am sure.)~ */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",3)
SetGlobal("MarcusSpawn","GLOBAL",1)
~ UNSOLVED_JOURNAL #34217 /* ~Find proof of Mae'Var's treachery

Edwin has given me a second task. This time I am to go to the Sea's Bounty in the Docks District and obtain some documents from Marcus, a merchant, by whatever means I deem necessary.~ */ EXIT
END

IF ~~ THEN BEGIN 50 // from: 31.0
  SAY #42150 /* ~And it is considerably less dangerous, now that I am with you. But why does the mewling little snippet need rescuing, if I might hazard the question?~ */
  IF ~~ THEN REPLY #42151 /* ~She's been taken hostage by the Cowled Wizards for using magic in the city, and I'm not about to leave her with them.~ */ DO ~SetGlobal("toldEdwinImoen","LOCALS",1)~ GOTO 51
  IF ~~ THEN REPLY #42152 /* ~That's none of your business.~ */ GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #42153 /* ~You are a fool to pit yourself against such an organization for the benefit of that brat. Fortunately for you, I still choose to accompany you for now.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 50.1
  SAY #42154 /* ~The answer I would expect from one whose brain has the consistency of running mud. I will still join your ranks despite your fool's errand... for now.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #49478 /* ~Ah, the feeble protector of that Rashemaar witch. Have you finally misplaced her for good, ranger? Does she linger amidst the worms where she belongs now?~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 118
END

IF ~~ THEN BEGIN 54 // from:
  SAY #49480 /* ~Silence! You joined Mae'Var's guild with the rest of your party, ranger. Will you spoil your plans so soon? Do you think your leader would appreciate that?~ */
  IF ~~ THEN EXTERN ~MINSCJ~ 119
END

IF ~~ THEN BEGIN 55 // from:
  SAY #49482 /* ~Oh, we shall see how long your sword lasts against my magic. Enough of this drivel. You there, <PRO_RACE>, you seem to be in charge. Let's get this over with.~ */
  IF ~~ THEN REPLY #49484 /* ~Don't you recognize me, Edwin? It's <CHARNAME>.~ */ GOTO 1
  IF ~~ THEN REPLY #49485 /* ~I'd rather work amidst slop than work with you, Thayan.~ */ GOTO 2
  IF ~~ THEN REPLY #49514 /* ~I remember you, Edwin. As I recall, you should be dead.~ */ GOTO 57
  IF ~~ THEN REPLY #49486 /* ~Yes, let's. Mae'Var told me to come to you to perform a service. What is it you wish?~ */ GOTO 35
END

IF ~~ THEN BEGIN 56 // from:
  SAY #49491 /* ~If your whining husband is dead, druid, it is nothing to do with me... and as for answers, you must go much higher than me to be satisfied.~ */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 57 // from: 0.2 55.2 77.2
  SAY #49513 /* ~Death is often nothing more than a momentary inconvenience for one such as I. My ultimate mission is too important to suffer distraction from simpletons.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 58 // from: 42.0
  SAY #56697 /* ~I just thought you would like to know before I called for the GUARDS! GUARDS! TRAITORS IN OUR MIDST! TRAITORS! GUARDS! ~ */
  IF ~~ THEN DO ~SetGlobal("EdwinTold","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 33.0
  SAY #58295 /* ~As you wish, but I'll not stand around here waiting for you to return. You shall find me at the Copper Coronet if you return to your senses, yes?~ */
  IF ~~ THEN DO ~EscapeAreaMove("AR0406",689,1127,0)~ EXIT
END

IF ~~ THEN BEGIN 60 // from: 31.1
  SAY #58666 /* ~Yes, yes, I'm sure your little problems are quite dangerous. Your chances of survival have risen with me, and I look forward to seeing this mage's spellbooks.~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #58667 /* ~Now let us get moving before your grateful sentimentality begins to drip all over me.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 56.0
  SAY #60884 /* ~My association with the Shadow Thieves has been accomplished for reasons of my own, none of which has anything to do with you.~ */
  IF ~~ THEN GOTO 35
END

IF WEIGHT #7 /* Triggers after states #: 70 69 67 even though they appear after this state */
~Global("EdwinJob","GLOBAL",4)
!Global("MaeVarWork","GLOBAL",6)~ THEN BEGIN 63 // from:
  SAY #61942 /* ~Are you in need of directions, or merely wandering about witlessly? Mae'Var is in the basement of this dungheap, as if you didn't know. Off with you!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from: 27.1 28.1
  SAY #61943 /* ~As you wish, but I'll not wait about for you monkeys to finish your work. You'll find Mae'Var's office on the floor below... and I've managed to procure a key that will let you into his strongbox.~ */
  IF ~~ THEN DO ~SetGlobal("EdwinJob","GLOBAL",8)
GiveItem("EDWINKEY",Player1)~ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #61944 /* ~If you'll excuse me, I've my own retainer to collect for this particular betrayal. You aren't the only one stepping over Mae'Var's bones for a profit, you know.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #61945 /* ~Should you collect your wits and realize that you would profit from my magical talents... (as would I, which is the only reason I would travel with these simians)... you can find me at the Copper Coronet.~ */
  IF ~~ THEN DO ~EscapeAreaMove("AR0406",689,1127,0)~ UNSOLVED_JOURNAL #34236 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var's guild and has given me the key to a box in Mae'Var's quarters, which is on the second floor. The box probably has the evidence that Renal needs. Edwin himself has gone to the Copper Coronet.~ */ EXIT
END

IF WEIGHT #0 ~Global("EdwinJob","GLOBAL",8)
Global("RenalJob","GLOBAL",1)~ THEN BEGIN 67 // from:
  SAY #61946 /* ~My contacts in the guild tell me you've yet to bring the Bloodscalp what he wishes. I told you the task would not be so easy. (Disregard my advice and see where it gets them?)~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0 69.0 70.0
  SAY #61947 /* ~Perhaps you have changed your mind, then, and now fully realize the potential I hold with my magical powers? If you are pleasant, we could journey together for a time.~ */
  IF ~~ THEN REPLY #61950 /* ~I'd rather see you at the bottom of a peat bog, you lice-ridden, maniacal bastard!~ */ GOTO 73
  IF ~~ THEN REPLY #61951 /* ~As I recall, Edwin, you once promised me a year of service...~ */ GOTO 72
  IF ~~ THEN REPLY #61952 /* ~No thanks. I've no need of you at present.~ */ GOTO 71
  IF ~~ THEN REPLY #61953 /* ~Certainly... join with me.~ */ GOTO 31
END

IF WEIGHT #1 ~Global("EdwinJob","GLOBAL",8)
GlobalGT("RenalJob","GLOBAL",1)
!Dead("MaeVar")~ THEN BEGIN 69 // from:
  SAY #61948 /* ~So... I hear that you successfully trounced Mae'Var's "good" name. (A surprising feat for these monkeys, if anything is). I also hear that the dread fool still lives, though Renal wishes otherwise.~ */
  IF ~~ THEN GOTO 68
END

IF WEIGHT #2 ~Global("EdwinJob","GLOBAL",8)
GlobalGT("RenalJob","GLOBAL",1)
Dead("MaeVar")~ THEN BEGIN 70 // from:
  SAY #61949 /* ~Ah! If it is not my old friend... ahhh... er... bah! It does not matter! I know an opportunity for profit when I see <PRO_HIMHER>!~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 71 // from: 68.2 72.2
  SAY #61954 /* ~So you say. I've seen how you operate... you'll be back. In the meantime, I've plenty to divert myself with here, yes?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 68.1
  SAY #61955 /* ~Did I? Pfeh. Promises come, and promises go. Do you want my assistance or not?~ */
  IF ~~ THEN REPLY #61956 /* ~That's it! I'll take no more from you, wizard!~ */ DO ~Enemy()~ EXIT
  IF ~~ THEN REPLY #61957 /* ~Never! I'd sooner trust the blade you'd stab in my back.~ */ GOTO 73
  IF ~~ THEN REPLY #61958 /* ~No, I've no need of you right now.~ */ GOTO 71
  IF ~~ THEN REPLY #61959 /* ~Fine, fine. Join with me, then.~ */ GOTO 31
END

IF ~~ THEN BEGIN 73 // from: 68.0 72.1
  SAY #61960 /* ~O-ho! Suddenly, we've gone and acquired wit! At some second-rate bazaar, by the sound of it. So be it! You've seen the last of me, monkeys!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #98493 /* ~You still tolerate this wild mage's presence, <CHARNAME>? I'm disappointed.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 483
END

IF ~~ THEN BEGIN 75 // from:
  SAY #98494 /* ~The chimpanzee stops its chattering. I never thought I'd live to see such a thing.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 484
END

IF ~~ THEN BEGIN 76 // from:
  SAY #98495 /* ~Silence! You joined Mae'Var's guild with the rest of your party. Will you spoil your plans so soon? Do you think your leader would appreciate that?~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 485
END

IF ~~ THEN BEGIN 77 // from:
  SAY #98496 /* ~You there, <PRO_RACE>, you seem to be in charge. As I said, I am Edwin Odesseiron. Let's get this over with.~ */
  IF ~~ THEN REPLY #49484 /* ~Don't you recognize me, Edwin? It's <CHARNAME>.~ */ GOTO 1
  IF ~~ THEN REPLY #49485 /* ~I'd rather work amidst slop than work with you, Thayan.~ */ GOTO 2
  IF ~~ THEN REPLY #49514 /* ~I remember you, Edwin. As I recall, you should be dead.~ */ GOTO 57
  IF ~~ THEN REPLY #49486 /* ~Yes, let's. Mae'Var told me to come to you to perform a service. What is it you wish?~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 117
END
