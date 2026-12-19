// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEMSON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEMSON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("PaladinOrder","GLOBAL",1)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #36742 /* ~You are welcome because you travel with <CHARNAME>, but I will not speak of matters meant for another. <CHARNAME>, <PRO_HESHE> is the honored servant.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("PaladinOrder","GLOBAL",3)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 1 // from:
  SAY #36794 /* ~Your presence was tolerated while <CHARNAME> was among our honored membership. Now that <PRO_HESHE> is no longer worthy, neither are you. Leave this place.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("TalkedToReirrac","GLOBAL",0)
Global("PaladinOrder","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 2 // from:
  SAY #36795 /* ~Welcome. I have been awaiting you. You should know the particulars of your service here and what being a member of the Most Noble Order of the Radiant Heart really means.~ [DEMSON02] */
  IF ~~ THEN REPLY #36796 /* ~I am ready to serve in whatever capacity is needed, no matter how humble.~ */ DO ~SetGlobal("TalkedToReirrac","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #36797 /* ~I will serve as long as the cause is just. I will not do common mercenary work.~ */ DO ~SetGlobal("TalkedToReirrac","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #36798 /* ~I hope the Order agrees with me. My beliefs are very strict.~ */ DO ~SetGlobal("TalkedToReirrac","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #36799 /* ~Oh, you are not meant for humble service. We have many a hopeful squire for such duties and that. No, you are of a caliber that demands challenge and sacrifice.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #36800 /* ~No, a paladin is not to be squandered on trifling problems. They are rare beings and... transitory enough that they must be placed where they do the most good.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #36801 /* ~If discipline is your wish, you shall have it. The order is very clear about what it demands of its servants, as failure may result in the loss of innocents.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #36802 /* ~I will make short mention of what you will receive here, as I have but a small amount of time. Your first task is urgent; you must set out within the hour.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #36803 /* ~Behind me is your private room. Not all members get such a privilege, but you are an honored guest as well. Stow what you must, as more important things await.~ */
  IF ~~ THEN REPLY #36804 /* ~Tell me what is needed, and I shall act. Wait no longer!~ */ UNSOLVED_JOURNAL #55544 /* ~Paladin stronghold duties

I have been granted a place in the Most Noble Order of the Radiant Heart. I have a room to call my own and will be given duties befitting a <PRO_MANWOMAN> of honor.~ */ GOTO 8
  IF ~~ THEN REPLY #36805 /* ~I will do what I can. Speak what you would have me do.~ */ UNSOLVED_JOURNAL #55544 /* ~Paladin stronghold duties

I have been granted a place in the Most Noble Order of the Radiant Heart. I have a room to call my own and will be given duties befitting a <PRO_MANWOMAN> of honor.~ */ GOTO 8
  IF ~~ THEN REPLY #36806 /* ~Speak the task, and I shall see if I am able to help.~ */ UNSOLVED_JOURNAL #55544 /* ~Paladin stronghold duties

I have been granted a place in the Most Noble Order of the Radiant Heart. I have a room to call my own and will be given duties befitting a <PRO_MANWOMAN> of honor.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #36807 /* ~You are aware of the conflict with the Sythillisian Empire? There have been invasions into Amnian lands. We have been monitoring outposts, and all is not well.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #36808 /* ~One outpost reported an imminent attack because an enemy unit needed their supplies. A runner barely made it with the information, and we fear the worst.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #36809 /* ~You must leave immediately for the furthest lengths of the Umar Hills. You must join the combat and rescue our knights, for they are surely outnumbered.~ */
  IF ~~ THEN REPLY #36810 /* ~I will go this instant! Others of the Order will not fall while I stand idle!~ */ UNSOLVED_JOURNAL #55545 /* ~Paladin stronghold duties: First test

I have been given my first test as a member of the Most Noble Order. I am to go to the furthest reaches of the Umar Hills, where I will find a besieged group of knights. I am to do what I must to save them. I have very little time and must leave immediately.~ */ GOTO 11
  IF ~~ THEN REPLY #36811 /* ~Are you certain of this? Should not others go as well?~ */ UNSOLVED_JOURNAL #55545 /* ~Paladin stronghold duties: First test

I have been given my first test as a member of the Most Noble Order. I am to go to the furthest reaches of the Umar Hills, where I will find a besieged group of knights. I am to do what I must to save them. I have very little time and must leave immediately.~ */ GOTO 12
  IF ~~ THEN REPLY #36812 /* ~I will leave as soon as I restock and rest up. ~ */ UNSOLVED_JOURNAL #55545 /* ~Paladin stronghold duties: First test

I have been given my first test as a member of the Most Noble Order. I am to go to the furthest reaches of the Umar Hills, where I will find a besieged group of knights. I am to do what I must to save them. I have very little time and must leave immediately.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #36813 /* ~Good. We would send others as well, but we have concerns about a suspected war between the churches. Go, and rescue whom you can. You have little time.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("PaladinPlot","GLOBAL",1)
SetGlobalTimer("KnightsDeath","GLOBAL",THREE_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #36814 /* ~Many of our order must stay to protect the city. Opposing churches are threatening war and must be quelled. No, you must go, and you must go now.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("PaladinPlot","GLOBAL",1)
SetGlobalTimer("KnightsDeath","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #36815 /* ~There is no time. Our warriors may be battling even now, and travel to the area is not instantaneous! You must go and go quickly if we are to save them!~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1100")
SetGlobal("PaladinPlot","GLOBAL",1)
SetGlobalTimer("KnightsDeath","GLOBAL",ONE_DAY)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 110 98 65 even though they appear after this state */
~  OR(2)
GlobalTimerExpired("KnightsDeath","GLOBAL")
Global("EnteredKnightArea","GLOBAL",1)
OR(2)
Global("PaladinPlot","GLOBAL",1)
Global("PaladinPlot","GLOBAL",2)
~ THEN BEGIN 14 // from:
  SAY #36816 /* ~You have returned, as have our observing runners. The battle was bloody and fierce, and the outcome all but certain. ~ */
  IF ~  !Dead("elotte")
!Dead("plshkn01")
!Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55550 /* ~Paladin stronghold duties: Glorious victory!

The Order is in a state of jubilation! I managed to save all three of the knights I was sent to protect. A victory for all that is good and right!~ */ GOTO 23
  IF ~  !Dead("elotte")
!Dead("plshkn01")
Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55549 /* ~Paladin stronghold duties: A good person has fallen

I saved two of those I was sent to rescue, but the odds were against the third. The Order will survive, but that is small consolation to those that knew the victim. It is unfortunate, and very bad for morale. ~ */ GOTO 22
  IF ~  !Dead("elotte")
Dead("plshkn01")
!Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55549 /* ~Paladin stronghold duties: A good person has fallen

I saved two of those I was sent to rescue, but the odds were against the third. The Order will survive, but that is small consolation to those that knew the victim. It is unfortunate, and very bad for morale. ~ */ GOTO 21
  IF ~  Dead("elotte")
!Dead("plshkn01")
!Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55549 /* ~Paladin stronghold duties: A good person has fallen

I saved two of those I was sent to rescue, but the odds were against the third. The Order will survive, but that is small consolation to those that knew the victim. It is unfortunate, and very bad for morale. ~ */ GOTO 20
  IF ~  !Dead("elotte")
Dead("plshkn01")
Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55548 /* ~Paladin stronghold duties: Good people are dead

I saved one of the people I was to rescue, but two were killed despite my efforts. The Order will survive, but that is small consolation to those that knew these people.~ */ GOTO 19
  IF ~  Dead("elotte")
!Dead("plshkn01")
Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55548 /* ~Paladin stronghold duties: Good people are dead

I saved one of the people I was to rescue, but two were killed despite my efforts. The Order will survive, but that is small consolation to those that knew these people.~ */ GOTO 18
  IF ~  Dead("elotte")
Dead("plshkn01")
!Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55548 /* ~Paladin stronghold duties: Good people are dead

I saved one of the people I was to rescue, but two were killed despite my efforts. The Order will survive, but that is small consolation to those that knew these people.~ */ GOTO 17
  IF ~  Dead("elotte")
Dead("plshkn01")
Dead("plshkn02")
~ THEN DO ~EraseJournalEntry(55544)
EraseJournalEntry(55545)
~ SOLVED_JOURNAL #55547 /* ~Paladin stronghold duties: Good people are dead

I failed to save even one of the knights that I was sent to rescue. The Order has decided that this tragic loss could not have been avoided. I wish it were so.~ */ GOTO 16
  IF ~  Global("PaladinPlot","GLOBAL",1)
Global("EnteredKnightArea","GLOBAL",0)
~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.8
  SAY #36817 /* ~You were not even seen in the area! Our brave warriors... slaughtered without you! We lost some experienced swords today, as well as a hopeful squire. A squire!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
~ GOTO 24
END

IF ~~ THEN BEGIN 16 // from: 14.7
  SAY #36818 /* ~All of our warriors fell on the field, despite you being seen in the area. I am sure you fought at their sides to the sadly bitter end.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 17 // from: 14.6
  SAY #36819 /* ~You fought well, but the odds were overwhelming. Shamus survived, but we have lost two treasured members. Let us speak their names in remembrance.~ */
  IF ~~ THEN DO ~AddexperienceParty(1000)
~ GOTO 29
END

IF ~~ THEN BEGIN 18 // from: 14.5
  SAY #36820 /* ~There was little more that could be done against such odds. Grady will live to see many more years, but the others... Let us speak their names in remembrance.~ */
  IF ~~ THEN DO ~AddexperienceParty(1000)
~ GOTO 31
END

IF ~~ THEN BEGIN 19 // from: 14.4
  SAY #36821 /* ~Despite your efforts, many died, and yet there is hope. Elotte, a squire, still lives. She will carry the names of the fallen. Say them now, in remembrance.~ */
  IF ~~ THEN DO ~AddexperienceParty(2500)
~ GOTO 33
END

IF ~~ THEN BEGIN 20 // from: 14.3
  SAY #36822 /* ~Only one of our order fell once you joined the fray, though it is a sad loss. She was a squire, the future of the order, and barely knew life's fleeting wonder.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
~ GOTO 35
END

IF ~~ THEN BEGIN 21 // from: 14.2
  SAY #36823 /* ~There was but one loss on the field once you joined. Elotte and Shamus will carry the memory of him in their future battles, as will the many that knew of him.~ */
  IF ~~ THEN DO ~AddexperienceParty(7500)
~ GOTO 34
END

IF ~~ THEN BEGIN 22 // from: 14.1
  SAY #36824 /* ~All but one was saved. Grady will carry his memory, and Elotte will follow in his spirit. Speak of him now in remembrance, and serve the cause he died for.~ */
  IF ~~ THEN DO ~AddexperienceParty(7500)
~ GOTO 36
END

IF ~~ THEN BEGIN 23 // from: 14.0
  SAY #36825 /* ~With drive and conviction, we have prevailed! All our fine warriors have come home, leaving the despotic to scurry away and lick their wounds!~ */
  IF ~~ THEN DO ~AddexperienceParty(10000)
~ GOTO 37
END

IF ~~ THEN BEGIN 24 // from: 15.0
  SAY #36826 /* ~You have betrayed us with your slothfulness. Did you think me not serious when I said that time was of the essence? You are hereby expelled from the order.~ */
  IF ~~ THEN REPLY #36827 /* ~Is there nothing I can do? I am sincere in my apology.~ */ DO ~EraseJournalEntry(55545)
EraseJournalEntry(55544)
~ UNSOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ GOTO 39
  IF ~~ THEN REPLY #36828 /* ~It was a mere three people! Am I to be cast aside for such minuscule losses?~ */ DO ~EraseJournalEntry(55545)
EraseJournalEntry(55544)
~ UNSOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ GOTO 40
  IF ~~ THEN REPLY #36829 /* ~Then I will go. No sense in making this difficult for anyone. I will atone elsewhere.~ */ DO ~EraseJournalEntry(55545)
EraseJournalEntry(55544)
~ UNSOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ GOTO 41
END

IF ~~ THEN BEGIN 25 // from: 16.0
  SAY #36833 /* ~We shall speak no more except in tribute. Grady, a veteran; he served during the Time of Troubles and saw his lord with his own eyes. He takes those memories with him.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #36834 /* ~Shamus, a second-generation member... The father began settlements reclaimed from evil. Shamus followed, and shall be buried beside The father. Their lineage ends here.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #36835 /* ~And Elotte... Elotte... a squire eager to prove herself. She sought a life in Helm's service, though the clergy was not for her. Her light will be missed.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 30.0 32.0 34.0 35.0 36.0
  SAY #36836 /* ~Now we must move on. There are sinister things that must be dealt with, despite our sorrow. We must ensure that others do not fall in pointless deaths.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 29 // from: 17.0
  SAY #36837 /* ~Grady, a veteran... he served during the time of troubles and saw his lord with his own eyes. He takes those memories with him. We shall miss his wisdom.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #36838 /* ~And Elotte... Elotte... a squire eager to prove herself. She sought a life in Helm's service, though the clergy was not for her. Her light will be missed.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 31 // from: 18.0
  SAY #36839 /* ~Shamus, a second-generation member... The father began settlements reclaimed from evil. Shamus followed, and shall be buried beside The father. Their lineage ends here.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #36840 /* ~And Elotte... Elotte... a squire eager to prove herself. She sought a life in Helm's service, though the clergy was not for her. Her light will be missed.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 33 // from: 19.0
  SAY #36841 /* ~Shamus, a second-generation member... The father began settlements reclaimed from evil. Shamus followed, and shall be buried beside The father. Their lineage ends here.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 21.0 33.0
  SAY #36842 /* ~Grady, a veteran... he served during the time of troubles and saw his lord with his own eyes. He takes those memories with him. We shall miss his wisdom.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 35 // from: 20.0
  SAY #36843 /* ~Let us speak of Elotte in tribute; her life was brief, but not without glory. She sought to serve Helm, though the clergy was not for her. Her light will be missed.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 36 // from: 22.0
  SAY #36844 /* ~Shamus, a second-generation member... The father began settlements reclaimed from evil. Shamus followed, and shall be buried beside The father. Their lineage ends here.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 37 // from: 23.0
  SAY #36845 /* ~You have the respect of your peers today, for those you saved were well liked. Elotte is a particular favorite; her exuberance has proven quite catching.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #36846 /* ~But we cannot rest upon our laurels for long. There is still much for our kind to do, as the villainous do not rest while we do. ~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 39 // from: 24.0 40.0
  SAY #36847 /* ~Ask the dead if anything will take away their pain. No, you have failed. Take your belongings and go, for you will find this place quite cold to you in the future.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinOrder","GLOBAL",3)
SetGlobal("PaladinPlot","GLOBAL",99)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 24.1
  SAY #36848 /* ~A mere three people? A veteran, a young warrior, and a squire with hope in her heart... these people are gone, and with them any respect you may have earned.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 41 // from: 24.2
  SAY #36849 /* ~May the gods grant you mercy, as you will find none here. Take your belongings and go, for you will find this place quite cold to you in the future.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinOrder","GLOBAL",3)
SetGlobal("PaladinPlot","GLOBAL",99)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 28.0 38.0
  SAY #36908 /* ~<CHARNAME>, we have been commissioned by a local barony. Such service to political figures is good for the Order, and you will serve quite well in the task.~ */
  IF ~~ THEN REPLY #36976 /* ~Of course, I shall do what I can.~ */ GOTO 43
  IF ~~ THEN REPLY #36977 /* ~I care not for bureaucratic types, but I serve the will of the Order.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1
  SAY #36975 /* ~It is necessary for us to be accessible in local concerns lest we seem above the people. In this case, a baron has petitioned us to solve a land dispute.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #36985 /* ~Baron Metrich wishes some squatters removed and has cited violence against his men as reason for it. Go to his lands, restore order, and bring favor to us.~ */
  IF ~~ THEN GOTO 46
END

IF WEIGHT #7 /* Triggers after states #: 110 98 65 even though they appear after this state */
~  Global("PaladinPlot","GLOBAL",8)
~ THEN BEGIN 45 // from:
  SAY #36987 /* ~You are to restore order on Baron Metrich's lands. Go with all haste to meet with the baron in the tavern in the Umar Hills.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1100")
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 44.0
  SAY #36988 /* ~The baron waits in a neutral meeting place. He is in a tavern in the Umar Hills, in the village of Imnesvale. Go now.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",8)
RevealAreaOnMap("AR1100")
~ UNSOLVED_JOURNAL #55551 /* ~Paladin stronghold duties: A baron's request

Baron Metrich wishes a number of squatters removed and has cited recent violence against his men as just cause for such action. I must go to the neutral meeting place, a tavern in the Umar Hills, in the village of Imnesvale. I must restore order and bring favor on our name.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 110 98 65 even though they appear after this state */
~  GlobalGT("PaladinPlot","GLOBAL",8)
GlobalLT("PaladinPlot","GLOBAL",13)
~ THEN BEGIN 47 // from:
  SAY #37682 /* ~You have returned, though not quite as I expected. I must say that your visit to the Metrich barony has yielded some surprising results. ~ */
  IF ~  Global("PaladinPlot","GLOBAL",9)
!Dead("plmetr01")
!Dead("plfarm01")
!Dead("plfarm02")
!Dead("plfarm03")
!Dead("plfarm04")
!Dead("plfarm05")
!Dead("plfarm06")
~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 48
  IF ~  Global("PaladinPlot","GLOBAL",10)
Global("BaronExposed","GLOBAL",0)
!Dead("plmetr01")
!Dead("plfarm01")
!Dead("plfarm02")
!Dead("plfarm03")
!Dead("plfarm04")
!Dead("plfarm05")
!Dead("plfarm06")
~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 49
  IF ~  Global("PaladinPlot","GLOBAL",10)
OR(2)
Global("BaronExposed","GLOBAL",1)
Global("BaronExposed","GLOBAL",2)
!Dead("plmetr01")
!Dead("plfarm01")
!Dead("plfarm02")
!Dead("plfarm03")
!Dead("plfarm04")
!Dead("plfarm05")
!Dead("plfarm06")
~ THEN DO ~AddexperienceParty(15000)
EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 50
  IF ~  Global("PaladinPlot","GLOBAL",10)
OR(6)
Dead("plfarm01")
Dead("plfarm02")
Dead("plfarm03")
Dead("plfarm04")
Dead("plfarm05")
Dead("plfarm06")
!Dead("plmetr01")
~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 51
  IF ~  Global("PaladinPlot","GLOBAL",12)
Dead("plmetr01")
!Dead("plfarm01")
!Dead("plfarm02")
!Dead("plfarm03")
!Dead("plfarm04")
!Dead("plfarm05")
!Dead("plfarm06")
~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 52
  IF ~  Dead("plmetr01")
OR(6)
Dead("plfarm01")
Dead("plfarm02")
Dead("plfarm03")
Dead("plfarm04")
Dead("plfarm05")
Dead("plfarm06")
~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55544)
EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 58
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #37683 /* ~I have received word that your refusal to help the baron forced him to send his own men against the squatters on the disputed land. The result was a slaughter.~ */
  IF ~~ THEN REPLY #37689 /* ~I did not find evidence of such atrocity while I was there. I just didn't trust him.~ */ GOTO 53
  IF ~~ THEN REPLY #37690 /* ~The dog! I should have killed him there and then! I did not trust him.~ */ GOTO 53
END

IF ~~ THEN BEGIN 49 // from: 47.1
  SAY #37684 /* ~You helped the baron rid his land of the supposed squatters, but word comes that they appeared to be nothing more than farmers. The baron may have been untrue.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 50 // from: 47.2
  SAY #37685 /* ~You helped the baron rid his land of the squatters, but I hear they appeared to be naught but farmers and the baron had been harassing them for some time.~ */
  IF ~~ THEN REPLY #37696 /* ~There was evidence of that, but my duty was to the task I was sent to achieve. ~ */ GOTO 59
  IF ~~ THEN REPLY #37697 /* ~Aiding the baron was better for the Order. It was a peaceful solution as well.~ */ GOTO 59
  IF ~~ THEN REPLY #37698 /* ~I... knew of no such evidence. The squatters were quite clearly belligerent.~ */ GOTO 62
END

IF ~~ THEN BEGIN 51 // from: 47.3
  SAY #37686 /* ~I am told you killed the squatters in cold blood. I am certain there could have been a bloodless way to end this, if indeed they had to be moved at all.~ */
  IF ~  OR(2)
Global("BaronExposed","GLOBAL",1)
Global("BaronExposed","GLOBAL",2)
~ THEN GOTO 66
  IF ~  Global("BaronExposed","GLOBAL",0)
~ THEN GOTO 68
END

IF ~~ THEN BEGIN 52 // from: 47.4
  SAY #37687 /* ~The baron is dead, and it will shock the business community of Athkatla. We must ready to defend against the scrutiny to come. Did you have cause to kill him?~ */
  IF ~~ THEN REPLY #37712 /* ~I did. His claim was a lie. The "squatters" were farmers on land he wished to steal.~ */ DO ~AddexperienceParty(25500)
~ GOTO 69
  IF ~~ THEN REPLY #37713 /* ~He deserved no less. He went berserk after I revealed his theft of the land.~ */ DO ~AddexperienceParty(25500)
~ GOTO 69
END

IF ~~ THEN BEGIN 53 // from: 48.0 48.1
  SAY #37691 /* ~This has been an embarrassing failure, and you have been found lacking. Your role was peacemaker, and instead you left the problem for others to deal with.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #37692 /* ~Perhaps if you had spoken to the squatters, the ones the baron said attacked, we might have found signs of the carnage to come. It could have been prevented.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ SOLVED_JOURNAL #55552 /* ~Paladin stronghold duties: Uncertain outcome

William Reirrac has expressed doubts about the way I handled the incident on the baron's lands, suggesting that new information throws doubts upon the baron's claims. So troubled was he that he wished the matter studied further and might have taken drastic measures, but another matter required immediate attention, and I was given another chance.~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0 61.0 68.0
  SAY #37693 /* ~It is resolved, but it does not sit well. I have worries about continuing your service, but as it happens, we are in desperate need of a paladin immediately.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 56 // from: 49.0
  SAY #37694 /* ~What's done is done; the squatters have dropped their claims and dispersed. You fulfilled your original mission, though there may have been more at stake.~ */
  IF ~~ THEN DO ~AddexperienceParty(10000)
~ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #37695 /* ~The matter should be closely studied, but we've no time. We need an able paladin and cannot spare you to investigate things that cannot be changed.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ SOLVED_JOURNAL #55552 /* ~Paladin stronghold duties: Uncertain outcome

William Reirrac has expressed doubts about the way I handled the incident on the baron's lands, suggesting that new information throws doubts upon the baron's claims. So troubled was he that he wished the matter studied further and might have taken drastic measures, but another matter required immediate attention, and I was given another chance.~ */ GOTO 72
END

IF ~~ THEN BEGIN 58 // from: 47.5
  SAY #37699 /* ~Word has come to me that all involved in this matter, from the baron to the squatters, have been killed! Was this your intent? Is this how you restore order?~ */
  IF ~~ THEN REPLY #37716 /* ~None were innocent. I purged them all that their taint would be removed.~ */ DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 71
  IF ~~ THEN REPLY #37717 /* ~It was unavoidable. Unfortunate, but unavoidable.~ */ DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ GOTO 71
END

IF ~~ THEN BEGIN 59 // from: 50.0 50.1
  SAY #37700 /* ~It was true to the original mission, but events should have changed your focus. We champion goodness beyond the letter of the law. We must also be flexible.~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #37701 /* ~We had no business supporting the baron if he was in the wrong. His patronage is valuable, but not as much as the faith we lost from those that were wronged.~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #37702 /* ~The farmers have apparently gone separate ways, so making amends would prove difficult. Regardless, our relationship with the baron will be discontinued.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ SOLVED_JOURNAL #55552 /* ~Paladin stronghold duties: Uncertain outcome

William Reirrac has expressed doubts about the way I handled the incident on the baron's lands, suggesting that new information throws doubts upon the baron's claims. So troubled was he that he wished the matter studied further and might have taken drastic measures, but another matter required immediate attention, and I was given another chance.~ */ GOTO 55
END

IF ~~ THEN BEGIN 62 // from: 50.2 66.1
  SAY #37703 /* ~You knew of no such evidence? <CHARNAME>, you have just turned an unfortunate mistake into a fundamental wrong! I see through your falsehood!~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #37704 /* ~You supported the baron despite the accusations against him, and now you have demonstrated complicity with his evil by lying to me! This I cannot ignore.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0 67.0 71.0 101.0 103.0 105.0 106.0
  SAY #37705 /* ~You are hereby removed from the Most Noble Order of the Radiant Heart. You are a paladin without a patron, relieved of any service we might have required.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
SetGlobal("PaladinPlot","GLOBAL",99)
SetGlobal("PaladinOrder","GLOBAL",3)
~ SOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ EXIT
END

IF WEIGHT #3 ~  Global("PaladinPlot","GLOBAL",99)
~ THEN BEGIN 65 // from:
  SAY #37706 /* ~You are disgraced in the eyes of the Order. Do not return to my sight.~ [DEMSON08] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from: 51.0
  SAY #37707 /* ~It would seem they were merely farmers, and that they thought themselves defending their claim to lands that the baron was trying to steal.~ */
  IF ~~ THEN REPLY #37709 /* ~There was evidence of that, but my duty was to the task I was sent to achieve. ~ */ GOTO 67
  IF ~~ THEN REPLY #37710 /* ~I... knew of no such evidence. The squatters were quite clearly belligerent.~ */ GOTO 62
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #37708 /* ~You were to restore order, not assist a despot in killing farmers. No, you have not demonstrated an understanding of what proper conduct for a paladin should be.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 68 // from: 51.1
  SAY #37711 /* ~Word has come to me that the baron is a highly suspect character, and perhaps our assisting him was in the wrong. Doubly so now that it ended in such a way.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ SOLVED_JOURNAL #55552 /* ~Paladin stronghold duties: Uncertain outcome

William Reirrac has expressed doubts about the way I handled the incident on the baron's lands, suggesting that new information throws doubts upon the baron's claims. So troubled was he that he wished the matter studied further and might have taken drastic measures, but another matter required immediate attention, and I was given another chance.~ */ GOTO 55
END

IF ~~ THEN BEGIN 69 // from: 52.0 52.1
  SAY #37714 /* ~Then we will stand by you. If what you say is true, and I am confident that it is, then we have done a service to the land despite the confusion it will bring.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55551)
EraseJournalEntry(55557)
EraseJournalEntry(55558)
EraseJournalEntry(55559)
EraseJournalEntry(55560)
EraseJournalEntry(55561)
EraseJournalEntry(55562)
EraseJournalEntry(55563)
EraseJournalEntry(55564)
EraseJournalEntry(55565)
~ SOLVED_JOURNAL #55553 /* ~Paladin stronghold duties: A fitting end

The Order will stand by my actions with the baron I was sent to appease. His claims were lies, and I could not allow him to continue.~ */ GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #37715 /* ~You will have no time to experience any unrest, however, as we have a vital mission for you that must take precedence over all else.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 71 // from: 58.0 58.1
  SAY #37718 /* ~You were to restore order, not kill everyone without question. No, you have not shown an understanding of what proper conduct for the Order should be.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 72 // from: 55.0 57.0 70.0
  SAY #37719 /* ~We have received word of a great atrocity, one that must not be completed. There has been... murder is too weak a word. An entire family has been decimated.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #37720 /* ~The Athkatla Morningales have been a model of decency in this city, and their work in opposing the slave trade has earned them renown across the land.~ */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #37721 /* ~It also earned them many enemies. This past tenday has seen the family murdered in their homes, almost to the last. It would seem they were made examples of.~ */
  IF ~~ THEN REPLY #37722 /* ~Such a crime is unforgivable! I will lead an army down the throats of those responsible!~ */ GOTO 75
  IF ~~ THEN REPLY #37723 /* ~What is it you wish from me? Am I to deliver retribution?~ */ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0 74.1
  SAY #37724 /* ~The time for justice will come, but what is important now is that someone survived, praise Helm. Tyrianna—she hid in a cellar while all others were executed.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #37725 /* ~She must be protected until escorted from the city. Her survival will be a symbol to persevere in the fight against slavery, despite the ferocity of the enemy.~ */
  IF ~~ THEN REPLY #37726 /* ~She will not come to harm while in my care.~ */ GOTO 77
  IF ~~ THEN REPLY #37727 /* ~I would rather deal with these curs directly in a language they understand.~ */ GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #37728 /* ~I am certain she will not. It would be a tragedy if she did, one that we would be hard-pressed to explain, so you will take great care in her well-being.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 78 // from: 76.1
  SAY #37729 /* ~You will get your chance, but you will do it with her safety in mind. Her loss would be a great tragedy, one that we would be hard-pressed to explain.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 77.0 78.0
  SAY #37730 /* ~You will go to a safe house we have set up, and you will make sure she remains secure. It is as secret as we could make it, though nothing is ever absolute.~ */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #37731 /* ~In the morning, her godparent will arrive. He is from Baldur's Gate and will accept no other guards besides his own. You will see that she reaches his care.~ */
  IF ~~ THEN REPLY #37732 /* ~She will have nothing to worry about.~ */ GOTO 81
  IF ~~ THEN REPLY #37733 /* ~I will guard her and kill any that dare to pose a threat.~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0 80.1
  SAY #37734 /* ~When she is *safe* with her godparent, you will have succeeded. Go to the building beside the temple in the docks and await him. She should be safe in his care.~ */
  IF ~~ THEN GOTO 83
END

IF WEIGHT #9 /* Triggers after states #: 110 98 even though they appear after this state */
~  Global("PaladinPlot","GLOBAL",20)
!Dead("HurgisR")
!Dead("HurgisF")
!Dead("Plgirl01")
~ THEN BEGIN 82 // from:
  SAY #37735 /* ~You must see that Tyrianna Morningale is delivered to her godparent. Hurgis Baltezan will arrive tomorrow. The safe house is beside the temple in the docks.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from: 81.0
  SAY #37878 /* ~Hurgis Baltezan is his name, and a more upright citizen you will not find. He earned the title "Hand of Torm" in his service to the god of duty.~ */
  IF ~~ THEN REPLY #37879 /* ~He shall not be disappointed with my service. She will be safe.~ */ GOTO 84
  IF ~~ THEN REPLY #37880 /* ~I will see to his needs as an ambassador of the Order.~ */ GOTO 84
  IF ~~ THEN REPLY #37881 /* ~Then I shall impress him with the moral strength of the Order.~ */ GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0 83.1 83.2
  SAY #37882 /* ~Do what you must, but do not expect great reward from him. He has high expectations of people. Deliver the girl when he arrives, and that shall be enough.~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #37883 /* ~Once again, the house is directly beside the temple in the Docks District. Helm watch over you, and Torm guide you.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",20)
~ UNSOLVED_JOURNAL #55554 /* ~Paladin stronghold duties: A child in distress

The Morningale family has been slaughtered for their part in combating slavery. I am to go to a safe house where Tyrianna has been secreted away. I am to guard her until her godparent arrives to take her to Baldur's Gate. Hurgis Baltezan will be there as soon as he can.~ */ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 110 98 even though they appear after this state */
~  OR(5)
Global("PaladinPlot","GLOBAL",21)
Global("PaladinPlot","GLOBAL",22)
Dead("HurgisR")
Dead("HurgisF")
Dead("Plgirl01")
!GlobalGT("PaladinPlot","GLOBAL",22)
!GlobalLT("PaladinPlot","GLOBAL",20)
~ THEN BEGIN 86 // from:
  SAY #38224 /* ~This has been a confusing matter with the Morningale family, one that bears close examination.~ */
  IF ~  Global("PaladinPlot","GLOBAL",21)
Global("PaladinGirlDead","GLOBAL",0)
!Dead("PLGIRL01")
~ THEN REPLY #38240 /* ~I delivered the child to her godparent just as was planned. I see no trouble.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ SOLVED_JOURNAL #55555 /* ~Paladin stronghold duties: A moral victory

Tyrianna is safe and alive in the care of her godparent. Hurgis was apparently delayed getting to the house, almost killed by a group meant to stop him. All is well now. I have been given leave to pursue my own goals for a time. The Order will contact me if they require more service from me.~ */ GOTO 87
  IF ~  Global("PaladinPlot","GLOBAL",22)
Global("PaladinGirlDead","GLOBAL",0)
!Dead("PLGIRL01")
~ THEN REPLY #38241 /* ~I delivered the child to her godparent just as was planned. I see no trouble.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 88
  IF ~  Dead("HurgisR")
!Dead("Plgirl01")
~ THEN REPLY #38276 /* ~I killed that imposter, Hurgis. Simple as that. I did not trust his hostile manner.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 89
  IF ~  Dead("HurgisF")
!Dead("Plgirl01")
~ THEN REPLY #38293 /* ~I killed that imposter, Hurgis. Simple as that. I did not trust his hostile manner.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ SOLVED_JOURNAL #55556 /* ~Paladin stronghold duties: A moral victory

Tyrianna is alive and well, thanks to me being able to detect the evil that was about to be perpetrated. The real Hurgis collected her as he said he would, confirming my suspicion that a fake Hurgis had been sent in his place to begin with. I have now been given leave to pursue my own goals. The Order will contact me if further service is required.~ */ GOTO 90
  IF ~  OR(2)
Global("PaladinGirlDead","GLOBAL",1)
Dead("Plgirl01")
!Dead("HurgisR")
~ THEN REPLY #38295 /* ~No need to say another word. I have failed in this, I know.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 91
  IF ~  OR(2)
Global("PaladinGirlDead","GLOBAL",1)
Dead("Plgirl01")
!Dead("HurgisR")
~ THEN REPLY #38300 /* ~I cannot offer an excuse for what happened. The child is dead.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 92
  IF ~  Dead("Plgirl01")
Dead("HurgisR")
~ THEN DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 93
  IF ~  Dead("Plgirl01")
Dead("HurgisF")
~ THEN DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 94
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #38228 /* ~We were lucky. He did not say at the time, but Hurgis informed us after that a group intent on delaying him had confronted him. That was why he was so curt with you.~ */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 88 // from: 86.1
  SAY #38229 /* ~It is quite evident that you saw no trouble, but that changes nothing. You failed, and the girl is dead. The man you handed her over to was NOT Hurgis Baltezan!~ */
  IF ~~ THEN REPLY #38268 /* ~But how is this possible? You said he would arrive!~ */ GOTO 99
  IF ~~ THEN REPLY #38269 /* ~He had proper bearing and authority. Nothing indicated he was not who he said!~ */ GOTO 99
END

IF ~~ THEN BEGIN 89 // from: 86.2
  SAY #38230 /* ~And we are baffled as to how you could have made such a mistake! You have killed one of the most respected servants of Torm in the realms! ~ */
  IF ~~ THEN REPLY #38282 /* ~But this is not possible. He was confrontational! He was suspicious!~ */ GOTO 102
  IF ~~ THEN REPLY #38283 /* ~How can this be? I was certain of this!~ */ GOTO 102
END

IF ~~ THEN BEGIN 90 // from: 86.3
  SAY #38231 /* ~And you are to be commended. The real Hurgis contacted us and said that he had been ambushed and delayed. No doubt the assassins hoped to fool you.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 91 // from: 86.4
  SAY #38232 /* ~I realize the odds were against you, but that is your lot: to fight the odds and win for justice. I am sorry, but I must rescue the reputation of the Order.~ */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 92 // from: 86.5
  SAY #38233 /* ~More than that, you have lost the favor of the gods. Your status as paladin is gone, as are the benefits. I can only imagine what happened to cause this.~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 93 // from: 86.6
  SAY #38234 /* ~I cannot imagine what happened under your watch. I am told that Tyrianna and Hurgis are dead? Is there an excuse that could possibly justify this?~ */
  IF ~~ THEN REPLY #38306 /* ~I didn't trust Hurgis, and the child was a spoiled brat not worth my time.~ */ GOTO 107
  IF ~~ THEN REPLY #38307 /* ~He was not to be trusted, I know it! The girl was an unfortunate happenstance.~ */ GOTO 107
END

IF ~~ THEN BEGIN 94 // from: 86.7
  SAY #38235 /* ~What has happened. <CHARNAME>? I am told that the child is dead and that an imposter of Hurgis Baltezan was also found killed.~ */
  IF ~~ THEN REPLY #38311 /* ~I did not trust that Hurgis fellow, so I killed him. I cannot explain the girl.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 108
  IF ~~ THEN REPLY #38312 /* ~I killed them both. He was not to be trusted, and she was a spoiled brat.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 107
  IF ~~ THEN REPLY #38313 /* ~Yes... well... The Hurgis imposter... killed her. Yes, that's it. Then I killed him. Yeah.~ */ DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ GOTO 109
END

IF ~~ THEN BEGIN 95 // from: 87.0
  SAY #38264 /* ~All turned out well, though he said it was mere fortune that got him to the house. Things could have been very different, <CHARNAME>.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #38265 /* ~Tyrianna is safe, and she will be a symbol to those that strive against slavery... even if she is perhaps not the best voice. We all have our duty, though.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55554)
EraseJournalEntry(55566)
~ SOLVED_JOURNAL #55555 /* ~Paladin stronghold duties: A moral victory

Tyrianna is safe and alive in the care of her godparent. Hurgis was apparently delayed getting to the house, almost killed by a group meant to stop him. All is well now. I have been given leave to pursue my own goals for a time. The Order will contact me if they require more service from me.~ */ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0 104.0
  SAY #38266 /* ~You are free to pursue your own goals for a time. The Order requires no more service from you just yet and rewards you with a suit of powerful armor for all that you have done so far. Carry on with your good works, <CHARNAME>.~ */
  IF ~  Dead("FIRKRA02")
~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",30)
GiveItemCreate("plat15",Player1,0,0,0)
GiveItemCreate("shld30",Player1,0,0,0)
ActionOverride(Player1,RegainPaladinHood())
~ EXIT
  IF ~  !Dead("FIRKRA02")
~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",60)
GiveItemCreate("plat15",Player1,0,0,0)
GiveItemCreate("shld30",Player1,0,0,0)
ActionOverride(Player1,RegainPaladinHood())
~ GOTO 111
END

IF WEIGHT #4 ~  Global("PaladinPlot","GLOBAL",30)
~ THEN BEGIN 98 // from:
  SAY #38267 /* ~Nothing to report to you just yet, though you are always welcome in this hall.~ [DEMSON06] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from: 88.0 88.1
  SAY #38270 /* ~The real Hurgis was delayed by an ambush. Evidently, the assassins replaced him. You met an imposter. You gave the child to an imposter.~ */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #38271 /* ~She was found just outside the city. You have failed, <CHARNAME>. You have failed.~ */
  IF ~~ THEN REPLY #38272 /* ~This is very frustrating! What else could have been done?!~ */ GOTO 101
  IF ~~ THEN REPLY #38273 /* ~But there was nothing amiss! I don't understand how this happened!~ */ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.0 100.1
  SAY #38274 /* ~We were chosen for this because as paladins, we have an affinity for detecting evil. You failed. It grieves me, but I must take steps to ease public opinion.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 102 // from: 89.0 89.1
  SAY #38286 /* ~You were wrong, and I don't really know what to do. It was your job to protect the last of the Morningales, and instead you have snuffed out a great light.~ */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #38290 /* ~You were chosen for this because as a paladin, you have an affinity for detecting evil. Certainly there was none within Hurgis. I must take steps, <CHARNAME>.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 104 // from: 90.0
  SAY #38294 /* ~You successfully detected the evil they were trying to perpetrate, and for that you have earned the respect of your peers and the community. ~ */
  IF ~~ THEN DO ~AddexperienceParty(25000)
~ SOLVED_JOURNAL #55556 /* ~Paladin stronghold duties: A moral victory

Tyrianna is alive and well, thanks to me being able to detect the evil that was about to be perpetrated. The real Hurgis collected her as he said he would, confirming my suspicion that a fake Hurgis had been sent in his place to begin with. I have now been given leave to pursue my own goals. The Order will contact me if further service is required.~ */ GOTO 97
END

IF ~~ THEN BEGIN 105 // from: 91.0
  SAY #38298 /* ~Hurgis demands your head, but his word is not law here. No, you have earned a more humane reward, though perhaps it is no less painful.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 106 // from: 92.0
  SAY #38301 /* ~The child is dead, and you are disgraced. I hope the two are not linked; that would be monstrous. I will take what action I can and leave your soul to karma.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 107 // from: 93.0 93.1 94.1
  SAY #38310 /* ~Do you claim the moral high ground for these actions? Your audacity clinches what must be done! Get out of my sight! Return at your peril!~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",99)
EraseJournalEntry(55554)
EraseJournalEntry(55544)
~ SOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ EXIT
END

IF ~~ THEN BEGIN 108 // from: 94.0 109.0
  SAY #38314 /* ~Certainly a great evil was committed today, but not from where we expected. Leave and never return. Only your previous service has stayed your execution.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",99)
EraseJournalEntry(55554)
EraseJournalEntry(55544)
~ SOLVED_JOURNAL #55546 /* ~Paladin stronghold duties

I have failed in my service as a member of the Most Noble Order. My actions or lack thereof have caused serious damage, unbefitting a paladin. I have been removed from the Order; the honor that was granted has been stripped.~ */ EXIT
END

IF ~~ THEN BEGIN 109 // from: 94.2
  SAY #38315 /* ~You are lying, of course. Did you think a house of paladins could not detect it? The child is dead by your hand, or by those under you; it makes no difference.~ */
  IF ~~ THEN GOTO 108
END

IF WEIGHT #5 ~  Global("EnteredKnightArea","GLOBAL",0)
!GlobalTimerExpired("KnightsDeath","GLOBAL")
OR(2)
Global("PaladinPlot","GLOBAL",1)
Global("PaladinPlot","GLOBAL",2)
~ THEN BEGIN 110 // from:
  SAY #40885 /* ~Go, and rescue who you can. You have not much time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from: 97.1
  SAY #61080 /* ~Unless... <CHARNAME>, you are now a true force of righteousness, and I believe it is time for you to perform one final task, if you are willing.~ */
  IF ~~ THEN GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0
  SAY #61081 /* ~There is an item, a holy artifact, that lies within the hands of a great evil. You have felt his presence before, and now I ask you to address it with finality.~ */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #61082 /* ~Firkraag, the great red dragon, looms over the Windspear Hills. His reign must end, and from his lair you must retrieve the most holy of blades, the Avenger.~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #61083 /* ~This tool of good has been in his possession for too long. <CHARNAME>, I call upon you to slay the dragon and make a statement for right and justice.~ */
  IF ~~ THEN REPLY #61084 /* ~He holds a Holy Avenger? I will not rest until it is retrieved!~ */ UNSOLVED_JOURNAL #61436 /* ~Paladin stronghold duties: The Holy Avenger

My final task has been assigned to me, should I be ready to undertake it, and it is a dread one indeed. The red dragon Firkraag holds in his possession the greatest force for good... a Holy Avenger. When I can, I am to confront the dread beast and take the relic from him.~ */ GOTO 115
  IF ~~ THEN REPLY #61085 /* ~The blade will be rescued, but so shall the lands that he rules. ~ */ UNSOLVED_JOURNAL #61436 /* ~Paladin stronghold duties: The Holy Avenger

My final task has been assigned to me, should I be ready to undertake it, and it is a dread one indeed. The red dragon Firkraag holds in his possession the greatest force for good... a Holy Avenger. When I can, I am to confront the dread beast and take the relic from him.~ */ GOTO 115
  IF ~~ THEN REPLY #61086 /* ~I don't know if I will survive, but I will face him regardless.~ */ UNSOLVED_JOURNAL #61436 /* ~Paladin stronghold duties: The Holy Avenger

My final task has been assigned to me, should I be ready to undertake it, and it is a dread one indeed. The red dragon Firkraag holds in his possession the greatest force for good... a Holy Avenger. When I can, I am to confront the dread beast and take the relic from him.~ */ GOTO 115
  IF ~~ THEN REPLY #61087 /* ~I cannot defeat such a creature!~ */ UNSOLVED_JOURNAL #61436 /* ~Paladin stronghold duties: The Holy Avenger

My final task has been assigned to me, should I be ready to undertake it, and it is a dread one indeed. The red dragon Firkraag holds in his possession the greatest force for good... a Holy Avenger. When I can, I am to confront the dread beast and take the relic from him.~ */ GOTO 116
END

IF ~~ THEN BEGIN 115 // from: 114.0 114.1 114.2
  SAY #61088 /* ~This is a great risk, but it must be dealt with sometime. Go, and may the forces of good be your salvation.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from: 114.3
  SAY #61089 /* ~His threat will not go away until you face him. I hope you will realize what must be done. Goodness protect you, no matter your actions.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~  !Dead("Firkra02")
Global("PaladinPlot","GLOBAL",60)
~ THEN BEGIN 117 // from:
  SAY #61090 /* ~The entire Order sends good wishes with you, <CHARNAME>. May you bring the swift hand of righteousness down upon the ancient red evil of Firkraag.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 ~  Dead("Firkra02")
Global("PaladinPlot","GLOBAL",60)
~ THEN BEGIN 118 // from:
  SAY #61091 /* ~You have done a legendary thing this day, <CHARNAME>. You are truly an epic force for good, and an inspiration for the ages.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0
  SAY #61092 /* ~I can think of no one more worthy of wielding the Holy Avenger. In your hands, such a blade will strike deep to evil's heart.~ */
  IF ~~ THEN DO ~AddexperienceParty(35000)
EraseJournalEntry(61436)
EraseJournalEntry(61437)
SetGlobal("PaladinPlot","GLOBAL",30)
~ SOLVED_JOURNAL #61438 /* ~Paladin stronghold duties: The Holy Avenger

At the request of the Most Noble Order of the Radiant Heart, I have slain the red dragon Firkraag and taken the Holy Avenger into my possession. Now its powerful magic can be put to the use for which it was meant... and the Order could not be more pleased.~ */ EXIT
END
