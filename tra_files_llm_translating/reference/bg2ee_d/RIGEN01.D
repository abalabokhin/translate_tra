// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIGEN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIGEN01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("TalkedToIgen","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #38374 /* ~Yes? You look like one of the locals, my good <MANWOMAN>. Is there something that you need?~ */
  IF ~~ THEN REPLY #38375 /* ~What exactly are you looking for here?~ */ DO ~SetGlobal("TalkedToIgen","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #38376 /* ~You've got to stop all this digging and destruction that you are causing here.~ */ DO ~SetGlobal("TalkedToIgen","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #38377 /* ~Who are you, anyway?~ */ DO ~SetGlobal("TalkedToIgen","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #38378 /* ~No, I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #38379 /* ~Ah, yes, you've noticed my little crew, have you? Yes, well, it's a rather long story, and I'd rather not get into it. Time for you to be on your way, peasant, as we have much to do here.~ */
  IF ~~ THEN REPLY #38380 /* ~Well, what you're doing is destroying the forest... You have to stop.~ */ GOTO 2
  IF ~~ THEN REPLY #38381 /* ~Just who are you, anyway?~ */ GOTO 3
  IF ~~ THEN REPLY #38382 /* ~I'll not be spoken down to. I suggest you mend your manners, sir, before I get angry.~ */ GOTO 5
  IF ~~ THEN REPLY #38383 /* ~Very well, I will be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 3.0 5.0
  SAY #38384 /* ~I'll do no such thing. I'll have you know that much of this land here is owned by my family. At least technically. And I'll tear every tree and rock in this area up until I find what I'm looking for.~ */
  IF ~~ THEN REPLY #38385 /* ~Which is?~ */ GOTO 6
  IF ~~ THEN REPLY #38386 /* ~You'll not do that while I'm here, you won't.~ */ GOTO 7
  IF ~~ THEN REPLY #38387 /* ~Is there nothing that can dissuade you from this?~ */ GOTO 8
  IF ~~ THEN REPLY #38388 /* ~Very well, I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 31.3
  SAY #38389 /* ~I am Lord Igen Tombelthen, one of the last of a very prestigious and wealthy Amnian family. And since you are obviously a commoner, I would be pleased if you would just move along now.~ */
  IF ~~ THEN REPLY #38390 /* ~Sorry, but I'm here to stop you from all this digging and destruction you're causing.~ */ GOTO 2
  IF ~~ THEN REPLY #38391 /* ~What exactly are you looking for here?~ */ GOTO 6
  IF ~PartyHasItem("MISC7R")
PartyHasItem("MISC7S")~ THEN REPLY #38427 /* ~You're a Tombelthen? Well, perhaps this medallion belongs to you, then. I found it with this note not far from here.~ */ DO ~TakePartyItem("MISC7S")~ GOTO 22
  IF ~PartyHasItem("MISC7R")
!PartyHasItem("MISC7S")~ THEN REPLY #38428 /* ~You're a Tombelthen? Well, perhaps this medallion belongs to you, then. I found it with a note penned by an Idras Tombelthen not far from here. Apparently, this was all the mithral he could find here.~ */ GOTO 23
  IF ~~ THEN REPLY #38392 /* ~Very well, I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.3 2.3 3.4 5.2 6.2 8.2 31.4
  SAY #38393 /* ~Very well, then... off you go, peasant.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #38394 /* ~And I suggest you mind your station before I'm the one who gets angry. Speak your business, peasant, and be done with it.~ */
  IF ~~ THEN REPLY #38395 /* ~You must stop all this damage and desecration you're causing here.~ */ GOTO 2
  IF ~~ THEN REPLY #38408 /* ~You're not going to continue what you're doing... I'm here to see to that.~ */ GOTO 7
  IF ~~ THEN REPLY #38396 /* ~Forget it. I'll be going.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.0 3.1 31.0
  SAY #38397 /* ~I do not think it is any of your affair. This is my land, and if I want to burn every tree here and slaughter every bear and squirrel, I will do so. I care not for your concerns, so begone.~ */
  IF ~~ THEN REPLY #38398 /* ~I'm sorry, but I cannot allow you to do that.~ */ GOTO 7
  IF ~~ THEN REPLY #38399 /* ~Is there nothing that can persuade you to stop?~ */ GOTO 8
  IF ~~ THEN REPLY #38400 /* ~Very well, I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 2.1 5.1 6.0 8.1 31.2
  SAY #38401 /* ~And what, exactly, do you intend to do about it?~ */
  IF ~~ THEN REPLY #38402 /* ~I am warning you... your life is forfeit if you continue this desecration.~ */ GOTO 9
  IF ~~ THEN REPLY #38403 /* ~I would prefer a peaceful resolution. Is there nothing that can convince you to stop?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.2 6.1 7.1 9.1 31.1
  SAY #38404 /* ~There is not. I will stay until I find what I am looking for, and I will not depart a moment sooner. Your sorry concern for this overgrown patch of trees and monsters means nothing to me.~ */
  IF ~~ THEN REPLY #38405 /* ~If I found this thing for you, would you leave?~ */ GOTO 10
  IF ~~ THEN REPLY #38406 /* ~That is not acceptable. Not while I'm here.~ */ GOTO 7
  IF ~~ THEN REPLY #38407 /* ~As you wish. I will be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #38409 /* ~And yours will be forfeit if you continue this blatant hostility. Another careless word from you, commoner, and I'll be wearing your tongue as a souvenir.~ */
  IF ~~ THEN REPLY #38410 /* ~That's too bad. Time for you to die, then.~ */ GOTO 11
  IF ~~ THEN REPLY #38411 /* ~This doesn't need to happen. Is there nothing that will persuade you to desist?~ */ GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #38412 /* ~Hmmm. I might at that. It would certainly save me a great deal of trouble... and spare me the danger of facing the monsters here. Are you serious about this, woods<PRO_MANWOMAN>?~ */
  IF ~~ THEN REPLY #38413 /* ~I am, so long as you stop your destruction.~ */ GOTO 12
  IF ~~ THEN REPLY #38414 /* ~No, I am not about to do your work for you, I think.~ */ GOTO 21
  IF ~~ THEN REPLY #38415 /* ~No... I doubt you would keep your deal anyway. It would be far better to kill you now.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.2 33.5 35.2
  SAY #38416 /* ~Spoken like the usual dishonorable commoner. As you wish, then. Men! Take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #38417 /* ~I am willing to put off the search... at least for a while, to give you time to look for it. I'm sure my men will be glad of the break, at any rate... and it really costs me nothing.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #38418 /* ~You are a ranger, aren't you? I should have guessed from the attitude and the clothing. Very well then, ranger. I will leave here forever, if you find what I am looking for. You have my word. ~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #38419 /* ~But I suppose some explanation is in order here, is it not?~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #38420 /* ~I recently came across part of a journal belonging to an ancestor of mine, Idras Tombelthen. It was his fool notion to buy this land, back when there was mithral here.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #38421 /* ~He was not alone back then. Many nobles came... and there was not enough for all, certainly. I had always assumed that Idras had found nothing, but his journal suggests otherwise.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #38422 /* ~He mentions that he hid a cache of mithral here, away from the eyes of bandits. This was before he died, I assume, which is why he never brought it out again.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #38423 /* ~The part of the journal I have only mentions this area in general... nothing specific. Hence the large search I have undertaken. Here... I have a copy that was printed out. You may need it.~ */
  IF ~~ THEN DO ~GiveItemCreate("MISC7P",LastTalkedToBy,0,0,0)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #38424 /* ~The other half of his journal may be around here... I certainly couldn't say where it might be, though, and I'm not about to waste effort looking for it.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #38425 /* ~So... there you have it, ranger. My men will set up camp here, and we will give you some time to search. It means little to me, but for your sake, I wish you well.~ */
  IF ~~ THEN DO ~SetGlobal("IgenJob","GLOBAL",1)
~ UNSOLVED_JOURNAL #2965 /* ~Ranger-Protector of the Umar Hills

Lord Igen has agreed to hold off his excavations so long as I search for the mithral cache his ancestor has hidden in the area. He only has half of his ancestor's journal, and finding the other half might be my only clue to locating the cache. Likely the other half is also in the area, perhaps in the old dungeon itself.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 10.1
  SAY #38426 /* ~Then you might have spared me your insolence sooner. Away with you, foolish little <PRO_MANWOMAN>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 3.2 33.0
  SAY #38429 /* ~What? Let me see that note...~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 3.3 22.0 33.1
  SAY #38430 /* ~...I see. So this medallion is the sum of all he found? The fool! Ahhh, then this whole expedition has been a waste. It cannot be that valuable that all this effort has been worth it.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #38431 /* ~Very well then, ranger. That medallion is rightfully mine, but I'm willing to reward you for your effort. I'll give you 1,000 gold for it, and then I'll not disturb your precious forest any longer.~ */
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #38432 /* ~This was not easily come by. I will sell it to you for 2,000 gold, no less.~ */ GOTO 25
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #38433 /* ~This was not easily come by. I will sell it to you for 2,000 gold, no less.~ */ GOTO 26
  IF ~~ THEN REPLY #38434 /* ~Very well... 1,000 gold and your departure is enough for me.~ */ DO ~TakePartyItem("MISC7r")
GiveGoldForce(1000)
~ GOTO 27
  IF ~~ THEN REPLY #38435 /* ~It is yours by right, Lord Igen. Take it and leave.~ */ DO ~TakePartyItem("MISC7R")~ GOTO 28
  IF ~~ THEN REPLY #38436 /* ~I would prefer to hang onto it, actually... it might be worth more than you say.~ */ GOTO 29
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #38437 /* ~I might remind you, commoner, that the medallion is mine by right. And I do not have such coin as you ask. 1,000 gold, no more.~ */
  IF ~~ THEN REPLY #38438 /* ~Very well, 1,000 gold and your departure will be enough for me.~ */ DO ~TakePartyItem("MISC7R")
GiveGoldForce(1000)~ GOTO 27
  IF ~~ THEN REPLY #38439 /* ~I suppose I do not need your coin... it is yours by right, as you say. Take it and leave, then.~ */ DO ~TakePartyItem("MISC7R")~ GOTO 28
  IF ~~ THEN REPLY #38440 /* ~Sorry... 2,000 or you don't get it.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.1 25.2
  SAY #38441 /* ~Do not test my patience, peasant. It is mine by right, and I will not be trifled with. I will give you 500 gold... and do not presume to bargain with me further.~ */
  IF ~~ THEN REPLY #38442 /* ~500? Now you're insulting me. Forget it.~ */ GOTO 29
  IF ~~ THEN REPLY #38443 /* ~Perhaps you are right. 500 it is... so long as you leave as well.~ */ DO ~TakePartyItem("MISC7R")
GiveGoldForce(500)
~ GOTO 27
  IF ~~ THEN REPLY #38444 /* ~I do not need your coin, at any rate. It is yours, as you say. Take it and go.~ */ DO ~TakePartyItem("MISC7R")
~ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 24.2 25.0 26.1 29.1
  SAY #38445 /* ~Aye. I am a man of my word, ranger. I have found what I desired... such as it is... and I shall go. Come, men... we are returning to the city.~ */
  IF ~~ THEN DO ~SetGlobal("IgenPlot","GLOBAL",2)
EscapeArea()
ActionOverride("rigen02",EscapeArea())
ActionOverride("rigen03",EscapeArea())
EscapeArea()~ UNSOLVED_JOURNAL #2966 /* ~Ranger-Protector of the Umar Hills

The disappointed Lord Igen has taken the mithral medallion and agreed to leave the area as promised. I can now return to Mairyn and tell her that the forest is safe.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.3 25.1 26.2 29.2
  SAY #38446 /* ~You are generous, then. I see the rangers are as noble as their reputation. Very well, then... I am also a man of my word. Come, men... we return to the city.~ */
  IF ~~ THEN DO ~SetGlobal("IgenPlot","GLOBAL",2)
AddExperienceParty(10000)
EscapeArea()
ActionOverride("rigen02",EscapeArea())
ActionOverride("rigen03",EscapeArea())
EscapeArea()~ UNSOLVED_JOURNAL #2966 /* ~Ranger-Protector of the Umar Hills

The disappointed Lord Igen has taken the mithral medallion and agreed to leave the area as promised. I can now return to Mairyn and tell her that the forest is safe.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 24.4 26.0
  SAY #38447 /* ~I warn you, peasant. That is my property... and I shall use force, if necessary, to take it from you. I offer 500 gold... accept or face the consequences.~ */
  IF ~~ THEN REPLY #38448 /* ~If that's the way you're going to be, you're not going to get it at all.~ */ GOTO 30
  IF ~~ THEN REPLY #38449 /* ~I've no desire for trouble... 500 it is.~ */ DO ~TakePartyItem("MISC7R")
GiveGoldForce(500)
~ GOTO 27
  IF ~~ THEN REPLY #38450 /* ~Never mind, Lord Igen... I've no need for your coin. It's yours, as you said. Take it and go.~ */ DO ~TakePartyItem("MISC7R")
~ GOTO 28
END

IF ~~ THEN BEGIN 30 // from: 29.0 37.1
  SAY #38451 /* ~So be it. Men! Take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 32 even though they appear after this state */
~Global("TalkedToIgen","GLOBAL",1)
Global("IgenJob","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 31 // from:
  SAY #38452 /* ~You again? What is it that you want now, woods<PRO_MANWOMAN>? My patience with your disruptions wears thin.~ */
  IF ~~ THEN REPLY #38454 /* ~I demand to know what you're looking for.~ */ GOTO 6
  IF ~~ THEN REPLY #38456 /* ~Is there nothing that will convince you to stop this desecration?~ */ GOTO 8
  IF ~~ THEN REPLY #38458 /* ~That's too bad... you will not continue this desecration so long as I am here.~ */ GOTO 7
  IF ~~ THEN REPLY #38459 /* ~Just who are you, anyway?~ */ GOTO 3
  IF ~~ THEN REPLY #38460 /* ~Nothing... I'll be on my way.~ */ GOTO 4
END

IF WEIGHT #1 ~!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 32 // from:
  SAY #38453 /* ~Hmmm... a commoner <PRO_MANWOMAN>. Away with you... I doubt we have any business, the two of us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("TalkedToIgen","GLOBAL",1)
Global("IgenJob","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 33 // from:
  SAY #38464 /* ~Well, how is it with you then, ranger? Have you found Idras's store of mithral?~ */
  IF ~PartyHasItem("MISC7R")
PartyHasItem("MISC7S")
~ THEN REPLY #38465 /* ~I found this medallion, along with this note from Idras. Apparently, this is all you've been searching for.~ */ DO ~TakePartyItem("MISC7S")
~ GOTO 22
  IF ~PartyHasItem("MISC7R")
!PartyHasItem("MISC7S")
~ THEN REPLY #38466 /* ~I found this medallion, along with a note from Idras. Apparently, he didn't have much luck... he used all his mithral to make this.~ */ GOTO 23
  IF ~!PartyHasItem("MISC7R")
PartyHasItem("MISC7Q")
~ THEN REPLY #38467 /* ~I haven't... but I have found the other half of Idras's journal here. Will you accept that instead?~ */ GOTO 34
  IF ~~ THEN REPLY #38468 /* ~Not yet, but I intend to keep looking.~ */ GOTO 36
  IF ~~ THEN REPLY #38469 /* ~No... and I have decided not to continue looking.~ */ GOTO 37
  IF ~~ THEN REPLY #38470 /* ~It doesn't matter... I doubt you can be trusted anyway. It is better to kill you now.~ */ GOTO 11
END

IF ~~ THEN BEGIN 34 // from: 33.2
  SAY #38471 /* ~Certainly not. I do not know where you got those writings, ranger... they might not even be authentic. And even if they are... use them to find the cache yourself.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #38473 /* ~After all... it is you who is so concerned about my men leaving tracks in your precious landscape, not I.~ */
  IF ~~ THEN REPLY #38476 /* ~Very well, I will continue looking for your treasure.~ */ GOTO 38
  IF ~~ THEN REPLY #38477 /* ~Forget it, then... I am not about to continue this fool's errand.~ */ GOTO 37
  IF ~~ THEN REPLY #38478 /* ~I have my doubts as to whether you would even keep your word... Forget your task, noble. Killing you is the only option.~ */ GOTO 11
END

IF ~~ THEN BEGIN 36 // from: 33.3
  SAY #38479 /* ~As you wish. You can look no better than I, I suppose... I shall continue to bide my time here. I'll even keep my men off the grass.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 33.4 35.1
  SAY #38481 /* ~That is not good enough. You know too much about what I look for. In fact... you could already have found the cache and intend to keep it for yourself. Continue the search... or face the consequence.~ */
  IF ~~ THEN REPLY #38482 /* ~Very well... I'll keep looking.~ */ GOTO 38
  IF ~~ THEN REPLY #38483 /* ~Forget it! You likely wouldn't keep your word anyway!~ */ GOTO 30
END

IF ~~ THEN BEGIN 38 // from: 35.0 37.0
  SAY #38484 /* ~Do so... and return once you have it. And do not force me to come looking for you either, peasant...~ */
  IF ~~ THEN EXIT
END
