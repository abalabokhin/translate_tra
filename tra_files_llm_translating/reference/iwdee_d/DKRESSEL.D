// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKRESSEL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKRESSEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 32 28 27 26 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1595 /* ~At last... The mighty adventurer stands before me. To what do I owe this... honor?~ [KRES_01] */
  IF ~~ THEN REPLY #1596 /* ~I take it you were expecting me?~ */ GOTO 2
  IF ~~ THEN REPLY #1597 /* ~I would know who you are, spirit.~ */ GOTO 3
  IF ~~ THEN REPLY #1598 /* ~I seek the evil that plagues Kuldahar.~ */ GOTO 14
  IF ~~ THEN REPLY #1599 /* ~I have no time for this banter, farewell.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 32 28 27 26 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #1600 /* ~Once more, you grace me with your presence. Why?~ [KRES_02] */
  IF ~~ THEN REPLY #1597 /* ~I would know who you are, spirit.~ */ GOTO 3
  IF ~~ THEN REPLY #1598 /* ~I seek the evil that plagues Kuldahar.~ */ GOTO 14
  IF ~~ THEN REPLY #1599 /* ~I have no time for this banter, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #1604 /* ~I have been observing your progress since you first stepped foot into my realm. It was only a matter of time before you made your way here. So tell me, why have you come?~ [KRES_03] */
  IF ~~ THEN REPLY #1597 /* ~I would know who you are, spirit.~ */ GOTO 3
  IF ~~ THEN REPLY #1598 /* ~I seek the evil that plagues Kuldahar.~ */ GOTO 14
  IF ~~ THEN REPLY #1599 /* ~I have no time for this banter, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0 2.0
  SAY #1609 /* ~In life, I was Kresselack, the Black Wolf. In death, I am nothing, a mere shadow cursed to haunt these halls.~ [KRES_04] */
  IF ~~ THEN REPLY #1610 /* ~Why are you cursed?~ */ GOTO 4
  IF ~~ THEN REPLY #1598 /* ~I seek the evil that plagues Kuldahar.~ */ GOTO 14
  IF ~~ THEN REPLY #1612 /* ~I will take my leave of you now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #1613 /* ~Hmn. Why indeed... That is a tale long in the telling. Would you hear it?~ [KRES_05] */
  IF ~~ THEN REPLY #1615 /* ~Yes, I am listening.~ */ DO ~SetGlobal("Kress_Tale","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #1616 /* ~No, I think not. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #16728 /* ~As a young man, I was a conqueror. I ravaged the lands and brought all who opposed me under my rule. I built a kingdom upon the corpses of my enemies, and I reveled in the glories of war.~ [KRES_06] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #16729 /* ~However, in time my sword grew heavy, my aim less true, and I realized I was growing old. For the first time in my life, I knew fear...~ [KRES_07] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #16730 /* ~Realizing that death would some day claim me, I returned to my homeland. For months, I pondered what course I should pursue in my remaining years.~ [KRES_08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #16731 /* ~I thought of my kingdom and all that I had fought to create, but it was meaningless to me. A kingdom lasts a lifetime, but death lasts an eternity.~ [KRES_09] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #16732 /* ~I decided to forsake all that I had wrought in life for a place in the afterlife...~ [KRES_10] */
  IF ~~ THEN REPLY #1620 /* ~What did you do?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #16733 /* ~I ordered this tomb built in utmost secrecy and squandered the wealth of my kingdom doing so. Upon its completion, I traveled here with my most faithful followers to survey the work.~ [KRES_11] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #16734 /* ~Finding all in order, I slew the workers and buried them in the Vale outside. My faithful followers I sacrificed to become... the guardians of this tomb.~ [KRES_12] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #16735 /* ~Finally, I sacrificed myself to my god, hoping to stand at his side in the land of the dead. Little did I know that my actions would instead bind me to these halls for eternity.~ [KRES_13] */
  IF ~~ THEN REPLY #1622 /* ~A just reward for deeds so foul, spirit.~ */ GOTO 13
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #1624 /* ~I... do not know... I have had centuries to reflect upon my life and my deeds. I can see the wisdom in your words... Perhaps justice *is* served.~ [KRES_14] */
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 0.2 1.1 2.1 3.1 12.1 13.0
  SAY #1626 /* ~If it is evil that you seek, then you need look no further. I stand here before you. However, I am not the one who plagues Kuldahar. For that evil, you must look elsewhere.~ [KRES_15] */
  IF ~  GlobalGT("Kress_Tale","GLOBAL",0)
~ THEN REPLY #1627 /* ~Having heard of your past deeds, why should I believe you to be innocent?~ */ GOTO 15
  IF ~  Global("Kress_Tale","GLOBAL",0)
~ THEN REPLY #1628 /* ~Why should I believe you to be innocent, spirit?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1
  SAY #16741 /* ~I care not at all whether you believe me, adventurer. I am centuries dead and bound to these halls for eternity.~ [KRES_16] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #16742 /* ~I care even less for the living or their gathering places. If your Kuldahar is beset by evil, it is not of my doing. Go seek your villain elsewhere.~ [KRES_17] */
  IF ~~ THEN REPLY #1630 /* ~If not you, then who is responsible?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #1631 /* ~Who indeed... I can answer your question, but I require a boon first. Perform a task for me, and I will answer you.~ [KRES_18] */
  IF ~  Global("SPRITE_IS_DEADLysan","GLOBAL",0)
~ THEN REPLY #1632 /* ~What task, spirit?~ */ GOTO 18
  IF ~  Global("SPRITE_IS_DEADLysan","GLOBAL",1)
~ THEN REPLY #1632 /* ~What task, spirit?~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",4)
AddXP2DA("Level_5_Average")
DisplayStringNoNameDlg(Myself,7915)
~ GOTO 34
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #16746 /* ~Auril, the ice goddess, is worshiped by some here in the cold north. Auril commands her followers to extinguish all fires, to open structures to the cold winds, and to deny warmth a place to gather.~ [KRES_19] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #16747 /* ~As you can see, my tomb would be an abomination to a follower of Auril.~ [KRES_20] */
  IF ~~ THEN REPLY #1636 /* ~I concede your point. Go on.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",1)
AddJournalEntry(40175,QUEST)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #16748 /* ~A priestess of Auril has stood at the threshold of my tomb and gazed within. Recently she attempted entry, but my guardians foiled her.~ [KRES_21] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #16749 /* ~Now that you have slain my guardians, there is nothing to prevent her from returning and carrying out the will of Auril.~ [KRES_22] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #16750 /* ~I do not wish to spend eternity in a cold, lightless hell. Find this Aurilite... and slay her. Only then will I answer you.~ [KRES_23] */
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #1638 /* ~I am no assassin, spirit.~ */ GOTO 23
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40719 /* ~I've taken a break from that line of work, spirit.~ */ GOTO 23
  IF ~~ THEN REPLY #1639 /* ~I will consider your words, spirit. Farewell.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #1640 /* ~Very well. I will find this priestess and deal with her.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
~ GOTO 25
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40720 /* ~If you wish to make a contract, I will need proper payment, not just words and promises.~ */ GOTO 42
END

IF ~~ THEN BEGIN 23 // from: 22.0 22.1
  SAY #16753 /* ~Know this, adventurer. Your precious Kuldahar is just as much an abomination to Auril as this tomb. Think of the great tree, the circle of warmth, and the tenets of Auril.~ [KRES_24] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #16755 /* ~How will Kuldahar fare under Auril's cold gaze? Find this Aurilite and slay her. Only then will both of us feel safe and only then will I answer you.~ [KRES_25] */
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #1642 /* ~As I said, I am no assassin. Farewell.~ */ EXIT
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40728 /* ~As I said, I don't do that kind of work anymore. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #1639 /* ~I will consider your words, spirit. Farewell.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #1640 /* ~Very well. I will find this priestess and deal with her.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
~ GOTO 25
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40720 /* ~If you wish to make a contract, I will need proper payment, not just words and promises.~ */ GOTO 42
END

IF ~~ THEN BEGIN 25 // from: 22.3 24.3 26.3 27.2 27.4 27.5 27.6 27.7 41.2 41.4 41.5 41.6 41.7 42.0 42.1 42.2 42.3 43.0 43.1 43.2 43.3
  SAY #1645 /* ~Excellent. Be quick about the task, for even now I sense her presence within the Vale. Return to me when you have dealt with her. Until then, I have nothing more to say.~ [KRES_26] */
  IF ~~ THEN REPLY #1646 /* ~Farewell, spirit.~ */ DO ~AddJournalEntry(18314,QUEST)
~ EXIT
END

IF WEIGHT #0 ~  Global("Kress_Quest","GLOBAL",1)
~ THEN BEGIN 26 // from:
  SAY #1647 /* ~You have returned. Perhaps you have reconsidered your refusal to deal with the Aurilite priestess?~ [KRES_27] */
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #1648 /* ~No, I have not. I am no assassin.~ */ EXIT
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40730 /* ~I have not. Find yourself another cutthroat, spirit; you can't afford me.~ */ EXIT
  IF ~~ THEN REPLY #1639 /* ~I will consider your words, spirit. Farewell.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #1640 /* ~Very well. I will find this priestess and deal with her.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
~ GOTO 25
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40720 /* ~If you wish to make a contract, I will need proper payment, not just words and promises.~ */ GOTO 42
  IF ~~ THEN REPLY #1651 /* ~Have you reconsidered? Will you tell me who is behind the evil that plagues Kuldahar?~ */ GOTO 41
END

IF WEIGHT #1 ~  Global("Kress_Quest","GLOBAL",2)
~ THEN BEGIN 27 // from:
  SAY #1653 /* ~You have returned. Have you considered dealing with the Aurilite priestess?~ [KRES_28] */
  IF ~~ THEN REPLY #1654 /* ~I am still considering it. Farewell.~ */ EXIT
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40730 /* ~I have not. Find yourself another cutthroat, spirit; you can't afford me.~ */ EXIT
  IF ~  Global("Kress_Quest_Gem","GLOBAL",0)
~ THEN REPLY #1640 /* ~Very well. I will find this priestess and deal with her.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
~ GOTO 25
  IF ~  Kit(LastTalkedToBy,ASSASIN)
Global("Kress_Quest_Gem","GLOBAL",0)
~ THEN REPLY #40720 /* ~If you wish to make a contract, I will need proper payment, not just words and promises.~ */ GOTO 42
  IF ~  RandomNum(4,1)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40729 /* ~I have. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC33",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,2)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40729 /* ~I have. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC34",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,3)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40729 /* ~I have. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC35",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,4)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40729 /* ~I have. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC36",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~~ THEN REPLY #1651 /* ~Have you reconsidered? Will you tell me who is behind the evil that plagues Kuldahar?~ */ GOTO 41
END

IF WEIGHT #2 ~  Global("Kress_Quest","GLOBAL",3)
~ THEN BEGIN 28 // from:
  SAY #1657 /* ~You have returned. You have performed the task that I set before you?~ [KRES_29] */
  IF ~  Global("SPRITE_IS_DEADLysan","GLOBAL",1)
~ THEN REPLY #1658 /* ~Yes, the priestess is dead.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",4)
AddXP2DA("Level_5_Average")
DisplayStringNoNameDlg(Myself,16769)
SetQuestDone(10626)
SetQuestDone(16556)
SetQuestDone(18314)
SetQuestDone(40175)
SetQuestDone(1415)
SetQuestDone(1349)
~ GOTO 29
  IF ~  Global("SPRITE_IS_DEADLysan","GLOBAL",0)
~ THEN REPLY #1659 /* ~No, I have yet to find her.~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #1661 /* ~Yes... I no longer sense her presence. You have done well, and I thank you. As a reward, you may take what you find in my sarcophagus.~ [KRES_30] */
  IF ~~ THEN REPLY #1662 /* ~You said you would tell me who is responsible for the evil that plagues Kuldahar.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #1663 /* ~Yes... so I did... The truth of the matter is that I do not know who is responsible. I can only assure you that it is not I, nor is it anyone in this vale. Were it to be otherwise, I would sense it.~ [KRES_31] */
  IF ~~ THEN REPLY #1664 /* ~That is not the answer I was promised, spirit.~ */ DO ~AddJournalEntry(416,QUEST)
~ GOTO 40
END

IF ~~ THEN BEGIN 31 // from: 28.1
  SAY #1665 /* ~Then be about your task! I have nothing to say to you until it is completed! Fare thee well.~ [KRES_32] */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF WEIGHT #3 ~  Global("Kress_Quest","GLOBAL",4)
~ THEN BEGIN 32 // from:
  SAY #16778 /* ~You have done me a great service by removing the threat of the Aurilite priestess. For that, I am grateful.~ [KRES_33] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #16784 /* ~However, I would ask you to leave me to my rest now. There is nothing else that either of us can do for the other. Farewell.~ [KRES_34] */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 17.1
  SAY #1669 /* ~I... Hmm. Interesting... It seems you've already slain Lysan. I sense her death at your hands. As a reward, you may take what you find in my sarcophagus.~ [KRES_35] */
  IF ~~ THEN REPLY #1670 /* ~Then will you answer my question, spirit?~ */ DO ~AddJournalEntry(1340,QUEST)
SetQuestDone(10626)
SetQuestDone(16556)
SetQuestDone(18314)
SetQuestDone(40175)
SetQuestDone(1415)
SetQuestDone(1349)
~ GOTO 35
  IF ~~ THEN REPLY #1671 /* ~Why was this... Lysan, of importance to you?~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 34.0 39.0
  SAY #1672 /* ~Very well... The truth of the matter is that I do not know who is responsible. I can only assure you that it is not I, nor is it anyone in this vale. Were it to be otherwise, I would sense it...~ [KRES_36] */
  IF ~~ THEN REPLY #1664 /* ~That is not the answer I was promised, spirit.~ */ GOTO 40
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #16746 /* ~Auril, the ice goddess, is worshiped by some here in the cold north. Auril commands her followers to extinguish all fires, to open structures to the cold winds, and to deny warmth a place to gather.~ [KRES_19] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #16747 /* ~As you can see, my tomb would be an abomination to a follower of Auril.~ [KRES_20] */
  IF ~~ THEN REPLY #1675 /* ~I concede your point. What of it?~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #16790 /* ~Lysan was a priestess of Auril. On several occasions, she stood at the threshold of my tomb and gazed within.~ [KRES_39] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #16791 /* ~I am certain that she was plotting a way to enter here and carry out the will of Auril. With her gone, I need not worry.~ [KRES_40] */
  IF ~~ THEN REPLY #1670 /* ~Then will you answer my question, spirit?~ */ DO ~AddJournalEntry(1340,QUEST)
SetQuestDone(10626)
SetQuestDone(16556)
SetQuestDone(18314)
SetQuestDone(40175)
SetQuestDone(1415)
SetQuestDone(1349)
~ GOTO 35
END

IF ~~ THEN BEGIN 40 // from: 30.0 35.0
  SAY #1678 /* ~Promised? I made you no promise, adventurer. As for your answer... knowing where your enemy is *not* is as vital as knowing where he *is*. Think upon that.~ [KRES_41] */
  IF ~~ THEN REPLY #1679 /* ~Very well, spirit. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 26.5 27.8
  SAY #1680 /* ~No. I will only answer you after you have dealt with the threat of the Aurilite. Will you help me?~ [KRES_42] */
  IF ~~ THEN REPLY #1654 /* ~I am still considering it. Farewell.~ */ EXIT
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40730 /* ~I have not. Find yourself another cutthroat, spirit; you can't afford me.~ */ EXIT
  IF ~  Global("Kress_Quest_Gem","GLOBAL",0)
~ THEN REPLY #1640 /* ~Very well. I will find this priestess and deal with her.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
~ GOTO 25
  IF ~  Kit(LastTalkedToBy,ASSASIN)
Global("Kress_Quest_Gem","GLOBAL",0)
~ THEN REPLY #40720 /* ~If you wish to make a contract, I will need proper payment, not just words and promises.~ */ GOTO 42
  IF ~  RandomNum(4,1)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40731 /* ~I will. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC33",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,2)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40731 /* ~I will. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC34",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,3)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40731 /* ~I will. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC35",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,4)
Global("Kress_Quest_Gem","GLOBAL",1)
~ THEN REPLY #40731 /* ~I will. Give me the gem, and you may consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC36",LastTalkedToBy,0,0,0)
~ GOTO 25
END

IF ~~ THEN BEGIN 42 // from: 22.4 24.4 26.4 27.3 41.3
  SAY #40721 /* ~Take this gem, then, as your payment. I have no use for it now anyway.~ */
  IF ~  RandomNum(4,1)
~ THEN REPLY #40722 /* ~The deal is made. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC33",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,2)
~ THEN REPLY #40722 /* ~The deal is made. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC34",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,3)
~ THEN REPLY #40722 /* ~The deal is made. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC35",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,4)
~ THEN REPLY #40722 /* ~The deal is made. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC36",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~~ THEN REPLY #40723 /* ~I never work for so little.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.4
  SAY #40724 /* ~You will work for that or you will not work at all. Loot my tomb if that will satisfy your need for payment; only if you slay her will both of us feel safe, and only then will I answer you.~ */
  IF ~  RandomNum(4,1)
~ THEN REPLY #40725 /* ~Very well, give me the gem. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC33",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,2)
~ THEN REPLY #40725 /* ~Very well, give me the gem. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC34",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,3)
~ THEN REPLY #40725 /* ~Very well, give me the gem. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC35",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~  RandomNum(4,4)
~ THEN REPLY #40725 /* ~Very well, give me the gem. Consider the matter handled.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",3)
GiveItemCreate("MISC36",LastTalkedToBy,0,0,0)
~ GOTO 25
  IF ~~ THEN REPLY #40726 /* ~For so little, I will need to consider this. Farewell.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",2)
SetGlobal("Kress_Quest_Gem","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #40727 /* ~If that's all you can offer me, you can find yourself another cutthroat. Farewell.~ */ DO ~SetGlobal("Kress_Quest","GLOBAL",2)
SetGlobal("Kress_Quest_Gem","GLOBAL",1)
~ EXIT
END
