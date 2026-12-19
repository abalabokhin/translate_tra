// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SCYARRYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SCYARRYL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~InPartySlot(LastTalkedToBy,0)
Global("BeholderPlot","GLOBAL",2)
Global("SculptorPlot","GLOBAL",0)
Global("SculptorDone","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #29348 /* ~Ehh... you would be the new acolyte then? I have heard you have served and not angered... so you live to serve again. Talos demands a task. You will accept.~ [YARRYL02] */
  IF ~~ THEN REPLY #29349 /* ~Speak then. I will hear your request.~ */ GOTO 2
  IF ~~ THEN REPLY #29350 /* ~I will return when I have enough time to give proper attention.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 50.1
  SAY #29351 /* ~As you will. It is best that you give this your full attention or none at all. Partial success would still be failure.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 50.0
  SAY #29352 /* ~You will do well if you maintain this level of obedience. Listen and I will explain what is required. We need a direct hand to straighten a confusing matter.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #29353 /* ~Talos demands proper tribute, and that occasionally means artwork pleasing to the eye. If a piece of his fury can be represented, more might see and fear it.~ */
  IF ~~ THEN REPLY #29354 /* ~Yes, yes, and what of me?~ */ GOTO 4
  IF ~~ THEN REPLY #29355 /* ~You have honored him well.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #29356 /* ~There is more to be done. An artist visits Athkatla now. Only Prism of Nashkel was more accomplished, but his work was sickly sweet and his death deserved. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #29357 /* ~The artist travels under the name Sir Sarles, though it is surely a fake. He is pretentious, demanding, and very good. We must command a commission from him.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29358 /* ~But he is not being cooperative. His commission is outlandish, and he demands illithium as his medium! He may as well have asked for dragon tears.~ */
  IF ~~ THEN REPLY #29359 /* ~Can he be reasoned with?~ */ GOTO 7
  IF ~~ THEN REPLY #29360 /* ~What can I do?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #29361 /* ~Convince him to work for Talos. Use whatever means you must. Other churches are trying the same... if you cross their representatives, kill them. ~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 8 // from: 15.0
  SAY #29362 /* ~Incur what debts you must, and use force where it will help. Stop at nothing. This man must realize there is no choice but to work in the service of Talos.~ */
  IF ~~ THEN REPLY #29363 /* ~And if I have to pay for something with my own gold, will I be reimbursed?~ */ GOTO 9
  IF ~~ THEN REPLY #29364 /* ~And what if another temple has reached him first?~ */ GOTO 12
  IF ~~ THEN REPLY #29365 /* ~This is the task of a messenger! I would be better used elsewhere!~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #29366 /* ~Yes, yes, you will receive what you paid out. If not, you will smile and say thank you anyway. Consider it a donation to Talos.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 12.0
  SAY #29367 /* ~Go to this Sir Sarles now. He is hiding in the Jysstev estate. It is in the southeast section of the Government District.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #29368 /* ~You are the fury of Talos in this matter. Accept nothing less than obedience.~ */
  IF ~~ THEN DO ~SetGlobal("SculptorPlot","GLOBAL",3)
~ UNSOLVED_JOURNAL #2070 /* ~Gain the services of Sir Sarles for the temple

Talon Yarryl commands that I procure Sir Sarles, a popular artist, to produce a work for the temple. Sarles apparently demands the use of a rare metal, illithium, and an outlandish commission. The other temples are competing for his favor as well. I must get the artist his illithium and convince him to work for a reasonable rate, regardless of how I do so. The man may be found in the Jysstev estate in the southeast corner of the Government District.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.1 13.0 13.1
  SAY #29369 /* ~You will make him see the error of not working for Talos. It is that simple. Do what you must.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 8.2
  SAY #29370 /* ~You are as much use as Talos sees fit! Do you refuse this task? ~ */
  IF ~~ THEN REPLY #29371 /* ~I promise nothing. Speak on.~ */ GOTO 12
  IF ~~ THEN REPLY #29372 /* ~I humbly beg your forgiveness.~ */ GOTO 12
END

IF WEIGHT #6 /* Triggers after states #: 45 44 24 51 50 even though they appear after this state */
~Global("SculptorPlot","GLOBAL",3)
InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",0)
!Global("SarlesPissed","GLOBAL",1)~ THEN BEGIN 14 // from:
  SAY #29373 /* ~Talos demands the service of the artist Sir Sarles. Secure his agreement! Go!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 7.0
  SAY #29374 /* ~Find his damnable illithium and make him accept a reasonable commission. He may rethink his demands if you press our point in discussion with him. ~ */
  IF ~~ THEN GOTO 8
END

IF WEIGHT #7 /* Triggers after states #: 45 44 24 51 50 even though they appear after this state */
~Global("SculptorPlot","GLOBAL",6)
InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #29375 /* ~The fury of the Storm Lord is abated for another day. You have done well. We have secured what our enemies could not, and Talos is well honored.~ */
  IF ~~ THEN DO ~EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(61262)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(2088)
GiveGoldForce(1000)
SetGlobal("SculptorDone","GLOBAL",1)
AddexperienceParty(20000)~ SOLVED_JOURNAL #47721 /* ~Gain the services of Sir Sarles for the temple

I managed to secure the services of the artist, Sir Sarles, for the church... although it was certainly not easy. He had demanded to use pure illithium, which I had to obtain from a murderous gnome named Neb. Still, the task is done.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 30.0 30.1
  SAY #29376 /* ~Now, to what you are owed. Gold, of course, for simple comforts and luxuries. A piece of that fool's commission is yours.~ */
  IF ~Global("JoinTalos","GLOBAL",1)
~ THEN GOTO 18
  IF ~Global("JoinTalos","GLOBAL",0)
~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #29377 /* ~Now to your reward. As one of the chosen of Talos, you have earned a true blessing. Your survival is now valued, so you will be given tools to assure it is so.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #29378 /* ~You have also earned a blessing in the form of this mace. You will serve the Storm Lord all the better with this tool of war.~ */
  IF ~~ THEN DO ~GiveGoldForce(1000)
GiveItem("BLUN20",LastTalkedToBy)
~ GOTO 31
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #29379 /* ~More so, you get a choice. Choose what will best serve you. You may have the Ring of Holiness, the Armor of Faith, or the Staff-Spear.~ */
  IF ~~ THEN REPLY #29380 /* ~The Ring of Holiness.~ */ GOTO 21
  IF ~~ THEN REPLY #29381 /* ~The Armor of Faith.~ */ GOTO 22
  IF ~~ THEN REPLY #29382 /* ~The Staff-Spear.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #29383 /* ~There was no wrong choice, for they were all gifts of Talos. The ring will serve you well. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",1)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 31
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #29384 /* ~There was no wrong choice, for they were all gifts of Talos. The armor will serve you well. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",2)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 31
END

IF ~~ THEN BEGIN 23 // from: 20.2
  SAY #29385 /* ~There was no wrong choice, for they were all gifts of Talos. The weapon will serve you well. Alphonse will bring it to you shortly.~ */
  IF ~~ THEN DO ~SetGlobal("Alphonse","GLOBAL",3)
CreateCreatureObjectOffScreen("ALPHONSE",Myself,0,0,0)
~ GOTO 31
END

IF WEIGHT #3 /* Triggers after states #: 51 50 even though they appear after this state */
~PartyHasItem("MISC6S")
Global("SarlesPissed","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Range("Nallabir",25)
Global("SculptorDone","GLOBAL",0)
~ THEN BEGIN 24 // from:
  SAY #29386 /* ~I do not like the look of your face, acolyte! What is wrong? Do NOT say you have failed in your quest!~ */
  IF ~~ THEN REPLY #29387 /* ~He has left. I tried to appease him with this illithium alloy, but I failed.~ */ DO ~TakePartyItem("MISC6S")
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
EraseJournalEntry(61262)~ GOTO 26
  IF ~~ THEN REPLY #29388 /* ~He has refused to work for anyone, despite all that I did for him.~ */ DO ~TakePartyItem("MISC6S")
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
EraseJournalEntry(61262)~ GOTO 26
  IF ~~ THEN REPLY #29389 /* ~He has proven unreasonable. I did everything he asked!~ */ DO ~TakePartyItem("MISC6S")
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
EraseJournalEntry(61262)~ GOTO 26
END

IF WEIGHT #10 /* Triggers after states #: 48 32 45 44 51 50 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)

~ THEN BEGIN 25 // from:
  SAY #29390 /* ~Remove your face from mine sight. I speak of matters close to Talos and will only address <PRO_HESHE> that is close to Talos as well. I speak to <CHARNAME>.~ */
  IF ~~ THEN DO ~
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.1 24.2
  SAY #29391 /* ~Then you have failed, and all you have to show for it is this useless lump of metal! Talos tolerates no incompetence! You will pay and...~ */
  IF ~~ THEN DO ~EraseJournalEntry(2051)
EraseJournalEntry(2070)
EraseJournalEntry(2073)
EraseJournalEntry(2076)
EraseJournalEntry(2080)
EraseJournalEntry(2081)
EraseJournalEntry(2082)
EraseJournalEntry(2083)
EraseJournalEntry(2088)~ SOLVED_JOURNAL #47723 /* ~Gain the services of Sir Sarles for the temple

The illithium alloy that Jerlia created did not fool Sir Sarles. Luckily, however, the head of the temple mistook the amorphous lump of metal as an actual piece of sculpture and was impressed by it, and the cleric who asked me to perform the service was too embarrassed to tell his superior otherwise. Everything turned out well.~ */ EXTERN ~BHNALLA~ 41
END

IF ~~ THEN BEGIN 27 // from:
  SAY #29393 /* ~It was, Stormherald, but things have not worked out as planned.~ */
  IF ~~ THEN EXTERN ~BHNALLA~ 42
END

IF ~~ THEN BEGIN 28 // from:
  SAY #29396 /* ~But... but Stormherald, I...~ */
  IF ~~ THEN EXTERN ~BHNALLA~ 44
END

IF ~~ THEN BEGIN 29 // from:
  SAY #29398 /* ~Yes, Stormherald Nallabir.~ */
  IF ~~ THEN DO ~AddexperienceParty(10000)~ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #29399 /* ~Well, he'll kill us both if I tell him now. You are very lucky, though perhaps Talos did guide you through this mire. ~ */
  IF ~~ THEN REPLY #29400 /* ~I felt his influence. It could not have happened another way.~ */ GOTO 17
  IF ~~ THEN REPLY #29401 /* ~I am glad it is over. Influence or not, it was a great weight upon me.~ */ GOTO 17
END

IF ~~ THEN BEGIN 31 // from: 19.0 21.0 22.0 23.0
  SAY #29444 /* ~Return to me when you have become accustomed to your new rewards, I have much more for you to do. This time, it shall be worthy of a servant of Talos.~ */
  IF ~Global("SarlesPissed","GLOBAL",1)
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Yoshimo")~ THEN UNSOLVED_JOURNAL #2071 /* ~Another mission for the temple

Now that the business with the sculptor is done, Yarryl bids me to return when I am ready to further serve the temple's cause.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")
Global("SarlesPissed","GLOBAL",1)~ THEN SOLVED_JOURNAL #2071 /* ~Another mission for the temple

Now that the business with the sculptor is done, Yarryl bids me to return when I am ready to further serve the temple's cause.~ */ EXTERN ~KELDORJ~ 168
  IF ~Global("SarlesPissed","GLOBAL",1)
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Aerie")~ THEN SOLVED_JOURNAL #2071 /* ~Another mission for the temple

Now that the business with the sculptor is done, Yarryl bids me to return when I am ready to further serve the temple's cause.~ */ EXTERN ~AERIEJ~ 106
  IF ~Global("SarlesPissed","GLOBAL",1)
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Yoshimo")~ THEN SOLVED_JOURNAL #2071 /* ~Another mission for the temple

Now that the business with the sculptor is done, Yarryl bids me to return when I am ready to further serve the temple's cause.~ */ EXTERN ~YOSHJ~ 82
  IF ~!Global("SarlesPissed","GLOBAL",1)~ THEN SOLVED_JOURNAL #2071 /* ~Another mission for the temple

Now that the business with the sculptor is done, Yarryl bids me to return when I am ready to further serve the temple's cause.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 45 44 51 50 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
Global("SculptorDone","GLOBAL",1)
Global("StealingPlot","GLOBAL",0)
~ THEN BEGIN 32 // from:
  SAY #29451 /* ~I have a chore for you that may prove interesting. This is not a matter of negotiation or exploration. No, now you are to face true enemies of Talos. Are you ready?~ [YARRYL07] */
  IF ~~ THEN REPLY #29454 /* ~I do as Talos wills! ~ */ GOTO 34
  IF ~~ THEN REPLY #29455 /* ~I will return when I can devote my whole energies to the task!~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #29457 /* ~Talos cannot afford to be patient in this matter. Return with all speed!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.0
  SAY #29462 /* ~Of course you do, and you will have ample opportunity to demonstrate as such. We seek your guile and muscle to accomplish a task of great importance.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #29563 /* ~Slanderous words have been said. Things did not go well for Stormherald Nallabir at this past tenday's theological debate in the Government District.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #29572 /* ~The growing arrogance of the Lathanderian church is distasteful. Talos should be feared; their irreverence is insulting.~ */
  IF ~~ THEN REPLY #29584 /* ~Then they are dead! Dead! ~ */ GOTO 37
  IF ~~ THEN REPLY #29585 /* ~What do you wish me to do?~ */ GOTO 39
  IF ~~ THEN REPLY #29586 /* ~Would it not be better just to best them in the next round of debates?~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #29596 /* ~No, there would be a great outcry if the Lathanderian fools woke up dead, though the jokes of "Mourninglord" would almost make up for it.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 36.2
  SAY #29597 /* ~Perhaps, if we cared to lend any importance to the debates. No, Talos demands a quicker response. Not death, but destruction of morale.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 36.1 37.0 38.0
  SAY #29600 /* ~What we have planned is a simple theft, though we are not shy about a few deaths on the way. In fact, killing the night guards would sow much fear.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #29615 /* ~We have hired a thief, and he has stolen a Dawn Ring from the Lathanderian temple. Find Travin in the slums at night, collect the ring, and return it here.~ */
  IF ~~ THEN REPLY #29617 /* ~I will return with the item as soon as I can.~ */ GOTO 41
  IF ~~ THEN REPLY #29618 /* ~I shall not be gentle in the taking!~ */ GOTO 41
  IF ~~ THEN REPLY #29627 /* ~And is there payment for the risk I will take?~ */ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 40.0 40.1 42.0
  SAY #29619 /* ~Very good. Remember that the honor of Talos rests upon your shoulders.~ */
  IF ~~ THEN DO ~SetGlobal("StealingPlot","GLOBAL",3)
~ UNSOLVED_JOURNAL #2072 /* ~Another mission for the temple

I must go to the slums after dark and meet a thief named Travin. He has stolen an item from the Lathanderites, and I must take delivery for the temple of Talos. The loss of their Dawn Ring will damage morale at the Morninglord's house and erase the smugness of Lathander's followers.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 40.2
  SAY #29629 /* ~Talos pays his dutiful followers with each breath they receive. Many do not survive his service; they ask for too much. Do not join their ranks, <CHARNAME>.~ */
  IF ~~ THEN REPLY #29631 /* ~I will retrieve the Dawn Ring from this common thief and return.~ */ GOTO 41
  IF ~~ THEN REPLY #29632 /* ~I merely meant that I give great value to my service to Talos. ~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.1
  SAY #29633 /* ~Yes, I am certain that is what you meant. Go, and remember that the weight of Talos's honor is upon you.~ */
  IF ~~ THEN DO ~SetGlobal("StealingPlot","GLOBAL",3)
~ UNSOLVED_JOURNAL #2072 /* ~Another mission for the temple

I must go to the slums after dark and meet a thief named Travin. He has stolen an item from the Lathanderites, and I must take delivery for the temple of Talos. The loss of their Dawn Ring will damage morale at the Morninglord's house and erase the smugness of Lathander's followers.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 51 50 even though they appear after this state */
~Global("StealingPlot","GLOBAL",3)
!PartyHasItem("RING38")
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 44 // from:
  SAY #29634 /* ~Go! Do not return here unless you bring the Dawn Ring that you were to secure from the thief in the slums!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 51 50 even though they appear after this state */
~Global("StealingPlot","GLOBAL",3)
PartyHasItem("RING38")
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 45 // from:
  SAY #29635 /* ~You have done very well, <CHARNAME>. The Morninglord will be most embarrassed by this. Certainly we will have shaken the confidence of many of his followers.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #29636 /* ~You may not benefit from this. The Lathanderites will scry that it was your doing. You must rain destruction upon them if they oppose you in the future.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #29637 /* ~You have served the Storm Lord well. Talos smiles.~ */
  IF ~~ THEN DO ~EraseJournalEntry(2071)
EraseJournalEntry(2072)
EraseJournalEntry(2074)
EraseJournalEntry(2075)
EraseJournalEntry(2077)
EraseJournalEntry(2079)
EraseJournalEntry(46838)
EraseJournalEntry(61915)
AddexperienceParty(16250)
TakePartyItem("RING38")
SetGlobal("StealingPlot","GLOBAL",6)~ SOLVED_JOURNAL #47735 /* ~Another mission for the temple

I have retrieved the Dawn Ring from Borinall and brought it to its rightful place in the temple of Talos... my superiors were very pleased with my actions.~ */ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 51 50 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 48 // from:
  SAY #29638 /* ~Talos has no need of you right now. You will be summoned if anything is required. Until then, tend your own affairs.~ [YARRYL08] */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 51 50 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
NumTimesTalkedToGT(0)~ THEN BEGIN 49 // from:
  SAY #30943 /* ~Remove your face from mine sight. I speak of matters close to Talos and will only address <PRO_HESHE> that is close to Talos as well. I speak to <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~InPartySlot(LastTalkedToBy,0)
!Global("BeholderPlot","GLOBAL",2)
GlobalGT("BeholderPlot","GLOBAL",0)
Global("SculptorPlot","GLOBAL",0)
Global("SculptorDone","GLOBAL",0)~ THEN BEGIN 50 // from:
  SAY #33183 /* ~You. You carry the darkness of chaos within you, and it is pleasing to the sight of Talos. Will you serve the Stormlord in a matter of importance?~ [YARRYL06] */
  IF ~~ THEN REPLY #33184 /* ~Tell me what it is that you require.~ */ GOTO 2
  IF ~~ THEN REPLY #33185 /* ~I will return when I have time to aid you.~ */ GOTO 1
END

IF WEIGHT #2 ~GlobalGT("Stripped","GLOBAL",0)
~ THEN BEGIN 51 // from:
  SAY #37872 /* ~Sickening little worm, you have no business here any longer. Any task we may have asked of you has been given to someone worthy. You serve no more.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #37873 /* ~Go. The sight of you offends mine eye.~ */
  IF ~~ THEN EXIT
END
