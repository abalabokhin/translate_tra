// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNKNOCK.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNKNOCK~

IF ~  AreaCheck("OH6100")
Global("ohn_knocktor_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #87736 /* ~Welcome, welcome! Neera brought you, so I trust you're a good sort. She has done so much for me, for Telana—for everyone! I am Knocktor, also known as Knocktor the Fizzled. Not the most complimentary sobriquet, but apt. What can I do for you?~ [OH87736] */
  IF ~~ THEN REPLY #87737 /* ~Greetings, Knocktor. Why don't you tell me a bit about yourself?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #87738 /* ~Hello, Knocktor. You say "fizzled" is apt? Why is that?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",1)
~ GOTO 4
  IF ~~ THEN REPLY #87739 /* ~Telana and Neera both mentioned you make the talismans that teleport the mages here.~ */ DO ~SetGlobal("ohn_knocktor_plot","global",1)
~ GOTO 7
  IF ~~ THEN REPLY #87740 /* ~<CHARNAME> here. Do you have any magical items for sale?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",1)
~ GOTO 15
  IF ~~ THEN REPLY #87741 /* ~Nothing at the moment. Farewell.~ */ DO ~SetGlobal("ohn_knocktor_plot","global",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 6.0 16.0 20.0
  SAY #87742 /* ~Me? Well, I was among the first to see the wisdom in setting up camp here. I think I speak for us all when I say I hope it's a temporary measure, that the threat from Thay will pass—or at least diminish. But while it is strong, I feel we have no choice but to band together and do what we can to protect our own.~ [OH87742] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #87743 /* ~As for me—what can I say? I'm from Purskul, a trade city here in Amn. I've a fair hand with metal and wood—some have called me a craftsman. I call myself a tinker; it's a bit less pretentious. I do have a knack with certain magic items.~ [OH87743] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.4
  SAY #87744 /* ~Oh—very well! If you have a moment, though, I do need some help procuring reagents for my talismans. Speak to me again if you're interested.~ [OH87744] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 6.1 16.1 20.1
  SAY #87745 /* ~Have you ever seen wild magic at work? If you have, consider yourself lucky: It rarely works at all. I'm particularly prone to having spells fizzle.~ [OH87745] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #87746 /* ~I have a theory that the magical energy that seems to fizzle is really just stored up inside me. It helps me do what I do best—craft magical trinkets. But it's just a theory, and it's possible I developed it to make myself feel better.~ [OH87746] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 5.0 9.0 12.0 13.0 14.0 15.0 17.1
  SAY #87747 /* ~Is there anything else you wanted to discuss?~ [OH87747] */
  IF ~~ THEN REPLY #87748 /* ~Tell me a bit about yourself.~ */ GOTO 1
  IF ~~ THEN REPLY #87749 /* ~Why do they call you "the Fizzled"?~ */ GOTO 4
  IF ~  GlobalLT("ohn_knocktor_plot","global",2)
~ THEN REPLY #87750 /* ~Tell me about the Talismans of the Hearthfire.~ */ GOTO 8
  IF ~~ THEN REPLY #87751 /* ~Do you sell any of your magical crafts?~ */ GOTO 15
  IF ~~ THEN REPLY #87752 /* ~No, that is all for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #87753 /* ~The Talismans of the Hearthfire? Yes, I do. Unfortunately, Mereth used the last of them. ~ [OH87753] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.2 7.0 16.2
  SAY #87754 /* ~They can only be used once, and the components to create them are quite costly—but in these dangerous times, they are necessary. I don't suppose you'd be willing to search for and donate some of the things I need?~ [OH87754] */
  IF ~~ THEN REPLY #87755 /* ~I would be happy to help in any way I can.~ */ GOTO 10
  IF ~~ THEN REPLY #87756 /* ~Tell me what they are.~ */ GOTO 11
  IF ~~ THEN REPLY #87757 /* ~No, I have far better things to do.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #87758 /* ~Pardon, pardon! I did not mean to impose. I'll still be here if you change your mind.~ [OH87758] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #87759 /* ~Wonderful, wonderful! I hope you do not have second thoughts when you hear what the items are.~ [OH87759] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.1 10.0
  SAY #87760 /* ~One Talisman of the Hearthfire requires a silver necklace, two diamonds, and 3,000 gold pieces. I don't spend the gold. I melt it down and must have a large supply so I get things just right.~ [OH87760] */
  IF ~~ THEN REPLY #87761 /* ~Very well. Consider it done.~ */ DO ~AddJournalEntry(100040,QUEST)
SetGlobal("ohn_knocktor_plot","global",2)
~ GOTO 12
  IF ~~ THEN REPLY #87762 /* ~With all that, you could make jewelry fit for a duchess! I suppose I will try to help.~ */ DO ~AddJournalEntry(100040,QUEST)
SetGlobal("ohn_knocktor_plot","global",2)
~ GOTO 13
  IF ~~ THEN REPLY #87763 /* ~I am an adventurer, not itinerant royalty. I will consider it, but don't hold your breath.~ */ DO ~AddJournalEntry(100040,QUEST)
SetGlobal("ohn_knocktor_plot","global",2)
~ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #87764 /* ~Excellent. Return to me with the items, and I should be able to make a talisman in short order.~ [OH87764] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #87765 /* ~Ha! You're right, but we are far from dukes and duchesses, aren't we? If you do get me the items, I can make a talisman in short order.~ [OH87765] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #87766 /* ~I understand. If you do happen to return with the items, I can make a talisman in short order.~ [OH87766] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 15 // from: 0.3 6.3 16.3 20.2
  SAY #87767 /* ~Alas, no. Most of the items I make these days would not be of much use to adventurers. Crafting such things is within my power, but I have my work cut out for me mending and making things for the camp.~ [OH87767] */
  IF ~~ THEN GOTO 6
END

IF ~  AreaCheck("OH6100")
OR(2)
Global("ohn_knocktor_plot","global",1)
Global("ohn_knocktor_plot","global",5)
~ THEN BEGIN 16 // from:
  SAY #87768 /* ~It is good to see you, <CHARNAME>. Is there something you wish to discuss?~ [OH87768] */
  IF ~~ THEN REPLY #87769 /* ~Hello again, Knocktor. I'd like to hear more about you.~ */ GOTO 1
  IF ~~ THEN REPLY #87770 /* ~Yes. I'm curious: Why do they call you "the Fizzled"?~ */ GOTO 4
  IF ~  GlobalLT("ohn_knocktor_plot","global",2)
~ THEN REPLY #87771 /* ~Indeed. I want to know about the Talismans of the Hearthfire.~ */ GOTO 8
  IF ~~ THEN REPLY #87772 /* ~I was wondering: Do you sell any of your magical crafts?~ */ GOTO 15
  IF ~~ THEN REPLY #87773 /* ~No, I just wished to see how you were. Farewell.~ */ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_knocktor_plot","global",2)
~ THEN BEGIN 17 // from:
  SAY #87774 /* ~Ah, <CHARNAME>! Just the person I was hoping to see. Are you ready for me to make a Talisman of the Hearthfire?~ [OH87774] */
  IF ~  PartyHasItem("amul09")
NumItemsPartyGT("misc42",1)
PartyGoldGT(2999)
~ THEN REPLY #87775 /* ~Yes, I have everything you need.~ */ GOTO 18
  IF ~~ THEN REPLY #87776 /* ~No, that's not why I'm here.~ */ GOTO 6
  IF ~~ THEN REPLY #87777 /* ~No, I was just passing by. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #87778 /* ~Splendid! Everything is in order. All I have to do is—~ [OH87778] */
  IF ~~ THEN DO ~SetGlobal("ohn_knocktor_plot","global",3)
TakePartyItem("amul09")
DestroyItem("amul09")
TakePartyItemNum("misc42",2)
DestroyItem("misc42")
TakePartyGold(3000)
DestroyGold(3000)
StartCutSceneMode()
ClearAllActions()
Wait(1)
SetSequence(SEQ_CAST)
CreateVisualEffectObject("spflsrin",Myself)
Wait(3)
SetSequence(SEQ_CAST)
CreateVisualEffectObject("spcrtwpn",Myself)
Wait(2)
SetSequence(SEQ_CAST)
CreateVisualEffectObject("sprotect",Myself)
Wait(1)
SetSequence(SEQ_READY)
Wait(2)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_knocktor_plot","global",3)
~ THEN BEGIN 19 // from:
  SAY #87779 /* ~And there you are! One Talisman of the Hearthfire. Use it wisely, as you will only be able to use it once. ~ [OH87779] */
  IF ~~ THEN DO ~AddJournalEntry(100041,QUEST)
SetGlobal("ohn_knocktor_plot","global",4)
EndCutSceneMode()
GiveItemCreate("ohnamul1",Player1,0,0,0)
AddexperienceParty(3500)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_knocktor_plot","global",4)
~ THEN BEGIN 20 // from:
  SAY #87780 /* ~I just wanted to thank you, personally, for all the effort and gold you put into helping me create that talisman. It was a very noble deed, and a pricy one, I know. I will not forget it!~ [OH87780] */
  IF ~~ THEN REPLY #87781 /* ~You're welcome, Knocktor. You know, it occurs to me I know little about you. Care to tell me more?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",5)
~ GOTO 1
  IF ~~ THEN REPLY #87782 /* ~Of course. Why do they call you "the Fizzled," by the way?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",5)
~ GOTO 4
  IF ~~ THEN REPLY #87783 /* ~You're very welcome. Do you have any magical crafts for sale?~ */ DO ~SetGlobal("ohn_knocktor_plot","global",5)
~ GOTO 15
  IF ~~ THEN REPLY #87784 /* ~You're welcome. Farewell.~ */ DO ~SetGlobal("ohn_knocktor_plot","global",5)
~ EXIT
END

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB5","OH6300",2)
~ THEN BEGIN 21 // from:
  SAY #93109 /* ~By Gond's britches, it's good to see you! Please get us out of here!~ [OH93109] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 90
END

IF ~~ THEN BEGIN 22 // from:
  SAY #93111 /* ~I'm not sure. Lanneth seems to use a certain sequence to open the cages. Do it wrong, and we all get zapped.~ [OH93111] */
  IF ~~ THEN EXTERN ~NEERAJ~ 91
END

IF ~~ THEN BEGIN 23 // from:
  SAY #93113 /* ~Everything's very hazy, unfortunately. But I think she always began with Amanis's cage.~ [OH93113] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB5","OH6300",2)
~ THEN BEGIN 24 // from:
  SAY #93126 /* ~Good work, <CHARNAME>. When Telana escaped, I knew we had a chance! Damn that Hayes! He sold us out. ~ [OH93126] */
  IF ~  Global("OHN_HAYES_BETRAYAL","GLOBAL",1)
~ THEN REPLY #93371 /* ~Do you have any idea where he might be now?~ */ GOTO 25
  IF ~  Global("OHN_HAYES_BETRAYAL","GLOBAL",0)
~ THEN REPLY #93372 /* ~Hayes sold you out?~ */ DO ~SetGlobal("OHN_HAYES_BETRAYAL","GLOBAL",1)
~ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.0 26.0
  SAY #93127 /* ~I heard him tell Lanneth he was heading back to Trademeet. I'd guess you could find him at Vyatri's, the inn there.~ [OH93127] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #93128 /* ~Indeed. That devil had a contract with Lanneth to sell us all, his wife included, for a mere 500 gold pieces.~ [OH93128] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 27 // from: 25.0
  SAY #93129 /* ~As for me, I'll head back to the Hidden Refuge with the others and make sure we all get there in one piece. Thank you, thank you!~ [OH93129] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1475.745],SE)
~ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_KNOCKOTOR_FINALE","LOCALS",0)
~ THEN BEGIN 28 // from:
  SAY #93477 /* ~You have returned, you have returned! I wish you all the best, <CHARNAME>. May the gods watch over you in your travels—the good gods, anyway.~ [OH93477] */
  IF ~~ THEN REPLY #93478 /* ~And you as well, Knocktor. What's next for you?~ */ DO ~SetGlobal("OHN_KNOCKOTOR_FINALE","LOCALS",1)
~ GOTO 29
  IF ~~ THEN REPLY #93479 /* ~Thank you, Knocktor. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #93480 /* ~I'll work with Telana to determine where we ought to go next. We have enough money to establish ourselves somewhere new, and if we all work together, I'm sure we'll manage.~ [OH93480] */
  IF ~~ THEN REPLY #93481 /* ~I'm sure you will, too. Farewell!~ */ EXIT
  IF ~~ THEN REPLY #93482 /* ~Perhaps. Goodbye, halfling.~ */ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_KNOCKOTOR_FINALE","LOCALS",1)
~ THEN BEGIN 30 // from:
  SAY #93483 /* ~Thanks for all you've done, <CHARNAME>.~ [OH93483] */
  IF ~~ THEN EXIT
END
