// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BKELDO25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BKELDO25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("ExpBKeldorn1","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #68024 /* ~Cernd, I would like to ask you a question if I may. You strike me as a good man. Yet you refuse to follow the rules of Law... I find this paradox quite vexing.~ [KELD2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBKeldorn1","LOCALS",1)~ EXTERN ~BCERND25~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68027 /* ~You will not convert me to your wild woodland ways, Cernd. Though often difficult, the path of law and order is the path of true virtue.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68029 /* ~Are you mocking my values? You dare scorn everything I hold dear and everything I stand for? Do not be such an ass, Cernd.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68034 /* ~My code of honor dictates my actions, Cernd. It does not dictate my speech. But I will waste no more words on you—not even the word "ass." ~ */
  IF ~~ THEN EXTERN ~BCERND25~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68072 /* ~And as always, Minsc, you have fought with the righteous strength of many knights!~ [KELD2512] */
  IF ~~ THEN EXTERN ~BMINSC25~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68109 /* ~What? Why would you be prevented from speaking of some vegetable?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68111 /* ~That's ridiculous.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68113 /* ~Enough. I said I would speak no more to you, druid, and now I am doubly determined to.~ */
  IF ~!IsValidForPartyDialog("Valygar")~ THEN EXTERN ~BCERND25~ 6
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~BCERND25~ 15
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68172 /* ~Heroism, he said? Cassius gives me more credit than I deserve. The days on the Giant's Plain were dark days and the deeds performed, darker still.~ [KELD2508] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #68174 /* ~We were captured by Grinning Rath in an ambush after being betrayed by Sir Taerga. Rath and his band caught us in a strand of deadfall as we picked our way through, leading our horses. The archers made short work of our horses and nearly half my men. Stumbling about in the deadfall in full plate, we had no chance.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #68183 /* ~Rath stripped us naked, dead or living. I had an arrow through my shoulder. His ogres were kind enough to tear it out along with a great chunk of flesh before the Dance. It pains me still.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 6
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68186 /* ~The Dance was Grinning Rath's signature. Each living knight was bound to a dead companion, head to head, hand to hand and foot to foot. He dragged us to the open plain and tied us thus so that we could not move save dancing with the dead. We lay there 'neath the blazing sun and, as our friends began to rot, my men began to die of exposure.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #68220 /* ~I managed to grind through the bonds on one wrist using stone that stuck from the ground. I saved those that could be saved, Cassius included. Some of the men had died during the Dance; some had lost their wits as the flesh of their friends melted in the sun.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #68231 /* ~I tracked Rath, snuck into his camp, and killed him and all who participated in the atrocity.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #68232 /* ~There was no heroism, Anomen, only slow brutal death and grim deeds. We shall speak no more of this. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68282 /* ~What in the blazes are you about, Jan? We were on no such topic!~ [KELD2511] */
  IF ~~ THEN EXTERN ~BJAN25~ 28
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68286 /* ~"Uncle Stinky"? *sigh* He was called this because of the diapers, I suppose?~ */
  IF ~~ THEN EXTERN ~BJAN25~ 29
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68291 /* ~(Gods!) <CHARNAME>, do I strike you as a stupid man?~ */
  IF ~~ THEN REPLY #68292 /* ~Why do you ask?~ */ GOTO 18
  IF ~~ THEN REPLY #68293 /* ~Well, you did walk into that one. You should have ignored him.~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #68295 /* ~I continue to be conversationally pummeled by the gnome.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 17.1 18.0
  SAY #68299 /* ~He's still talking, isn't he?~ */
  IF ~~ THEN REPLY #68300 /* ~Yes.~ */ EXTERN ~BJAN25~ 30
END

IF WEIGHT #1 ~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("ExpBKeldorn2","LOCALS",0)~ THEN BEGIN 20 // from:
  SAY #68310 /* ~Mazzy, my girl, you are a halfling of most extraordinary courage! I am proud to serve beside you!~ [KELD2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBKeldorn2","LOCALS",1)~ EXTERN ~BMAZZY25~ 10
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68321 /* ~You are too kind, but thank me not. You deserve all praise. You have earned it!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("ExpBKeldorn3","LOCALS",0)~ THEN BEGIN 22 // from:
  SAY #68361 /* ~Valygar, I have no wish to offend you, but I can remain silent no longer. You are a great warrior and a true defender of what is moral and right...~ [KELD2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBKeldorn3","LOCALS",1)~ EXTERN ~BVALYG25~ 22
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68365 /* ~I think you jest, Valygar... though with you I am never sure. Of course those words will not give offense. But these may: I have once again been pondering your atheistic beliefs.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 23
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68367 /* ~So you say, but your actions say otherwise. You defend righteousness and justice as nobly as any knight of the Order. Perhaps you serve the will of Helm despite your protests to the contrary.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 24
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68372 /* ~And since you take comfort denying you serve—though your actions say otherwise—I shall no longer let it bother me, friend Valygar. I am glad we had this discussion.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 25
END

IF WEIGHT #3 ~Global("ExpBKeldorn4","LOCALS",0)~ THEN BEGIN 26 // from:
  SAY #68397 /* ~May I have a moment of your time? There are matters of great importance I wish to discuss.~ [KELD2505] */
  IF ~~ THEN REPLY #68398 /* ~Yes, Keldorn. What is troubling you?~ */ DO ~SetGlobal("ExpBKeldorn4","LOCALS",1)
~ GOTO 28
  IF ~~ THEN REPLY #68399 /* ~Why do I sense another sermon coming from Sir Holier-than-Thou?~ */ DO ~SetGlobal("ExpBKeldorn4","LOCALS",1)
~ GOTO 28
  IF ~~ THEN REPLY #68400 /* ~I don't really want to talk about this, Keldorn.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.2
  SAY #68401 /* ~As you wish. Perhaps another time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.0 26.1
  SAY #68402 /* ~It appears your destiny may be far greater than perhaps even you at first suspected. Great power awaits you, and I cannot help but remember that you carry the blood of Bhaal within your veins.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #68404 /* ~I do not condemn you for this, <CHARNAME>... you did not choose to be an offspring of the Lord of Murder. And yet the fact remains: There is evil within you. I cannot ignore it.~ */
  IF ~~ THEN REPLY #68406 /* ~What are you trying to say, Keldorn?~ */ GOTO 30
  IF ~~ THEN REPLY #68411 /* ~Are you threatening me, Keldorn?~ */ GOTO 30
  IF ~~ THEN REPLY #68412 /* ~There is evil in all of us, Keldorn. Even you.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 29.0 29.1 31.0
  SAY #68407 /* ~I fear for you, <CHARNAME>... and I fear you as well. I will stand by your side as long as you walk in the light of truth and justice. And I will help you resist the evil within yourself.~ */
  IF ~~ THEN REPLY #68416 /* ~I thank you for your support, Keldorn.~ */ GOTO 32
  IF ~~ THEN REPLY #68417 /* ~And if I feel myself falling to the evil within?~ */ GOTO 32
  IF ~~ THEN REPLY #68419 /* ~Your pompous attitude doesn't seem like the best way to help me here, Keldorn.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 29.2
  SAY #68414 /* ~You speak the truth, <CHARNAME>. Each of us must struggle with our own personal demons. But I cannot help but believe yours are... stronger... than most.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 32 // from: 30.0 30.1 30.2
  SAY #68420 /* ~I will say a prayer for you, <CHARNAME>, and ask Helm to guide our steps down the path of your destiny. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from:
  SAY #68470 /* ~"Escaped," Anomen? Perhaps you were not present at your Trial?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 52
END

IF ~~ THEN BEGIN 34 // from:
  SAY #68625 /* ~Your observation is most astute, my good bard. I am indeed troubled by our current course.~ [KELD2509] */
  IF ~~ THEN EXTERN ~BHAERD25~ 21
END

IF ~~ THEN BEGIN 35 // from:
  SAY #68630 /* ~I am not the leader of this group... though even if I were, I do not know if it would make a difference. No matter what path <CHARNAME> chooses, I fear it will be a journey awash in blood.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 24
END

IF ~~ THEN BEGIN 36 // from:
  SAY #68637 /* ~As do I. But life does not always imitate art, and I fear this may be one of those times. Speak of this no further... I do not want to upset the others.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~InParty("Imoen2")
See("Imoen2")
!StateCheck("Imoen2",STATE_SLEEPING)
Global("ExpBKeldorn5","LOCALS",0)~ THEN BEGIN 37 // from:
  SAY #68660 /* ~Imoen! What— Are you pawing at me yet again? Do you think I do not notice? You are attempting to pickpocket me, aren't you?!~ [KELD2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBKeldorn5","LOCALS",1)~ EXTERN ~BIMOEN25~ 50
END

IF ~~ THEN BEGIN 38 // from:
  SAY #68664 /* ~Just what? Out with it, girl. I won't have a party member stealing from me.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 51
END

IF ~~ THEN BEGIN 39 // from:
  SAY #68666 /* ~Eh? What's this?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 52
END

IF ~~ THEN BEGIN 40 // from:
  SAY #68668 /* ~Imoen! I... I have a daughter that is the same age as you!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 54
END

IF ~~ THEN BEGIN 41 // from:
  SAY #68670 /* ~By Torm, no! This is terrible! I... I had no idea I had this effect on you...~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 53
END

IF WEIGHT #5 ~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Alignment("Sarevok",MASK_EVIL)
Global("ExpBKeldorn6","LOCALS",0)~ THEN BEGIN 42 // from:
  SAY #68980 /* ~I doubt you'll care much for anything I have to say, Sarevok... but have you considered this new life of yours to be a second chance of sorts?~ [KELD2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBKeldorn6","LOCALS",1)~ EXTERN ~BSAREV25~ 48
END

IF ~~ THEN BEGIN 43 // from:
  SAY #68984 /* ~Spit your bile in my direction if you must, but consider that it was your own machinations which caused your first death. Fail to learn from that, and you will die again with as little meaning.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 49
END

IF ~~ THEN BEGIN 44 // from:
  SAY #68988 /* ~Then you learned nothing in death? What a short, precious thing life is? The ultimate uselessness of grasping for things like wealth and power? How did they serve you in the Abyss, Sarevok?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 50
END

IF ~~ THEN BEGIN 45 // from:
  SAY #68990 /* ~I have known many good, honest men with a powerful will. And I know they will not be in the Abyss when they perish.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 51
END

IF ~~ THEN BEGIN 46 // from:
  SAY #68992 /* ~I am old, but I am no fool. I don't believe you really believe that.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 52
END

IF ~~ THEN BEGIN 47 // from:
  SAY #68999 /* ~Of course I believe that is the case. I could not serve if I lacked the faith that that was so. Why do you ask such a thing?~ [KELD2513] */
  IF ~~ THEN EXTERN ~BNALIA25~ 24
END

IF ~~ THEN BEGIN 48 // from:
  SAY #69003 /* ~Aye. Sometimes it is enough to make the soul weary, child, just to think of it.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 25
END

IF ~~ THEN BEGIN 49 // from:
  SAY #69005 /* ~True. The Order can only do what it can, Nalia. We try. And perhaps the fact that we try and do not give up is just as important as the good we do accomplish.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 26
END

IF ~~ THEN BEGIN 50 // from:
  SAY #69008 /* ~ 'Tis only the impatience of youth, Nalia. Things will change in time. But only if truly good folk such as yourself do not despair and give up completely. The world needs your courage.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 27
END

IF ~~ THEN BEGIN 51 // from:
  SAY #69162 /* ~I am well enough, Jaheira, though our circumstance gives me reason to pause.~ [KELD2510] */
  IF ~~ THEN EXTERN ~BJAHEI25~ 15
END

IF ~~ THEN BEGIN 52 // from:
  SAY #69164 /* ~Balance? Would that balance were the worst of our worries.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 16
END

IF ~~ THEN BEGIN 53 // from:
  SAY #69166 /* ~That would be an understatement. I am quite certain of what evil lies ahead, but I am finding problems with identifying the "good" path around it.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 17
END

IF ~~ THEN BEGIN 54 // from:
  SAY #69168 /* ~That would be all that can be asked. Torm guide us; we need his wisdom.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #69870 /* ~You... you are with child, Aerie? But... but you are not married! Unless we sanctify your union with <CHARNAME>, this child will be a bast...~ */
  IF ~  OR(3)
!InParty("Jan")
!See("Jan")
StateCheck("Jan",STATE_SLEEPING)
~ THEN REPLY #69872 /* ~Don't even go there, Keldorn!~ */ EXTERN ~BAERIE25~ 155
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN REPLY #69875 /* ~Don't even go there, Keldorn!~ */ EXTERN ~BJAN25~ 95
END

IF WEIGHT #7 /* Triggers after states #: 61 even though they appear after this state */
~  IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
OR(2)
TimeOfDay(DUSK)
TimeOfDay(NIGHT)
Global("OHH_keldorn25","GLOBAL",0)
~ THEN BEGIN 56 // from:
  SAY #102197 /* ~Your arm is covered in blisters, vampire. A little slow on the uptake yesterday morning?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_keldorn25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 31
END

IF ~~ THEN BEGIN 57 // from:
  SAY #102199 /* ~It hardly looks like nothing. I'm just sorry you weren't a little slower, to save me the trouble of dealing with you when this is done.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 32
END

IF ~~ THEN BEGIN 58 // from:
  SAY #102201 /* ~My concern is for my friends and my god. You are an affront to everything I hold dear.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 33
END

IF ~~ THEN BEGIN 59 // from:
  SAY #102203 /* ~Your hands, perhaps. But not mine. Make peace with your fate, dead woman.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 34
END

IF ~~ THEN BEGIN 60 // from:
  SAY #88624 /* ~I am sad to hear your prattle end. You remind me of my daughters.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~BVALYG25~ 66
  IF ~  IfValidForPartyDialogue("SAREVOK")
~ THEN EXTERN ~BSAREV25~ 170
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~BHAERD25~ 72
  IF ~  IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~BCERND25~ 60
END

IF WEIGHT #6 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("KELDORN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
Global("OHN_keldorn25","GLOBAL",0)
~ THEN BEGIN 61 // from:
  SAY #88689 /* ~See where our paths have led us, Neera? <CHARNAME> walks before us. Soon <PRO_HESHE> will achieve <PRO_HISHER> destiny. Do you still feel this path you walk is your own?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_keldorn25","GLOBAL",1)
~ EXTERN ~BNEERA25~ 19
END

IF ~~ THEN BEGIN 62 // from:
  SAY #88691 /* ~Then you have no regrets.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 20
END

IF ~~ THEN BEGIN 63 // from:
  SAY #88693 /* ~I am not certain, and uncertainty is not something I am fond of. I think my being here is inevitable, but I am not sure it is... desirable. Much depends on our quest's outcome, but I know, deep in my heart, that the outcome is beyond my power to change.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 21
END

IF ~~ THEN BEGIN 64 // from:
  SAY #88695 /* ~I envy you.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 22
END

IF ~~ THEN BEGIN 65 // from:
  SAY #88697 /* ~And what is your anchor in this "whirl of who-knows," as you put it?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 23
END
