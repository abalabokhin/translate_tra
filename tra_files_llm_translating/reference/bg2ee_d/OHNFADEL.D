// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNFADEL.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNFADEL~

IF ~  Global("ohn_fadell_plot","oh6300",9)
~ THEN BEGIN 0 // from:
  SAY #93194 /* ~Wait, wait!~ [OH93194] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93196 /* ~No, I'm... a... not here to kill 'em. I… phew! It's quite a walk from the bar. *burp*~ [OH93196] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #93198 /* ~I'm here to kill you, Lanneth! We keep dying, and you keep throwing us at death without even the gold to buy 'im a drink. I'm here for my wages and a pint or so of blood for everyone I've lost.~ [OH93198] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 15
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93200 /* ~They... What? They are? Bloody hells! Is no one worth nothing? Well, I wager they'll beat you to a pulp, witch. I wash my hands of you. Of ALL of you.~ [OH93200] */
  IF ~  !Global("ohn_ghallus_plot","oh6300",7)
~ THEN DO ~EraseJournalEntry(94475)
EraseJournalEntry(94476)
EraseJournalEntry(94477)
EraseJournalEntry(94478)
EraseJournalEntry(94479)
EraseJournalEntry(94480)
AddJournalEntry(94482,QUEST_DONE)
SetGlobal("ohn_fadell_plot","oh6300",11)
MoveToPoint([1155.1015])
DestroySelf()
~ EXTERN ~OHNLANNE~ 17
  IF ~  Global("ohn_ghallus_plot","oh6300",7)
~ THEN DO ~StartCutSceneMode()
MoveToPoint([1155.1015])
SmallWait(5)
StartCutScene("ohncut16")
~ EXIT
END

IF ~  Global("ohn_fadell_plot","oh6300",0)
~ THEN BEGIN 4 // from:
  SAY #90737 /* ~Who are you? New recruits? Did that greedy little Gul Dukeem finally give in to the mistress's demands and hire some new help?~ [OH90737] */
  IF ~~ THEN DO ~SetGlobal("ohn_fadell_plot","oh6300",2)
~ GOTO 6
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN DO ~SetGlobal("ohn_fadell_plot","oh6300",2)
~ EXTERN ~NEERAJ~ 115
END

IF ~~ THEN BEGIN 5 // from: 6.2 8.3 30.2
  SAY #93697 /* ~Is that so? Well, let's see you try it, then. Get 'em, boys!~ [OH93697] */
  IF ~~ THEN DO ~EraseJournalEntry(94475)
EraseJournalEntry(94478)
AddJournalEntry(94481,QUEST_DONE)
SetGlobal("ohn_fadell_plot","oh6300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #90742 /* ~Well, out with it! I expect quicker responses than this from my people.~ [OH90742] */
  IF ~~ THEN REPLY #90743 /* ~Apologies, milady. What shall I call my new commander?~ */ GOTO 7
  IF ~~ THEN REPLY #90744 /* ~We're here on Red Wizard business.~ */ GOTO 8
  IF ~~ THEN REPLY #90745 /* ~We ARE here to help—to help you to an early grave.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #90746 /* ~That's better. I am Fadell. I'd forget your name, so don't bother—you'll likely die soon anyway. Things are bad around here. I hope you have lodgings elsewhere—we've no more room here.~ [OH90746] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #90747 /* ~You are? Why isn't Gul Dukeem with you?~ [OH90747] */
  IF ~  !Dead("OHNGDUKE")
~ THEN REPLY #90748 /* ~He's taking care of some business up front. If you want, I can go fetch him.~ */ GOTO 10
  IF ~  Dead("OHNGDUKE")
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #90749 /* ~I have business with the Red Wizard Lanneth. CONFIDENTIAL business.~ */ GOTO 11
  IF ~  Dead("OHNGDUKE")
~ THEN REPLY #90750 /* ~He's... busy.~ */ GOTO 9
  IF ~~ THEN REPLY #90751 /* ~Because my business is to kill them.~ */ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #90752 /* ~So busy he'd let heavily-armed strangers roam through the enclave unaccompanied? I don't think so. To arms, everyone!~ [OH90752] */
  IF ~~ THEN REPLY #90753 /* ~So be it!~ */ DO ~EraseJournalEntry(94475)
EraseJournalEntry(94478)
AddJournalEntry(94481,QUEST_DONE)
SetGlobal("ohn_fadell_plot","oh6300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #90754 /* ~Nay, nay. I was just curious. Things are bad around here, so it's best to be cautious.~ [OH90754] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #90755 /* ~I see. Pardon my manners. Things are bad around here. Best to be cautious.~ [OH90755] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 7.0 10.0 11.0
  SAY #90756 /* ~I'm sure you want to know where things are. Slaves' quarters and fighting cage are over there, to the right of where you entered. Barracks are opposite. The Red Wizard lair's in the rooms beyond the bar. If you have any questions, just ask.~ [OH90756] */
  IF ~~ THEN REPLY #90757 /* ~I do have some questions, as a matter of fact.~ */ DO ~AddJournalEntry(94476,QUEST)
~ GOTO 13
  IF ~~ THEN REPLY #90758 /* ~Thank you, Fadell. We'll take a look around.~ */ DO ~AddJournalEntry(94476,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0 25.0 26.0 27.0 28.0 29.0 30.0
  SAY #90759 /* ~I suppose that's what I get for being polite. All right. Ask away.~ [OH90759] */
  IF ~  Global("ohn_fadell_subject_revolt","locals",0)
Global("ohn_fadell_plot","oh6300",3)
Global("ohn_fadell_journal","oh6300",1)
~ THEN REPLY #90760 /* ~I want you to know that I completely understand your situation here.~ */ DO ~SetGlobal("ohn_fadell_subject_revolt","locals",1)
SetGlobal("ohn_fadell_plot","oh6300",4)
~ GOTO 14
  IF ~  Global("ohn_fadell_subject_bad","locals",0)
~ THEN REPLY #90761 /* ~You mentioned that things were bad. What did you mean?~ */ DO ~SetGlobal("ohn_fadell_subject_bad","locals",1)
~ GOTO 25
  IF ~  Global("ohn_fadell_subject_mironda","locals",0)
GlobalGT("ohn_fadell_plot","oh6300",2)
Global("ohn_mironda_plot","global",3)
~ THEN REPLY #90762 /* ~Tell me about Mironda. She seems... different.~ */ DO ~SetGlobal("ohn_fadell_subject_mironda","locals",1)
~ GOTO 26
  IF ~  Global("ohn_fadell_subject_order","locals",0)
~ THEN REPLY #90763 /* ~What can you tell me about the Order?~ */ DO ~SetGlobal("ohn_fadell_subject_order","locals",1)
~ GOTO 27
  IF ~  Global("ohn_fadell_subject_gul","locals",0)
~ THEN REPLY #90764 /* ~Tell me more about Gul Dukeem.~ */ DO ~SetGlobal("ohn_fadell_subject_gul","locals",1)
~ GOTO 28
  IF ~  Global("ohn_fadell_subject_lanneth","locals",0)
~ THEN REPLY #90765 /* ~I want to know more about Lanneth.~ */ DO ~SetGlobal("ohn_fadell_subject_lanneth","locals",1)
~ GOTO 29
  IF ~~ THEN REPLY #90766 /* ~Actually, I'm out of questions. Farewell, Fadell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #90767 /* ~What do you mean by that?~ [OH90767] */
  IF ~~ THEN REPLY #90768 /* ~You've lost people in battle. The Red Wizards don't pay well, and they don't respect the job you do or the lives of those you've lost.~ */ GOTO 16
  IF ~~ THEN REPLY #90769 /* ~You're paid a pittance for the work you do, and lost how many people? Why not take up arms against your employers, get what's due, and take your leave?~ */ GOTO 15
  IF ~~ THEN REPLY #90770 /* ~Just making an observation. Never mind.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.1 16.3 19.2 21.1
  SAY #90771 /* ~Take up arms against— Are you mad?! Nay, you're some sort of spy. To arms, to arms! Kill this idiot!~ [OH90771] */
  IF ~~ THEN REPLY #90772 /* ~You'll have more losses to regret soon enough, then. So be it!~ */ DO ~EraseJournalEntry(94475)
EraseJournalEntry(94476)
EraseJournalEntry(94477)
EraseJournalEntry(94478)
EraseJournalEntry(94479)
EraseJournalEntry(94480)
AddJournalEntry(94481,QUEST_DONE)
SetGlobal("ohn_fadell_plot","oh6300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.0
  SAY #90773 /* ~Sounds like there's been some tongues flapping around here. What you say may be true, but see no reason for you to bring it up.~ [OH90773] */
  IF ~~ THEN REPLY #90774 /* ~When Ellis and Warwick died, I heard you had one or two shots of rye. I'd say their memory deserves two more.~ */ GOTO 17
  IF ~~ THEN REPLY #90775 /* ~We should toast those you've lost. I heard about Stream-Near-The-Hollow, the Northlander. Why not lift a glass of mead in his name?~ */ GOTO 18
  IF ~~ THEN REPLY #90776 /* ~I heard some men say that when Alinda died at Delosar's, you drank the whole house under the table. We might as well raise a glass or three to her memory again.~ */ GOTO 17
  IF ~~ THEN REPLY #90777 /* ~It's time to revolt, Fadell. You're risking your lives, sometimes losing them, and getting a pittance for doing so. Why not take up arms against your employers, get what's due, and take your leave?~ */ GOTO 15
  IF ~~ THEN REPLY #90778 /* ~Just making an observation. Never mind.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.2 19.0
  SAY #90779 /* ~Nay, friend. I'm too deep in my cups as it is. Besides, my grief's my own; there's no sense sharing it with others. Farewell now.~ [OH90779] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #90780 /* ~A sweet boy, he was. A bard before he became a sellsword, too; could he pen a tale! Very well, I'll drink to him... ~ [OH90780] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #90781 /* ~That was some good mead! I feel half a Northlander myself now.~ [OH90781] */
  IF ~~ THEN REPLY #90782 /* ~I heard some men say that when Alinda died at Delosar's, you drank the whole house under the table. We might as well raise a glass or three to her memory again.~ */ GOTO 17
  IF ~~ THEN REPLY #90783 /* ~What about Ellis and Warwick? I'd say their memory deserves two shots of rye at the very least.~ */ GOTO 20
  IF ~~ THEN REPLY #90784 /* ~Then ask yourself: Would a Northlander put up with this? You're paid next to nothing for the work you do. Why not take up arms against your employers, get what's due, and take your leave?~ */ GOTO 15
  IF ~~ THEN REPLY #90785 /* ~Me too! I feel an epic struggle with sleep coming on... Farewell, Fadell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #90786 /* ~Indeed, indeed! They were a handsome pair. Were just scraping up enough to get a place near the Copper Coronet. You have the right of it. Or the RYE of it, should I say?~ [OH90786] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #90787 /* ~Good stuff, that! Those boys knew good drink. Good, good, good.~ [OH90787] */
  IF ~~ THEN REPLY #90788 /* ~You know, I heard some men say that when Alinda died at Delosar's, you drank the whole house under the table. We might as well raise a glass or three to her memory.~ */ GOTO 22
  IF ~~ THEN REPLY #90789 /* ~Good indeed. Now listen to me, Fadell: It's time for a revolt. You risk your lives and get paid a pittance for doing so. You ought to take up arms against your employers, get what's due, and take your leave.~ */ GOTO 15
  IF ~~ THEN REPLY #90790 /* ~Aye, that's the stuff. What's bitter on the tongue is sweet on the memory, isn't it? Well, I'd best be off... Farewell, Fadell. ~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #90791 /* ~Right you are! It'll be a veritable massacre of drink, one to rival the massacre at Delosar's! By Tempus, I wish the ones who did that were here. Then we'd see a REAL m-massacre.~ [OH90791] */
  IF ~~ THEN REPLY #90792 /* ~Be careful what you wish for. Bottoms up!~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #90793 /* ~That... that's enough... So many. So many lost. All dead... No more to drink. What did you... water this down with? Scotch? Okay.~ [OH90793] */
  IF ~~ THEN REPLY #90794 /* ~It doesn't have to be that way, Fadell. You can walk out of here, your men and women with you. Take up arms, get what's due from the Red Wizards, and leave.~ */ GOTO 24
  IF ~~ THEN REPLY #90795 /* ~Sorry to have made you so miserable. I'll take my leave of you now.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #90796 /* ~That's a terrible plan. Just terrible... Almost as bad as working for these weasels. Hehe... he... Perhaps... perhaps you're right.~ [OH90796] */
  IF ~~ THEN DO ~SetGlobal("ohn_fadell_plot","oh6300",5)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 13.1
  SAY #90797 /* ~Just that we're getting paid next to nothing for the work we do. I probably shouldn't say so, but the drink makes my tongue a little loose.~ [OH90797] */
  IF ~~ THEN REPLY #90798 /* ~Ah. Perhaps I'll change the subject, then. I had some other questions.~ */ DO ~AddJournalEntry(94477,QUEST)
~ GOTO 13
  IF ~~ THEN REPLY #90799 /* ~Oh. Well, thank you for sharing, but I should be off.~ */ DO ~AddJournalEntry(94477,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 13.2
  SAY #90800 /* ~She's a wild mage. The Order'd have her in captivity, but my men begged Lanneth to let her become the bar slave instead. I was surprised when she gave in.~ [OH90800] */
  IF ~~ THEN REPLY #90801 /* ~I see. Can I ask you something else?~ */ GOTO 13
  IF ~~ THEN REPLY #90802 /* ~Interesting. Farewell, Fadell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 13.3
  SAY #90803 /* ~They collect wild mages. We help them. What they do with them I don't rightly know and probably don't want to find out. Lanneth is in charge, but a woman back in Thay named Vicross really runs the show. Don't know anything about her besides the name, though.~ [OH90803] */
  IF ~~ THEN REPLY #90804 /* ~Very interesting. Can I ask you something else?~ */ GOTO 13
  IF ~~ THEN REPLY #90805 /* ~Good to know. Farewell, Fadell.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 13.4
  SAY #90806 /* ~The higher-ups in Thay gave him permission to establish the enclave a while back. But he had to negotiate with the Cowled Wizards a long, long time before it happened. It annoyed him when the Order installed themselves here. He wanted to rule his own little merchant kingdom—now he's just Lanneth's steward and bookkeeper.~ [OH90806] */
  IF ~~ THEN REPLY #90807 /* ~That explains a lot. Can I ask you something else?~ */ GOTO 13
  IF ~~ THEN REPLY #90808 /* ~That's revealing. Farewell, Fadell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 13.5
  SAY #90809 /* ~She's the queen. We do what she says. She's a harsh mistress, and she doesn't think much of us mercenaries—or anybody, it seems.~ [OH90809] */
  IF ~~ THEN REPLY #90810 /* ~I gathered as much. Can I ask you something else?~ */ GOTO 13
  IF ~~ THEN REPLY #90811 /* ~That's my impression of her, too. Thanks, Fadell, and farewell.~ */ EXIT
END

IF ~  GlobalGT("ohn_fadell_plot","oh6300",1)
GlobalLT("ohn_fadell_plot","oh6300",5)
~ THEN BEGIN 30 // from:
  SAY #90813 /* ~You again. What is it?~ [OH90813] */
  IF ~~ THEN REPLY #90814 /* ~I had some questions for you.~ */ GOTO 13
  IF ~~ THEN REPLY #90815 /* ~Nothing, sorry to disturb you. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #90816 /* ~We've seen enough of this place. Your life ends here, sellsword scum.~ */ GOTO 5
END

IF ~  Global("ohn_fadell_plot","oh6300",6)
~ THEN BEGIN 31 // from:
  SAY #93151 /* ~All right, everyone! Listen up! You too, you... red-robed ninnies! Hehehehehehe...~ [OH93151] */
  IF ~~ THEN EXTERN ~OHNMERC1~ 10
END

IF ~~ THEN BEGIN 32 // from:
  SAY #93156 /* ~We've lost too many. Some may say, "Tough luck, that's the work of a mercenary." But I say, "No, it isn't!" These wizards don't want us to fight for 'em. They want us to die! And what've we to show for it? Our purses are empty!~ [OH93156] */
  IF ~~ THEN EXTERN ~OHNMERC3~ 10
END

IF ~~ THEN BEGIN 33 // from:
  SAY #93158 /* ~I am your commander, and as your commander, I SAY REVOLT!~ [OH93158] */
  IF ~~ THEN EXTERN ~OHNMERC1~ 11
END
