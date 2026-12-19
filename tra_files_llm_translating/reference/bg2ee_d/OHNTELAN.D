// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNTELAN.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNTELAN~

IF ~  IfValidForPartyDialogue("NEERA")
Global("OHN_REFUGE_BURNED","GLOBAL",1)
GlobalLT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #87786 /* ~You've returned... but look what you've returned to. All that we worked for, everything we sacrificed—up in smoke. Everything.~ [OH87786] */
  IF ~~ THEN REPLY #87787 /* ~I am sorry, Telana. Tell me what happened. Did the Red Wizards do this?~ */ DO ~AddJournalEntry(94504,QUEST)
SetGlobal("OHN_PLOT","GLOBAL",4)
~ GOTO 2
  IF ~~ THEN REPLY #87788 /* ~What happened here?!~ */ DO ~AddJournalEntry(94504,QUEST)
SetGlobal("OHN_PLOT","GLOBAL",4)
~ GOTO 3
  IF ~~ THEN REPLY #87789 /* ~The time for tears is over, Telana. Tell me what happened.~ */ DO ~AddJournalEntry(94504,QUEST)
SetGlobal("OHN_PLOT","GLOBAL",4)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #87790 /* ~Harsh words, <CHARNAME>. Tears cannot simply be willed away.~ [OH87790] */
  IF ~~ THEN EXTERN ~NEERAJ~ 28
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #87791 /* ~Thank you for your kindness, <CHARNAME>. Yes, it was the Order.~ [OH87791] */
  IF ~~ THEN EXTERN ~NEERAJ~ 28
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #87792 /* ~What do you think? The Order happened.~ [OH87792] */
  IF ~~ THEN EXTERN ~NEERAJ~ 28
END

IF ~~ THEN BEGIN 4 // from:
  SAY #87800 /* ~They're right, Neera. It WAS a deathtrap. We were easy pickings for the mages.~ [OH87800] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #87801 /* ~The Red Wizards must have tested our defenses for days. We should have realized our traps were no match for Thayan cunning and arcane might. They came upon us swiftly and suddenly.~ [OH87801] */
  IF ~~ THEN GOTO 6
  IF ~  OR(2)
See("OHNMERET")
See("OHNKIRIK")
~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #87802 /* ~The Wizards had magical protection and spells that undermined our own. Their mercenaries did the dirty work. We were knocked out, taken alive, and dragged to their lair in Athkatla. I alone managed to escape and find my way back here.~ [OH87802] */
  IF ~~ THEN EXTERN ~NEERAJ~ 32
  IF ~  Dead("OHNHAYES")
~ THEN EXTERN ~NEERAJ~ 33
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #87803 /* ~The Wizards were prepared. They had magical protection and spells that would undermine our own. Mercenaries did the dirty work. We were knocked out and dragged to their lair in Athkatla. We were the only ones able to free ourselves and find our way back.~ [OH87803] */
  IF ~~ THEN EXTERN ~NEERAJ~ 32
  IF ~  Dead("OHNHAYES")
~ THEN EXTERN ~NEERAJ~ 33
END

IF ~~ THEN BEGIN 8 // from:
  SAY #87805 /* ~I... I fear the worst. ~ [OH87805] */
  IF ~~ THEN EXTERN ~NEERAJ~ 34
END

IF ~~ THEN BEGIN 9 // from:
  SAY #87807 /* ~Thank you, Neera. I know you'll try.~ [OH87807] */
  IF ~~ THEN REPLY #87808 /* ~How did you escape? It must have been difficult.~ */ GOTO 10
  IF ~~ THEN REPLY #87809 /* ~Where did they take you?~ */ GOTO 11
  IF ~  Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN REPLY #87810 /* ~We convinced Daxus to come back here. How is he?~ */ GOTO 15
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87811 /* ~What do you think should be done?~ */ EXTERN ~NEERAJ~ 35
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.0 13.0 15.0
  SAY #87812 /* ~It wasn't as difficult as you might think. When I awoke, I was restrained but not yet imprisoned. I cast a spell that loosened my bonds, then slipped out quietly. Thankfully, the enclave is small. I soon lost myself in the bustle of Waukeen's Promenade.~ [OH87812] */
  IF ~~ THEN REPLY #87813 /* ~The enclave's in Waukeen's Promenade?!~ */ GOTO 12
  IF ~  Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN REPLY #87814 /* ~We convinced Daxus to come back here. How is he?~ */ GOTO 15
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87815 /* ~I've heard enough. What do we do now?~ */ EXTERN ~NEERAJ~ 35
END

IF ~~ THEN BEGIN 11 // from: 9.1 15.1
  SAY #87816 /* ~To their enclave in Waukeen's Promenade.~ [OH87816] */
  IF ~~ THEN REPLY #87817 /* ~How did you escape?~ */ GOTO 10
  IF ~~ THEN REPLY #87818 /* ~The enclave is in Waukeen's Promenade?!~ */ GOTO 12
  IF ~  Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN REPLY #87819 /* ~We convinced Daxus to come back here. How is he?~ */ GOTO 15
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87820 /* ~I have heard enough. What should we do now?~ */ EXTERN ~NEERAJ~ 35
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.1
  SAY #87821 /* ~Yes. They sell magical wares there to support their activities in Amn. Apparently, they worried that imprisoning us wild mages would disturb the Weave and attract the Cowled Wizards' attention.~ [OH87821] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #87822 /* ~They're not worried now. The Red Wizards seem to have known we were here for some time. They were only waiting to strike until they raised enough cash to buy the Cowls off.~ [OH87822] */
  IF ~~ THEN REPLY #87823 /* ~How did you escape?~ */ GOTO 10
  IF ~  Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN REPLY #87824 /* ~We convinced Daxus to come back here. How is he?~ */ GOTO 15
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87825 /* ~I've heard enough. What's the plan?~ */ EXTERN ~NEERAJ~ 35
END

IF ~~ THEN BEGIN 14 // from:
  SAY #87832 /* ~The Red Wizard Enclave is at the northeast end of Waukeen's Promenade, near a small temple of Ilmater and the Mithrest Inn. I'll stay here and try to get things in order. It's as safe as anyplace else, and if any others escape, they may come here.~ [OH87832] */
  IF ~  IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MAZZY")
~ THEN REPLY #87833 /* ~Then we know our next destination. Thank you and farewell, Telana.~ */ EXTERN ~VALYGARJ~ 132
  IF ~  IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #87833 /* ~Then we know our next destination. Thank you and farewell, Telana.~ */ EXTERN ~MAZZYJ~ 210
  IF ~  IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #87833 /* ~Then we know our next destination. Thank you and farewell, Telana.~ */ EXTERN ~KELDORJ~ 287
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #87833 /* ~Then we know our next destination. Thank you and farewell, Telana.~ */ EXTERN ~JAHEIRAJ~ 550
  IF ~  !IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("VALYGAR")
~ THEN REPLY #87833 /* ~Then we know our next destination. Thank you and farewell, Telana.~ */ EXTERN ~NEERAJ~ 39
  IF ~~ THEN REPLY #87834 /* ~We will make our way there in time. Goodbye, Telana.~ */ EXTERN ~NEERAJ~ 38
END

IF ~~ THEN BEGIN 15 // from: 9.2 10.1 11.2 13.1
  SAY #87835 /* ~I feel so terrible for him. We should have listened to him: He would probably have been safer entertaining guests at Delosar's. As you can see, he isn't here. The Red Wizards probably have him.~ [OH87835] */
  IF ~~ THEN REPLY #87836 /* ~How did you escape? It must have been difficult.~ */ GOTO 10
  IF ~~ THEN REPLY #87837 /* ~Where did the Order take you?~ */ GOTO 11
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87838 /* ~I see. What should we do now?~ */ EXTERN ~NEERAJ~ 35
END

IF ~~ THEN BEGIN 16 // from:
  SAY #87849 /* ~No! Do not throw your life away, Neera. I need you here. If the others come, they will need you too. <CHARNAME>, I hope you reconsider. Come back if you do—then you and Neera can find the enclave together.~ [OH87849] */
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87850 /* ~Very well, I've changed my mind. She may accompany me.~ */ EXTERN ~NEERAJ~ 39
  IF ~~ THEN REPLY #87851 /* ~Fine. Perhaps you'll see me again. Farewell for now.~ */ EXTERN ~NEERAJ~ 41
  IF ~~ THEN REPLY #87852 /* ~Don't count on it. Farewell.~ */ EXTERN ~NEERAJ~ 41
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",3)
GlobalLT("OHN_PLOT","GLOBAL",6)
Global("OHN_WM_FREED","GLOBAL",0)
!InPartyAllowDead("NEERA")
~ THEN BEGIN 17 // from:
  SAY #87856 /* ~<CHARNAME>. I beg you, take Neera to the enclave with you. She has not been herself. Please—this is something she must do.~ [OH87856] */
  IF ~~ THEN GOTO 19
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",3)
GlobalLT("OHN_PLOT","GLOBAL",6)
Global("OHN_WM_FREED","GLOBAL",0)
IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 18 // from:
  SAY #87858 /* ~Greetings, friends. Hello, Neera. I hope all is well—or as well as can be.~ [OH87858] */
  IF ~~ THEN REPLY #93726 /* ~I shouldn't complain. But I will, just to keep in practice.~ */ GOTO 19
  IF ~~ THEN REPLY #93727 /* ~About as well as that. Certainly no better.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 17.0 18.0 18.1
  SAY #87860 /* ~Is there something I can do for you?~ [OH87860] */
  IF ~~ THEN REPLY #87862 /* ~Indeed. What can you tell me about the enclave again?~ */ GOTO 20
  IF ~~ THEN REPLY #87864 /* ~Tell me again what it is you want me to do?~ */ GOTO 22
  IF ~~ THEN REPLY #87866 /* ~No, nothing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0 22.0
  SAY #87868 /* ~The Red Wizard Enclave is on the northeastern end of Waukeen's Promenade, near the Mithrest Inn. It specializes in selling magical wares to special clients. A mercenary guards the door. Our wild mages are almost certainly captives within, held by the Order.~ [OH87868] */
  IF ~~ THEN REPLY #87871 /* ~And what exactly would you have me do about it?~ */ GOTO 22
  IF ~~ THEN REPLY #87873 /* ~Thank you, Telana.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.1 22.1
  SAY #87875 /* ~You're welcome. May Tymora continue to favor you.~ [OH87875] */
  IF ~~ THEN REPLY #93728 /* ~Indeed.~ */ EXIT
  IF ~~ THEN REPLY #93729 /* ~Continue to favor me? She's welcome to START favoring me any time now. Farewell, Telana.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.1 20.0
  SAY #87877 /* ~Enter the Red Wizard Enclave and rescue the captives. And if you can further weaken the Order's presence in Amn, by all means do so.~ [OH87877] */
  IF ~~ THEN REPLY #87879 /* ~And where is that enclave, again?~ */ GOTO 20
  IF ~~ THEN REPLY #87873 /* ~Thank you, Telana.~ */ GOTO 21
END

IF ~  Global("OHN_ENTER_REFUGE","GLOBAL",2)
Global("OHN_TELANA_PLOT","GLOBAL",0)
~ THEN BEGIN 23 // from:
  SAY #87657 /* ~Hello again, <CHARNAME>. I hope looking around has convinced you to help.~ [OH87657] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 30.0
  SAY #87658 /* ~The elven mage I mentioned, Daxus Taralom, is at Delosar's Inn in Athkatla's Bridge District. I'm not sure how he spends his days, but evenings he can be found in the inn's common room. Please go and convince him to come to us! He's certain to attract the Order's attention soon, if he hasn't already.~ [OH87658] */
  IF ~~ THEN REPLY #87659 /* ~Consider it done.~ */ GOTO 25
  IF ~~ THEN REPLY #87660 /* ~I may do this. What can I expect for my efforts?~ */ GOTO 26
  IF ~~ THEN REPLY #87661 /* ~I don't have time for this.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0 26.0
  SAY #87662 /* ~Thank you so much. My husband is journeying to Athkatla for supplies. I'll make sure his visit overlaps with yours. Ideally, you'd use one of Knocktor's talismans to send Daxus to us, but if Knocktor can't forge one in time, Hayes can escort him here. Hayes will be south of Delosar's if you need him.~ [OH87662] */
  IF ~~ THEN REPLY #87663 /* ~I'll set out immediately, then.~ */ DO ~AddJournalEntry(94500,QUEST)
SetGlobal("OHN_TELANA_PLOT","GLOBAL",2)
~ GOTO 28
  IF ~~ THEN REPLY #87664 /* ~I need to take care of a few things first, but you can trust me to get this done.~ */ DO ~AddJournalEntry(94500,QUEST)
SetGlobal("OHN_TELANA_PLOT","GLOBAL",2)
~ GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #87665 /* ~The Hidden Refuge doesn't have much material wealth, but we do have some powerful and... very unique magic items. We'll find something suitable for you, I assure you.~ [OH87665] */
  IF ~~ THEN REPLY #87666 /* ~Very well. I will help.~ */ GOTO 25
  IF ~~ THEN REPLY #87667 /* ~That sounds dubious. I don't think I have time for this after all. Farewell.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 24.2 26.1 30.1
  SAY #87668 /* ~No? That's too bad. Please speak to me again if you change your mind.~ [OH87668] */
  IF ~~ THEN DO ~SetGlobal("OHN_TELANA_PLOT","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.0 25.1
  SAY #87669 /* ~Good, good. Do you have any questions before you get going?~ [OH87669] */
  IF ~~ THEN REPLY #87670 /* ~I'd like to hear more about Hayes. He is your husband?~ */ GOTO 29
  IF ~~ THEN REPLY #87671 /* ~Tell me more about Daxus. How will I recognize him?~ */ GOTO 32
  IF ~~ THEN REPLY #87672 /* ~How do you feel about the Hidden Refuge?~ */ GOTO 33
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87673 /* ~Has Neera been helpful?~ */ EXTERN ~NEERAJ~ 43
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87673 /* ~Has Neera been helpful?~ */ GOTO 35
  IF ~~ THEN REPLY #87674 /* ~No, there is much work to be done. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0 31.0 38.0
  SAY #87675 /* ~Yes, and he is a good man to put up with all this. I know he'd rather be back in Athkatla or in Trademeet, but our talents as wild mages mean we can't live ordinary lives—not until the Thayan threat in Amn is gone, anyway. He may seem gruff, but as his wife, I can tell you that he is tolerant and kind.~ [OH87675] */
  IF ~~ THEN GOTO 31
END

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",1)
~ THEN BEGIN 30 // from:
  SAY #87676 /* ~Ah, <CHARNAME>. Have you changed your mind?~ [OH87676] */
  IF ~~ THEN REPLY #87677 /* ~Yes. What exactly do you need me to do again?~ */ GOTO 24
  IF ~~ THEN REPLY #87678 /* ~No.~ */ GOTO 27
END

IF ~~ THEN BEGIN 31 // from: 29.0 32.0 34.0 36.0
  SAY #87679 /* ~Any other questions?~ [OH87679] */
  IF ~~ THEN REPLY #87680 /* ~I'd like to hear more about your husband, Hayes.~ */ GOTO 29
  IF ~~ THEN REPLY #87681 /* ~Tell me more about Daxus. How will I recognize him?~ */ GOTO 32
  IF ~~ THEN REPLY #87682 /* ~How do you feel about the Hidden Refuge?~ */ GOTO 33
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87683 /* ~Has Neera been helpful?~ */ EXTERN ~NEERAJ~ 43
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87683 /* ~Has Neera been helpful?~ */ GOTO 35
  IF ~~ THEN REPLY #87684 /* ~No, there is much work to be done. Farewell.~ */ GOTO 37
END

IF ~~ THEN BEGIN 32 // from: 28.1 31.1 38.1
  SAY #87685 /* ~An odd character—but look at the company I keep. He seemed... overconfident. Like many wild mages I've met, he has an independent streak that's less a streak than an entire canvas. You'll see what I mean when you meet him. Don't worry about being able to recognize him. That won't be a problem.~ [OH87685] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 33 // from: 28.2 31.2 38.2
  SAY #87686 /* ~Neera is passionate about it, and her passion is somewhat contagious.~ [OH87686] */
  IF ~~ THEN GOTO 34
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 42
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #87688 /* ~I just wish it weren't necessary. Hayes and I are willing to do whatever it takes to keep our magical brothers and sisters safe, but I would rather have a quiet home in the city than hide out here. But the refuge is far, far better than rotting in some Red Wizard's laboratory.~ [OH87688] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 35 // from: 28.4 31.4 38.4
  SAY #87690 /* ~More than helpful.~ [OH87690] */
  IF ~~ THEN GOTO 36
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 44
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #87692 /* ~The Hidden Refuge simply wouldn't exist if not for her. It was her idea to set up camp here, to install the magical wards, and to recruit other wild mages to the cause.~ [OH87692] */
  IF ~~ THEN GOTO 31
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 45
END

IF ~~ THEN BEGIN 37 // from: 31.5 38.5
  SAY #87693 /* ~Farewell, <CHARNAME>. Tymora be with you, and may you find Daxus less stubborn than I did!~ [OH87693] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",2)
~ THEN BEGIN 38 // from:
  SAY #87694 /* ~Good to see you again. Did you have questions?~ [OH87694] */
  IF ~~ THEN REPLY #87695 /* ~I'd like to hear more about your husband, Hayes.~ */ GOTO 29
  IF ~~ THEN REPLY #87696 /* ~Tell me more about Daxus. How will I recognize him?~ */ GOTO 32
  IF ~~ THEN REPLY #87697 /* ~How do you feel about the Hidden Refuge?~ */ GOTO 33
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87698 /* ~Has Neera been helpful?~ */ EXTERN ~NEERAJ~ 43
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #87698 /* ~Has Neera been helpful?~ */ GOTO 35
  IF ~~ THEN REPLY #87699 /* ~No, there is much work to be done. Farewell.~ */ GOTO 37
END

IF ~  AreaCheck("OH6200")
Global("OHN_PLOT","GLOBAL",5)
GlobalGT("OHN_WM_FREED","GLOBAL",0)
IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 39 // from:
  SAY #90305 /* ~You're back! It's all over, then? ~ [OH90305] */
  IF ~~ THEN EXTERN ~NEERAJ~ 46
END

IF ~~ THEN BEGIN 40 // from:
  SAY #90309 /* ~Tell us what happened.~ [OH90309] */
  IF ~~ THEN REPLY #90310 /* ~Justice has been done. We put a dent in the Red Wizards' operations in Amn.~ */ GOTO 41
  IF ~~ THEN REPLY #90311 /* ~I killed Lanneth, the leader of the Order in Athkatla. The Order still exists, but this should buy you some time.~ */ GOTO 44
  IF ~~ THEN REPLY #90312 /* ~Lanneth is dead. The Red Wizard Enclave is destroyed. My work is done.~ */ GOTO 45
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #90313 /* ~Justice! I am glad to hear it. You have returned a hero, <CHARNAME>. ~ [OH90313] */
  IF ~~ THEN EXTERN ~NEERAJ~ 47
END

IF ~~ THEN BEGIN 42 // from:
  SAY #90315 /* ~You bought us time, but the Order is not destroyed; they may even make a special point of hunting us now. From now on, there can be no place we call home for long.~ [OH90315] */
  IF ~~ THEN EXTERN ~NEERAJ~ 48
END

IF ~~ THEN BEGIN 43 // from:
  SAY #90329 /* ~Thank you once again for all you've done. I've found some treasure you'll be pleased with, I think. I just need to go fetch it.~ [OH90329] */
  IF ~~ THEN REPLY #90330 /* ~Very well.~ */ DO ~EraseJournalEntry(94496)
EraseJournalEntry(94497)
EraseJournalEntry(94498)
EraseJournalEntry(94499)
EraseJournalEntry(94500)
EraseJournalEntry(94501)
EraseJournalEntry(94502)
EraseJournalEntry(94503)
EraseJournalEntry(94504)
EraseJournalEntry(94505)
EraseJournalEntry(94506)
AddJournalEntry(94507,QUEST_DONE)
SetGlobal("OHN_PLOT","GLOBAL",6)
AddXPObject(Player1,10000)
AddXPObject(Player2,10000)
AddXPObject(Player3,10000)
AddXPObject(Player4,10000)
AddXPObject(Player5,10000)
AddXPObject(Player6,10000)
MoveToPointNoInterrupt([1225.905])
Face(SE)
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 40.1
  SAY #90331 /* ~You have done us all a great service. You are a hero, <CHARNAME>.~ [OH90331] */
  IF ~~ THEN EXTERN ~NEERAJ~ 47
END

IF ~~ THEN BEGIN 45 // from: 40.2
  SAY #90332 /* ~This is wonderful news. Do not worry; your work shall be rewarded.~ [OH90332] */
  IF ~~ THEN EXTERN ~NEERAJ~ 47
END

IF ~  Global("OHN_PLOT","GLOBAL",6)
AreaCheck("OH6200")
Global("OHN_TELANA_FINALE","LOCALS",0)
~ THEN BEGIN 46 // from:
  SAY #93391 /* ~Thank you once again, <CHARNAME>. I have something for you. Hayes had it specially made when we had money, right after he discovered his power—it cost him quite a bit. Now that—now that I will never see Hayes again, I give it to you.~ [OH93391] */
  IF ~~ THEN REPLY #93392 /* ~Thank you, Telana. I am grateful.~ */ DO ~GiveItemCreate("OHNROBE1",Player1,1,0,0)
SetGlobal("OHN_TELANA_FINALE","LOCALS",1)
~ GOTO 48
  IF ~~ THEN REPLY #93393 /* ~An impressive garment. Why would Hayes leave it behind?~ */ DO ~SetGlobal("OHN_TELANA_FINALE","LOCALS",1)
~ GOTO 47
  IF ~~ THEN REPLY #93394 /* ~A traitor's robe? This is your gift to me?~ */ DO ~SetGlobal("OHN_TELANA_FINALE","LOCALS",1)
~ GOTO 49
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #93395 /* ~He didn't. I hid it when the Red Wizards attacked, knowing such a thing would be useful to them. He may have returned to look for it, or asked the Red Wizards about it. In either case, he was disappointed.~ [OH93395] */
  IF ~~ THEN REPLY #93392 /* ~Thank you, Telana. I am grateful.~ */ DO ~GiveItemCreate("OHNROBE1",Player1,1,0,0)
~ GOTO 48
  IF ~~ THEN REPLY #93394 /* ~A traitor's robe? This is your gift to me?~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 46.0 47.0 49.0
  SAY #93396 /* ~I am glad.~ [OH93396] */
  IF ~~ THEN REPLY #93397 /* ~You obviously heard about Hayes. Are you all right?~ */ GOTO 50
  IF ~  PartyHasItem("OHNHTUNI")
~ THEN REPLY #93398 /* ~I have something of Hayes to give you in return, actually.~ */ DO ~SetGlobal("OHN_TELANA_FINALE","LOCALS",2)
~ GOTO 53
  IF ~~ THEN REPLY #93399 /* ~No, Telana. That is all. Farewell.~ */ DO ~MoveToPointNoInterrupt([1390.1085])
Face(SWW)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 46.2 47.1
  SAY #93400 /* ~If that is truly how you feel, I will keep it. I am sorry; I can offer you nothing of any greater value.~ [OH93400] */
  IF ~~ THEN REPLY #93401 /* ~Fine. I will take it.~ */ DO ~GiveItemCreate("OHNROBE1",Player1,1,0,0)
~ GOTO 48
  IF ~~ THEN REPLY #93402 /* ~Keep it. I have no use for it. Goodbye.~ */ GOTO 52
END

IF ~~ THEN BEGIN 50 // from: 48.0
  SAY #93403 /* ~Mostly, I feel guilty—I was closest to him; I should have known what he was becoming, what he had already become. It is painful to think about. I can't even be angry, I'm so shocked. The anger will come soon enough, I suspect.~ [OH93403] */
  IF ~~ THEN REPLY #93404 /* ~It's not your fault, Telana. Hayes did this—Hayes alone.~ */ GOTO 51
  IF ~~ THEN REPLY #93405 /* ~Your position is a hard one, Telana.~ */ GOTO 51
  IF ~~ THEN REPLY #93406 /* ~As it should. He is beyond forgiveness.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0 50.1 50.2
  SAY #93407 /* ~Thank you for asking, <CHARNAME>. I—I need to think on this. Farewell.~ [OH93407] */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1390.1085])
Face(SWW)
~ EXIT
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 58
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 288
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 350
END

IF ~~ THEN BEGIN 52 // from: 49.1
  SAY #102531 /* ~Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from: 48.1 58.1
  SAY #93413 /* ~What—? What is this? This tunic belonged to Hayes! Did you kill him?!~ [OH93413] */
  IF ~~ THEN REPLY #93414 /* ~It was the only just thing to do, Telana.~ */ GOTO 56
  IF ~~ THEN REPLY #93415 /* ~It was a mercy. He could not live with himself.~ */ GOTO 56
  IF ~~ THEN REPLY #93416 /* ~He attacked me.~ */ GOTO 57
  IF ~~ THEN REPLY #93417 /* ~He had it coming.~ */ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 55.0 56.0 57.0
  SAY #93418 /* ~I know he deserved death. I do. But still, I did not wish him to have it. I know you thought telling me was best, but I would rather not have known. Please leave me. And no, I do not want that bloody rag. Keep it, toss it to the ground, do whatever you like with it. I will not touch it.~ [OH93418] */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1390.1085])
Face(SWW)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.3
  SAY #93419 /* ~I cannot thank you for killing my husband, traitor though he was.~ [OH93419] */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 56 // from: 53.0 53.1
  SAY #93420 /* ~Perhaps you are right.~ [OH93420] */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 57 // from: 53.2
  SAY #93421 /* ~He must have been insane. He knows what you are capable of.~ [OH93421] */
  IF ~~ THEN GOTO 54
END

IF ~  Global("OHN_PLOT","GLOBAL",6)
AreaCheck("OH6200")
Global("OHN_TELANA_FINALE","LOCALS",1)
~ THEN BEGIN 58 // from:
  SAY #93422 /* ~<CHARNAME>. It is good to see you again.~ [OH93422] */
  IF ~~ THEN REPLY #93423 /* ~How are you, Telana? Is all well?~ */ GOTO 59
  IF ~  PartyHasItem("OHNHTUNI")
~ THEN REPLY #93424 /* ~I have something for you. It belonged to your husband.~ */ DO ~SetGlobal("OHN_TELANA_FINALE","LOCALS",2)
~ GOTO 53
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #93425 /* ~Yes. Knocktor and I are making arrangements to relocate soon. We would return to Athkatla. The Cowled Wizards may make life difficult for us, but not as difficult as the Order. Do not worry. We will find a place.~ [OH93425] */
  IF ~~ THEN REPLY #93426 /* ~I am glad to hear it. Farewell, Telana.~ */ EXIT
END

IF ~  Global("OHN_PLOT","GLOBAL",6)
AreaCheck("OH6200")
Global("OHN_TELANA_FINALE","LOCALS",2)
~ THEN BEGIN 60 // from:
  SAY #93427 /* ~Please, <CHARNAME>. Leave me to my thoughts.~ [OH93427] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #91691 /* ~That's right, Kirik. Did you hear that? They're going to find her and bring her back.~ [OH91691] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 62 // from:
  SAY #91692 /* ~Did you hear that, Kirik? They're going to do what they can to help. ~ [OH91692] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 63 // from:
  SAY #91693 /* ~Do not say such things to him, <CHARNAME>! Perhaps it would be best if you let me take care of the child.~ [OH91693] */
  IF ~~ THEN REPLY #93730 /* ~Please do. I've no use for a child.~ */ EXIT
END

IF ~~ THEN BEGIN 64 // from: 61.0 62.0
  SAY #91694 /* ~Thank you for consoling him, <CHARNAME>. It is hard to keep the child's spirits up in the absence of Amanis.~ [OH91694] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #87622 /* ~Pardon my husband. It is a pleasure to meet you, <CHARNAME>. I am Telana.~ [OH87622] */
  IF ~~ THEN REPLY #87623 /* ~A pleasure to meet you as well, Telana. And you, Hayes.~ */ EXTERN ~NEERAJ~ 510
  IF ~~ THEN REPLY #87624 /* ~Greetings.~ */ EXTERN ~NEERAJ~ 510
  IF ~~ THEN REPLY #87625 /* ~Let's skip the pleasantries. Why am I here, Neera?~ */ EXTERN ~NEERAJ~ 511
END

IF ~~ THEN BEGIN 66 // from:
  SAY #87633 /* ~Don't be silly, Neera! You weren't nearly close enough to smell us, and I hadn't had a wild surge for days.~ [OH87633] */
  IF ~~ THEN EXTERN ~NEERAJ~ 514
END

IF ~~ THEN BEGIN 67 // from:
  SAY #87644 /* ~Very well. After you left, Neera, I was able to recruit two wild mages. With your rescue of Mereth—~ [OH87644] */
  IF ~~ THEN EXTERN ~NEERAJ~ 519
END

IF ~~ THEN BEGIN 68 // from:
  SAY #87646 /* ~Right. With Mereth and the two new wild mages, there are now eleven of us. I tried to recruit one more, an elven mage named Daxus, but he refused.~ [OH87646] */
  IF ~~ THEN EXTERN ~NEERAJ~ 520
END

IF ~~ THEN BEGIN 69 // from:
  SAY #87648 /* ~No. He said that he was too famous and too powerful to be kidnapped by Red Wizards. He doesn't really understand the danger of the Order. Another problem that's come up: Knocktor—that's our magical artificer, <CHARNAME>—has run out of materials for the Talismans of the Hearthfire that teleport us to the camp.~ [OH87648] */
  IF ~~ THEN EXTERN ~NEERAJ~ 522
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 521
END

IF ~~ THEN BEGIN 70 // from:
  SAY #87655 /* ~We'd be grateful for any help you could give. Please speak to me before you leave the refuge. I think Daxus could be in grave danger—it'd be wonderful if you could convince him to come here soon.~ [OH87655] */
  IF ~~ THEN DO ~AddJournalEntry(94499,QUEST)
MoveToPointNoInterrupt([1390.1085])
Face(SWW)
~ EXIT
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN DO ~AddJournalEntry(94499,QUEST)
MoveToPointNoInterrupt([1390.1085])
Face(SWW)
~ EXTERN ~NALIAJ~ 324
END
