// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARMEL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARMEL01~

IF ~~ THEN BEGIN 0 // from:
  SAY #64007 /* ~These people represent the concerns of the entire town. Please, good soldiers, hear their case.~ [SARMEL01] */
  IF ~~ THEN EXTERN ~SARFEM01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64008 /* ~Threats are not the answer here. Everyone, stay calm and we can work together to find a solution.~ [SARMEL02] */
  IF ~~ THEN EXTERN ~GROMG01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #64009 /* ~No one do anything rash. Uh, perhaps if we return later, when it is more convenient for Gromnir Il-Khan to see us...~ [SARMEL03] */
  IF ~~ THEN EXTERN ~SARFEM01~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #64010 /* ~NO! Put down your weapons! This is not necessary!~ [SARMEL04] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut220b")
~ EXIT
END

IF ~Global("TalkedSarMel01","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #64012 /* ~What's this? A child of Bhaal appears from nowhere? Impossible! Unless...~ [SARMEL05] */
  IF ~~ THEN DO ~SetGlobal("TalkedSarMel01","GLOBAL",1)
DialogInterrupt(FALSE)
~ EXTERN ~GROMG01~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #64015 /* ~No! Hold your weapons! These might be allies, come to help! ~ [SARMEL06] */
  IF ~~ THEN EXTERN ~GROMG01~ 5
END

IF ~Global("Attacked","LOCALS",1)
~ THEN BEGIN 6 // from:
  SAY #64283 /* ~I have no quarrel with you, <CHARNAME>. I am an ally to all the children of Bhaal, as you will learn! I will return when you are ready to see reason.~ [SARMEL10] */
  IF ~~ THEN DO ~DialogInterrupt(FALSE)
SetGlobal("AttackEscape","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
Deactivate(Myself)
~ EXIT
END

IF ~Global("MelissanJob","GLOBAL",0)~ THEN BEGIN 7 // from:
  SAY #64284 /* ~Greetings, <CHARNAME>. I am Melissan—a friend. Welcome to Saradush. I regret your first encounter in this town was so... bloody.~ [SARMEL21] */
  IF ~~ THEN REPLY #64287 /* ~How do you know my name?~ */ GOTO 8
  IF ~~ THEN REPLY #64289 /* ~Everywhere I go, people try to kill me. How do I know I can trust you?~ */ GOTO 21
  IF ~~ THEN REPLY #64291 /* ~I'm used to bloody encounters. I kind of enjoy them.~ */ GOTO 22
  IF ~~ THEN REPLY #64295 /* ~I want some answers, and I want them now!~ */ GOTO 23
END

IF ~~ THEN BEGIN 8 // from: 7.0 21.0 22.0 23.0
  SAY #64301 /* ~I have watched the events of your life quite closely, <CHARNAME>, as I do with all the progeny of the Lord of Murder. I have seen many of your kin slain over these past months.~ */
  IF ~~ THEN REPLY #65760 /* ~You have been watching me? For what purpose?~ */ GOTO 56
  IF ~~ THEN REPLY #65761 /* ~Why are Bhaal's children of such interest to you?~ */ GOTO 56
  IF ~~ THEN REPLY #65762 /* ~My kin may have been slain, but I am not so easily defeated!~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2 57.1
  SAY #64302 /* ~I do not know how you came to be here, <CHARNAME>, but I fear you are now trapped here in Saradush like the rest of us. ~ */
  IF ~~ THEN REPLY #64342 /* ~Trapped? I have yet to find the prison that can hold me!~ */ GOTO 13
  IF ~~ THEN REPLY #64343 /* ~Trapped? By who?~ */ GOTO 10
  IF ~~ THEN REPLY #64344 /* ~I'm going to go out on a limb and guess it's my job to get everyone out of this "trap."~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.1 13.0
  SAY #64303 /* ~Beyond the walls of Saradush awaits the army of Yaga-Shura. They have laid siege to this town, seeking the death of all those here who share your tainted blood.~ */
  IF ~~ THEN REPLY #64346 /* ~Is there any hope of stopping this slaughter?~ */ DO ~EraseJournalEntry(97348)
AddJournalEntry(97348,QUEST_DONE)
AddJournalEntry(97349,QUEST)
~ UNSOLVED_JOURNAL #64998 /* ~Saradush under siege

I find myself in the city of Saradush, surrounded by the army of Yaga-Shura—a child of Bhaal. Within the city are a number of my own Bhaalspawn kin, led by a despot named Gromnir Il-Khan. It seems they cannot escape from the city (even by magical means) while the army is camped outside.~ */ GOTO 14
  IF ~~ THEN REPLY #64347 /* ~If I help you, what do I get out of all this?~ */ UNSOLVED_JOURNAL #64998 /* ~Saradush under siege

I find myself in the city of Saradush, surrounded by the army of Yaga-Shura—a child of Bhaal. Within the city are a number of my own Bhaalspawn kin, led by a despot named Gromnir Il-Khan. It seems they cannot escape from the city (even by magical means) while the army is camped outside.~ */ GOTO 84
END

IF ~~ THEN BEGIN 11 // from: 19.0 24.0 24.1 24.2
  SAY #64304 /* ~Yaga-Shura is a Bhaalspawn, <CHARNAME>—perhaps as powerful as you yourself. He and his army will not rest until every child of Bhaal within these walls lies dead.~ */
  IF ~~ THEN REPLY #64410 /* ~Why is Yaga-Shura killing all the other Bhaalspawn?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #64305 /* ~Until you prove yourself, there are some secrets I must keep to guarantee the safety of the people I have sworn to protect. If you wish to save yourself from Yaga-Shura, you will aid me regardless.~ */
  IF ~Global("FiveTalk","GLOBAL",0)~ THEN REPLY #64373 /* ~How can I stop the slaughter of Saradush?~ */ GOTO 14
  IF ~Global("FiveTalk","GLOBAL",1)~ THEN GOTO 19
END

IF ~~ THEN BEGIN 13 // from: 9.0 9.2
  SAY #64315 /* ~There is little hope of escape from this besieged town. In addition to the army surrounding us, dark magic prevents us from even sending a message beyond the walls.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 14 // from: 10.0 12.0 84.0
  SAY #64316 /* ~First, we must deal with General Gromnir—the man who now runs the city of Saradush.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #64318 /* ~Gromnir is also a child of Bhaal and was once a powerful general. I brought him and his loyal men here to protect Saradush and the many Bhaalspawn gathered here seeking sanctuary.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #64327 /* ~But Gromnir is mad. He has barricaded himself in the castle throne room, and his troops run amok through the town with no regard for the lives and rights of the citizens of Saradush.~ */
  IF ~~ THEN REPLY #64359 /* ~Such a betrayal is worthy of death!~ */ GOTO 17
  IF ~~ THEN REPLY #64360 /* ~I should break down the castle walls and slay this Gromnir for his cowardice!~ */ GOTO 17
  IF ~~ THEN REPLY #64361 /* ~I like this Gromnir's style!~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1 16.2
  SAY #64328 /* ~The actions of Gromnir and his soldiers have caused dissension within the town and made it almost impossible for the loyal Saradush militia to defend the walls. We must first defeat the enemy within before we can end this siege.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #64331 /* ~You must find a way to get inside the castle to Gromnir. Perhaps you can reason with him... but I fear he is beyond reason. I am afraid you will have to kill the general to give Saradush any hope of surviving the siege.~ */
  IF ~~ THEN REPLY #64362 /* ~For the sake of the town, I will try to reason with this mad general.~ */ DO ~EraseJournalEntry(97349)
AddJournalEntry(97349,QUEST_DONE)
AddJournalEntry(97350,QUEST)
~ UNSOLVED_JOURNAL #65000 /* ~Saradush under siege

I have spoken with Melissan, a woman claiming to be a friend and protector of the children of Bhaal. She has promised me an explanation of why Yaga-Shura wants to kill me and all the other Bhaalspawn here if I can end this siege.~ */ GOTO 19
  IF ~~ THEN REPLY #64363 /* ~I'll kill this Gromnir... but only because you promised to tell me about my destiny afterwards.~ */ DO ~EraseJournalEntry(97349)
AddJournalEntry(97349,QUEST_DONE)
AddJournalEntry(97350,QUEST)
~ UNSOLVED_JOURNAL #65000 /* ~Saradush under siege

I have spoken with Melissan, a woman claiming to be a friend and protector of the children of Bhaal. She has promised me an explanation of why Yaga-Shura wants to kill me and all the other Bhaalspawn here if I can end this siege.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 12.1 18.0 18.1 25.0 26.0
  SAY #64332 /* ~I may be difficult to find after this, <CHARNAME>. The town suffers, and my hours are spent doing what I can for the people. If you have another question, I suggest you ask it now.~ */
  IF ~Global("FiveTalk","GLOBAL", 0)~ THEN REPLY #64367 /* ~I like to know who my enemies are—could you tell me more about Yaga-Shura?~ */ DO ~SetGlobal("FiveTalk","GLOBAL",1)~ GOTO 11
  IF ~~ THEN REPLY #64368 /* ~Is there somewhere I can go to get provisions and supplies?~ */ GOTO 25
  IF ~~ THEN REPLY #64369 /* ~Can you offer any tips on getting into Gromnir's castle?~ */ GOTO 26
  IF ~~ THEN REPLY #64370 /* ~I have no more questions, Melissan. The fate of Saradush is on my shoulders, and I shall not falter!~ */ GOTO 20
  IF ~~ THEN REPLY #64371 /* ~No more questions. I'll help since it means getting valuable information from you.~ */ GOTO 20
  IF ~~ THEN REPLY #64372 /* ~One last thing... any idea how long we have until the walls are breached?~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.3 19.4 19.5 25.1 26.1
  SAY #64335 /* ~The siege could last a few days or a few months. Act quickly, <CHARNAME>, and may fortune shine on your mission.~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
DialogInterrupt(FALSE)
SetGlobal("MelissanJob","GLOBAL",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
DestroySelf()
~ UNSOLVED_JOURNAL #64995 /* ~Dealing with Gromnir

Melissan brought a general by the name of Gromnir Il-Khan to protect this town and its Bhaalspawn... only to have him lock himself within the castle out of paranoia. He refuses to see anyone and is destroying Saradush with his madness. Melissan believes he must be stopped before the sieging army can be dealt with.

I will have to find some way into the castle to deal with Gromnir. Perhaps the meeting will be a peaceful one, although Melissan believes Gromnir must be killed. I shall see.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 7.1
  SAY #64336 /* ~I realize your life has been one of bloodshed and betrayals. I can offer you no guarantees. I only offer the truth and hope you will see it is in your own best interest to aid me.~ [SARMEL07] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 22 // from: 7.2
  SAY #64338 /* ~Such is the legacy of your father; you have learned to expect such treatment from all those you meet. But heed my words, <CHARNAME>, or even your remarkable skills may not save you this time.~ [SARMEL08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 23 // from: 7.3
  SAY #64340 /* ~Your demand is not unreasonable, <CHARNAME>. You are entitled to an explanation. I only pray you see fit to aid us once you have heard my words.~ [SARMEL09] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 24 // from:
  SAY #64376 /* ~Your own life is tied to the fate of Saradush, <CHARNAME>. If you do not help us now, the army of Yaga-Shura will destroy everyone within this town—including you.~ */
  IF ~~ THEN REPLY #64377 /* ~Why should I be so afraid of this Yaga-Shura?~ */ GOTO 11
  IF ~~ THEN REPLY #64378 /* ~I am a child of Bhaal! I fear nothing!~ */ GOTO 11
  IF ~~ THEN REPLY #64379 /* ~Why is Yaga-Shura so intent on destroying the Bhaalspawn?~ */ GOTO 11
END

IF ~~ THEN BEGIN 25 // from: 19.1
  SAY #64390 /* ~Understandably, most people will resent the presence of yet another Bhaalspawn in Saradush. But the innkeeper at the Tankard Tree is more tolerant than most, and the temple of Waukeen will turn no one away.~ */
  IF ~~ THEN REPLY #64392 /* ~I have some more questions to ask you.~ */ GOTO 19
  IF ~~ THEN REPLY #64395 /* ~I will do what I can to help. How long until the walls of Saradush fall?~ */ GOTO 20
END

IF ~~ THEN BEGIN 26 // from: 19.2
  SAY #64398 /* ~I can offer little advice in this matter. Gromnir's own mages make approaching the gates hopeless... you will have to find another way in. I just pray one exists.~ */
  IF ~~ THEN REPLY #64400 /* ~I have some more questions to ask you.~ */ GOTO 19
  IF ~~ THEN REPLY #64401 /* ~I will do what I can to help. How long until the walls of Saradush fall?~ */ GOTO 20
END

IF ~!Dead("gromnir")
Global("MelissanJob","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #65082 /* ~Your guards threatened me with arrest if I did not accompany them—I do not take kindly to threats, Gromnir! What is it you want?~ [SARMEL11] */
  IF ~~ THEN EXTERN ~GROMNIR~ 0
END

IF ~~ THEN BEGIN 28 // from:
  SAY #65083 /* ~You fool, Gromnir! That "stranger" may be our only hope of escaping this siege alive!~ [SARMEL12] */
  IF ~~ THEN EXTERN ~GROMNIR~ 1
END

IF ~~ THEN BEGIN 29 // from:
  SAY #65089 /* ~You are mad, Gromnir! Have I not always aided you and all the other Bhaalspawn? I—I brought you here to protect you! It was *your* paranoia that brought Yaga-Shura upon us!~ [SARMEL13] */
  IF ~~ THEN EXTERN ~GROMNIR~ 3
END

IF ~~ THEN BEGIN 30 // from:
  SAY #65092 /* ~Hiding? The stranger is not hiding, Gromnir! If you were not holed up in this castle, you two could've had a meeting when the stranger first arrived!~ [SARMEL14] */
  IF ~~ THEN EXTERN ~GROMNIR~ 4
END

IF ~~ THEN BEGIN 31 // from:
  SAY #65094 /* ~Please, Gromnir. <CHARNAME> just wants to talk to you. It may be our only way to defeat Yaga-Shura.~ */
  IF ~~ THEN EXTERN ~GROMNIR~ 5
END

IF ~~ THEN BEGIN 32 // from:
  SAY #65096 /* ~The stranger is a friend—a Bhaalspawn, just like you. ~ */
  IF ~~ THEN EXTERN ~GROMNIR~ 2
END

IF ~~ THEN BEGIN 33 // from:
  SAY #65097 /* ~Your madness will be your death, Gromnir, nothing else... the death of you and all those who foolishly follow you.~ [SARMEL15] */
  IF ~~ THEN EXTERN ~GROMNIR~ 6
END

IF ~Dead("gromnir")
Global("Mel01GromnirDeath","GLOBAL",0)
~ THEN BEGIN 34 // from:
  SAY #65128 /* ~Gromnir! <CHARNAME>! Lay aside your weapons! We must work together to... Nooo! I see I am too late to stop the bloodshed. You have slain Gromnir and many other Bhaalspawn as well.~ [SARMEL16] */
  IF ~~ THEN REPLY #65392 /* ~So much for your idea to work with Gromnir. What now?~ */ DO ~EraseJournalEntry(73961)
EraseJournalEntry(73957)
SetGlobal("Mel01GromnirDeath","GLOBAL",1)
~ GOTO 36
  IF ~~ THEN REPLY #65394 /* ~Gromnir gave me no choice. I never even had a chance to reason with him.~ */ DO ~EraseJournalEntry(73961)
EraseJournalEntry(73957)
SetGlobal("Mel01GromnirDeath","GLOBAL",1)
~ GOTO 36
  IF ~~ THEN REPLY #65395 /* ~You talk like I had a choice. The fool was too far gone.~ */ DO ~EraseJournalEntry(73961)
EraseJournalEntry(73957)
SetGlobal("Mel01GromnirDeath","GLOBAL",1)
~ GOTO 36
  IF ~~ THEN REPLY #65402 /* ~I thought Gromnir's guards took you away.~ */ DO ~EraseJournalEntry(73961)
EraseJournalEntry(73957)
SetGlobal("Mel01GromnirDeath","GLOBAL",1)
SetGlobal("MelissanJail","GLOBAL",1)~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.3
  SAY #65411 /* ~I am not without my own resources, <CHARNAME>. Gromnir's men left me in my cell when the battle started. I escaped as soon as I could, but I was too late. I... suppose this was inevitable.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 34.0 34.1 34.2 35.0
  SAY #65432 /* ~I knew the chance of Gromnir joining you was slim, <CHARNAME>, but I thought he might listen to reason. I was desperate to end this siege, and I... I was wrong. I'm sorry.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #65439 /* ~Now I fear we are all doomed. There is no way out of Saradush. Between the army and the strange imprisoning magics, even our wizards are trapped here.~ */
  IF ~~ THEN REPLY #65442 /* ~I might be able to help, Melissan. I know a way to escape the city.~ */ GOTO 38
  IF ~~ THEN REPLY #65445 /* ~There is yet hope, Melissan. I am able to leave the city at will.~ */ GOTO 38
  IF ~~ THEN REPLY #65447 /* ~You all may be trapped here, but I'm not. I can leave Saradush anytime I want to.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.1 37.2
  SAY #65450 /* ~You... can leave Saradush? Yes, of course... you found your way into the city; it is only logical to expect you can find your way out. Why didn't I think of that earlier?~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #65463 /* ~If you can leave... then the city can still be saved! They have endured so much; we must help them! <CHARNAME>, if you can leave, then only you have the means to do that!~ */
  IF ~~ THEN REPLY #65465 /* ~I would help these people, but I'm not sure that I can, Melissan.~ */ GOTO 40
  IF ~~ THEN REPLY #65467 /* ~Why do that? I could always try to bring you and the Bhaalspawn elsewhere. You could flee.~ */ GOTO 40
  IF ~~ THEN REPLY #65468 /* ~What makes you think I will risk my neck for this place, Melissan?~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0 39.1 39.2 58.0 58.1 58.2
  SAY #65469 /* ~Understand, <CHARNAME>, that this siege is but the beginning. Until this threat is ended, it doesn't matter where we go... we are in danger of being exterminated by Yaga-Shura and his allies.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #65475 /* ~Eventually, even you would be overwhelmed by their power. I... I know more about them, <CHARNAME>. More than I'm saying. But... I won't tell you everything unless you try to save Saradush.~ */
  IF ~~ THEN REPLY #65481 /* ~You do not have to bargain with me, Melissan. I would help these people no matter what the circumstances.~ */ GOTO 42
  IF ~~ THEN REPLY #65482 /* ~You tread a thin line. I dislike being manipulated... by anyone.~ */ GOTO 42
  IF ~~ THEN REPLY #65483 /* ~I see... you tell me nothing and force me into helping you regardless of my own desires.~ */ GOTO 42
  IF ~~ THEN REPLY #65759 /* ~How do you know so much? Why do you even care?~ */ GOTO 56
END

IF ~~ THEN BEGIN 42 // from: 41.0 41.1 41.2 57.0
  SAY #65484 /* ~It is not my first choice to do this, <CHARNAME>. However, in my dealings with the children of Bhaal, I have learned that... sometimes... the ends must justify the means.~ */
  IF ~~ THEN REPLY #65490 /* ~Tell me what is to be done, Melissan, and I shall strive with all my power to bring it about.~ */ GOTO 43
  IF ~~ THEN REPLY #65492 /* ~It looks like I am again left with little choice in my course. What do I do?~ */ GOTO 43
  IF ~~ THEN REPLY #65495 /* ~I will help you, but only because it might end up saving my own neck.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2
  SAY #65514 /* ~The army itself is immaterial. If you fought your way to Yaga-Shura himself and defeated him, the force would collapse. But that's... not a simple matter. He is a powerful fire giant, to begin with...~ */
  IF ~!IsValidForPartyDialog("Imoen2")~ THEN REPLY #65516 /* ~Then perhaps I shall challenge him to single combat.~ */ GOTO 45
  IF ~!IsValidForPartyDialog("Imoen2")~ THEN REPLY #65517 /* ~A giant? Well—the bigger they are, the harder they fall, right?~ */ GOTO 45
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 17
END

IF ~~ THEN BEGIN 44 // from:
  SAY #65518 /* ~Is it any more an abomination than a Bhaalspawn <PRO_RACE>? Bhaal was a god of pure evil—his taint is an abomination in any form.~ */
  IF ~~ THEN REPLY #65519 /* ~Fair enough. But a giant is no more difficult to kill than any other creature.~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 43.0 43.1 44.0
  SAY #65521 /* ~It is not that simple, <CHARNAME>. Like you, Yaga-Shura is one of the most powerful Bhaalspawn to walk the realms. I know not what "gifts" your blood has passed on to you, but I can tell you something of his.~ */
  IF ~!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Aerie")~ THEN GOTO 46
  IF ~!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIE25J~ 6
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 0
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #65526 /* ~The giant seems to be invulnerable to harm. Arrows, blades—even the most powerful of our spells and enchanted weapons leave no permanent mark. He heals faster than we can wound him.~ */
  IF ~~ THEN REPLY #65532 /* ~Are you saying Yaga-Shura is invincible?~ */ GOTO 48
  IF ~~ THEN REPLY #65535 /* ~Well, Yaga-Shura hasn't run into weapons like the ones I wield!~ */ GOTO 47
  IF ~~ THEN REPLY #65541 /* ~How am I supposed to kill someone who is immune to harm?~ */ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #65545 /* ~Hear me, <CHARNAME>. You are not the first to think such. Yaga-Shura will be unharmed by your assault, and he will defeat you as he has defeated them. Trust me.~ */
  IF ~~ THEN REPLY #65550 /* ~If he's so invulnerable, then, what do you propose?~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 46.0 46.2 47.0
  SAY #65565 /* ~Yaga-Shura was not born with this immunity. He developed it... learned it... somehow during his childhood spent in a secret glade in the Forest of Mir.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #65571 /* ~I can show you where that glade is... but it is only speculation. The key to the giant's invulnerability might lie there, but it might not. There may be nothing there at all.~ */
  IF ~~ THEN REPLY #65572 /* ~And if that's the case?~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #65573 /* ~Then there is only one other place to look, though it is far more dangerous. Yaga-Shura has attracted a large number of fanatical devotees of his kind. They worship him as a god, as you can well imagine.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #65769 /* ~Defeating Yaga-Shura

Melissan has warned me that the fire giant Bhaalspawn is immune to all weapons and magic. Unless I can find some way to overcome his resistances, any attempt to destroy him is doomed to failure.

Perhaps the secret to defeating him can be found in a swamp deep within the Forest of Mir, where Yaga-Shura was raised. It is also possible that a cult of fire giants in the Marching Mountains knows a way to nullify Yaga-Shura's power.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #65577 /* ~They built a temple to him in the Marching Mountains. Many of them are in his army now... that may mean the temple is vulnerable to your attack. Perhaps Yaga-Shura's secret lies there; I don't know.~ */
  IF ~~ THEN REPLY #65578 /* ~This all seems pretty iffy. What makes you think any of this will pan out?~ */ GOTO 52
  IF ~~ THEN REPLY #65579 /* ~Fine. I will accept your mission and find a way to destroy the "invincible" Yaga-Shura.~ */ GOTO 53
  IF ~~ THEN REPLY #65580 /* ~I'll kill Yaga-Shura. But once the deed is done, I better get something in return!~ */ GOTO 55
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #65581 /* ~Because if it doesn't, <CHARNAME>, then all the poor Bhaalspawn that I have tried to aid, including you, are doomed. Yaga-Shura and his allies will have their way. We must have hope.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 51.1 52.0 55.0
  SAY #65583 /* ~I... know it is much to ask of you. Whether it means anything to you or not: Thank you. Now... I must attend to the wall's defenses. However you leave, I suggest you do so as soon as possible.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #65594 /* ~Saradush under siege

With Gromnir dead, Melissan feels there is but one hope to save Saradush: Slay Yaga-Shura, fire giant leader of the army besieging the city. Melissan believes the death of their leader will demoralize the army, and they will give up their attempts to breach the defenses of Saradush. I can use my pocket plane special ability to get out of the city.~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #65584 /* ~Godspeed, <CHARNAME>. I pray you succeed in your mission, for all our sakes.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
RevealAreaOnMap("AR5200")
RevealAreaOnMap("AR5202")
RevealAreaOnMap("AR5203")
RevealAreaOnMap("AR6400")
SetGlobal("MelissanYagaKillJob","GLOBAL",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
EndCutSceneMode()
DestroySelf()
~ UNSOLVED_JOURNAL #65769 /* ~Defeating Yaga-Shura

Melissan has warned me that the fire giant Bhaalspawn is immune to all weapons and magic. Unless I can find some way to overcome his resistances, any attempt to destroy him is doomed to failure.

Perhaps the secret to defeating him can be found in a swamp deep within the Forest of Mir, where Yaga-Shura was raised. It is also possible that a cult of fire giants in the Marching Mountains knows a way to nullify Yaga-Shura's power.~ */ EXIT
END

IF ~~ THEN BEGIN 55 // from: 51.2
  SAY #65586 /* ~I have made the outcome of this event my life's work, <CHARNAME>. What I know you will find valuable, trust me. It will shape your destiny, and that of all Faerûn as well.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 56 // from: 8.0 8.1 41.3
  SAY #65621 /* ~You might consider me to be a... guardian, for want of a better term. I know the prophecies of Alaundo. I know some feel they allude to the return of Bhaal to the realms.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #65751 /* ~By taking an active interest in the fate of Bhaal's offspring—you, and those like you—I hope to prevent the Lord of Murder from returning to the realms, in any form.~ */
  IF ~Dead("Gromnir")~ THEN REPLY #65753 /* ~So you are just another person meddling in the fate of Bhaal's children.~ */ GOTO 42
  IF ~!Dead("Gromnir")~ THEN REPLY #65764 /* ~So you are just another person meddling in the fate of Bhaal's children.~ */ GOTO 9
END

IF ~~ THEN BEGIN 58 // from:
  SAY #66270 /* ~No... no, I will not sentence the people of this city to death while we flee. Their plight is partly my responsibility. But... there may still be a way to save Saradush, <CHARNAME>.~ */
  IF ~~ THEN REPLY #66271 /* ~I will do whatever I can to aid the citizens of this town.~ */ GOTO 40
  IF ~~ THEN REPLY #66272 /* ~Very well, Melissan. Tell me your latest plan, and I'll see if I can help.~ */ GOTO 40
  IF ~~ THEN REPLY #66274 /* ~What makes you think I will risk my neck for you, Melissan?~ */ GOTO 40
END

IF ~Global("HadBhaal25Dream1","GLOBAL",1)
~ THEN BEGIN 59 // from:
  SAY #66276 /* ~<CHARNAME>! You live! I had heard the sounds of combat and returned this way only to find the giant dead and you gone! ~ [SARMEL19] */
  IF ~~ THEN REPLY #66282 /* ~A... side trip only. I'm surprised to see you alive.~ */ DO ~EraseJournalEntry(64998)
EraseJournalEntry(65000)
EraseJournalEntry(65594)
EraseJournalEntry(65769)
EraseJournalEntry(66112)
EraseJournalEntry(66117)
EraseJournalEntry(66121)
EraseJournalEntry(66143)
EraseJournalEntry(66263)
AddJournalEntry(66262,QUEST_DONE)
~ GOTO 61
  IF ~~ THEN REPLY #66283 /* ~And just how is it that you are here?! Explain quickly!~ */ DO ~EraseJournalEntry(64998)
EraseJournalEntry(65000)
EraseJournalEntry(65594)
EraseJournalEntry(65769)
EraseJournalEntry(66112)
EraseJournalEntry(66117)
EraseJournalEntry(66121)
EraseJournalEntry(66143)
EraseJournalEntry(66263)
AddJournalEntry(66262,QUEST_DONE)
~ GOTO 61
  IF ~~ THEN REPLY #66284 /* ~Expected me to be dead, eh? Sorry to disappoint you.~ */ DO ~EraseJournalEntry(64998)
EraseJournalEntry(65000)
EraseJournalEntry(65594)
EraseJournalEntry(65769)
EraseJournalEntry(66112)
EraseJournalEntry(66117)
EraseJournalEntry(66121)
EraseJournalEntry(66143)
EraseJournalEntry(66263)
AddJournalEntry(66262,QUEST_DONE)
~ GOTO 60
  IF ~~ THEN REPLY #66291 /* ~You live? Do the other Bhaalspawn survive then as well?~ */ DO ~EraseJournalEntry(64998)
EraseJournalEntry(65000)
EraseJournalEntry(65594)
EraseJournalEntry(65769)
EraseJournalEntry(66112)
EraseJournalEntry(66117)
EraseJournalEntry(66121)
EraseJournalEntry(66143)
EraseJournalEntry(66263)
AddJournalEntry(66262,QUEST_DONE)
~ GOTO 62
END

IF ~~ THEN BEGIN 60 // from: 59.2
  SAY #66285 /* ~Don't be a fool, <CHARNAME>. I cannot express my relief at finding you alive after all the carnage this monster and his army have wrought here.~ [SARMEL22] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 59.0 59.1 60.0
  SAY #66287 /* ~My own escape was a narrow one. Once the walls were breached, Yaga-Shura thundered through the city almost too quickly for us to react.~ [SARMEL20] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 59.3 61.0
  SAY #66288 /* ~I tried to get the Bhaalspawn out, but it was too late! Yaga-Shura seemed to think you were in the city and was eager to seek you out. He... slaughtered them all, and there was nothing I could do.~ [SARMEL23] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #66289 /* ~A mere handful of peasants and I escaped the destruction and fled. I was at a loss... I had no idea where you were until I heard your battle, when I returned as quickly as I could.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #66290 /* ~Saradush... destroyed. And everyone I tried to protect for so long, all dead. At least you killed Yaga-Shura. May he rot in Hell as he deserves!~ */
  IF ~~ THEN REPLY #66293 /* ~You said you had information on Yaga-Shura's allies?~ */ GOTO 67
  IF ~~ THEN REPLY #66295 /* ~I will avenge them! This cannot continue!~ */ GOTO 66
  IF ~~ THEN REPLY #66297 /* ~So what do you propose we do now?~ */ GOTO 66
  IF ~~ THEN REPLY #66298 /* ~Well, that's all I can do. I guess I'll be on my way.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.3
  SAY #66296 /* ~That may not be wise, <CHARNAME>. Already the Bhaalspawn have been blamed for Saradush's destruction. The Tethyrians are organizing an army... where will you go that you will not be hunted?~ */
  IF ~~ THEN REPLY #66299 /* ~What? Why would Bhaalspawn be blamed for this? Who could do that?~ */ GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 64.1 64.2 65.0
  SAY #66300 /* ~I offered you information in return for Yaga-Shura's death. It may be too late to save Saradush, but that information could still help you, if you will listen.~ */
  IF ~~ THEN REPLY #66302 /* ~I would appreciate some answers for once.~ */ GOTO 67
  IF ~~ THEN REPLY #66303 /* ~I'm not agreeing to anything yet... but tell me what you know.~ */ GOTO 67
  IF ~~ THEN REPLY #66304 /* ~This had better not be lies, Melissan. I'm in no mood.~ */ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 64.0 66.0 66.1 66.2
  SAY #66305 /* ~Yaga-Shura did have allies. They were all children of Bhaal... and they number amongst the most powerful of your kin in all of Faerûn.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #66306 /* ~One of them was named Illasera. It was she who hounded my protected Bhaalspawn earlier and forced us to flee to Saradush, but she left weeks ago and disappeared into the elven forests.~ */
  IF ~~ THEN REPLY #66311 /* ~That one I also killed. What others are there?~ */ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #66308 /* ~I know them by name only—Abazigal and Sendai. They are intent on killing all other Bhaalspawn in the land, and with their combined power, they are unstoppable.~ */
  IF ~~ THEN REPLY #66309 /* ~Why are they doing this? Do you know?~ */ GOTO 70
  IF ~~ THEN REPLY #66310 /* ~That doesn't explain why blame is falling on Bhaalspawn everywhere.~ */ GOTO 71
  IF ~~ THEN REPLY #66313 /* ~They're not so tough if I've already killed two of them.~ */ GOTO 74
  IF ~~ THEN REPLY #66314 /* ~Well, if they're unstoppable, what am I supposed to do about it?~ */ GOTO 74
END

IF ~~ THEN BEGIN 70 // from: 69.0 71.1 73.0
  SAY #66315 /* ~I wish I knew. It could be that they believe they will gain power. Perhaps they intend to become gods themselves. Regardless, they will bring only chaos if they have their way.~ */
  IF ~~ THEN REPLY #66316 /* ~How can I believe any of this? You seem to know little about them.~ */ GOTO 72
  IF ~~ THEN REPLY #66317 /* ~That doesn't explain why blame is falling on Bhaalspawn everywhere.~ */ GOTO 71
  IF ~~ THEN REPLY #66319 /* ~They're not so tough if I've already killed two of them.~ */ GOTO 74
  IF ~~ THEN REPLY #66320 /* ~What am I supposed to do about them, then?~ */ GOTO 74
END

IF ~~ THEN BEGIN 71 // from: 69.1 70.1 72.0
  SAY #66321 /* ~It does, actually. Bhaalspawn *are* responsible for the destruction, after all. And they spread the rumors further so that fearful and panicky people do half their job for them.~ */
  IF ~~ THEN REPLY #66322 /* ~But wouldn't that put them in danger as well?~ */ GOTO 73
  IF ~~ THEN REPLY #66323 /* ~But why are they doing all this?~ */ GOTO 70
  IF ~~ THEN REPLY #66324 /* ~They're not so tough if I've already killed two of them.~ */ GOTO 74
  IF ~~ THEN REPLY #66325 /* ~So what am I supposed to do about them, then?~ */ GOTO 74
END

IF ~~ THEN BEGIN 72 // from: 70.0
  SAY #66326 /* ~You were attacked by Illasera and Yaga-Shura both. Judge for yourself what their intentions are towards you and whether or not they will continue to hunt you, <CHARNAME>.~ */
  IF ~~ THEN REPLY #66327 /* ~None of this explains why blame is falling on Bhaalspawn everywhere.~ */ GOTO 71
  IF ~~ THEN REPLY #66328 /* ~Point taken. What do you propose I do, then?~ */ GOTO 74
END

IF ~~ THEN BEGIN 73 // from: 71.0
  SAY #66329 /* ~How much are you in danger from a mob of peasants, <CHARNAME>? Panic endangers the helpless. These are powerful Bhaalspawn, and together they could overwhelm even you.~ */
  IF ~~ THEN REPLY #66331 /* ~But why are they doing all this?~ */ GOTO 70
  IF ~~ THEN REPLY #66332 /* ~They're not so tough if I've already killed two of them.~ */ GOTO 74
  IF ~~ THEN REPLY #66333 /* ~So what am I supposed to do about them, then?~ */ GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 69.2 69.3 70.2 70.3 71.2 71.3 72.1 73.1 73.2
  SAY #66334 /* ~You... you are a powerful <PRO_MANWOMAN>, <CHARNAME>. Perhaps they might be a match for you together, but individually... individually, you could possibly defeat them. You could stop all of this!~ */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #66335 /* ~I know of two places here in Tethyr where Yaga-Shura's allies have their power centered, where they are building terrible armies for whatever ultimate purpose they possess.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #66336 /* ~I... I can show you where these enclaves are. Yes! And surely you could enter these places and attack these monsters individually! It is dangerous, but it is the only way!~ */
  IF ~~ THEN REPLY #66337 /* ~Hold on there. I never agreed to do any of this!~ */ GOTO 77
  IF ~~ THEN REPLY #66338 /* ~Forget it. I'm not interested in getting involved.~ */ GOTO 77
  IF ~~ THEN REPLY #66339 /* ~I need rest and healing... and equipment. What am I supposed to do about that?~ */ GOTO 79
  IF ~~ THEN REPLY #66340 /* ~Very well... I will do what I can.~ */ DO ~SetGlobal("MelissanWarn","LOCALS",1)~ GOTO 79
END

IF ~~ THEN BEGIN 77 // from: 76.0 76.1 80.0 80.1
  SAY #66341 /* ~And where will you go, <CHARNAME>? People will fear you, the forces of Tethyr and other nations will hunt you... will you kill them all? You are already involved whether you like it or not.~ */
  IF ~~ THEN DO ~SetGlobal("MelissanWarn","LOCALS",1)~ GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #66342 /* ~Eventually, Yaga-Shura's allies will come after you. Ask yourself if you want to be caught unprepared and on a battleground of their choosing or one of yours.~ */
  IF ~Global("ToldAmkethran","LOCALS",0)~ THEN REPLY #66343 /* ~Fine, fine. I can't do what you ask and be on the run at the same time, however.~ */ GOTO 79
  IF ~Global("ToldAmkethran","LOCALS",0)~ THEN REPLY #66345 /* ~What help can I expect from you, then?~ */ GOTO 79
  IF ~Global("ToldAmkethran","LOCALS",0)~ THEN REPLY #66346 /* ~Then I have no choice in the matter. Typical.~ */ GOTO 79
  IF ~Global("ToldAmkethran","LOCALS",1)~ THEN GOTO 81
END

IF ~~ THEN BEGIN 79 // from: 76.2 76.3 78.0 78.1 78.2
  SAY #66347 /* ~I have one more ally that I can call upon, although I have been reluctant to involve him in the past. If there is a chance that all this killing can end, however, then I have little other option.~ */
  IF ~~ THEN DO ~SetGlobal("ToldAmkethran","LOCALS",1)
~ GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #66348 /* ~He runs a monastic order in a remote village in the Calim Desert... it will serve to both hide you from retribution as well as serve as a base from which you can attack the enclaves of Abazigal and Sendai.~ */
  IF ~!Global("MelissanWarn","LOCALS",1)~ THEN REPLY #66349 /* ~I never said I would attack anything! Don't get ahead of yourself.~ */ GOTO 77
  IF ~!Global("MelissanWarn","LOCALS",1)~ THEN REPLY #66351 /* ~Forget it. I've no interest in getting involved.~ */ GOTO 77
  IF ~~ THEN REPLY #66352 /* ~I suppose that will have to do.~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 78.3 80.2
  SAY #66354 /* ~Here... I will mark the map to show you where the village is. It is called Amkethran. I will go there now and speak to my friend, Balthazar, and try to arrange things for you.~ */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #66355 /* ~We cannot linger here. We will speak further in Amkethran. Make your way there as soon as possible. I have marked it on your map.~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #66356 /* ~Be careful, <CHARNAME>. You are my last hope... and perhaps the last hope of anyone in Faerûn, whether you care about it or not. I will see you in Amkethran.~ */
  IF ~~ THEN DO ~EraseJournalEntry(97352)
AddJournalEntry(97352,QUEST_DONE)
AddJournalEntry(97353,QUEST)
AddXP2DA("Plot9A")
SetGlobal("SaradushSacked","GLOBAL",1)
RevealAreaOnMap("AR5500")
RevealAreaOnMap("AR6300")
ReallyForceSpell(Myself,POOF_GONE)
DialogueInterrupt(FALSE)
~ UNSOLVED_JOURNAL #66357 /* ~Assault on the enclaves

Melissan has survived the destruction of Saradush and has one final plan to stop Abazigal and Sendai, Yaga-Shura's allies. It seems I have little choice but to follow her plan and assault them in their own enclaves, where they are building their armies. It is either that or these hunters will come after me on their own terms.

Tethyr, and anywhere else, is unsafe for me at the moment, so Melissan has offered a place of relative safety in a village named Amkethran. She will make arrangements there with an ally named Balthazar and will tell me of the enclaves' locations once I arrive.~ */ EXIT
END

IF ~~ THEN BEGIN 84 // from: 10.1
  SAY #71190 /* ~I know much about you, <CHARNAME>... and your destiny. But I will only reveal it if you help the people of Saradush. Their safety is my responsibility.~ */
  IF ~~ THEN GOTO 14
END
