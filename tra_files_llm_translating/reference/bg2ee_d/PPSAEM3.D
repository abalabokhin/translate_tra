// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPSAEM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPSAEM3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("AsylumPlot","GLOBAL",60)
~ THEN BEGIN 0 // from:
  SAY #45561 /* ~I'm glad to see you, though our meeting is colored by the unfortunate events I must relate. I had hoped them settled, but... I am denied.~ [PPSAEM20] */
  IF ~~ THEN DO ~SetGlobal("TourMove","AR1600",8)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45562 /* ~I have no ship with which to offer passage. It has been scuttled in an act of the purest malice! Such villainy I am subjected to!~ [PPSAEM21] */
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
!IsValidForPartyDialogue("Aerie")
!IsValidForPartyDialogue("Cernd")
~ THEN REPLY #45582 /* ~I see. And what would you suggest as an alternate plan?~ */ GOTO 2
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
!IsValidForPartyDialogue("Aerie")
!IsValidForPartyDialogue("Cernd")
~ THEN REPLY #45583 /* ~No worse than the lies that I must suffer! Do you have a plan for escape at all?~ */ GOTO 3
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
!IsValidForPartyDialogue("Aerie")
!IsValidForPartyDialogue("Cernd")
~ THEN REPLY #45584 /* ~Then it is back to Spellhold and the magic portal to the Underdark. ~ */ GOTO 7
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
!IsValidForPartyDialogue("Aerie")
!IsValidForPartyDialogue("Cernd")
~ THEN REPLY #45585 /* ~I will find someone else with a ship, then.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 461
  IF ~  !IsValidForPartyDialogue("Jaheira")
IsValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 267
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
IsValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 131
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
IsValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 137
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Anomen")
!IsValidForPartyDialogue("Viconia")
!IsValidForPartyDialogue("Aerie")
IsValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 108
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0 5.0 7.0 9.0
  SAY #45580 /* ~Well, the obvious course would be to exact a revenge of sorts to procure another ship, and it just so happens that I have the perfect mark in mind.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #45593 /* ~It does my spirit harm that you think I would try and cheat you of your rescue. Perhaps I did not have my ship on hand, but my intentions were well and true.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #45594 /* ~My sole purpose is to find you transport, and by the luck of the draw, it is best done by procuring me a new ship. We should hurry lest enemies return.~ */
  IF ~~ THEN REPLY #45598 /* ~And what would this plan of yours entail?~ */ GOTO 2
  IF ~~ THEN REPLY #45599 /* ~No, I'll take my chances back in the magic portal under Spellhold.~ */ GOTO 7
  IF ~~ THEN REPLY #45600 /* ~I think I'll find someone a little more forthright to charter a ship from.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 6.0
  SAY #45597 /* ~I would not risk it. Besides, the only ship that is fit for sailing at the moment belongs to a man that shares his cabins with no one. The Pirate Lord, Desharik.~ */
  IF ~~ THEN REPLY #45604 /* ~Then what is your plan?~ */ GOTO 2
  IF ~~ THEN REPLY #45605 /* ~Back to the magic portal under Spellhold then. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 1.3 4.2
  SAY #45602 /* ~This is an isle populated solely by pirates, and they are all too happy to charter their ships, only to fling the customer overboard once at sea.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 1.2 4.1 5.1 10.1
  SAY #45614 /* ~Are you sure of this stance? The portal is murky, and worse, and you may lose your life without seeing your attackers.~ */
  IF ~~ THEN REPLY #45615 /* ~All right. What alternative plan do you have for getting a ship?~ */ GOTO 2
  IF ~~ THEN REPLY #45616 /* ~I am certain. I will go back to the asylum and see where the portal leads.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1 9.1 15.1 21.1 22.1
  SAY #45617 /* ~Then I wish you well, but I will not accompany you. Return unto me if you have a changing; I will not be going far.~ */
  IF ~~ THEN DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
SetGlobal("AsylumPlot","GLOBAL",65)
~ SOLVED_JOURNAL #20593 /* ~Leaving the island

Saemon's offer of a ship was not a sincere one, and no doubt he knew it. His own ship is scuttled, and he requires my help to get another... no doubt why he made the offer to begin with. I have decided to enter the asylum and find the magic portal that he mentioned earlier. Should I change my mind, however, he will no doubt still need me.~ */ EXIT
END

IF WEIGHT #1 ~  Global("AsylumPlot","GLOBAL",65)
~ THEN BEGIN 9 // from:
  SAY #45618 /* ~Ah! You return! I take it that you have reconsidered your foolish trek beneath the earth? I am still willing to transport you if you help me secure a ship.~ [PPSAEM22] */
  IF ~~ THEN REPLY #45619 /* ~What plans do you have to replace the ship that was stolen from you?~ */ GOTO 2
  IF ~~ THEN REPLY #45620 /* ~I am certain that the portal is the best course out of here.~ */ GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 2.0
  SAY #45621 /* ~The Pirate Lord, who so maliciously disabled my vessel, has a perfectly serviceable ship of his own. If we could make off with it, we would be set for sure.~ */
  IF ~~ THEN REPLY #45623 /* ~Tell me more.~ */ GOTO 11
  IF ~~ THEN REPLY #45624 /* ~I've heard enough. I'm not crossing the Pirate Lord. I'll go back to the portal.~ */ GOTO 7
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #45622 /* ~His ship is moored at the docks. Under cover of night, we could take it most easy. We simply have to make sure the sea gate is opened for the bay to be clear.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #45625 /* ~If you could get the horn that signals the gateman, we could blow it at night and be gone before anyone is the wiser.~ */
  IF ~~ THEN REPLY #45626 /* ~That is your plan? What of guards? We will be seen for sure.~ */ GOTO 13
  IF ~~ THEN REPLY #45627 /* ~And I suppose I will have to steal the horn? Where will you be?~ */ GOTO 16
  IF ~~ THEN REPLY #45628 /* ~The plan could work. I agree to do it. Tell me the details.~ */ GOTO 18
  IF ~~ THEN REPLY #45629 /* ~This won't work. I'm going back to the portal under Spellhold.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #45630 /* ~Nary an eye will turn towards us. Ships leave at all hours, especially the Pirate Lord's. His nefarious business often goes through the night.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #45631 /* ~I will not be idle in this task either. I will see to clearing the docks of those that would report us. Come now, what say you to this?~ */
  IF ~~ THEN REPLY #45632 /* ~It sounds possible. I will help as best I can. Give me the details of the task.~ */ GOTO 18
  IF ~~ THEN REPLY #45633 /* ~This won't work. I'm going back to the portal under Spellhold.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.3 14.1 17.1
  SAY #45635 /* ~The portal is murky and brooding. Here, at least you can see where you head. Will you reconsider?~ */
  IF ~~ THEN REPLY #45636 /* ~Very well. Give me the details of the plan.~ */ GOTO 18
  IF ~~ THEN REPLY #45637 /* ~No, my mind is set. ~ */ GOTO 8
END

IF ~~ THEN BEGIN 16 // from: 12.1
  SAY #45638 /* ~I will not be idle while you tend to the horn. I will secure the docks and prepare the ship for launch.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #45639 /* ~We will have clear sailing once the guards are gone. Ships leave at all hours, especially the Pirate Lord's.~ */
  IF ~~ THEN REPLY #45640 /* ~Fine, I will attempt your plan. Give me the details of it.~ */ GOTO 18
  IF ~~ THEN REPLY #45641 /* ~This is nonsense. I'm going back to the portal under Spellhold.~ */ GOTO 15
END

IF ~~ THEN BEGIN 18 // from: 12.2 14.0 15.0 17.0
  SAY #45642 /* ~The matter is simple, though stealth will be required. The horn is ornate and beautiful, and the Pirate Lord lets his lady, Cayia, keep it safe.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #45643 /* ~Had I the luxury of time, I might try to woo her for it, as she is of suspect morality. So I have heard, at least.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 20 // from: 24.0
  SAY #45644 /* ~Retrieve the horn from her abode under cover of darkness and come to me aboard the ship by the docks.~ */
  IF ~~ THEN REPLY #45645 /* ~Why don't we have the "luxury of time"? Why the rush?~ */ GOTO 21
  IF ~~ THEN REPLY #45646 /* ~Won't her pirate lover be there at night?~ */ GOTO 22
  IF ~~ THEN REPLY #45647 /* ~Very well, I will set out under cover of night and retrieve the horn. ~ */ GOTO 23
  IF ~~ THEN REPLY #45654 /* ~All right, but if it's more difficult than you say, I'll take it out on your hide.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #45648 /* ~The longer I stay in this charming town, the more likely I am to join my first ship at the bottom of the harbor. The sooner we leave, the better.~ */
  IF ~~ THEN REPLY #45649 /* ~Very well, I'll do it.~ */ GOTO 23
  IF ~~ THEN REPLY #45650 /* ~I'll chance the portal under Spellhold instead.~ */ GOTO 8
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #45651 /* ~Possibly. You may wish to step lightly once inside her home. A risk, yes, but not as risky as the dark of the portal beneath Spellhold.~ */
  IF ~~ THEN REPLY #45652 /* ~All right, I'll do it. You get that ship ready though.~ */ GOTO 23
  IF ~~ THEN REPLY #45653 /* ~I'll chance the portal instead.~ */ GOTO 8
END

IF ~~ THEN BEGIN 23 // from: 20.2 20.3 21.0 22.0 66.0
  SAY #45655 /* ~Yes, for your good, I shall add it to your incentive for a quick and stealthy action. We shall be away with all haste, and you shall take this blade from me for services rendered. Go now, and do what must be done.~ */
  IF ~  !IsValidForPartyDialogue("HaerDalis")
!IsValidForPartyDialogue("Jan")
!IsValidForPartyDialogue("Mazzy")
~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",66)
SetGlobal("StealShip","GLOBAL",1)
~ UNSOLVED_JOURNAL #7075 /* ~Leaving the island

Obviously, Saemon Havarian had ulterior motives for offering me passage to the Forest of Tethir. His ship has been disabled by Desharik, the Pirate Lord... and I have little doubt he knew that when he made the offer. He intends to steal Desharik's ship... and my part in this is to steal the horn that will open the sea gates. The horn is found at night in the home of Desharik's girlfriend, Cayia, which is to the west on the second tier. Once I have it, I must meet Saemon at the docks. A blade that seems to make him nervous, given from Irenicus himself, will sweeten the deal if we are done quickly.~ */ EXIT
  IF ~  IsValidForPartyDialogue("HaerDalis")
~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",66)
SetGlobal("StealShip","GLOBAL",1)
~ UNSOLVED_JOURNAL #7075 /* ~Leaving the island

Obviously, Saemon Havarian had ulterior motives for offering me passage to the Forest of Tethir. His ship has been disabled by Desharik, the Pirate Lord... and I have little doubt he knew that when he made the offer. He intends to steal Desharik's ship... and my part in this is to steal the horn that will open the sea gates. The horn is found at night in the home of Desharik's girlfriend, Cayia, which is to the west on the second tier. Once I have it, I must meet Saemon at the docks. A blade that seems to make him nervous, given from Irenicus himself, will sweeten the deal if we are done quickly.~ */ EXTERN ~HAERDAJ~ 108
  IF ~  !IsValidForPartyDialogue("HaerDalis")
IsValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",66)
SetGlobal("StealShip","GLOBAL",1)
~ UNSOLVED_JOURNAL #7075 /* ~Leaving the island

Obviously, Saemon Havarian had ulterior motives for offering me passage to the Forest of Tethir. His ship has been disabled by Desharik, the Pirate Lord... and I have little doubt he knew that when he made the offer. He intends to steal Desharik's ship... and my part in this is to steal the horn that will open the sea gates. The horn is found at night in the home of Desharik's girlfriend, Cayia, which is to the west on the second tier. Once I have it, I must meet Saemon at the docks. A blade that seems to make him nervous, given from Irenicus himself, will sweeten the deal if we are done quickly.~ */ EXTERN ~JANJ~ 159
  IF ~  !IsValidForPartyDialogue("HaerDalis")
!IsValidForPartyDialogue("Jan")
IsValidForPartyDialogue("Mazzy")
~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",66)
SetGlobal("StealShip","GLOBAL",1)
~ UNSOLVED_JOURNAL #7075 /* ~Leaving the island

Obviously, Saemon Havarian had ulterior motives for offering me passage to the Forest of Tethir. His ship has been disabled by Desharik, the Pirate Lord... and I have little doubt he knew that when he made the offer. He intends to steal Desharik's ship... and my part in this is to steal the horn that will open the sea gates. The horn is found at night in the home of Desharik's girlfriend, Cayia, which is to the west on the second tier. Once I have it, I must meet Saemon at the docks. A blade that seems to make him nervous, given from Irenicus himself, will sweeten the deal if we are done quickly.~ */ EXTERN ~MAZZYJ~ 172
END

IF ~~ THEN BEGIN 24 // from: 19.0
  SAY #45656 /* ~During the day, the horn is in the care of the well-guarded Pirate Lord, but at night, it hangs in Cayia's room.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 25 // from: 27.0
  SAY #45664 /* ~What are you doing here without the horn? The sea gates are steadfastly locked until it is blown.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #45672 /* ~I have managed to masquerade as a deck hand and can act as soon as you are ready, but I cannot do so for long. Get the horn under cover of night.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("StealShip","GLOBAL",1)
GlobalLT("AsylumPlot","GLOBAL",78)
InPartySlot(LastTalkedToBy,0)
Global("GaveSaemTheHorn","LOCALS",0)
~ THEN BEGIN 27 // from:
  SAY #45740 /* ~There you are, my friend. Have you secured the sea-gate horn? I'm eager to flee this wretched isle.~ [PPSAEM23] */
  IF ~  !PartyHasItem("misc9g")
~ THEN REPLY #45756 /* ~I do not have the horn yet.~ */ GOTO 25
  IF ~  PartyHasItem("misc9g")
~ THEN REPLY #45757 /* ~Yes, I have acquired the horn. Here it is.~ */ DO ~TakePartyItem("misc9g")
DestroyItem("misc9g")
SetGlobal("GaveSaemTheHorn","LOCALS",1)
~ GOTO 29
  IF ~~ THEN REPLY #45759 /* ~I think I'll try the portal under the asylum instead.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.2
  SAY #45760 /* ~Then I wish you well, but I won't go with you. I'll stay here and try to complete my plan on my own.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.1
  SAY #45762 /* ~Very good indeed. I've convinced the men on board that they should accompany me, and they will ready the ship for launch. We will be underway long before...~ [PPSAEM24] */
  IF ~  !Dead("ppgirl")
~ THEN GOTO 67
  IF ~  Dead("ppgirl")
~ THEN GOTO 71
END

IF ~~ THEN BEGIN 30 // from:
  SAY #45764 /* ~Stand ready, I will signal the opening of the gates. This may draw some attention.~ */
  IF ~~ THEN REPLY #45769 /* ~As I thought it might. All right, I'll make sure any followers are dealt with.~ */ GOTO 34
  IF ~~ THEN REPLY #45770 /* ~You said that ships leave at all hours! You said we would not be noticed!~ */ GOTO 31
  IF ~~ THEN REPLY #45771 /* ~You had best hope not. If this is a trick, I'll kill you first.~ */ GOTO 35
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #45818 /* ~I may have been somewhat optimistic in my estimation, but the plan is still sound. Don't get worried just yet.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0 34.0 35.0
  SAY #45820 /* ~We are almost free of this place. One blow on the horn and we can set our sails to the winds! Here we go!~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #45822 /* ~The gates are rising! They've fallen for our ruse! Ready yourselves—we'll be away in a moment!~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 30.0
  SAY #45825 /* ~Good and good. I am certain the bulk of our enemies will be unable to approach in time. Better safe than sorry.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 35 // from: 30.2
  SAY #45826 /* ~There is no call for that. I have been working with the best of intentions. There may be opposition, but they will not be here at my request.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 36 // from: 33.0
  SAY #45828 /* ~Stand fast—I see lights approaching!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #45898 /* ~Aw, hell. Uh... I—I'll be below deck securing the... um... s-something, ah...~ [PPSAEM25] */
  IF ~~ THEN EXTERN ~PPDESH2~ 1
END

IF ~~ THEN BEGIN 38 // from:
  SAY #45911 /* ~If I have wronged you in some fashion, I am dreadfully sorry. I was not aware of any offense...~ [PPSAEM26] */
  IF ~~ THEN EXTERN ~PPDESH2~ 2
END

IF ~~ THEN BEGIN 39 // from:
  SAY #45919 /* ~Sir, you must believe that I am totally sincere when I say—<CHARNAME>! GET HIM!~ */
  IF ~~ THEN EXTERN ~PPDESH2~ 7
END

IF ~~ THEN BEGIN 40 // from:
  SAY #45922 /* ~You're half right, Desharik! Cast off! We set sail immediately! As for you, <CHARNAME>, I know you are not one of my henchmen, and I should not order you about so.~ [PPSAEM28] */
  IF ~~ THEN SOLVED_JOURNAL #15701 /* ~Leaving the island

After I stole the horn to open up the sea gates and a brief battle with Desharik's men, we have taken to the open sea. I dislike being used in this fashion, although Saemon did reward me with the sword that he said he would. It is a beautiful silver and valuable-looking. I do not understand why he was so put off by it. Regardless, it will serve me well. Now hopefully there are no more surprises awaiting me on the sea.~ */ GOTO 69
END

IF WEIGHT #3 ~  Global("AsylumPlot","GLOBAL",78)
~ THEN BEGIN 41 // from:
  SAY #45924 /* ~Cast off the mains! We are away! Set sights on the mainland! As for you, <CHARNAME>, I know you are not one of my henchmen, and I should not order you about so.~ [PPSAEM27] */
  IF ~~ THEN SOLVED_JOURNAL #15701 /* ~Leaving the island

After I stole the horn to open up the sea gates and a brief battle with Desharik's men, we have taken to the open sea. I dislike being used in this fashion, although Saemon did reward me with the sword that he said he would. It is a beautiful silver and valuable-looking. I do not understand why he was so put off by it. Regardless, it will serve me well. Now hopefully there are no more surprises awaiting me on the sea.~ */ GOTO 68
END

IF ~~ THEN BEGIN 42 // from:
  SAY #45925 /* ~<CHARNAME>! You have been invaluable in service to me! ~ */
  IF ~~ THEN REPLY #45926 /* ~That's all well and good, but I have been more use to you than you to me.~ */ GOTO 43
  IF ~~ THEN REPLY #45927 /* ~Stow it, Saemon. You have used me. ~ */ GOTO 43
  IF ~~ THEN REPLY #45928 /* ~I have enjoyed it, despite the confusion and death.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2
  SAY #45930 /* ~Please, allow me to show some appreciation. I am accustomed to paying my debts, at least in some form or another, and I will not make exception.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #45931 /* ~Here is a fine weapon I acquired in my past. I know not its origins, but it is spectacular in weight and cut.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #45932 /* ~It is yours. I give it to you without reservation or hesitation. ~ */
  IF ~~ THEN REPLY #45933 /* ~A token gesture, but I will accept it as partial payment.~ */ GOTO 46
  IF ~~ THEN REPLY #45934 /* ~Thank you, Saemon. It looks a fine weapon.~ */ GOTO 46
  IF ~~ THEN REPLY #45935 /* ~If you insist, though I have weapons enough now.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0 45.1 45.2
  SAY #45936 /* ~Enjoy it as you will. Now, we are all but away. Gather what loot you can, for the sea will surely wash all bodies overboard once we hit open water. ~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #45937 /* ~Be quick—we have but seconds before we clear the sea gate!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  Global("AsylumPlot","GLOBAL",90)
~ THEN BEGIN 48 // from:
  SAY #45938 /* ~Ready yourselves... I know not who these ruffian pirates are... Desharik's men, perhaps?~ [PPSAEM29] */
  IF ~~ THEN DO ~SetGlobal("MetGith","GLOBAL",1)
~ EXTERN ~PPGITH~ 0
END

IF ~~ THEN BEGIN 49 // from:
  SAY #45940 /* ~Pardon? I am sorry, but I do not know what you are talking about. Eh—speak clearly that I might understand.~ [PPSAEM30] */
  IF ~~ THEN EXTERN ~PPGITH~ 1
END

IF ~~ THEN BEGIN 50 // from:
  SAY #45942 /* ~Please, the name is spoken with more of a flourish, and a good deal less spittle.~ */
  IF ~~ THEN EXTERN ~PPGITH~ 2
END

IF ~~ THEN BEGIN 51 // from:
  SAY #45944 /* ~Now who would be foolish enough to steal from the githyanki...? Er... if that is what you are.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #45945 /* ~I plead innocence, and demand you search me that I might prove it! Search all aboard if you wish!~ */
  IF ~~ THEN EXTERN ~PPGITH~ 3
END

IF ~~ THEN BEGIN 53 // from:
  SAY #45950 /* ~Now, <CHARNAME>, you'll have to trust me on this matter. I will provide for all those concerned.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #45951 /* ~Search away, Captain! You'll not find any such object on me. ~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #45952 /* ~Although I don't know about these ruffians on deck! I don't like the look of them. Give them a thorough look!~ */
  IF ~~ THEN REPLY #45955 /* ~Saemon!~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #45956 /* ~Just providing for those concerned... me. My apologies, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~PPGITH~ 4
END

IF ~~ THEN BEGIN 57 // from:
  SAY #45958 /* ~But you can search and take the true thieves! Take the whole crew if you must!~ */
  IF ~~ THEN EXTERN ~PPGITH~ 5
END

IF ~~ THEN BEGIN 58 // from:
  SAY #45960 /* ~This just isn't a good tenday.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,GOODBUTBLUE)
SetGlobal("AsylumPlot","GLOBAL",81)
SetGlobalTimer("GithTimer1","GLOBAL",TWO_MINUTES)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 72 60 even though they appear after this state */
~  Global("AsylumPlot","GLOBAL",81)
~ THEN BEGIN 59 // from:
  SAY #53660 /* ~This would be my cue to leave. Farewell, <CHARNAME>! Good luck!~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DRYAD_TELEPORT)
SetGlobal("AsylumPlot","GLOBAL",200)
~ JOURNAL #7076 /* ~Betrayed on the voyage back

The silver sword that Saemon gave me had been stolen from the githyanki! No doubt he knew they would be searching for it! They tried to kill everyone as an example, but during the battle a sailor came up from below and said sahuagin were storming the ship... and that we were sinking! And Saemon has teleported away! Blast that conniving traitor!~ */ EXIT
END

IF WEIGHT #5 ~  Global("AsylumPlot","GLOBAL",80)
~ THEN BEGIN 60 // from:
  SAY #56550 /* ~All right, men, prepare yourselves to be boarded. All weapons ready. Don't worry, <CHARNAME>, I'm sure this won't be any trouble at all.~ [PPSAEM31] */
  IF ~~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",90)
StartCutSceneMode()
StartCutSceneEx("Cut41zf",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #57881 /* ~Very good. Her home is to the southwest. I shall see you at the ship. Remember, all must happen after dark, but quickly. The Pirate Lord is not the only threat that haunts us.~ */
  IF ~~ THEN REPLY #57882 /* ~You seem agitated. Is there something that you are not telling me?~ */ GOTO 62
  IF ~~ THEN REPLY #57883 /* ~Coward. Fearful that you might have to use that sword you've gone on about?~ */ GOTO 63
  IF ~~ THEN REPLY #57884 /* ~You have not stopped looking over your shoulder since we left Spellhold.~ */ GOTO 64
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #57885 /* ~I have left out nothing save the tales of my formative years or other such babble. No, I have not left you in the dark at all.~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 63 // from: 61.1
  SAY #57886 /* ~Not at all, although the blade is a reminder of what Irenicus intended... for you and me both. ~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 64 // from: 61.2
  SAY #57887 /* ~Perhaps not, but it is better to be alert to threats from absurd places than caught unawares. ~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 62.0 63.0 64.0
  SAY #57888 /* ~I admit to being somewhat uneasy. Perhaps it is this blade. Yes, that's it. The weapon that Irenicus gave me, it reminds too much of what has occurred.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #57889 /* ~Yes, that is it. I am beset by grief because of the treachery this blade represents. It is powerful, I am sure, but perhaps I would be better if I shed it.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 67 // from: 29.0
  SAY #57890 /* ~What I mean to say is that the Pirate Lord will not arrive in time to stop us. That is whom I meant, in no uncertain terms. Hurry, we must away!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("Cut41o",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 41.0
  SAY #57891 /* ~As much as I do not want to give it up, I have possessed this blade too long. It is yours, to cement our friendship. Payment for a battle well fought and for many more to come!~ */
  IF ~~ THEN REPLY #58744 /* ~I have no need of your sword.~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
  IF ~~ THEN REPLY #58745 /* ~If you wish, though I would prefer gold.~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
  IF ~~ THEN REPLY #58746 /* ~I don't want your "gifts."~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
END

IF ~~ THEN BEGIN 69 // from: 40.0
  SAY #57892 /* ~As much as I do not want to give it up, I have possessed this blade too long. It is yours, to cement our friendship. Payment for a battle well fought and for many more to come!~ */
  IF ~~ THEN REPLY #58741 /* ~I have no need of your sword.~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
  IF ~~ THEN REPLY #58742 /* ~If you wish, though I would prefer gold.~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
  IF ~~ THEN REPLY #58743 /* ~I don't want your "gifts."~ */ DO ~EraseJournalEntry(7075)
EraseJournalEntry(16563)
~ GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 68.0 68.1 68.2 69.0 69.1 69.2
  SAY #58747 /* ~Nonsense! It is a fine blade, and you are more than deserving. I will take no answer other than yes. Now let us cast off and go! We are free!~ */
  IF ~~ THEN DO ~GiveItemCreate("misc8u",LastTalkedToBy,0,0,0)
SetGlobal("boat_out_of_spellhold","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("Cut41q",FALSE)
Wait(1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 29.1
  SAY #61162 /* ~What I mean to say is that the Pirate Lord will not arrive in time to stop us. That is whom I meant, in no uncertain terms. Hurry, we must away!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("Cut41zi",FALSE)
~ EXIT
END

IF WEIGHT #6 ~  Global("StealShip","GLOBAL",1)
GlobalLT("AsylumPlot","GLOBAL",78)
!InPartySlot(LastTalkedToBy,0)
Global("GaveSaemTheHorn","LOCALS",0)
~ THEN BEGIN 72 // from:
  SAY #62054 /* ~Bring <CHARNAME> to speak with me. The matter is too important to chance third-party communication.~ */
  IF ~~ THEN EXIT
END
